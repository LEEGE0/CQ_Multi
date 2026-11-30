package com.cq.popo;
import java.util.*;
import java.util.concurrent.*;
/** Explicitly controls completion of foreground Binder work independently of Handler time. */
public final class ControlledExecutor extends AbstractExecutorService {
    static boolean executing;
    public boolean auto=true,stopped;
    private final ArrayDeque<Runnable> tasks=new ArrayDeque<Runnable>();
    public void execute(Runnable r){if(stopped)throw new RejectedExecutionException();tasks.add(r);if(auto)runOne();}
    public int pending(){return tasks.size();}
    public void runOne(){Runnable r=tasks.poll();if(r==null)return;executing=true;try{r.run();}finally{executing=false;}}
    public void shutdown(){stopped=true;}
    public List<Runnable> shutdownNow(){stopped=true;ArrayList<Runnable> left=new ArrayList<Runnable>(tasks);tasks.clear();return left;}
    public boolean isShutdown(){return stopped;}
    public boolean isTerminated(){return stopped&&tasks.isEmpty();}
    public boolean awaitTermination(long t,TimeUnit unit){return isTerminated();}
}
