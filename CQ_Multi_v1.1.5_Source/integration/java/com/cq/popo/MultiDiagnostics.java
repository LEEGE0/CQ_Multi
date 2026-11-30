package com.cq.popo;

import java.io.FilterOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayDeque;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

/** In-memory, bounded evidence for capture failures. This class has no Android dependency. */
public final class MultiDiagnostics {
    public static final String BUILD_ID = "20261113-R3";
    public static final MultiDiagnostics INSTANCE = new MultiDiagnostics();
    private static final int MAX_DESCRIPTION_CHARS = 2000;
    private static final int MAX_HEADER_CHARS = 4000;
    private static final long FRAME_INTERVAL_MS = 2000;
    private static final int MAX_OPERATIONS = 600;
    private static final int MAX_SHOP_OPERATIONS = 200;
    private static final String[] OPERATION_KINDS = {"run", "action", "farm-result", "gesture", "broker", "input", "unavailable", "duel", "quiz"};

    private final int maxEvents;
    private final int maxEventChars;
    private final ArrayDeque<String> events = new ArrayDeque<>();
    private final ArrayDeque<String> operations = new ArrayDeque<>();
    private final java.util.List<ArrayDeque<String>> shopOperations = Arrays.asList(new ArrayDeque<String>(),new ArrayDeque<String>());
    private final boolean[] shopContext = new boolean[2];
    private final LinkedHashMap<String, String> states = new LinkedHashMap<>();
    private final Frame[] frames = new Frame[2];
    private final boolean[] sampled = new boolean[2];
    private final long[] lastSample = new long[2];

    public MultiDiagnostics() {
        this(400, 2000);
    }

    /** Bounds apply to retained event count and the entire formatted event line. */
    public MultiDiagnostics(int maxEvents, int maxEventChars) {
        if (maxEvents < 1 || maxEventChars < 1) {
            throw new IllegalArgumentException("Diagnostic bounds must be positive");
        }
        this.maxEvents = maxEvents;
        this.maxEventChars = maxEventChars;
    }

    public synchronized void record(long uptime, String category, String message) {
        String line = format(uptime, category, message);
        if (events.size() == maxEvents) events.removeFirst();
        events.addLast(line);
        int shopSlot=shopSlot(category,message);
        if(shopSlot>=0){
            ArrayDeque<String> history=shopOperations.get(shopSlot);
            if(history.size()==MAX_SHOP_OPERATIONS)history.removeFirst();
            history.addLast(line);
        }
        if (operationCategory(category)) {
            if (operations.size() == MAX_OPERATIONS) operations.removeFirst();
            operations.addLast(line);
        }
    }

    /** Semantic merchant evidence survives high-rate physical gesture telemetry. */
    private int shopSlot(String category,String message){
        if(category==null||category.length()<2)return -1;
        int index=category.charAt(category.length()-1)-'1';
        if(index<0||index>1)return -1;
        String kind=category.substring(0,category.length()-1),value=message==null?"":message;
        if(kind.equals("shop-scroll"))return index;
        if(kind.equals("run")){
            boolean hadShop=shopContext[index];shopContext[index]=false;
            return hadShop?index:-1;
        }
        if(kind.equals("frame")||kind.equals("action")||kind.equals("duel")){
            boolean shop=value.contains("screen=SHOP")||value.contains("screen=BUY")||value.contains("rawFarm=SHOP")||value.contains("rawFarm=BUY")||value.contains("farm=SHOP")||value.contains("farm=BUY");
            if(shop){shopContext[index]=true;return index;}
            if(value.contains("screen=")||value.contains("rawFarm=")||value.contains("farm=")){
                boolean hadShop=shopContext[index];shopContext[index]=false;
                return hadShop?index:-1;
            }
            return shopContext[index]?index:-1;
        }
        return shopContext[index]&&(kind.equals("farm-result")||kind.equals("unavailable")||kind.equals("quiz"))?index:-1;
    }

    /** Window and capture churn cannot evict the bounded input/action history. */
    private static boolean operationCategory(String category) {
        if (category == null) return false;
        for (String kind : OPERATION_KINDS) {
            if (!category.startsWith(kind)) continue;
            int index = kind.length();
            while (index < category.length() && Character.isDigit(category.charAt(index))) index++;
            if (index == category.length()) return true;
        }
        return false;
    }

    /** Latest evidence survives trace churn; existing keys retain their insertion order. */
    public synchronized void state(long uptime, String key, String message) {
        String boundedKey = clean(key, 64);
        if (boundedKey.length() == 0) return;
        if (!states.containsKey(boundedKey) && states.size() == 32) {
            states.remove(states.keySet().iterator().next());
        }
        states.put(boundedKey, format(uptime, boundedKey, message));
    }

    private String format(long uptime, String category, String message) {
        StringBuilder line = new StringBuilder(Math.min(maxEventChars, 128));
        appendClean(line, "[" + uptime + "] ", maxEventChars);
        appendClean(line, category, Math.min(maxEventChars, line.length() + 64));
        appendClean(line, ": ", maxEventChars);
        appendClean(line, message, maxEventChars);
        return line.toString();
    }

    /** Reserves one sample per slot per interval, including the first sample at uptime zero. */
    public synchronized boolean frameDue(int slot, long now) {
        if (slot < 1 || slot > 2) return false;
        int index = slot - 1;
        long elapsed = now - lastSample[index];
        if (sampled[index] && now >= lastSample[index] && elapsed >= 0 && elapsed < FRAME_INTERVAL_MS) {
            return false;
        }
        sampled[index] = true;
        lastSample[index] = now;
        return true;
    }

    /** Retains only exact-size, bounded frames; malformed captures leave the last useful frame intact. */
    public synchronized void frame(int slot, int width, int height, int[] pixels, String description) {
        if (slot < 1 || slot > 2 || width < 1 || width > 1170 || height < 1 || height > 540
                || pixels == null || pixels.length != width * height) return;
        frames[slot - 1] = new Frame(slot, width, height, pixels, clean(description, MAX_DESCRIPTION_CHARS));
    }

    /** Frames are immutable, so a snapshot can share them while copying the mutable event ring. */
    public synchronized Snapshot snapshot(String header) {
        return new Snapshot(clean(header, MAX_HEADER_CHARS), events.toArray(new String[events.size()]),
                operations.toArray(new String[operations.size()]), states.values().toArray(new String[states.size()]), frames.clone(),
                new String[][]{shopOperations.get(0).toArray(new String[shopOperations.get(0).size()]),shopOperations.get(1).toArray(new String[shopOperations.get(1).size()])});
    }

    public interface FrameEncoder {
        void encode(Frame frame, OutputStream out) throws IOException;
    }

    public static final class Frame {
        public final int slot;
        public final int width;
        public final int height;
        public final String description;
        private final int[] data;

        private Frame(int slot, int width, int height, int[] pixels, String description) {
            this.slot = slot;
            this.width = width;
            this.height = height;
            this.description = description;
            this.data = Arrays.copyOf(pixels, pixels.length);
        }

        public int[] pixels() {
            return Arrays.copyOf(data, data.length);
        }
    }

    public static final class Snapshot {
        private final String header;
        private final String[] events;
        private final String[] operations;
        private final String[] states;
        private final Frame[] frames;
        private final String[][] shopOperations;

        private Snapshot(String header, String[] events, String[] operations, String[] states, Frame[] frames, String[][] shopOperations) {
            this.header = header;
            this.events = events;
            this.operations = operations;
            this.states = states;
            this.frames = frames;
            this.shopOperations=shopOperations;
        }

        /** Keep this capture's logs, replacing only its freshly analyzed game slot. */
        Snapshot withFreshFrame(int slot,Snapshot previous){
            if(slot<1||slot>frames.length)throw new IllegalArgumentException("invalid diagnostic slot");
            Frame[] merged=previous==null?new Frame[frames.length]:previous.frames.clone();
            if(frames[slot-1]!=null)merged[slot-1]=frames[slot-1];
            return new Snapshot(header,events,operations,states,merged,shopOperations);
        }

        /** Writes a consistent snapshot without any store lock; the caller owns the output stream. */
        public void writeZip(OutputStream out, FrameEncoder encoder) throws IOException {
            if (out == null || encoder == null) throw new NullPointerException("Output and encoder required");
            // Closing the ZIP releases its deflater without taking ownership of the caller's stream.
            try (ZipOutputStream zip = new ZipOutputStream(new FilterOutputStream(out) {
                @Override public void write(byte[] bytes, int offset, int length) throws IOException {
                    out.write(bytes, offset, length);
                }
                @Override public void close() throws IOException { flush(); }
            })) {
                zip.putNextEntry(new ZipEntry("report.txt"));
                zip.write(report().getBytes(StandardCharsets.UTF_8));
                zip.closeEntry();
                for (Frame frame : frames) {
                    if (frame == null) continue;
                    zip.putNextEntry(new ZipEntry("slot-" + frame.slot + ".png"));
                    encoder.encode(frame, zip);
                    zip.closeEntry();
                }
            }
        }

        private String report() {
            StringBuilder report = new StringBuilder("CQ Multi diagnostic report\n");
            report.append(header);
            for(int slot=0;slot<shopOperations.length;slot++){
                report.append("\n\nShop history slot-").append(slot+1).append(" (").append(shopOperations[slot].length).append(")\n");
                for(String event:shopOperations[slot])report.append(event).append('\n');
            }
            report.append("\n\nLatest states (").append(states.length).append(")\n");
            for (String state : states) report.append(state).append('\n');
            report.append("\nOperations (").append(operations.length).append(")\n");
            for (String operation : operations) report.append(operation).append('\n');
            report.append("\nEvents (").append(events.length).append(")\n");
            for (String event : events) report.append(event).append('\n');
            report.append("\nFrames\n");
            for (Frame frame : frames) {
                if (frame != null) report.append("slot-").append(frame.slot).append(" ")
                        .append(frame.width).append('x').append(frame.height).append(": ")
                        .append(frame.description).append('\n');
            }
            return report.toString();
        }
    }

    private static String clean(String text, int limit) {
        StringBuilder result = new StringBuilder(Math.min(limit, 128));
        appendClean(result, text, limit);
        return result.toString();
    }

    private static void appendClean(StringBuilder target, String text, int limit) {
        if (text == null) return;
        for (int i = 0; i < text.length() && target.length() < limit; i++) {
            char value = text.charAt(i);
            target.append(Character.isISOControl(value) || value == '\u2028' || value == '\u2029' ? ' ' : value);
        }
    }
}
