package com.cq.popo;

import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadFactory;

/** One independently executing, owned frame at a time for each of the two panes. */
public final class PaneFrameWorkers implements AutoCloseable {
    /** run() owns its resource cleanup; discard() owns cleanup if run() never starts. */
    public interface Task extends Runnable {
        void discard();
    }

    private final Object lock = new Object();
    private final Runnable onIdle;
    private final ExecutorService[] executors = new ExecutorService[2];
    private final Job[] jobs = new Job[2];
    private boolean closed;

    public PaneFrameWorkers(Runnable onIdle) {
        this.onIdle = onIdle;
        for (int index = 0; index < executors.length; index++) {
            final int slot = index + 1;
            executors[index] = Executors.newSingleThreadExecutor(new ThreadFactory() {
                @Override public Thread newThread(Runnable runnable) {
                    Thread thread = new Thread(runnable, "cq-pane-frame-" + slot);
                    thread.setDaemon(true);
                    return thread;
                }
            });
        }
    }

    public boolean busy(int slot) {
        int index = index(slot);
        synchronized (lock) {
            return jobs[index] != null;
        }
    }

    /** Takes ownership even on rejection, which disposes the frame before returning. */
    public boolean submit(int slot, Task task) {
        int index = index(slot);
        if (task == null) throw new NullPointerException("task");
        Job rejectedJob = null;
        synchronized (lock) {
            if (!closed && jobs[index] == null) {
                Job job = new Job(index, task);
                jobs[index] = job;
                try {
                    executors[index].execute(job);
                    return true;
                } catch (RejectedExecutionException rejected) {
                    job.state = Job.DONE;
                    rejectedJob = job;
                }
            }
        }
        if (rejectedJob != null) discardAndRelease(rejectedJob);
        else discard(task);
        return false;
    }

    /** Cancel unstarted frames promptly; running frames retain ownership until they finish. */
    @Override public void close() {
        Job[] canceled = new Job[2];
        synchronized (lock) {
            if (closed) return;
            closed = true;
            for (int index = 0; index < jobs.length; index++) {
                Job job = jobs[index];
                if (job != null && job.state == Job.PENDING) {
                    job.state = Job.DONE;
                    canceled[index] = job;
                }
            }
        }
        // shutdown(), unlike shutdownNow(), leaves already running recognition alone.
        // Canceled wrappers can drain safely because their Task is no longer reachable
        // through a runnable state, and they never dispose the resource a second time.
        for (ExecutorService executor : executors) executor.shutdown();
        for (Job job : canceled) if (job != null) discardAndRelease(job);
    }

    private static int index(int slot) {
        if (slot < 1 || slot > 2) throw new IllegalArgumentException("slot must be 1 or 2");
        return slot - 1;
    }

    private static void discard(Task task) {
        try {
            task.discard();
        } catch (Throwable ignored) {
            // Cleanup failure must not leave another frame reserved or undisposed.
        }
    }

    private void discardAndRelease(Job job) {
        try {
            discard(job.task);
        } finally {
            synchronized (lock) {
                if (jobs[job.index] == job) jobs[job.index] = null;
            }
        }
    }

    private final class Job implements Runnable {
        static final int PENDING = 0, RUNNING = 1, DONE = 2;
        final int index;
        final Task task;
        int state = PENDING; // All state transitions are protected by lock.

        Job(int index, Task task) {
            this.index = index;
            this.task = task;
        }

        @Override public void run() {
            synchronized (lock) {
                if (state != PENDING) return;
                state = RUNNING;
            }
            try {
                task.run();
            } catch (Throwable ignored) {
                // Each Task reports its own recognition failure and cleans up in finally.
            } finally {
                boolean notify = false;
                synchronized (lock) {
                    state = DONE;
                    if (jobs[index] == this) {
                        jobs[index] = null;
                        notify = !closed;
                    }
                }
                // A slow or failing callback must not hold the peer's reservation lock.
                if (notify && onIdle != null) {
                    try {
                        onIdle.run();
                    } catch (Throwable ignored) {
                        // The pane was already released; future work remains serviceable.
                    }
                }
            }
        }
    }
}
