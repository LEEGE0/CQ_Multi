package com.cq.popo;

import java.lang.reflect.Field;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicReference;
import java.util.function.BooleanSupplier;

/** Real worker/latch regressions: shared workers, extra queues and double cleanup must fail. */
public final class PaneFrameWorkersTest {
    private static final long TIMEOUT_MS = 3000;

    public static void main(String[] args) throws Exception {
        slowPaneDoesNotBlockPeerAndCannotQueueAnotherFrame();
        closedWorkersDiscardRejectedFrames();
        closeDiscardsQueuedFramesWithoutInterruptingRunningFrames();
        executorRejectionDiscardsAndReleasesTheReservation();
        rejectedReservationIsHeldUntilItsResourceIsDiscarded();
        taskAndIdleExceptionsDoNotPoisonTheSlot();
        simultaneousSubmissionsAcceptExactlyOneFrame();
        closeAndSubmitRaceOwnsEachFrameExactlyOnce();
        System.out.println("PaneFrameWorkersTest: 8 passed");
    }

    private static void slowPaneDoesNotBlockPeerAndCannotQueueAnotherFrame() throws Exception {
        AtomicInteger idle = new AtomicInteger();
        PaneFrameWorkers workers = new PaneFrameWorkers(idle::incrementAndGet);
        CountDownLatch releaseSlow = new CountDownLatch(1);
        Probe slow = new Probe(releaseSlow, false);
        Probe rejected = new Probe(null, false);
        Probe fast = new Probe(null, false);
        Probe nextFast = new Probe(null, false);
        try {
            check(workers.submit(1, slow), "pane 1 frame accepted");
            await(slow.started, "pane 1 started");
            check(workers.busy(1), "pane 1 remains reserved while recognition is running");
            check(!workers.submit(1, rejected), "a running pane cannot queue a second frame");
            rejected.assertDisposed(0, 1);
            check(workers.submit(2, fast), "pane 2 frame accepted while pane 1 is slow");
            await(fast.finished, "pane 2 finished while pane 1 is blocked");
            eventually(() -> !workers.busy(2) && idle.get() == 1, "pane 2 reservation released");
            check(slow.finished.getCount() == 1, "pane 2 did not depend on pane 1 finishing");
            check(workers.busy(1), "pane 2 completion cannot release pane 1");
            check(workers.submit(2, nextFast), "pane 2 can process another frame independently");
            await(nextFast.finished, "second pane 2 frame finished");
            eventually(() -> !workers.busy(2) && idle.get() == 2, "second pane 2 reservation released");
            releaseSlow.countDown();
            await(slow.finished, "pane 1 finished");
            eventually(() -> !workers.busy(1) && idle.get() == 3, "pane 1 reservation released");
            slow.assertDisposed(1, 0);
            fast.assertDisposed(1, 0);
            nextFast.assertDisposed(1, 0);
            rejected.assertDisposed(0, 1);
        } finally {
            releaseSlow.countDown();
            workers.close();
        }
    }

    private static void closedWorkersDiscardRejectedFrames() {
        AtomicInteger idle = new AtomicInteger();
        PaneFrameWorkers workers = new PaneFrameWorkers(idle::incrementAndGet);
        workers.close();
        workers.close();
        for (int slot = 1; slot <= 2; slot++) {
            Probe frame = new Probe(null, false);
            check(!workers.submit(slot, frame), "closed workers reject pane " + slot);
            frame.assertDisposed(0, 1);
            check(!workers.busy(slot), "closed rejection cannot reserve a pane");
        }
        check(idle.get() == 0, "closed rejection cannot call onIdle");
    }

    private static void closeDiscardsQueuedFramesWithoutInterruptingRunningFrames() throws Exception {
        AtomicInteger idle = new AtomicInteger();
        PaneFrameWorkers workers = new PaneFrameWorkers(idle::incrementAndGet);
        ExecutorService peerExecutor = executor(workers, 2);
        CountDownLatch blockerStarted = new CountDownLatch(1);
        CountDownLatch unblockPeer = new CountDownLatch(1);
        CountDownLatch finishRunning = new CountDownLatch(1);
        Probe running = new Probe(finishRunning, false);
        Probe queued = new Probe(null, false);
        try {
            // Occupy the real executor before the helper wrapper starts. No test-only
            // executor or production injection API changes the shutdown behavior.
            peerExecutor.execute(() -> {
                blockerStarted.countDown();
                awaitUnchecked(unblockPeer, "release queued worker");
            });
            await(blockerStarted, "peer executor occupied");
            check(workers.submit(2, queued), "queued frame accepted before shutdown");
            check(workers.busy(2), "queued frame reserves its pane");
            check(workers.submit(1, running), "running frame accepted before shutdown");
            await(running.started, "running frame started");
            workers.close();
            queued.assertDisposed(0, 1);
            check(!workers.busy(2), "shutdown releases canceled queued identity");
            check(workers.busy(1), "shutdown cannot release a running identity early");
            check(running.finished.getCount() == 1, "shutdown leaves running work uninterrupted");
            workers.close();
            queued.assertDisposed(0, 1);
            unblockPeer.countDown();
            check(peerExecutor.awaitTermination(TIMEOUT_MS, TimeUnit.MILLISECONDS), "queued wrapper drained");
            queued.assertDisposed(0, 1);
            check(workers.busy(1), "canceled peer wrapper cannot release the running pane");
            finishRunning.countDown();
            await(running.finished, "running frame finished after close");
            eventually(() -> !workers.busy(1), "running identity released after completion");
            running.assertDisposed(1, 0);
            check(running.interrupted.get() == 0, "close never interrupts accepted running work");
            check(idle.get() == 0, "shutdown completions cannot schedule further capture");
        } finally {
            unblockPeer.countDown();
            finishRunning.countDown();
            workers.close();
        }
    }

    private static void executorRejectionDiscardsAndReleasesTheReservation() throws Exception {
        AtomicInteger idle = new AtomicInteger();
        PaneFrameWorkers workers = new PaneFrameWorkers(idle::incrementAndGet);
        try {
            executor(workers, 1).shutdown();
            Probe rejected = new Probe(null, false);
            check(!workers.submit(1, rejected), "executor refusal is reported as rejection");
            rejected.assertDisposed(0, 1);
            check(!workers.busy(1), "executor refusal releases its reservation");
            Probe peer = new Probe(null, false);
            check(workers.submit(2, peer), "executor refusal cannot poison the other pane");
            await(peer.finished, "peer finished after executor refusal");
            eventually(() -> !workers.busy(2) && idle.get() == 1, "peer idle notification");
            peer.assertDisposed(1, 0);
        } finally {
            workers.close();
        }
    }

    private static void taskAndIdleExceptionsDoNotPoisonTheSlot() throws Exception {
        AtomicInteger idle = new AtomicInteger();
        PaneFrameWorkers workers = new PaneFrameWorkers(() -> {
            idle.incrementAndGet();
            throw new IllegalStateException("idle callback failure");
        });
        try {
            Probe throwing = new Probe(null, true);
            check(workers.submit(1, throwing), "throwing frame accepted");
            await(throwing.finished, "throwing frame disposed by its run finally");
            eventually(() -> !workers.busy(1) && idle.get() == 1, "throwing frame released its pane");
            throwing.assertDisposed(1, 0);
            Probe next = new Probe(null, false);
            check(workers.submit(1, next), "pane reusable after task and idle callback exceptions");
            await(next.finished, "replacement frame finished");
            eventually(() -> !workers.busy(1) && idle.get() == 2, "replacement frame released its pane");
            next.assertDisposed(1, 0);
        } finally {
            workers.close();
        }
    }

    private static void rejectedReservationIsHeldUntilItsResourceIsDiscarded() throws Exception {
        PaneFrameWorkers workers = new PaneFrameWorkers(() -> {});
        CountDownLatch discarding = new CountDownLatch(1);
        CountDownLatch releaseDiscard = new CountDownLatch(1);
        AtomicInteger runs = new AtomicInteger(), discards = new AtomicInteger(), disposals = new AtomicInteger();
        AtomicReference<Throwable> failure = new AtomicReference<>();
        executor(workers, 1).shutdown();
        PaneFrameWorkers.Task rejected = new PaneFrameWorkers.Task() {
            @Override public void run() { runs.incrementAndGet(); }
            @Override public void discard() {
                discards.incrementAndGet();
                discarding.countDown();
                try {
                    await(releaseDiscard, "release rejected frame disposal");
                } catch (Throwable problem) {
                    failure.compareAndSet(null, problem);
                } finally {
                    disposals.incrementAndGet();
                }
            }
        };
        Thread submitter = new Thread(() -> {
            try {
                check(!workers.submit(1, rejected), "executor-rejected submit returns false");
            } catch (Throwable problem) {
                failure.compareAndSet(null, problem);
            }
        }, "frame-discard-reservation-test");
        try {
            submitter.start();
            await(discarding, "executor rejection started resource disposal");
            check(workers.busy(1), "rejected frame retains reservation until disposal completes");
            Probe competing = new Probe(null, false);
            check(!workers.submit(1, competing), "another frame cannot replace an identity still disposing");
            competing.assertDisposed(0, 1);
            workers.close();
            check(workers.busy(1), "close cannot prematurely release an identity already disposing");
            releaseDiscard.countDown();
            submitter.join(TIMEOUT_MS);
            check(!submitter.isAlive(), "rejected submission completed");
            if (failure.get() != null) throw new AssertionError("resource disposal failed", failure.get());
            check(!workers.busy(1), "disposed identity released");
            check(runs.get() == 0 && discards.get() == 1 && disposals.get() == 1,
                  "executor rejection and concurrent close dispose exactly once without running");
        } finally {
            releaseDiscard.countDown();
            workers.close();
        }
    }

    private static void simultaneousSubmissionsAcceptExactlyOneFrame() throws Exception {
        AtomicInteger idle = new AtomicInteger();
        PaneFrameWorkers workers = new PaneFrameWorkers(idle::incrementAndGet);
        CountDownLatch go = new CountDownLatch(1);
        CountDownLatch ready = new CountDownLatch(12);
        CountDownLatch done = new CountDownLatch(12);
        CountDownLatch finishWinner = new CountDownLatch(1);
        AtomicInteger accepted = new AtomicInteger();
        AtomicReference<Throwable> failure = new AtomicReference<>();
        Probe[] frames = new Probe[12];
        try {
            for (int i = 0; i < frames.length; i++) {
                final Probe frame = frames[i] = new Probe(finishWinner, false);
                new Thread(() -> {
                    ready.countDown();
                    try {
                        await(go, "start simultaneous submission");
                        if (workers.submit(1, frame)) accepted.incrementAndGet();
                    } catch (Throwable problem) {
                        failure.compareAndSet(null, problem);
                    } finally {
                        done.countDown();
                    }
                }, "frame-submission-test").start();
            }
            await(ready, "submitters ready");
            go.countDown();
            await(done, "submitters finished");
            if (failure.get() != null) throw new AssertionError("submission failed", failure.get());
            check(accepted.get() == 1, "only one concurrent same-pane submission accepted");
            check(workers.busy(1), "winner remains reserved");
            finishWinner.countDown();
            eventually(() -> !workers.busy(1) && idle.get() == 1, "winner finished exactly once");
            int runs = 0, discards = 0;
            for (Probe frame : frames) {
                check(frame.disposals.get() == 1, "each concurrent frame disposed exactly once");
                runs += frame.runs.get();
                discards += frame.discards.get();
            }
            check(runs == 1 && discards == 11, "one frame ran; all competing frames were discarded");
        } finally {
            go.countDown();
            finishWinner.countDown();
            workers.close();
        }
    }

    private static void closeAndSubmitRaceOwnsEachFrameExactlyOnce() throws Exception {
        for (int attempt = 0; attempt < 100; attempt++) {
            PaneFrameWorkers workers = new PaneFrameWorkers(() -> {});
            Probe frame = new Probe(null, false);
            CountDownLatch go = new CountDownLatch(1);
            AtomicReference<Throwable> failure = new AtomicReference<>();
            Thread submitter = new Thread(() -> {
                try {
                    await(go, "race start");
                    workers.submit(1, frame);
                } catch (Throwable problem) {
                    failure.compareAndSet(null, problem);
                }
            }, "frame-close-race-submit");
            Thread closer = new Thread(() -> {
                try {
                    await(go, "race start");
                    workers.close();
                } catch (Throwable problem) {
                    failure.compareAndSet(null, problem);
                }
            }, "frame-close-race-close");
            submitter.start();
            closer.start();
            go.countDown();
            submitter.join(TIMEOUT_MS);
            closer.join(TIMEOUT_MS);
            check(!submitter.isAlive() && !closer.isAlive(), "submit/close race cannot deadlock");
            if (failure.get() != null) throw new AssertionError("submit/close race failed", failure.get());
            eventually(() -> frame.disposals.get() == 1 && !workers.busy(1), "racing frame fully released");
            check(frame.runs.get() + frame.discards.get() == 1, "racing frame is run or discarded exactly once");
            workers.close();
            check(frame.disposals.get() == 1, "repeated close cannot dispose again");
        }
    }

    private static ExecutorService executor(PaneFrameWorkers workers, int slot) throws Exception {
        Field field = PaneFrameWorkers.class.getDeclaredField("executors");
        field.setAccessible(true);
        return ((ExecutorService[]) field.get(workers))[slot - 1];
    }

    private static final class Probe implements PaneFrameWorkers.Task {
        final AtomicInteger runs = new AtomicInteger();
        final AtomicInteger discards = new AtomicInteger();
        final AtomicInteger disposals = new AtomicInteger();
        final AtomicInteger interrupted = new AtomicInteger();
        final AtomicReference<AssertionError> failure = new AtomicReference<>();
        final CountDownLatch started = new CountDownLatch(1);
        final CountDownLatch finished = new CountDownLatch(1);
        private final CountDownLatch release;
        private final boolean throwOnRun;

        Probe(CountDownLatch release, boolean throwOnRun) {
            this.release = release;
            this.throwOnRun = throwOnRun;
        }

        @Override public void run() {
            runs.incrementAndGet();
            started.countDown();
            try {
                if (release != null) {
                    try {
                        check(release.await(TIMEOUT_MS, TimeUnit.MILLISECONDS), "running frame released");
                    } catch (InterruptedException problem) {
                        interrupted.incrementAndGet();
                        Thread.currentThread().interrupt();
                    }
                }
                if (throwOnRun) throw new IllegalStateException("frame failure");
            } catch (AssertionError problem) {
                failure.compareAndSet(null, problem);
                throw problem;
            } finally {
                disposals.incrementAndGet();
                finished.countDown();
            }
        }

        @Override public void discard() {
            discards.incrementAndGet();
            disposals.incrementAndGet();
        }

        void assertDisposed(int expectedRuns, int expectedDiscards) {
            if (failure.get() != null) throw new AssertionError("frame test assertion failed", failure.get());
            check(runs.get() == expectedRuns, "frame run count: " + runs.get());
            check(discards.get() == expectedDiscards, "frame discard count: " + discards.get());
            check(disposals.get() == 1, "frame resource disposed once: " + disposals.get());
        }
    }

    private static void await(CountDownLatch latch, String message) throws InterruptedException {
        check(latch.await(TIMEOUT_MS, TimeUnit.MILLISECONDS), message);
    }

    private static void awaitUnchecked(CountDownLatch latch, String message) {
        try {
            await(latch, message);
        } catch (InterruptedException problem) {
            Thread.currentThread().interrupt();
            throw new AssertionError(message, problem);
        }
    }

    private static void eventually(BooleanSupplier condition, String message) {
        long deadline = System.nanoTime() + TimeUnit.MILLISECONDS.toNanos(TIMEOUT_MS);
        while (!condition.getAsBoolean() && System.nanoTime() < deadline) Thread.yield();
        check(condition.getAsBoolean(), message);
    }

    private static void check(boolean condition, String message) {
        if (!condition) throw new AssertionError(message);
    }
}
