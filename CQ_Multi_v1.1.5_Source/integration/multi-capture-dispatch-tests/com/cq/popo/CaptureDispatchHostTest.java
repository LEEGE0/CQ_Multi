package com.cq.popo;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.concurrent.Executor;

/** Actual host bodies are inserted by the runner; only external boundaries are controlled. */
public final class CaptureDispatchHostTest {
    private final MainHandler main = new MainHandler();
    private final PaneFrameWorkers frameWorkers = new PaneFrameWorkers();
    private final Executor worker = Runnable::run;
    private final PopoService[] panes = {new PopoService(this, 1), new PopoService(this, 2)};
    private long captureSequence = 40, lastCapture;
    private boolean destroyed, captureBusy, requireQueuedBeforeInspect;
    private Runnable captureTimeout;
    private TakeScreenshotCallback screenshotCallback;
    private int screenshotsRequested;

    static void trace(String category,String message){}
    private void diagnosticFrame(PopoService.FrameRequest request,Bitmap frame,Observation observation,long capturedAt){}
    private Bitmap maskForeignPixels(PopoService.FrameRequest request,Bitmap source){return source;}
    // PRODUCTION_CAPTURE_METHODS

    private boolean screenUnlocked() { return true; }
    private void takeScreenshot(int display, Executor executor, TakeScreenshotCallback callback) {
        screenshotsRequested++;
        screenshotCallback = callback;
    }

    public static void main(String[] args) {
        queuesBothFramesBeforeInspectionAndOwnsIndependentCopies();
        aNewPeerCaptureCannotInvalidateTheExistingOwnJob();
        stoppedAndChangedGeometryOnlyDropTheirOwnQueuedJobs();
        invalidationBeforeDeliveryOnlyDropsItsOwnResult();
        recognitionFailureDoesNotHoldThePeer();
        submissionRejectionDisposesExactlyOnce();
        captureTimeoutCannotRevokeQueuedAnalysis();
        sharedCaptureRemainsSingleAndAtLeast350msApart();
        staleAndFutureScreenshotsNeverReachInspection();
        System.out.println("CaptureDispatchHostTest: 9 passed");
    }

    private static void queuesBothFramesBeforeInspectionAndOwnsIndependentCopies() {
        CaptureDispatchHostTest host = freshHost();
        host.requireQueuedBeforeInspect = true;
        // Exercise createBitmap's full-bounds alias and scaledBitmap's same-size alias.
        host.panes[0].geometry = new Geometry(new Rect(0, 0, 1920, 1080));
        host.panes[1].geometry = new Geometry(new Rect(960, 0, 1920, 540));
        Capture capture = capture(host);
        host.processScreenshot(capture.sequence, capture.requests, capture.screenshot);
        check(host.frameWorkers.pending(1) && host.frameWorkers.pending(2), "both frames queued");
        check(host.panes[0].inspections == 0 && host.panes[1].inspections == 0,
              "queue both pane frames before inspection");
        assertScreenshotReleased(capture.screenshot);
        List<Bitmap> owned = ownedFrames();
        check(owned.size() == 2, "each queued pane owns a distinct frame");
        for (Bitmap bitmap : owned) check(bitmap.recycles == 0, "queued owned frames outlive full screenshot");
        check(host.captureBusy, "capture completion is delivered through main Handler");
        host.main.drain();
        check(!host.captureBusy && host.captureTimeout == null, "capture acquisition finishes before recognition");
        host.frameWorkers.runNext(2);
        host.main.drain();
        check(host.panes[1].ready == 1 && host.panes[0].ready == 0, "peer can finish first");
        check(host.frameWorkers.pending(1), "peer completion cannot consume own queued job");
        host.frameWorkers.runNext(1);
        host.main.drain();
        check(host.panes[0].ready == 1, "full-window owned copy remained usable");
        assertAllBitmapsRecycledOnce();
    }

    private static void aNewPeerCaptureCannotInvalidateTheExistingOwnJob() {
        CaptureDispatchHostTest host = freshHost();
        Capture first = capture(host);
        host.processScreenshot(first.sequence, first.requests, first.screenshot);
        host.main.drain();
        host.frameWorkers.runNext(2);
        host.main.drain();
        SystemClock.now += 350;
        host.captureIfDue();
        check(host.captureSequence == first.sequence + 1 && host.screenshotsRequested == 1,
              "peer can acquire a newer physical screenshot while own analysis is queued");
        host.screenshotCallback.onSuccess(new ScreenshotResult(SystemClock.now));
        check(host.frameWorkers.accepted[0] == 1 && host.frameWorkers.accepted[1] == 2,
              "new capture skips the pane with in-flight recognition");
        host.frameWorkers.runNext(1);
        host.main.drain();
        check(host.panes[0].ready == 1, "new peer capture sequence cannot drop a valid older own result");
        check(host.panes[0].lastTimestamp == first.screenshot.timestamp,
              "own result retains original screenshot time");
        host.frameWorkers.runNext(2);
        host.main.drain();
        check(host.panes[1].ready == 2, "both peer captures can complete");
        assertAllBitmapsRecycledOnce();
    }

    private static void stoppedAndChangedGeometryOnlyDropTheirOwnQueuedJobs() {
        for (boolean stopped : new boolean[]{true, false}) {
            CaptureDispatchHostTest host = freshHost();
            Capture capture = capture(host);
            host.processScreenshot(capture.sequence, capture.requests, capture.screenshot);
            if (stopped) host.panes[0].active = false;
            else host.panes[0].generation++;
            host.frameWorkers.runNext(1);
            host.frameWorkers.runNext(2);
            host.main.drain();
            check(host.panes[0].inspections == 0 && host.panes[0].ready == 0,
                  "stopped or changed geometry request must drop before inspect");
            check(host.panes[1].inspections == 1 && host.panes[1].ready == 1,
                  "own invalidation cannot drop peer result");
            assertAllBitmapsRecycledOnce();
        }
    }

    private static void invalidationBeforeDeliveryOnlyDropsItsOwnResult() {
        CaptureDispatchHostTest host = freshHost();
        Capture capture = capture(host);
        host.processScreenshot(capture.sequence, capture.requests, capture.screenshot);
        host.frameWorkers.runNext(1);
        host.frameWorkers.runNext(2);
        host.panes[0].generation++;
        host.main.drain();
        check(host.panes[0].inspections == 1 && host.panes[0].ready == 0,
              "geometry change between inspect and delivery rejects own observation");
        check(host.panes[1].ready == 1, "peer delivery remains eligible");
        assertAllBitmapsRecycledOnce();
    }

    private static void recognitionFailureDoesNotHoldThePeer() {
        CaptureDispatchHostTest host = freshHost();
        Capture capture = capture(host);
        host.panes[0].throwOnInspect = true;
        host.processScreenshot(capture.sequence, capture.requests, capture.screenshot);
        host.frameWorkers.runNext(1);
        host.main.drain();
        check(host.panes[0].unavailable == 1 && host.panes[0].ready == 0,
              "recognition failure becomes own unavailable result");
        check(host.frameWorkers.pending(2), "recognition failure leaves the peer queued");
        host.frameWorkers.runNext(2);
        host.main.drain();
        check(host.panes[1].ready == 1 && host.panes[1].unavailable == 0,
              "peer finishes despite own recognition exception");
        assertAllBitmapsRecycledOnce();
    }

    private static void submissionRejectionDisposesExactlyOnce() {
        CaptureDispatchHostTest host = freshHost();
        Capture capture = capture(host);
        host.frameWorkers.reject[0] = true;
        host.processScreenshot(capture.sequence, capture.requests, capture.screenshot);
        List<Bitmap> owned = ownedFrames();
        check(owned.size() == 2 && owned.get(0).recycles == 1 && owned.get(1).recycles == 0,
              "submit rejection recycles only the rejected pane's owned frame exactly once");
        host.main.drain();
        check(host.panes[0].unavailable == 1 && host.panes[0].inspections == 0,
              "rejected pane is notified without running inspection");
        host.frameWorkers.runNext(2);
        host.main.drain();
        check(host.panes[1].ready == 1, "rejection cannot block peer recognition");
        assertAllBitmapsRecycledOnce();
    }

    private static void captureTimeoutCannotRevokeQueuedAnalysis() {
        CaptureDispatchHostTest host = freshHost();
        Capture capture = capture(host);
        host.processScreenshot(capture.sequence, capture.requests, capture.screenshot);
        check(capture.requests.get(0).analysisQueued && capture.requests.get(1).analysisQueued,
              "both requests mark analysis ownership before handoff");
        host.finishCaptureFailure(capture.sequence, capture.requests, "timeout");
        check(!host.captureBusy && host.captureSequence == capture.sequence + 1,
              "timeout releases physical capture ownership");
        check(host.panes[0].unavailable == 0 && host.panes[1].unavailable == 0,
              "timeout cannot revoke requests already handed to analysis");
        host.frameWorkers.runNext(1);
        host.frameWorkers.runNext(2);
        host.main.drain();
        check(host.panes[0].ready == 1 && host.panes[1].ready == 1,
              "queued analysis survives capture-timeout sequence advance");
        assertAllBitmapsRecycledOnce();
    }

    private static void sharedCaptureRemainsSingleAndAtLeast350msApart() {
        CaptureDispatchHostTest host = freshHost();
        host.captureIfDue();
        check(host.screenshotsRequested == 1 && host.captureBusy, "first screenshot acquired");
        host.captureIfDue();
        check(host.screenshotsRequested == 1, "one physical screenshot outstanding at a time");
        host.screenshotCallback.onSuccess(new ScreenshotResult(SystemClock.now));
        host.main.drain();
        host.frameWorkers.runNext(1);
        host.frameWorkers.runNext(2);
        host.main.drain();
        SystemClock.now += 349;
        host.captureIfDue();
        check(host.screenshotsRequested == 1, "349ms cannot request a screenshot");
        SystemClock.now++;
        host.captureIfDue();
        check(host.screenshotsRequested == 2, "350ms may request the next screenshot");
        host.screenshotCallback.onFailure(1);
        host.main.drain();
        assertAllBitmapsRecycledOnce();
    }

    private static void staleAndFutureScreenshotsNeverReachInspection() {
        for (long age : new long[]{1800, -1}) {
            CaptureDispatchHostTest host = freshHost();
            Capture capture = capture(host);
            ScreenshotResult invalid = new ScreenshotResult(SystemClock.now - age);
            host.processScreenshot(capture.sequence, capture.requests, invalid);
            host.main.drain();
            check(invalid.buffer.closes == 1, "invalid screenshot buffer closed once");
            check(!host.frameWorkers.pending(1) && !host.frameWorkers.pending(2),
                  "stale/future screenshot never queues recognition");
            check(host.panes[0].unavailable == 1 && host.panes[1].unavailable == 1,
                  "unhanded requests are notified of invalid capture");
            assertAllBitmapsRecycledOnce();
        }
    }

    private static CaptureDispatchHostTest freshHost() {
        Bitmap.all.clear();
        SystemClock.now = 10000;
        return new CaptureDispatchHostTest();
    }

    private static Capture capture(CaptureDispatchHostTest host) {
        Capture capture = new Capture(host.captureSequence,
            Arrays.asList(host.panes[0].frameRequest(), host.panes[1].frameRequest()),
            new ScreenshotResult(SystemClock.now));
        host.captureBusy = true;
        host.lastCapture = SystemClock.now;
        host.captureTimeout = () -> host.finishCaptureFailure(capture.sequence, capture.requests, "timeout");
        host.main.postDelayed(host.captureTimeout, 6000);
        return capture;
    }

    private static void assertScreenshotReleased(ScreenshotResult screenshot) {
        check(screenshot.buffer.closes == 1, "hardware buffer closed once");
        check(screenshot.buffer.hardware.recycles == 1, "hardware Bitmap recycled once");
        check(screenshot.buffer.full.recycles == 1, "full screenshot Bitmap recycled once");
    }

    private static List<Bitmap> ownedFrames() {
        List<Bitmap> owned = new ArrayList<>();
        for (Bitmap bitmap : Bitmap.all) if (bitmap.kind.equals("owned")) owned.add(bitmap);
        return owned;
    }

    private static void assertAllBitmapsRecycledOnce() {
        for (Bitmap bitmap : Bitmap.all)
            check(bitmap.recycles == 1, bitmap.kind + " Bitmap recycled exactly once: " + bitmap.recycles);
    }

    private static void check(boolean condition, String message) {
        if (!condition) throw new AssertionError(message);
    }

    private static final class Capture {
        final long sequence;
        final List<PopoService.FrameRequest> requests;
        final ScreenshotResult screenshot;
        Capture(long sequence, List<PopoService.FrameRequest> requests, ScreenshotResult screenshot) {
            this.sequence = sequence; this.requests = requests; this.screenshot = screenshot;
        }
    }

    private static final class PopoService {
        final CaptureDispatchHostTest host;
        final int slot;
        long generation;
        Geometry geometry;
        boolean active = true, throwOnInspect;
        int inspections, ready, unavailable;
        long lastTimestamp;
        PopoService(CaptureDispatchHostTest host, int slot) {
            this.host = host; this.slot = slot;
            geometry = new Geometry(new Rect((slot - 1) * 960, 0, slot * 960, 1080));
        }
        boolean wantsCapture(long now) { return active; }
        FrameRequest frameRequest() { return new FrameRequest(this); }
        Observation inspect(FrameRequest request, Bitmap canonical, Bitmap nativeContent, long timestamp) {
            if (host.requireQueuedBeforeInspect)
                check(host.frameWorkers.accepted[0] + host.frameWorkers.accepted[1] == 2,
                      "queue both pane frames before inspection");
            canonical.live(); nativeContent.live();
            check(request.current(), "inspect only current requests");
            inspections++;
            lastTimestamp = timestamp;
            if (throwOnInspect) throw new IllegalStateException("controlled pane inspection failure");
            return new Observation(slot);
        }
        void frameReady(FrameRequest request, Observation observation) {
            check(request.current() && observation.slot == slot, "deliver only the own current result");
            ready++;
        }
        void unavailable(String message, int delay) { unavailable++; }
        static final class FrameRequest {
            final PopoService pane;
            final long generation;
            final Geometry geometry;
            boolean analysisQueued;
            FrameRequest(PopoService pane) {
                this.pane = pane; generation = pane.generation; geometry = pane.geometry;
            }
            boolean current() { return pane.active && generation == pane.generation; }
        }
    }

    /** Controllable per-slot queues; real-thread ownership is tested by PaneFrameWorkersTest. */
    private static final class PaneFrameWorkers {
        interface Task extends Runnable { void discard(); }
        final Task[] queued = new Task[2];
        final boolean[] running = new boolean[2], reject = new boolean[2];
        final int[] accepted = new int[2];
        boolean busy(int slot) { return queued[slot - 1] != null || running[slot - 1]; }
        boolean pending(int slot) { return queued[slot - 1] != null; }
        boolean submit(int slot, Task task) {
            if (reject[slot - 1] || busy(slot)) { task.discard(); return false; }
            queued[slot - 1] = task;
            accepted[slot - 1]++;
            return true;
        }
        void runNext(int slot) {
            Task task = queued[slot - 1];
            check(task != null, "pane " + slot + " has a queued task");
            queued[slot - 1] = null;
            running[slot - 1] = true;
            try { task.run(); } finally { running[slot - 1] = false; }
        }
    }

    private static final class MainHandler {
        final List<Runnable> posted = new ArrayList<>(), delayed = new ArrayList<>();
        void post(Runnable task) { posted.add(task); }
        void postDelayed(Runnable task, long delay) { delayed.add(task); }
        void removeCallbacks(Runnable task) { posted.remove(task); delayed.remove(task); }
        void drain() { while (!posted.isEmpty()) posted.remove(0).run(); }
    }
    private interface TakeScreenshotCallback {
        void onSuccess(ScreenshotResult screenshot);
        void onFailure(int code);
    }
    private static final class Display { static final int DEFAULT_DISPLAY = 0; }
    private static final class SystemClock { static long now; static long uptimeMillis() { return now; } }
    private static final class Log { static void w(String tag, String message, Throwable error) {} }
    private static final class Color { static final int BLACK = 0xff000000; }
    private static final class Observation { final int slot; Observation(int slot) { this.slot = slot; } }
    private static final class Geometry {
        final Rect bounds;
        Geometry(Rect bounds) { this.bounds = bounds; }
        Rect contentBounds() { return bounds; }
    }
    private static final class Rect {
        final int left, top, right, bottom;
        Rect(int left, int top, int right, int bottom) {
            this.left = left; this.top = top; this.right = right; this.bottom = bottom;
        }
        int width() { return right - left; }
        int height() { return bottom - top; }
    }
    private static final class HardwareBuffer {
        int closes;
        Bitmap hardware, full;
        void close() { closes++; }
    }
    private static final class ScreenshotResult {
        final HardwareBuffer buffer = new HardwareBuffer();
        final long timestamp;
        ScreenshotResult(long timestamp) { this.timestamp = timestamp; }
        HardwareBuffer getHardwareBuffer() { return buffer; }
        Object getColorSpace() { return null; }
        long getTimestamp() { return timestamp; }
    }
    private static final class Bitmap {
        enum Config { ARGB_8888 }
        static final List<Bitmap> all = new ArrayList<>();
        final String kind;
        final int width, height;
        final HardwareBuffer buffer;
        int recycles;
        Bitmap(String kind, int width, int height, HardwareBuffer buffer) {
            this.kind = kind; this.width = width; this.height = height; this.buffer = buffer;
            all.add(this);
        }
        static Bitmap wrapHardwareBuffer(HardwareBuffer buffer, Object colorSpace) {
            return buffer.hardware = new Bitmap("hardware", 1920, 1080, buffer);
        }
        Bitmap copy(Config config, boolean mutable) {
            live();
            Bitmap copy = new Bitmap(kind.equals("hardware") ? "full" : "owned", width, height, buffer);
            if (kind.equals("hardware")) buffer.full = copy;
            return copy;
        }
        static Bitmap createBitmap(Bitmap source, int left, int top, int width, int height) {
            source.live();
            if (left == 0 && top == 0 && width == source.width && height == source.height) return source;
            return new Bitmap("owned", width, height, source.buffer);
        }
        static Bitmap createBitmap(int width, int height, Config config) {
            return new Bitmap("canonical", width, height, null);
        }
        static Bitmap createScaledBitmap(Bitmap source, int width, int height, boolean filter) {
            source.live();
            if (width == source.width && height == source.height) return source;
            return new Bitmap("scaled", width, height, source.buffer);
        }
        int getWidth() { live(); return width; }
        int getHeight() { live(); return height; }
        void eraseColor(int color) { live(); }
        void recycle() { recycles++; }
        void live() { check(recycles == 0, "cannot use recycled " + kind + " Bitmap"); }
    }
    private static final class Canvas {
        final Bitmap target;
        Canvas(Bitmap target) { target.live(); this.target = target; }
        void drawBitmap(Bitmap source, int left, int top, Object paint) { target.live(); source.live(); }
    }
}
