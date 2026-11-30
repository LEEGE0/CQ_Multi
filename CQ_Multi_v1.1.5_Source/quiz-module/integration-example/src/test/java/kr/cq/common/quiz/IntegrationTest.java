package kr.cq.common.quiz;

import example.quiz.CenteredCropCoordinates;
import example.quiz.QuizIntegration;
import java.util.Arrays;

/** Checks host wiring using synthetic UI anchors; no Android/device dependency. */
public final class IntegrationTest {
    private static int checks;
    private static final QuizIntegration.Coordinates IDENTITY =
        new CenteredCropCoordinates(768, 432, 0, 0, 768, 432);

    private static final class FakeHost implements QuizIntegration.Host {
        long now = 1000;
        boolean active = true, busy;
        int releases, taps;
        float x, y;
        QuizIntegration.Guard guard;
        QuizIntegration.Completion completion;
        @Override public long nowMillis() { return now; }
        @Override public boolean gameActive() { return active; }
        @Override public boolean touchBusy() { return busy; }
        @Override public void releaseNormalGesture() { releases++; }
        @Override public void tap(float x, float y, long duration,
                QuizIntegration.Guard guard, QuizIntegration.Completion completion) {
            check(duration == 45, "original45ms tap duration");
            this.x = x; this.y = y; taps++;
            this.guard = guard; this.completion = completion;
        }
    }

    public static void main(String[] args) {
        mapping();
        FakeHost host = new FakeHost();
        QuizIntegration integration = new QuizIntegration(host);
        Frame empty = blank();
        check(!integration.onFrame(empty, host.now, IDENTITY), "normal fresh frame allows host");
        check(integration.onFrame(empty, host.now, IDENTITY), "duplicate frame blocks repeated automation");
        host.now += 1201;
        int before = host.releases;
        check(integration.onFrame(empty, 1000, IDENTITY) && host.releases > before,
                "stale duplicate invalidates and releases normal hold");
        host.now = 3000;
        Frame question = question();
        check(integration.onFrame(question, host.now, IDENTITY), "quiz blocks ordinary automation");
        host.now = 6000;
        integration.onFrame(question, host.now, IDENTITY);
        host.now = 12000;
        check(integration.onFrame(question, host.now, IDENTITY) && host.taps == 1,
                "unrecognized question requests existing replay at9seconds");
        check(host.x == 590 && host.y == 368 && host.guard.allowed(), "replay coordinate and guard");
        host.now = 12600;
        check(host.guard.allowed(), "queued input accepts600msold frame");
        host.now = 12601;
        check(!host.guard.allowed(), "queued input rejects frameolderthan600ms");
        host.now = 12610;
        integration.onFrame(question, host.now, IDENTITY);
        check(host.taps == 1, "inflight action is not dispatched twice");
        host.active = false;
        integration.onFrame(question, host.now, IDENTITY);
        check(!host.guard.allowed(), "inactive host invalidates queued action even on duplicate frame");
        host.completion.completed(true);
        host.active = true;
        host.now = 12620;
        integration.onFrame(question, host.now, IDENTITY);
        check(host.taps == 2 && host.guard.allowed(), "invalidated queued replay retries on a fresh frame");
        QuizIntegration.Guard oldGuard = host.guard;
        QuizIntegration.Completion oldCompletion = host.completion;
        integration.reset();
        check(!oldGuard.allowed(), "reset invalidates previous capture/session guard");
        oldCompletion.completed(true);
        host.now = 12630;
        check(!integration.onFrame(empty, host.now, IDENTITY), "late callback cannot reblock a reset session");
        System.out.println("IntegrationTest: " + checks + " checks passed (synthetic host/mapping)");
    }

    private static void mapping() {
        check(IDENTITY.screenX(162) == 162 && IDENTITY.screenY(368) == 368, "identity mapping");
        CenteredCropCoordinates wide = new CenteredCropCoordinates(1000, 432, 10, 20, 2000, 864);
        check(wide.screenX(162) == 566 && wide.screenY(368) == 756,
                "ultrawide crop margin plus scaled screen offset");
        try {
            new CenteredCropCoordinates(432, 768, 0, 0, 432, 768);
            throw new AssertionError("portrait mapping accepted");
        } catch (IllegalArgumentException expected) { checks++; }
    }

    private static Frame blank() {
        int[] pixels = new int[768 * 432];
        Arrays.fill(pixels, 0xffeeeeee);
        return new Frame(pixels);
    }

    private static Frame question() {
        Frame frame = blank();
        paint(frame.pixels, QuizTemplates.TITLE);
        paint(frame.pixels, QuizTemplates.QUESTION);
        return frame;
    }

    private static void paint(int[] pixels, QuizTemplates.Anchor anchor) {
        int i = 0;
        for (int y = 0; y < anchor.height; y += 2) {
            for (int x = 0; x < anchor.width; x += 2) {
                int gray = Math.max(0, Math.min(255, (int) Math.round(128 + .5 * anchor.centered[i++])));
                int color = 0xff000000 | gray << 16 | gray << 8 | gray;
                for (int yy = y; yy < Math.min(y + 2, anchor.height); yy++)
                    for (int xx = x; xx < Math.min(x + 2, anchor.width); xx++)
                        pixels[(anchor.y + yy) * 768 + anchor.x + xx] = color;
            }
        }
    }

    private static void check(boolean condition, String message) {
        if (!condition) throw new AssertionError(message);
        checks++;
    }
}
