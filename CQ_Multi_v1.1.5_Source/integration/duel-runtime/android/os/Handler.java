package android.os; import java.util.*; public class Handler {
 static final List<Handler> ALL=new ArrayList<>(); static long serial;
 static final class Work implements Comparable<Work>{final Runnable r;final long at,order;Work(Runnable r,long at){this.r=r;this.at=at;order=serial++;}public int compareTo(Work w){int c=Long.compare(at,w.at);return c!=0?c:Long.compare(order,w.order);}}
 final PriorityQueue<Work> q=new PriorityQueue<>(); public Handler(){ALL.add(this);}public Handler(Looper l){this();}
 public boolean post(Runnable r){return postDelayed(r,0);}public boolean postDelayed(Runnable r,long delay){q.add(new Work(r,SystemClock.uptimeMillis()+Math.max(0,delay)));return true;}
 public void removeCallbacks(Runnable r){q.removeIf(w->w.r==r);}public void removeCallbacksAndMessages(Object o){q.clear();}
 public static void reset(){ALL.clear();serial=0;SystemClock.reset();}
 public static void runUntil(long time){int count=0;for(;;){Handler chosen=null;Work next=null;for(Handler h:ALL){Work w=h.q.peek();if(w!=null&&(next==null||w.compareTo(next)<0)){next=w;chosen=h;}}if(next==null||next.at>time)break;if(++count>10000)throw new AssertionError("unbounded handler loop");chosen.q.remove();SystemClock.set(Math.max(next.at,SystemClock.uptimeMillis()));next.r.run();}SystemClock.set(time);}
}
