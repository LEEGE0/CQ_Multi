package android.os;
import java.util.PriorityQueue;
public final class Handler {
    private static final class Work implements Comparable<Work>{
        final Runnable task;final long at,order;
        Work(Runnable task,long at,long order){this.task=task;this.at=at;this.order=order;}
        public int compareTo(Work other){int c=Long.compare(at,other.at);return c==0?Long.compare(order,other.order):c;}
    }
    private final PriorityQueue<Work> queue=new PriorityQueue<Work>();private long serial;
    public boolean post(Runnable task){return postDelayed(task,0);}
    public boolean postDelayed(Runnable task,long delay){queue.add(new Work(task,SystemClock.uptimeMillis()+delay,serial++));return true;}
    public void removeCallbacks(Runnable task){queue.removeIf(w->w.task==task);}
    public void runUntil(long time){
        if(time<SystemClock.uptimeMillis())throw new AssertionError("backwards test clock");
        int count=0;while(!queue.isEmpty()&&queue.peek().at<=time){if(++count>10000)throw new AssertionError("unbounded immediate tasks");Work w=queue.remove();SystemClock.set(w.at);w.task.run();}
        SystemClock.set(time);
    }
}
