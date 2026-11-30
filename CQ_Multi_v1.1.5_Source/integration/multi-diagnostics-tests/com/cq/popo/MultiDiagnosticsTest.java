package com.cq.popo;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicReference;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;

/** Real store and ZIP behavior: losing bounds, copying or lock isolation must fail. */
public final class MultiDiagnosticsTest {
    public static void main(String[] args) throws Exception {
        shopHistorySurvivesGestureChurn();
        shopHistoryIsPerPaneBoundedAndFrozen();
        shopHistoryTracksUncertainRecognitionAndExit();
        operationHistorySurvivesWindowAndCaptureChurn();
        operationHistoryIsBoundedSanitizedAndFrozen();
        keepsNewestEventsInOrderAndFreezesSnapshots();
        boundsAndSanitizesReportText();
        retainsLatestFrameForEachSlotAndDefendsPixels();
        ignoresMalformedFramesWithoutErasingLatest();
        samplesEachSlotAndRecoversAfterClockRollback();
        exportsReportWithoutInventingMissingFrames();
        encodingDoesNotBlockWritersOrChangeTheSnapshot();
        concurrentWritesRemainConsistentDuringExports();
        propagatesEncoderFailures();
        rejectsInvalidStoreBounds();
        latestStateSurvivesEventChurnAndReplacesUpdates();
        boundsDistinctStateKeysAndFreezesSnapshots();
        boundsAndSanitizesStateText();
        concurrentStateUpdatesProduceCompleteSnapshots();
        System.out.println("MultiDiagnosticsTest: 19 passed");
    }

    // Losing separate semantic retention makes the preceding merchant scan
    // disappear behind a minute of 60ms gesture telemetry, as in the real report.
    private static void shopHistorySurvivesGestureChurn() throws Exception {
        MultiDiagnostics store=new MultiDiagnostics(3,240);
        store.record(1,"frame2","screen=SHOP rawFarm=SHOP age=120 SHOP-ENTER");
        store.record(2,"action2","screen=SHOP kind=SWIPE SHOP-SCROLL");
        store.record(3,"farm-result2","delivered=false before-submit reason=source-frame-age SHOP-REJECT");
        store.record(4,"action2","screen=BUY kind=TAP SHOP-PRICE");
        store.record(5,"shop-scroll2","actual movement=false SHOP-VERIFY");
        for(int i=0;i<10000;i++)store.record(10+i,"gesture","dispatch accepted=true strokes=1 CHURN");
        String report=report(store.snapshot("shop survives"));
        check(report.contains("Shop history slot-2 (5)"),"separate bounded shop history is exported");
        for(String marker:new String[]{"SHOP-ENTER","SHOP-SCROLL","SHOP-REJECT","SHOP-PRICE","SHOP-VERIFY"})check(report.contains(marker),"preceding merchant evidence survives physical telemetry: "+marker);
        String history=report.split("Shop history slot-2 \\(5\\)\\n",2)[1].split("\\n\\nLatest states",2)[0];
        check(!history.contains("CHURN"),"gesture batches do not consume merchant retention");
    }

    private static void shopHistoryIsPerPaneBoundedAndFrozen() throws Exception {
        MultiDiagnostics store=new MultiDiagnostics(2,90);
        store.record(1,"action2","screen=SHOP RIGHT-RETAINED");
        for(int i=0;i<205;i++)store.record(2+i,"shop-scroll1","LEFT-"+i+"-END");
        MultiDiagnostics.Snapshot frozen=store.snapshot("frozen shop");
        store.record(300,"shop-scroll2","RIGHT-LATER\nFAKE\t"+repeat('x',1000));
        String report=report(frozen);
        check(report.contains("Shop history slot-1 (200)"),"each pane has bounded 200-entry history");
        check(!report.contains("LEFT-4-END")&&report.contains("LEFT-5-END")&&report.contains("LEFT-204-END"),"oldest shop records are evicted in order");
        check(report.contains("RIGHT-RETAINED")&&!report.contains("RIGHT-LATER"),"left churn cannot evict right and frozen snapshot excludes later writes");
        String latest=report(store.snapshot("latest shop"));
        check(latest.contains("RIGHT-LATER FAKE ")&&!latest.contains("\t"),"shop lines use existing control sanitation");
        for(String line:latest.split("\\n"))if(line.startsWith("["))check(line.length()<=90,"shop record text is bounded");
    }

    private static void shopHistoryTracksUncertainRecognitionAndExit() throws Exception {
        MultiDiagnostics store=new MultiDiagnostics(2,180);
        store.record(1,"frame2","screen=UNKNOWN rawFarm=SHOP SHOP-ANCHOR-MISS");
        store.record(2,"unavailable2","화면 판독 지연 SHOP-AGE");
        store.record(3,"frame2","screen=CHALLENGE rawFarm=CHALLENGE SHOP-EXIT");
        store.record(4,"farm-result2","OUTSIDE-SHOP");
        store.record(5,"shop-scroll21","INVALID-SLOT");
        for(int i=0;i<700;i++)store.record(10+i,"broker","CHURN");
        String report=report(store.snapshot("recognition failure"));
        check(report.contains("SHOP-ANCHOR-MISS")&&report.contains("SHOP-AGE")&&report.contains("SHOP-EXIT"),"failed shop normalization and transition are retained");
        check(!report.contains("OUTSIDE-SHOP")&&!report.contains("INVALID-SLOT"),"later nonshop activity and invalid categories cannot enter merchant history");
    }

    // Removing independent operation retention would lose a failed input behind
    // ordinary metadata/capture churn even when the main event ring remains bounded.
    private static void operationHistorySurvivesWindowAndCaptureChurn() throws Exception {
        MultiDiagnostics store = new MultiDiagnostics(3, 120);
        String[] categories = {"run1", "action2", "farm-result1", "gesture", "broker", "input2", "unavailable1", "duel2", "quiz1"};
        for (int i = 0; i < categories.length; i++) store.record(i, categories[i], "OP-" + categories[i] + "-END");
        for (int i = 0; i < 2000; i++) {
            store.record(i, "windows", "window churn " + i);
            store.record(i, "capture", "capture churn " + i);
        }
        String report = report(store.snapshot("operations after metadata churn"));
        check(report.contains("Operations (9)"), "independent operation history retains all input categories");
        String operations = report.substring(report.indexOf("Operations (9)\n") + "Operations (9)\n".length()).split("\nEvents", 2)[0];
        for (String category : categories) check(operations.contains("OP-" + category + "-END"), "operation survives metadata churn: " + category);
        check(!operations.contains("churn"), "metadata does not consume operation history");
        check(report.indexOf("Operations (9)") < report.indexOf("Events (3)"), "operation history exported separately before events");
    }

    // Losing the 600-entry ring, text sanitation, or copying at snapshot time
    // would let repeated A/B telemetry grow forever, forge lines, or rewrite a receipt.
    private static void operationHistoryIsBoundedSanitizedAndFrozen() throws Exception {
        MultiDiagnostics store = new MultiDiagnostics(2, 80);
        for (int i = 0; i < 605; i++) store.record(i, "broker", "SOURCE-" + i + "-END");
        store.record(605, "broker", "safe\nINLINE\t" + repeat('x', 1000));
        MultiDiagnostics.Snapshot frozen = store.snapshot("frozen operation receipt");
        store.record(606, "broker", "LATER-SOURCE");
        String report = report(frozen);
        check(report.contains("Operations (600)"), "repeated source telemetry bounded to 600 entries");
        String operations = report.substring(report.indexOf("Operations (600)\n") + "Operations (600)\n".length()).split("\nEvents", 2)[0].trim();
        check(!operations.contains("SOURCE-5-END") && operations.contains("SOURCE-6-END"), "oldest operation evicted independently");
        check(operations.indexOf("SOURCE-6-END") < operations.indexOf("SOURCE-604-END"), "operation receipt preserves insertion order");
        check(!report.contains("LATER-SOURCE"), "frozen operation history excludes later writes");
        check(operations.split("\n").length == 600, "operation fields cannot inject records");
        for (String operation : operations.split("\n")) check(operation.length() <= 80, "operation line bounded");
        check(!operations.contains("\t") && operations.contains("safe INLINE "), "operation fields sanitized");
    }

    // Removing the ring eviction, reversing its iteration, or retaining a live event
    // collection would lose the newest ordered events or change an earlier snapshot.
    private static void keepsNewestEventsInOrderAndFreezesSnapshots() throws Exception {
        MultiDiagnostics store = new MultiDiagnostics(3, 100);
        for (int i = 0; i < 5; i++) store.record(i, "capture", "event-" + i);
        MultiDiagnostics.Snapshot frozen = store.snapshot("device metadata");
        store.record(5, "capture", "event-5");
        String report = report(frozen);
        check(report.contains("device metadata"), "header exported");
        check(!report.contains("event-0") && !report.contains("event-1"), "old events evicted");
        check(report.indexOf("event-2") < report.indexOf("event-3")
                && report.indexOf("event-3") < report.indexOf("event-4"), "newest events ordered");
        check(!report.contains("event-5"), "snapshot event list is frozen");
        check(report(store.snapshot("latest")).contains("event-5"), "subsequent snapshot includes new event");
    }

    // Losing line sanitation permits a device/error string to inject report records;
    // losing any text bound lets metadata overwhelm the bounded event ring.
    private static void boundsAndSanitizesReportText() throws Exception {
        MultiDiagnostics store = new MultiDiagnostics(2, 48);
        store.record(12, "capture\nFAKE\r\u0000", "message\tinline\nFORGED" + repeat('x', 1000));
        store.record(13, null, null);
        store.frame(1, 1, 1, new int[] {7}, "frame\nFORGED" + repeat('d', 10000));
        AtomicReference<String> description = new AtomicReference<>();
        Map<String, byte[]> entries = zip(store.snapshot("header\n" + repeat('h', 100000)), (frame, out) -> {
            description.set(frame.description);
            out.write(frame.pixels()[0]);
        });
        String report = new String(entries.get("report.txt"), StandardCharsets.UTF_8);
        String[] events = report.substring(report.indexOf("Events (2)\n") + "Events (2)\n".length())
                .split("\nFrames", 2)[0].trim().split("\n");
        check(events.length == 2, "untrusted event fields cannot add report lines");
        for (String event : events) check(event.length() <= 48, "whole event line bounded");
        check(!report.contains("\u0000") && !report.contains("\r") && !report.contains("\t"), "controls sanitized");
        check(description.get().length() <= 2000 && !description.get().contains("\n"), "frame description bounded and line safe");
        check(report.length() < 8000, "header and report text bounded");
    }

    // Sharing caller pixel arrays, leaking arrays to encoders, or storing one global
    // frame would corrupt exported screenshots or discard the independent peer slot.
    private static void retainsLatestFrameForEachSlotAndDefendsPixels() throws Exception {
        MultiDiagnostics store = new MultiDiagnostics();
        int[] original = {11, 12};
        store.frame(1, 2, 1, original, "first slot");
        original[0] = 99;
        MultiDiagnostics.Snapshot frozen = store.snapshot("before replacement");
        store.frame(1, 1, 1, new int[] {21}, "latest slot one");
        store.frame(2, 1, 2, new int[] {31, 32}, "latest slot two");
        Map<String, byte[]> old = zip(frozen, pixelsEncoder());
        check(Arrays.equals(old.get("slot-1.png"), new byte[] {11, 12}), "caller mutation cannot change frozen frame");
        check(!old.containsKey("slot-2.png"), "frozen snapshot does not gain later frame");
        MultiDiagnostics.Snapshot latest = store.snapshot("latest");
        Map<String, byte[]> entries = zip(latest, (frame, out) -> {
            check(frame.slot == 1 ? frame.width == 1 && frame.height == 1
                    : frame.width == 1 && frame.height == 2, "frame geometry preserved");
            int[] exported = frame.pixels();
            for (int pixel : exported) out.write(pixel);
            exported[0] = 88;
        });
        check(entries.size() == 3, "report and exactly two latest frame entries");
        check(Arrays.equals(entries.get("slot-1.png"), new byte[] {21}), "latest slot one exported");
        check(Arrays.equals(entries.get("slot-2.png"), new byte[] {31, 32}), "latest slot two exported");
        check(new String(entries.get("report.txt"), StandardCharsets.UTF_8).contains("latest slot two"), "frame descriptions exported");
        check(Arrays.equals(zip(latest, pixelsEncoder()).get("slot-2.png"), new byte[] {31, 32}), "encoder pixel mutation cannot alter snapshot");
    }

    // Validation must happen before retention: bad dimensions, arrays and slots cannot
    // consume unbounded frame memory or erase the previous useful capture.
    private static void ignoresMalformedFramesWithoutErasingLatest() throws Exception {
        MultiDiagnostics store = new MultiDiagnostics();
        store.frame(1, 1, 1, new int[] {42}, "good");
        store.frame(0, 1, 1, new int[] {1}, "invalid slot");
        store.frame(3, 1, 1, new int[] {1}, "invalid slot");
        store.frame(1, 0, 1, new int[0], "empty");
        store.frame(1, 1171, 1, new int[1171], "too wide");
        store.frame(1, 1, 541, new int[541], "too tall");
        store.frame(1, Integer.MAX_VALUE, Integer.MAX_VALUE, new int[1], "overflow");
        store.frame(1, 1, 1, null, "null pixels");
        store.frame(1, 2, 2, new int[3], "short array");
        store.frame(1, 1, 1, new int[2], "extra array");
        check(Arrays.equals(zip(store.snapshot("valid remains"), pixelsEncoder()).get("slot-1.png"), new byte[] {42}), "invalid frames ignored");
        int[] maximum = new int[1170 * 540];
        maximum[maximum.length - 1] = 61;
        store.frame(2, 1170, 540, maximum, "maximum permitted");
        Map<String, byte[]> maximumEntries = zip(store.snapshot("maximum"), (frame, out) -> {
            if (frame.slot == 2) check(frame.pixels().length == 631800
                    && frame.pixels()[631799] == 61, "maximum permitted frame retained");
        });
        check(maximumEntries.containsKey("slot-2.png"), "maximum dimensions accepted at the boundary");
    }

    // Sampling is per slot; zero cannot be a sentinel because uptime can start at zero.
    private static void samplesEachSlotAndRecoversAfterClockRollback() {
        MultiDiagnostics store = new MultiDiagnostics();
        check(store.frameDue(1, 0), "first capture at zero permitted");
        check(!store.frameDue(1, 0) && !store.frameDue(1, 1999), "same slot throttled");
        check(store.frameDue(2, 1), "peer slot samples independently");
        check(store.frameDue(1, 2000), "exact sampling boundary permitted");
        check(store.frameDue(1, 100), "clock rollback permits new baseline");
        check(!store.frameDue(1, 2099) && store.frameDue(1, 2100), "rollback baseline throttled normally");
        check(!store.frameDue(0, 0) && !store.frameDue(3, 0), "invalid slots rejected");
    }

    private static void exportsReportWithoutInventingMissingFrames() throws Exception {
        MultiDiagnostics store = new MultiDiagnostics();
        ByteArrayOutputStream bytes = new ByteArrayOutputStream();
        store.snapshot("empty report").writeZip(bytes, (frame, out) -> {
            throw new AssertionError("empty store cannot invoke encoder");
        });
        Map<String, byte[]> entries = unzip(bytes.toByteArray());
        check(entries.size() == 1 && entries.containsKey("report.txt"), "empty export contains only report");
        check(new String(entries.get("report.txt"), StandardCharsets.UTF_8).contains("empty report"), "empty report keeps metadata");
    }

    // Holding the store lock while PNG encoding would block event capture and starve
    // the worker threads; taking the snapshot lazily would mix old and new data.
    private static void encodingDoesNotBlockWritersOrChangeTheSnapshot() throws Exception {
        MultiDiagnostics store = new MultiDiagnostics();
        store.record(1, "capture", "before");
        store.frame(1, 1, 1, new int[] {7}, "before frame");
        MultiDiagnostics.Snapshot frozen = store.snapshot("frozen");
        CountDownLatch encoding = new CountDownLatch(1), release = new CountDownLatch(1), written = new CountDownLatch(1);
        AtomicReference<Throwable> failure = new AtomicReference<>();
        AtomicReference<Map<String, byte[]>> exported = new AtomicReference<>();
        Thread exporter = new Thread(() -> {
            try {
                exported.set(zip(frozen, (frame, out) -> {
                    encoding.countDown();
                    await(release, "release encoder");
                    out.write(frame.pixels()[0]);
                }));
            } catch (Throwable problem) { failure.set(problem); }
        }, "diagnostic-export-test");
        Thread writer = new Thread(() -> {
            store.record(2, "capture", "after");
            store.frame(1, 1, 1, new int[] {8}, "after frame");
            written.countDown();
        }, "diagnostic-writer-test");
        exporter.start();
        try {
            await(encoding, "encoder started");
            writer.start();
            await(written, "writers proceed during slow encoder");
        } finally {
            release.countDown();
            exporter.join(3000);
            writer.join(3000);
        }
        check(!exporter.isAlive() && !writer.isAlive(), "export and writer complete");
        if (failure.get() != null) throw new AssertionError("export failed", failure.get());
        check(Arrays.equals(exported.get().get("slot-1.png"), new byte[] {7}), "export keeps snapshot pixels");
        check(!new String(exported.get().get("report.txt"), StandardCharsets.UTF_8).contains("after"), "export keeps snapshot events");
    }

    // Synchronization must preserve an entire frame's metadata and pixel array while
    // workers replace frames and the UI snapshots and serializes the bounded report.
    private static void concurrentWritesRemainConsistentDuringExports() throws Exception {
        MultiDiagnostics store = new MultiDiagnostics(20, 100);
        CountDownLatch go = new CountDownLatch(1);
        AtomicReference<Throwable> failure = new AtomicReference<>();
        Thread[] workers = new Thread[2];
        for (int slot = 1; slot <= 2; slot++) {
            final int pane = slot;
            workers[slot - 1] = new Thread(() -> {
                try {
                    await(go, "start concurrent writers");
                    for (int i = 1; i <= 500; i++) {
                        int value = pane * 1000 + i;
                        store.record(i, "slot-" + pane, "event-" + value);
                        store.frame(pane, 2, 1, new int[] {value, value}, Integer.toString(value));
                    }
                } catch (Throwable problem) { failure.compareAndSet(null, problem); }
            }, "diagnostic-pane-" + slot);
            workers[slot - 1].start();
        }
        go.countDown();
        for (int i = 0; i < 50; i++) {
            Map<String, byte[]> entries = zip(store.snapshot("concurrent"), (frame, out) -> {
                int[] pixels = frame.pixels();
                check(pixels.length == frame.width * frame.height && pixels[0] == pixels[1], "whole frame published atomically");
                check(frame.description.equals(Integer.toString(pixels[0])), "frame metadata and pixels consistent");
                out.write(pixels[0]);
            });
            String report = new String(entries.get("report.txt"), StandardCharsets.UTF_8);
            check(report.length() < 4000, "concurrent reports bounded");
        }
        for (Thread worker : workers) { worker.join(3000); check(!worker.isAlive(), "writer completed"); }
        if (failure.get() != null) throw new AssertionError("concurrent writer failed", failure.get());
        String finalReport = report(store.snapshot("finished"));
        check(finalReport.contains("event-1500") || finalReport.contains("event-2500"), "last writer event retained");
        zip(store.snapshot("finished"), (frame, out) -> {
            check(frame.pixels()[0] == (frame.slot == 1 ? 1500 : 2500), "latest frame of each writer retained");
        });
    }

    private static void propagatesEncoderFailures() throws Exception {
        MultiDiagnostics store = new MultiDiagnostics();
        store.frame(1, 1, 1, new int[] {1}, "frame");
        IOException expected = new IOException("encoder unavailable");
        try {
            zip(store.snapshot("failure"), (frame, out) -> { throw expected; });
            throw new AssertionError("encoder failure must propagate");
        } catch (IOException failure) { check(failure == expected, "original encoder IOException preserved"); }
        check(zip(store.snapshot("retry"), pixelsEncoder()).containsKey("slot-1.png"), "failed export does not consume frame");
    }

    private static void rejectsInvalidStoreBounds() {
        for (int[] bounds : new int[][] {{0, 100}, {-1, 100}, {2, 0}, {2, -1}}) {
            try {
                new MultiDiagnostics(bounds[0], bounds[1]);
                throw new AssertionError("invalid diagnostic bounds must be rejected");
            } catch (IllegalArgumentException expected) { }
        }
    }

    // Ring eviction must never remove unchanged blocker evidence, and repeated state
    // updates must replace a key's value rather than retaining stale explanations.
    private static void latestStateSurvivesEventChurnAndReplacesUpdates() throws Exception {
        MultiDiagnostics store = new MultiDiagnostics(3, 100);
        store.state(1, "windows", "TOP-BLOCKER");
        store.state(2, "slot1", "OLD-SLOT-STATE");
        MultiDiagnostics.Snapshot before = store.snapshot("before update");
        store.state(3, "slot1", "LATEST-SLOT-STATE");
        for (int i = 0; i < 40; i++) store.record(i, "capture", "trace-" + i);
        String report = report(store.snapshot("after churn"));
        check(report.contains("TOP-BLOCKER") && report.contains("LATEST-SLOT-STATE"), "latest state survives event ring churn");
        check(!report.contains("OLD-SLOT-STATE"), "state updates replace old value");
        check(!report.contains("trace-0") && report.contains("trace-39"), "event ring remains bounded independently");
        String frozen = report(before);
        check(frozen.contains("OLD-SLOT-STATE") && !frozen.contains("LATEST-SLOT-STATE"), "state snapshot remains frozen");
    }

    // Adding a 33rd distinct key must evict an old key, while reusing a key must not
    // consume another entry or leave a live mutable state map in earlier snapshots.
    private static void boundsDistinctStateKeysAndFreezesSnapshots() throws Exception {
        MultiDiagnostics store = new MultiDiagnostics();
        for (int i = 0; i < 32; i++) store.state(i, "key-" + i, "STATE-" + i + "-END");
        MultiDiagnostics.Snapshot before = store.snapshot("full state map");
        store.state(33, "key-31", "UPDATED-LAST-STATE");
        store.state(34, "key-32", "NEW-STATE-32");
        String report = report(store.snapshot("overflow state map"));
        check(report.contains("Latest states (32)"), "latest states bounded to 32 keys");
        check(!report.contains("STATE-0-END") && report.contains("STATE-1-END"), "oldest distinct key evicted");
        check(!report.contains("STATE-31-END") && report.contains("UPDATED-LAST-STATE"), "existing key replaces its previous value");
        check(report.contains("NEW-STATE-32"), "new key retained after overflow");
        String frozen = report(before);
        check(frozen.contains("STATE-0-END") && frozen.contains("STATE-31-END")
                && !frozen.contains("NEW-STATE-32"), "state snapshot does not change with update and eviction");
    }

    private static void boundsAndSanitizesStateText() throws Exception {
        MultiDiagnostics store = new MultiDiagnostics(2, 48);
        store.state(1, "window\nroot\r\u0000", "blocker\tHERE\nINJECTED" + repeat('s', 10000));
        String report = report(store.snapshot("state bounds"));
        String state = report.substring(report.indexOf("Latest states (1)\n") + "Latest states (1)\n".length())
                .split("\n\nOperations", 2)[0];
        check(state.length() <= 48 && !state.contains("\n"), "entire state line bounded and line safe");
        check(!report.contains("\r") && !report.contains("\t") && !report.contains("\u0000"), "state controls sanitized");
        MultiDiagnostics keyed = new MultiDiagnostics();
        keyed.state(1, repeat('k', 64) + "different suffix one", "FIRST-LONG-KEY");
        keyed.state(2, repeat('k', 64) + "different suffix two", "LATEST-LONG-KEY");
        String boundedKeyReport = report(keyed.snapshot("key bounds"));
        check(boundedKeyReport.contains("Latest states (1)") && !boundedKeyReport.contains("FIRST-LONG-KEY")
                && boundedKeyReport.contains("LATEST-LONG-KEY"), "keys truncated to 64 characters before lookup");
    }

    private static void concurrentStateUpdatesProduceCompleteSnapshots() throws Exception {
        MultiDiagnostics store = new MultiDiagnostics(2, 100);
        CountDownLatch go = new CountDownLatch(1);
        AtomicReference<Throwable> failure = new AtomicReference<>();
        Thread[] writers = new Thread[2];
        for (int i = 0; i < 2; i++) {
            final int pane = i + 1;
            writers[i] = new Thread(() -> {
                try {
                    await(go, "start state writers");
                    for (int n = 0; n < 500; n++) {
                        store.state(n, "slot" + pane, "VALUE-" + pane + "-" + n + "-END");
                        store.record(n, "capture", "event churn");
                    }
                } catch (Throwable problem) { failure.compareAndSet(null, problem); }
            }, "diagnostic-state-" + pane);
            writers[i].start();
        }
        go.countDown();
        for (int i = 0; i < 40; i++) {
            String report = report(store.snapshot("concurrent states"));
            for (String line : report.split("\n")) {
                if (line.contains("VALUE-")) check(line.matches("\\[\\d+\\] slot[12]: VALUE-[12]-\\d+-END"), "concurrent state is a complete value");
            }
        }
        for (Thread writer : writers) { writer.join(3000); check(!writer.isAlive(), "state writer finished"); }
        if (failure.get() != null) throw new AssertionError("state writer failed", failure.get());
        String finalReport = report(store.snapshot("final states"));
        check(finalReport.contains("VALUE-1-499-END") && finalReport.contains("VALUE-2-499-END"), "both latest state values survive churn");
    }

    private static MultiDiagnostics.FrameEncoder pixelsEncoder() {
        return (frame, out) -> { for (int pixel : frame.pixels()) out.write(pixel); };
    }

    private static String report(MultiDiagnostics.Snapshot snapshot) throws IOException {
        return new String(zip(snapshot, pixelsEncoder()).get("report.txt"), StandardCharsets.UTF_8);
    }

    private static Map<String, byte[]> zip(MultiDiagnostics.Snapshot snapshot,
                                          MultiDiagnostics.FrameEncoder encoder) throws IOException {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        snapshot.writeZip(out, encoder);
        return unzip(out.toByteArray());
    }

    private static Map<String, byte[]> unzip(byte[] bytes) throws IOException {
        Map<String, byte[]> result = new LinkedHashMap<>();
        try (ZipInputStream zip = new ZipInputStream(new ByteArrayInputStream(bytes))) {
            ZipEntry entry;
            while ((entry = zip.getNextEntry()) != null) {
                ByteArrayOutputStream data = new ByteArrayOutputStream();
                byte[] buffer = new byte[1024];
                int count;
                while ((count = zip.read(buffer)) != -1) data.write(buffer, 0, count);
                check(result.put(entry.getName(), data.toByteArray()) == null, "no duplicate ZIP entries");
            }
        }
        return result;
    }

    private static String repeat(char value, int count) {
        char[] text = new char[count];
        Arrays.fill(text, value);
        return new String(text);
    }

    private static void await(CountDownLatch latch, String description) {
        try { check(latch.await(3, TimeUnit.SECONDS), description); }
        catch (InterruptedException failure) { Thread.currentThread().interrupt(); throw new AssertionError(description, failure); }
    }

    private static void check(boolean condition, String description) {
        if (!condition) throw new AssertionError(description);
    }
}
