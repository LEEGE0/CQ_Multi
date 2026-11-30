package android.os;import java.util.*;
public class Handler {
 static final List<Handler> all=new ArrayList<>();static long serial;
 static final class Work implements Comparable<Work>{final Runnable run;final long at,order;Work(Runnable r,long t){run=r;at=t;order=serial++;}public int compareTo(Work w){int c=Long.compare(at,w.at);return c!=0?c:Long.compare(order,w.order);}}
 final PriorityQueue<Work> q=new PriorityQueue<>();public Handler(){all.add(this);}public boolean post(Runnable r){return postDelayed(r,0);}public boolean postDelayed(Runnable r,long d){q.add(new Work(r,SystemClock.now+Math.max(0,d)));return true;}public void removeCallbacks(Runnable r){q.removeIf(w->w.run==r);}
 public static void reset(){all.clear();serial=0;SystemClock.now=0;}public static void runUntil(long time){int count=0;for(;;){Handler h=null;Work next=null;for(Handler candidate:all){Work w=candidate.q.peek();if(w!=null&&(next==null||w.compareTo(next)<0)){h=candidate;next=w;}}if(next==null||next.at>time)break;if(++count>10000)throw new AssertionError("unbounded queue");h.q.remove();SystemClock.now=Math.max(SystemClock.now,next.at);next.run.run();}SystemClock.now=Math.max(SystemClock.now,time);}
}
