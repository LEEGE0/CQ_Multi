package android.os;
import java.util.PriorityQueue;
/** Timed queue: delayed work cannot be treated as immediately runnable. */
public class Handler {
    private static final class Work implements Comparable<Work> {
        final Runnable runnable;final long at,order;
        Work(Runnable runnable,long at,long order){this.runnable=runnable;this.at=at;this.order=order;}
        public int compareTo(Work other){int time=Long.compare(at,other.at);return time!=0?time:Long.compare(order,other.order);}
    }
    private final PriorityQueue<Work> queue=new PriorityQueue<Work>();
    private long serial;
    public boolean post(Runnable r){return postAtTime(r,SystemClock.uptimeMillis());}
    public boolean postDelayed(Runnable r,long delay){return postAtTime(r,SystemClock.uptimeMillis()+Math.max(0,delay));}
    public boolean postAtTime(Runnable r,long at){queue.add(new Work(r,at,serial++));return true;}
    public void removeCallbacks(Runnable r){queue.removeIf(work->work.runnable==r);}
    public boolean next(){
        if(queue.isEmpty())return false;
        Work work=queue.remove();SystemClock.advanceTo(Math.max(SystemClock.uptimeMillis(),work.at));work.runnable.run();return true;
    }
    public void runUntil(long at){
        if(at<SystemClock.uptimeMillis())throw new IllegalArgumentException("backwards handler time");
        int steps=0;
        while(!queue.isEmpty() && queue.peek().at<=at){if(++steps>10000)throw new AssertionError("unbounded immediate scheduling");next();}
        SystemClock.advanceTo(at);
    }
    public void advance(long duration){runUntil(SystemClock.uptimeMillis()+duration);}
    public long nextAt(){return queue.isEmpty()?Long.MAX_VALUE:queue.peek().at;}
    public int pending(){return queue.size();}
}
