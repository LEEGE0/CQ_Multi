import com.cq.duel.core.*;
import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.io.*;
import javax.imageio.ImageIO;

/** The admission contract is zero versus available, independent of exact OCR. */
public final class TicketAvailabilityTest {
    private static int assertions;
    private static TicketReader reader;
    private static BufferedImage load(String name) throws IOException {
        BufferedImage image=ImageIO.read(new File("tests/fixtures",name));
        if(image==null)throw new IOException("Invalid fixture "+name);
        return image;
    }
    private static Pixels pixels(BufferedImage image) {
        int w=image.getWidth(),h=image.getHeight();
        return new Pixels(w,h,image.getRGB(0,0,w,h,null,0,w));
    }
    private static TicketReader.Observation observe(String name) throws IOException {
        return reader.observe(pixels(load(name)));
    }
    private static void equal(Object expected,Object actual,String name) {
        assertions++;
        if(expected==null?actual!=null:!expected.equals(actual))throw new AssertionError(name+": expected "+expected+", got "+actual);
    }
    private static void require(boolean value,String name) {
        assertions++;if(!value)throw new AssertionError(name);
    }
    private static BufferedImage blend(int left,int right,int rightTenths) throws IOException {
        BufferedImage original=load("synthetic_entry_"+left+".png");
        BufferedImage second=load("synthetic_entry_"+right+".png");
        BufferedImage image=new BufferedImage(original.getWidth(),original.getHeight(),BufferedImage.TYPE_INT_RGB);
        Graphics2D g=image.createGraphics();g.drawImage(original,0,0,null);g.dispose();
        // Only blend genuine numerator glyphs, keeping the real ticket panel and /6.
        for(int y=0;y<11;y++)for(int x=0;x<11;x++) {
            int a=original.getRGB(1091+x,19+y),b=second.getRGB(1091+x,19+y),rgb=0;
            for(int shift=0;shift<24;shift+=8)
                rgb|=(((a>>shift&255)*(10-rightTenths)+(b>>shift&255)*rightTenths)/10)<<shift;
            image.setRGB(1091+x,19+y,rgb);
        }
        return image;
    }
    private static DuelEngine.Decision entry(DuelEngine engine,TicketState state,Integer count,long now) {
        return engine.update(DuelEngine.Screen.ENTRY,state,count,true,now);
    }
    public static void main(String[] args) throws Exception {
        reader=new TicketReader(path->new FileInputStream(new File("app/src/main/assets",path)));
        equal(TicketState.ZERO,observe("synthetic_entry_0.png").state,"clear zero");
        for(int i=1;i<=8;i++)
            equal(TicketState.AVAILABLE,observe("synthetic_entry_"+i+".png").state,"clear positive "+i);
        for(int count:new int[]{6,8,10}) {
            BufferedImage image=load("ticket_v014/native_"+count+".jpg");
            TicketReader.Observation found=reader.observe(pixels(image));
            equal(TicketState.AVAILABLE,found.state,"real native "+count+" means available");
            int h=(int)Math.ceil(image.getHeight()*48.0/540);
            Pixels band=pixels(image.getSubimage(0,0,image.getWidth(),h));
            equal(TicketState.AVAILABLE,reader.observeBand(band,image.getHeight()).state,"native top-band "+count);
        }
        for(String name:new String[]{"synthetic_blank_numerator.png","synthetic_missing_context.png","synthetic_garbage_numerator.png","synthetic_black.png","synthetic_yellow.png"})
            equal(TicketState.UNKNOWN,observe(name).state,"unreadable is neither zero nor available: "+name);

        // Both contenders are positive. Exact OCR must be allowed to remain unknown.
        for(int[] pair:new int[][]{{6,8,4},{6,8,5},{5,8,5}}) {
            Pixels image=pixels(blend(pair[0],pair[1],pair[2]));
            equal(null,reader.read(image),"fixture has no stable exact digit "+pair[0]+"/"+pair[1]+" blend"+pair[2]);
            TicketReader.Observation found=reader.observe(image);
            equal(TicketState.AVAILABLE,found.state,"positive ambiguity must not block admission");
            equal(null,found.count,"availability must not invent an exact count of one");
        }

        // A disagreement across the zero boundary must remain unknown.
        for(int positive:new int[]{6,8}) {
            TicketReader.Observation mixed=reader.observe(pixels(blend(0,positive,5)));
            equal(TicketState.UNKNOWN,mixed.state,"zero/positive ambiguity cannot be treated as available or empty");
            equal(null,mixed.count,"zero/positive ambiguous count remains absent");
        }

        TicketState six=observe("ticket_v014/native_6.jpg").state,eight=observe("ticket_v014/native_8.jpg").state;
        TicketConsensus consensus=new TicketConsensus();DuelEngine engine=new DuelEngine();
        equal(TicketState.UNKNOWN,consensus.observeState(six),"first positive is pending");
        equal(DuelEngine.Action.NONE,entry(engine,TicketState.UNKNOWN,6,10000).action,"first frame cannot enter");
        TicketState confirmed=consensus.observeState(eight);
        equal(TicketState.AVAILABLE,confirmed,"six then eight confirms the same positive state");
        equal(DuelEngine.Action.ENTER,entry(engine,confirmed,null,10500).action,"confirmed availability enters without exact count");
        equal(TicketState.UNKNOWN,consensus.observeState(TicketState.UNKNOWN),"unreadable resets positive streak");
        equal(TicketState.UNKNOWN,consensus.observeState(TicketState.AVAILABLE),"positive after unreadable needs confirmation");
        equal(TicketState.UNKNOWN,consensus.observeState(TicketState.ZERO),"zero after positive needs confirmation");
        equal(TicketState.ZERO,consensus.observeState(TicketState.ZERO),"two zero frames confirm no tickets");
        consensus.reset();
        equal(TicketState.UNKNOWN,consensus.observeState(TicketState.ZERO),"reset discards old zero confirmation");

        engine=new DuelEngine();
        DuelEngine.Decision available=entry(engine,TicketState.AVAILABLE,null,10000);
        equal(DuelEngine.Action.ENTER,available.action,"available without exact count enters");
        require(available.status.contains("티켓 있음"),"status describes availability");
        require(!available.status.contains("1개"),"status must not label a boolean as one ticket");
        equal(DuelEngine.Action.NONE,entry(new DuelEngine(),TicketState.UNKNOWN,8,10000).action,"unknown state must not fall back to an optional count");
        equal(DuelEngine.Action.NO_TICKETS,entry(new DuelEngine(),TicketState.ZERO,null,10000).action,"confirmed zero selects reserved future branch");

        // Spending the last ticket is not a new no-ticket admission.
        engine=new DuelEngine();entry(engine,TicketState.AVAILABLE,null,10000);
        equal(DuelEngine.Action.NONE,entry(engine,TicketState.ZERO,null,14000).action,"positive to zero during admission waits for opponent");
        equal(DuelEngine.Action.READY,engine.update(DuelEngine.Screen.OPPONENT,TicketState.ZERO,null,true,15000).action,"zero after charge can prepare admitted match");
        equal(DuelEngine.Action.START,engine.update(DuelEngine.Screen.TEAM,TicketState.ZERO,null,true,18000).action,"zero after charge can start admitted match");
        equal(DuelEngine.Action.COMBAT,engine.update(DuelEngine.Screen.LOADING,TicketState.ZERO,null,true,18500).action,"loading still starts existing taps");
        equal(DuelEngine.Action.COMBAT,engine.update(DuelEngine.Screen.BATTLE,TicketState.ZERO,null,true,19000).action,"battle still keeps existing taps");
        equal(DuelEngine.Action.NEXT,engine.update(DuelEngine.Screen.RESULT,TicketState.ZERO,null,true,20000).action,"result can advance");
        equal(DuelEngine.Action.NO_TICKETS,entry(engine,TicketState.ZERO,null,23000).action,"zero gates the next new match");

        // The service also observes optional count evidence on every entry frame.
        // Missing exact OCR must not erase availability confirmation.
        TicketConsensus independent=new TicketConsensus();
        equal(TicketState.UNKNOWN,independent.observeState(TicketState.AVAILABLE),"first available pending without exact count");
        equal(-1,independent.observe(null),"optional count can remain unreadable");
        equal(TicketState.AVAILABLE,independent.observeState(TicketState.AVAILABLE),"missing exact count cannot reset availability");
        equal(-1,independent.observe(null),"exact count still unavailable after positive confirmation");
        equal(TicketState.AVAILABLE,independent.observeState(TicketState.AVAILABLE),"positive confirmation remains independent");
        // Optional exact evidence preserves the previous duplicate-spend guard only.
        engine=new DuelEngine();entry(engine,TicketState.AVAILABLE,8,10000);
        equal(DuelEngine.Action.NONE,entry(engine,TicketState.AVAILABLE,7,14000).action,"optional positive decrease proves charge");
        equal(DuelEngine.Action.NONE,entry(engine,TicketState.AVAILABLE,null,20000).action,"a proved charge survives later exact-OCR ambiguity");
        equal(DuelEngine.Action.READY,engine.update(DuelEngine.Screen.OPPONENT,TicketState.AVAILABLE,null,true,21000).action,"opponent clears admission charge guard");
        engine=new DuelEngine();
        equal(DuelEngine.Action.ENTER,entry(engine,TicketState.AVAILABLE,6,10000).action,"first admission stores optional baseline");
        equal(DuelEngine.Action.ENTER,entry(engine,TicketState.AVAILABLE,null,13000).action,"unspent admission still retries without exact count");
        equal(DuelEngine.Action.NONE,entry(engine,TicketState.AVAILABLE,5,16000).action,"retry without exact count must preserve original baseline and detect charge");
        System.out.println("PASS TicketAvailabilityTest: "+assertions+" assertions");
    }
}
