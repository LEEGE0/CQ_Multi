import com.cq.duel.core.*;
import java.io.*;
import javax.imageio.ImageIO;
import java.awt.Graphics2D;
import java.awt.RenderingHints;
import java.awt.image.BufferedImage;

/** Last-ticket result: the enabled village button controls routing, not exact OCR. */
public final class EmptyResultTest {
    private static int assertions;
    private static final File FIXTURES=new File("tests/fixtures");
    private static BufferedImage load(String path)throws IOException{return ImageIO.read(new File(FIXTURES,path));}
    private static Pixels pixels(BufferedImage image){int w=image.getWidth(),h=image.getHeight();return new Pixels(w,h,image.getRGB(0,0,w,h,null,0,w));}
    private static BufferedImage resize(BufferedImage image,int w,int h){
        BufferedImage out=new BufferedImage(w,h,BufferedImage.TYPE_INT_RGB);Graphics2D g=out.createGraphics();
        g.setRenderingHint(RenderingHints.KEY_INTERPOLATION,RenderingHints.VALUE_INTERPOLATION_BILINEAR);g.drawImage(image,0,0,w,h,null);g.dispose();return out;
    }
    private static BufferedImage copy(BufferedImage image){return resize(image,image.getWidth(),image.getHeight());}
    private static BufferedImage brightness(BufferedImage image,double factor){
        BufferedImage out=copy(image);
        for(int y=0;y<out.getHeight();y++)for(int x=0;x<out.getWidth();x++){
            int c=out.getRGB(x,y),v=0;
            for(int shift=0;shift<=16;shift+=8)v|=Math.min(255,(int)Math.round((c>>shift&255)*factor))<<shift;
            out.setRGB(x,y,v);
        }
        return out;
    }
    private static BufferedImage fill(BufferedImage image,int x,int y,int w,int h,int rgb){
        BufferedImage out=copy(image);Graphics2D g=out.createGraphics();g.setColor(new java.awt.Color(rgb));g.fillRect(x,y,w,h);g.dispose();return out;
    }
    private static void equal(Object want,Object got,String label){
        if(want==null?got!=null:!want.equals(got))throw new AssertionError(label+": expected "+want+", got "+got);assertions++;
    }
    private static void check(boolean value,String label){if(!value)throw new AssertionError(label);assertions++;}
    private static Vision.Result expect(Vision vision,BufferedImage image,DuelEngine.Screen screen,TicketState state,String label){
        Vision.Result got=vision.analyze(pixels(image));equal(screen,got.screen,label+" screen");equal(state,got.ticketState,label+" state");
        equal(null,got.tickets,label+" does not require or invent exact quantity");return got;
    }
    private static DuelEngine.Action act(DuelEngine engine,DuelEngine.Screen screen,TicketState state,long now){return engine.update(screen,state,null,true,now).action;}
    public static void main(String[]args)throws Exception{
        Vision vision=new Vision(p->new FileInputStream("app/src/main/assets/"+p));
        BufferedImage empty=load("result_empty_v017/empty.png"),normal=load("result_044.jpg");
        Vision.Result realEmpty=expect(vision,empty,DuelEngine.Screen.RESULT_EMPTY,TicketState.ZERO,"real last-ticket result");
        expect(vision,normal,DuelEngine.Screen.RESULT,TicketState.UNKNOWN,"normal active-next result");
        for(int quality:new int[]{75,90})expect(vision,load("result_empty_v017/empty_q"+quality+".jpg"),DuelEngine.Screen.RESULT_EMPTY,TicketState.ZERO,"JPEG"+quality);
        for(double factor:new double[]{.88,1.08}){
            BufferedImage variant=brightness(empty,factor);
            equal(ResultButtons.State.EMPTY,ResultButtons.classify(pixels(variant)),"button colors tolerate brightness"+factor);
            Vision.Result observed=vision.analyze(pixels(variant));
            check(observed.screen==DuelEngine.Screen.RESULT_EMPTY||observed.screen==DuelEngine.Screen.UNKNOWN,"degraded dialog may wait, never NEXT"+factor);
        }
        BufferedImage nativeImage=load("result_empty_v017/native_empty.jpg");int bandHeight=(int)Math.ceil(nativeImage.getHeight()*48.0/540);
        Pixels nativeBand=new Pixels(nativeImage.getWidth(),bandHeight,nativeImage.getRGB(0,0,nativeImage.getWidth(),bandHeight,null,0,nativeImage.getWidth()));
        Vision.Result nativeResult=vision.analyze(pixels(resize(nativeImage,1170,540)),nativeBand,nativeImage.getHeight());
        equal(DuelEngine.Screen.RESULT_EMPTY,nativeResult.screen,"native service path");equal(TicketState.ZERO,nativeResult.ticketState,"native service state");equal(null,nativeResult.tickets,"native service does not depend on exact quantity");
        // Erase the HUD counter: the result's sole enabled action is still visible.
        expect(vision,fill(empty,900,0,270,43,0x202020),DuelEngine.Screen.RESULT_EMPTY,TicketState.ZERO,"missing ticket HUD still returns village");
        // Explicitly synthetic conflict: real positive HUD pasted over disabled-next result.
        BufferedImage conflict=copy(empty),positive=load("entry_6_user_4793.png");
        Graphics2D cg=conflict.createGraphics();cg.drawImage(positive.getSubimage(916,0,150,44),916,0,null);cg.dispose();
        TicketReader reader=new TicketReader(p->new FileInputStream("app/src/main/assets/"+p));
        equal(TicketState.AVAILABLE,reader.observe(pixels(conflict)).state,"conflict control has visibly positive tickets");
        expect(vision,conflict,DuelEngine.Screen.RESULT_WAIT,TicketState.UNKNOWN,"positive HUD contradicts exhausted-result inference");
        equal(ResultButtons.State.EMPTY,ResultButtons.classify(pixels(empty)),"empty button state");
        equal(ResultButtons.State.READY,ResultButtons.classify(pixels(normal)),"normal button state");
        equal(ResultButtons.State.WAIT,ResultButtons.classify(null),"null input");
        equal(ResultButtons.State.WAIT,ResultButtons.classify(new Pixels(10,10,new int[100])),"wrong geometry");
        BufferedImage leftMissing=fill(empty,397,429,159,47,0x151515);
        equal(ResultButtons.State.WAIT,ResultButtons.classify(pixels(leftMissing)),"grey next alone cannot authorize return");
        expect(vision,leftMissing,DuelEngine.Screen.RESULT_WAIT,TicketState.UNKNOWN,"missing village button");
        BufferedImage uncertainRight=fill(empty,608,429,173,47,0xba7544);
        equal(ResultButtons.State.WAIT,ResultButtons.classify(pixels(uncertainRight)),"neither cyan nor grey waits");
        // The large result letter patch can reject a covered button entirely; both
        // UNKNOWN and RESULT_WAIT must withhold input, never NEXT or RETURN.
        Vision.Result uncertain=vision.analyze(pixels(uncertainRight));
        check(uncertain.screen==DuelEngine.Screen.UNKNOWN||uncertain.screen==DuelEngine.Screen.RESULT_WAIT,"occluded result does not authorize a button");
        BufferedImage buttonOnly=new BufferedImage(1170,540,BufferedImage.TYPE_INT_RGB);Graphics2D only=buttonOnly.createGraphics();only.drawImage(empty.getSubimage(380,420,415,70),380,420,null);only.dispose();
        equal(DuelEngine.Screen.UNKNOWN,vision.analyze(pixels(buttonOnly)).screen,"buttons without result dialog cannot trigger return");

        DuelEngine engine=new DuelEngine();
        equal(DuelEngine.Action.NEXT,act(engine,DuelEngine.Screen.RESULT,TicketState.UNKNOWN,10000),"ordinary RESULT compatibility");
        engine=new DuelEngine();
        equal(DuelEngine.Action.ENTER,act(engine,DuelEngine.Screen.ENTRY,TicketState.AVAILABLE,10000),"last ticket enters normally");
        equal(DuelEngine.Action.READY,act(engine,DuelEngine.Screen.OPPONENT,TicketState.ZERO,12500),"charged last ticket still prepares");
        equal(DuelEngine.Action.START,act(engine,DuelEngine.Screen.TEAM,TicketState.ZERO,15000),"charged last ticket still starts");
        equal(DuelEngine.Action.COMBAT,act(engine,DuelEngine.Screen.LOADING,TicketState.ZERO,15500),"zero during admitted battle does not exit early");
        equal(DuelEngine.Action.COMBAT,act(engine,DuelEngine.Screen.BATTLE,TicketState.ZERO,16000),"admitted battle continues");
        equal(DuelEngine.Action.COMBAT,act(engine,DuelEngine.Screen.WIN,TicketState.ZERO,16500),"victory animation continues");
        equal(DuelEngine.Action.RETURN_VILLAGE,act(engine,realEmpty.screen,realEmpty.ticketState,17000),"real empty result returns village");
        check(engine.returningToVillage(),"return path latched");
        equal(DuelEngine.Action.NONE,act(engine,DuelEngine.Screen.RESULT_EMPTY,TicketState.ZERO,17500),"return tap cooldown");
        for(int i=0;i<50;i++)equal(DuelEngine.Action.RETURN_VILLAGE,act(engine,DuelEngine.Screen.RESULT_EMPTY,TicketState.ZERO,20000+i*2300),"unchanged empty result retries indefinitely"+i);
        long now=140000;
        for(DuelEngine.Screen screen:new DuelEngine.Screen[]{DuelEngine.Screen.UNKNOWN,DuelEngine.Screen.LOADING,DuelEngine.Screen.BATTLE,DuelEngine.Screen.WIN,DuelEngine.Screen.RESULT,DuelEngine.Screen.RESULT_WAIT,DuelEngine.Screen.ENTRY,DuelEngine.Screen.MODE_SELECT,DuelEngine.Screen.OPPONENT,DuelEngine.Screen.TEAM}){
            equal(DuelEngine.Action.NONE,act(engine,screen,TicketState.AVAILABLE,now+=2500),"return pending suppresses ordinary flow "+screen);
            check(engine.returningToVillage(),"return remains latched through "+screen);
        }
        equal(DuelEngine.Action.QUIZ,act(engine,DuelEngine.Screen.QUIZ,TicketState.UNKNOWN,now+=2500),"quiz source keeps priority while returning");
        equal(DuelEngine.Action.NONE,act(engine,DuelEngine.Screen.UNKNOWN,TicketState.UNKNOWN,now+=2500),"unknown after quiz is not presumed village");
        for(int i=0;i<20;i++)equal(DuelEngine.Action.NO_TICKETS,act(engine,DuelEngine.Screen.MAIN,TicketState.UNKNOWN,now+=2500),"confirmed home stays at future zero source"+i);
        engine.reset();check(!engine.returningToVillage(),"reset clears return latch");
        equal(DuelEngine.Action.OPEN_MODE,act(engine,DuelEngine.Screen.MAIN,TicketState.UNKNOWN,now+=2500),"fresh session normal main flow remains");
        DuelEngine blocked=new DuelEngine();equal(DuelEngine.Action.NONE,blocked.update(DuelEngine.Screen.RESULT_EMPTY,TicketState.ZERO,null,false,10000).action,"foreign game guard blocks return");check(!blocked.returningToVillage(),"unauthorized frame does not latch return");
        DuelEngine wait=new DuelEngine();act(wait,DuelEngine.Screen.BATTLE,TicketState.AVAILABLE,10000);
        equal(DuelEngine.Action.NONE,act(wait,DuelEngine.Screen.RESULT_WAIT,TicketState.UNKNOWN,11000),"uncertain buttons stop battle and wait");
        equal(DuelEngine.Action.NONE,act(wait,DuelEngine.Screen.UNKNOWN,TicketState.UNKNOWN,12000),"uncertain result does not resurrect combat intent");
        equal(DuelEngine.Action.NEXT,act(wait,DuelEngine.Screen.RESULT,TicketState.UNKNOWN,14000),"clear active-next result resumes normal flow");
        System.out.println("PASS EmptyResultTest: "+assertions+" assertions");
    }
}
