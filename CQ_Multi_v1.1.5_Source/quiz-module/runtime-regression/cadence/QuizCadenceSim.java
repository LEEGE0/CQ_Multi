import java.awt.image.BufferedImage;import java.io.*;import java.util.*;import javax.imageio.ImageIO;
import kr.cq.common.quiz.*;import example.quiz.QuizIntegration;
/** Replays the recorded quiz at device-like capture cadence through production vision+integration. */
public final class QuizCadenceSim {
  static long[] times;static Frame[] frames;static String[] phase;
  public static void main(String[] a)throws Exception{
    File dir=new File(a[0]);BufferedReader r=new BufferedReader(new FileReader(new File(dir,"sequence.csv")));r.readLine();
    List<long[]> t=new ArrayList<>();List<Frame> f=new ArrayList<>();List<String> p=new ArrayList<>();String line;
    while((line=r.readLine())!=null){String[] s=line.split(",");BufferedImage im=ImageIO.read(new File(dir,s[0]));
      f.add(new Frame(im.getRGB(0,0,768,432,null,0,768)));t.add(new long[]{Long.parseLong(s[1])});p.add(s[2]);}
    times=new long[t.size()];for(int i=0;i<times.length;i++)times[i]=t.get(i)[0];frames=f.toArray(new Frame[0]);phase=p.toArray(new String[0]);
    String mode=a[1];int runs=Integer.parseInt(a[2]);
    Random rnd=new Random(7);List<Long> lat=new ArrayList<>();int wrong=0,none=0,failedTaps=0,replays=0;
    for(int run=0;run<runs;run++){
      long start=rnd.nextInt(1400); // quiz first seen somewhere in the first loop
      Result res=simulate(mode,start,rnd);
      if(res.rank<0)none++;else{ if(res.rank!=3)wrong++; lat.add(res.at-start);} failedTaps+=res.failed;replays+=res.replays;
    }
    Collections.sort(lat);
    long sum=0;for(long v:lat)sum+=v;
    System.out.printf("%s runs=%d answered=%d wrong=%d none=%d mean=%dms median=%dms p90=%dms failedTaps=%d replays=%d%n",mode,runs,lat.size(),wrong,none,
      lat.isEmpty()?0:sum/lat.size(),lat.isEmpty()?0:lat.get(lat.size()/2),lat.isEmpty()?0:lat.get(lat.size()*9/10),failedTaps,replays);
  }
  static final class Result{int rank=-1;long at;int failed,replays;}
  static Frame frameAt(long now){int k=-1;for(int i=0;i<times.length;i++)if(times[i]<=now&&phase[i].equals("question"))k=i;return k<0?null:frames[k];}
  static Result simulate(String mode,long start,Random rnd){
    boolean fastTap=mode.contains("tapN"),fastCap=mode.contains("capN");
    final long[] clock={start};final Result res=new Result();
    final long[] latest={-1};
    final List<Object[]> pending=new ArrayList<>();
    QuizIntegration.Host host=new QuizIntegration.Host(){
      public long nowMillis(){return clock[0];}
      public boolean gameActive(){return true;}
      public boolean touchBusy(){return !pending.isEmpty();}
      public void releaseNormalGesture(){}
      public void tap(float x,float y,long d,QuizIntegration.Guard g,QuizIntegration.Completion c){
        long delay=fastTap?60+rnd.nextInt(121):200+rnd.nextInt(601);
        pending.add(new Object[]{clock[0]+delay,g,c,x});
      }
    };
    QuizIntegration quiz=new QuizIntegration(host);QuizVision vision=new QuizVision();
    long nextCapture=start;long lastCapture=-10000;
    long tickPhase=rnd.nextInt(350);
    while(clock[0]<start+20000&&res.rank<0){
      // process due tap
      long tapAt=pending.isEmpty()?Long.MAX_VALUE:(Long)pending.get(0)[0];
      if(tapAt<=nextCapture){
        clock[0]=Math.max(clock[0],tapAt);Object[] q=pending.remove(0);
        QuizIntegration.Guard g=(QuizIntegration.Guard)q[1];QuizIntegration.Completion c=(QuizIntegration.Completion)q[2];
        boolean fresh=latest[0]>=0&&clock[0]-latest[0]<=600;
        if(!fresh&&fastTap){ // new bridge: wait for a fresh frame instead of failing
          pending.add(0,new Object[]{nextCapture+processing(rnd)+1,g,c,q[3]});continue;}
        if(fresh&&g.allowed()){float x=(Float)q[3];if(x>500){res.replays++;c.completed(true);}else{res.rank=x<200?1:x<300?2:x<400?3:4;res.at=clock[0];c.completed(true);}}
        else{res.failed++;c.completed(false);}
        continue;
      }
      // capture
      long cap=nextCapture;clock[0]=cap;lastCapture=cap;
      Frame fr=frameAt(cap-start+ (start%1)); // video time = sim time
      fr=frameAt(cap);
      long ready=cap+processing(rnd);
      QuizVision.Observation o=fr==null?null:vision.inspect(fr,Math.min(250L,Math.max(0L,450L-(ready-cap)))*1_000_000L);
      // deliver ready (taps due before ready run first)
      while(!pending.isEmpty()&&(Long)pending.get(0)[0]<ready){
        Object[] q=pending.remove(0);clock[0]=(Long)q[0];
        QuizIntegration.Guard g=(QuizIntegration.Guard)q[1];QuizIntegration.Completion c=(QuizIntegration.Completion)q[2];
        boolean fresh=latest[0]>=0&&clock[0]-latest[0]<=600;
        if(!fresh&&fastTap){pending.add(0,new Object[]{ready+1,g,c,q[3]});break;}
        if(fresh&&g.allowed()){float x=(Float)q[3];if(x>500){res.replays++;c.completed(true);}else{res.rank=x<200?1:x<300?2:x<400?3:4;res.at=clock[0];c.completed(true);}}
        else{res.failed++;c.completed(false);}
      }
      if(res.rank>=0)break;
      clock[0]=Math.max(clock[0],ready);latest[0]=cap;
      quiz.onObservation(o,cap,new QuizIntegration.Coordinates(){public float screenX(int x){return x;}public float screenY(int y){return y;}});
      long due=ready+(fastCap?100:300);
      if(fastCap)nextCapture=Math.max(due,lastCapture+350);
      else{long c=Math.max(due,lastCapture+350);long k=(c-tickPhase+349)/350;nextCapture=tickPhase+k*350;}
    }
    return res;
  }
  static long processing(Random rnd){return 120+rnd.nextInt(181);} // phone: screenshot hand-off + quiz/duel recognition
}
