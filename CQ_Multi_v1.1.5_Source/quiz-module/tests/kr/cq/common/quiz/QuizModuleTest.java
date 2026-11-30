package kr.cq.common.quiz;

import java.lang.reflect.Method;
import java.lang.reflect.Field;
import java.util.Arrays;

/** Dependency-free regression runner. All image inputs here are synthetic. */
public final class QuizModuleTest {
    private static int checks;

    public static void main(String[] args) throws Exception {
        gateImmediateAndCallbacks();
        gateTimingAndLifecycle();
        gateReplayAndConfirm();
        frames();
        visionAnchors();
        syntheticCenters();
        syntheticMatch();
        hashUsesAll64Bits();
        System.out.println("QuizModuleTest: " + checks + " checks passed (synthetic/state tests)");
    }

    private static QuizVision.Observation question(int rank) {
        return new QuizVision.Observation(true, rank, new double[] { .8, .2, .1, .1 },
                new double[] { 300, 340, 380, 420 }, 1234L, "test");
    }

    private static QuizVision.Observation absent() {
        return new QuizVision.Observation(false, 0, new double[0], new double[0], 0L, "none");
    }

    private static void gateImmediateAndCallbacks() {
        for (int rank = 1; rank <= 4; rank++) {
            QuizGate gate = new QuizGate();
            QuizGate.Decision first = gate.step(question(rank), 1000, 1000, true);
            check(first.answerRank == rank && first.blockNormal, "first confident rank is immediate");
            check(first.x == new int[] { 0, 162, 260, 357, 455 }[rank] && first.y == 368,
                    "answer button coordinates");
        }
        QuizGate gate = new QuizGate();
        QuizGate.Decision first = gate.step(question(3), 1000, 1000, true);
        check(gate.answerPending(3), "action remains pending before callback");
        check(gate.step(question(1), 1010, 1010, true).answerRank == 0,
                "no duplicate touch while pending");
        gate.answerSent(false);
        check(gate.step(question(1), 1020, 1020, true).answerRank == 3,
                "failed delivery retries original immutable answer");
        gate.answerSent(true);
        check(gate.step(question(4), 1030, 1030, true).answerRank == 0,
                "successful answer waits for result");
        check(!gate.answerPending(3), "successful callback clears pending");
        gate.reset();
        gate.step(question(2), 2000, 2000, true);
        gate.deferAction();
        check(gate.step(question(4), 2001, 2001, true).answerRank == 2,
                "busy/deferred action can be retried without changing candidate");
        gate.reset();
        check(!gate.isBlocking(), "reset releases host block");
        check(gate.step(question(4), 3000, 3000, true).answerRank == 4,
                "reset starts independent quiz session");
    }

    private static void gateTimingAndLifecycle() {
        QuizGate gate = new QuizGate();
        check(gate.step(question(1), 1000, 2201, true).answerRank == 0,
                "stale frames cannot answer");
        check(gate.step(question(1), 3001, 3000, true).answerRank == 0,
                "future frames cannot answer");
        check(gate.step(null, 3000, 3000, true).answerRank == 0,
                "missing observation cannot answer");
        check(gate.step(question(1), 4000, 4000, false).answerRank == 0,
                "host permission gates all inputs");
        gate.step(question(0), 5000, 5000, true);
        check(gate.step(question(2), 5000, 5000, true).answerRank == 0,
                "same frame cannot be counted twice");
        check(gate.step(question(2), 5001, 5001, true).answerRank == 2,
                "fresh frame can answer immediately");
        gate.reset();
        gate.onDetected();
        check(gate.isBlocking(), "early detection blocks host actions");
        check(gate.step(absent(), 6000, 6000, true).blockNormal,
                "one missing frame does not resume host");
        check(gate.step(absent(), 6300, 6300, true).blockNormal,
                "two missing frames do not resume host");
        QuizGate.Decision exit = gate.step(absent(), 6600, 6600, true);
        check(exit.resumed && !exit.blockNormal, "3 missing frames over600ms resume host");
        check(!gate.isBlocking(), "exit resets quiz state");
    }

    private static void gateReplayAndConfirm() {
        QuizGate gate = new QuizGate();
        check(!gate.step(question(0), 1000, 1000, true).replay, "no early replay");
        check(!gate.step(question(0), 4000, 4000, true).replay, "wait for replay timeout");
        check(!gate.step(question(0), 9999, 9999, true).replay, "replay waits full9seconds");
        QuizGate.Decision replay = gate.step(question(0), 10000, 10000, true);
        check(replay.replay && replay.x == 590 && replay.y == 368, "replay button coordinates");
        gate.replaySent(false);
        check(!gate.step(question(0), 13000, 13000, true).replay,
                "failed replay has retry interval");
        check(gate.step(question(0), 19000, 19000, true).replay,
                "failed replay can retry");
        gate.replaySent(true);
        check(gate.step(question(1), 19001, 19001, true).answerRank == 1,
                "answer immediately after replay when recognized");
        gate.answerSent(true);
        check(!gate.step(QuizVision.Observation.result(true), 19200, 19200, true).confirm,
                "confirmation requires a second fresh observation");
        QuizGate.Decision confirm = gate.step(QuizVision.Observation.result(true), 19380, 19380, true);
        check(confirm.confirm && confirm.x == 384 && confirm.y == 350,
                "confirmation coordinates after180ms evidence");
        gate.confirmSent(false, 19380);
        check(!gate.step(QuizVision.Observation.result(true), 20000, 20000, true).confirm,
                "failed confirmation obeys1800ms retry interval");
        check(gate.step(QuizVision.Observation.result(true), 21180, 21180, true).confirm,
                "confirmation retries without stopping host permanently");
        gate.confirmSent(true, 21180);
        check(!gate.step(QuizVision.Observation.result(false), 21380, 21380, true).confirm,
                "no touch when confirmation button is absent");
    }

    private static void frames() {
        int[] identity = new int[Frame.WIDTH * Frame.HEIGHT];
        for (int y = 0; y < Frame.HEIGHT; y++) {
            for (int x = 0; x < Frame.WIDTH; x++) {
                identity[y * Frame.WIDTH + x] = 0xff000000 | ((x & 255) << 16) | (y & 255);
            }
        }
        check(Arrays.equals(identity, Frame.normalize(identity, 768, 432).pixels),
                "canonical normalization preserves pixels");
        Frame original = new Frame(identity);
        Frame copy = original.copy();
        copy.pixels[0] ^= 255;
        check(copy.pixels[0] != original.pixels[0], "copy owns independent pixel array");
        check(!Frame.normalize(new int[10 * 20], 10, 20).landscape,
                "portrait frames are marked unusable");
        try {
            Frame.normalize(new int[5], 4, 2);
            throw new AssertionError("invalid source dimensions accepted");
        } catch (IllegalArgumentException expected) { checks++; }
        try {
            new Frame(new int[10]);
            throw new AssertionError("invalid canonical buffer accepted");
        } catch (IllegalArgumentException expected) { checks++; }
        int[] wide = new int[1000 * 432];
        Arrays.fill(wide, 0xffff0000);
        for (int y = 0; y < 432; y++) Arrays.fill(wide, y * 1000 + 116,
                y * 1000 + 884, 0xff0066cc);
        Frame crop = Frame.normalize(wide, 1000, 432);
        check(crop.pixels[0] == 0xff0066cc && crop.pixels[crop.pixels.length - 1] == 0xff0066cc,
                "ultrawide normalization crops centered16:9area");
    }

    private static int[] blank(int color) {
        int[] pixels = new int[Frame.WIDTH * Frame.HEIGHT];
        Arrays.fill(pixels, color);
        return pixels;
    }

    private static void paintAnchor(int[] pixels, QuizTemplates.Anchor anchor, boolean cyan) {
        int sample = 0;
        for (int y = 0; y < anchor.height; y += 2) {
            for (int x = 0; x < anchor.width; x += 2) {
                double value = anchor.centered[sample++];
                int color;
                if (cyan) {
                    int g = clamp((int) Math.round(200 + value * .5));
                    int b = clamp((int) Math.round(220 + value * .5));
                    color = 0xff140000 | (g << 8) | b;
                } else {
                    int gray = clamp((int) Math.round(128 + value * .5));
                    color = 0xff000000 | (gray << 16) | (gray << 8) | gray;
                }
                for (int yy = y; yy < Math.min(y + 2, anchor.height); yy++) {
                    for (int xx = x; xx < Math.min(x + 2, anchor.width); xx++) {
                        pixels[(anchor.y + yy) * Frame.WIDTH + anchor.x + xx] = color;
                    }
                }
            }
        }
    }

    private static int clamp(int value) { return Math.max(0, Math.min(255, value)); }

    private static void visionAnchors() {
        QuizVision vision = new QuizVision();
        check(!vision.inspect(null).present && !vision.containsQuiz(null), "null screen is not a quiz");
        int[] pixels = blank(0xffeeeeee);
        check(!vision.inspect(new Frame(pixels)).present, "blank screen is not a quiz");
        paintAnchor(pixels, QuizTemplates.TITLE, false);
        check(!vision.containsQuiz(new Frame(pixels)), "title alone cannot trigger a quiz");
        paintAnchor(pixels, QuizTemplates.QUESTION, false);
        QuizVision.Observation incomplete = vision.inspect(new Frame(pixels));
        check(vision.containsQuiz(new Frame(pixels)) && incomplete.present && incomplete.rank == 0,
                "quiz anchors present but missing portraits cannot produce an answer");
        pixels = blank(0xffeeeeee);
        paintAnchor(pixels, QuizTemplates.TITLE, false);
        paintAnchor(pixels, QuizTemplates.SUCCESS, false);
        QuizVision.Observation result = vision.inspect(new Frame(pixels));
        check(result.present && result.result && !result.confirm, "success recognized without confirm button");
        paintAnchor(pixels, QuizTemplates.RESULT_CONFIRM, true);
        result = vision.inspect(new Frame(pixels));
        check(result.present && result.result && result.confirm,
                "success and cyan confirmation button recognized together");
        int[] alternate = blank(0xff006000);
        paintAnchor(alternate, QuizTemplates.TITLE, false);
        paintAnchor(alternate, QuizTemplates.SUCCESS, false);
        paintAnchor(alternate, QuizTemplates.RESULT_CONFIRM, true);
        check(vision.inspect(new Frame(alternate)).confirm,
                "scenery outside result UI does not change confirmation");
    }

    private static void syntheticCenters() throws Exception {
        Method method = QuizVision.class.getDeclaredMethod("centers", Frame.class);
        method.setAccessible(true);
        check(((double[]) method.invoke(null, new Frame(blank(0xffeeeeee)))).length == 0,
                "no upper portraits gives no centers");
        int[] pixels = blank(0xffeeeeee);
        for (int center : new int[] { 300, 340, 380, 420 }) {
            for (int y = 134; y < 196; y++) {
                for (int x = center - 7; x <= center + 7; x++) {
                    pixels[y * Frame.WIDTH + x] = 0xff202020;
                }
            }
        }
        double[] centers = (double[]) method.invoke(null, new Frame(pixels));
        check(centers.length == 4, "four compact upper silhouettes produce four centers");
        for (int i = 1; i < centers.length; i++) {
            check(centers[i] > centers[i - 1] && centers[i] - centers[i - 1] <= 60.06,
                    "centers are ordered and obey original compact-group spacing");
        }
    }

    private static void hashUsesAll64Bits() throws Exception {
        Method hash = QuizVision.class.getDeclaredMethod("hash", int[].class, int[].class);
        hash.setAccessible(true);
        int[] red = new int[Frame.WIDTH * Frame.HEIGHT];
        Arrays.fill(red, 200);
        long bucket6 = (Long) hash.invoke(null, red, new int[] { 280, 260, 310, 315 });
        check(bucket6 == (255L << 48), "target hash retains high32bits for red bucket6");
        Arrays.fill(red, 240);
        long bucket7 = (Long) hash.invoke(null, red, new int[] { 280, 260, 310, 315 });
        check(bucket7 == (255L << 56), "target hash retains sign-bit bucket7 without int-shift folding");
    }

    private static void syntheticMatch() throws Exception {
        int[] argb = blank(0xffeeeeee);
        int[] red = new int[argb.length];
        Arrays.fill(red, 238);
        int[] box = { 280, 260, 300, 300 };
        // Deterministic portrait textures; the second upper portrait is the target.
        for (int y = 260; y <= 300; y++) {
            for (int x = 280; x <= 300; x++) {
                setGray(argb, red, x, y, texture(x - 280, y - 260, 11));
            }
        }
        int[] centers = { 300, 340, 380, 420 };
        for (int candidate = 0; candidate < 4; candidate++) {
            for (int y = 0; y < 23; y++) {
                for (int x = 0; x < 21; x++) {
                    int shade = candidate == 1 ? texture(x, y, 11) : texture(x, y, candidate + 100);
                    setGray(argb, red, centers[candidate] - 10 + x, 148 + y, shade);
                }
            }
        }
        PortraitMatcher.Search search=PortraitMatcher.start(argb,box,new double[]{300,340,380,420});
        PortraitMatcher.Result result=null;long deadline=System.nanoTime()+9_000_000_000L;
        while(result==null&&System.nanoTime()<deadline)result=search.advance(250_000_000L);
        if(result==null)throw new AssertionError("synthetic comparison did not finish within9s");
        double[] scores=result.scores;
        check(scores.length == 4, "transformed portrait matcher returns four candidate scores");
        for (double score : scores) {
            check(!Double.isNaN(score) && !Double.isInfinite(score) && score >= -1.000001
                    && score <= 1.000001, "matcher scores remain finite correlations");
        }
        check(scores[1] >= .99, "matching synthetic target obtains near-perfect score: " + Arrays.toString(scores));
        check(scores[1] > scores[0] + .09 && scores[1] > scores[2] + .09
                && scores[1] > scores[3] + .09, "synthetic target separates from distractors");
    }

    private static int texture(int x, int y, int seed) {
        int bits = (x + 1) * 73856093 ^ (y + 1) * 19349663 ^ seed * 83492791;
        bits ^= bits >>> 13;
        return 30 + (bits & 0x7fffffff) % 180;
    }

    private static void setGray(int[] argb, int[] red, int x, int y, int gray) {
        red[y * Frame.WIDTH + x] = gray;
        argb[y * Frame.WIDTH + x] = 0xff000000 | (gray << 16) | (gray << 8) | gray;
    }

    private static void check(boolean condition, String message) {
        if (!condition) throw new AssertionError(message);
        checks++;
    }
}
