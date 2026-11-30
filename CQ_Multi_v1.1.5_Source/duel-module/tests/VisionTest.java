import com.cq.duel.core.*;
import java.io.*;
import java.awt.image.BufferedImage;
import javax.imageio.ImageIO;

/** Held-out source-video checks plus the explicitly labeled retained disabled-entry regression. */
public final class VisionTest {
    private static int assertions;
    private static final File ROOT = new File("tests/fixtures");
    private static Pixels load(String name) throws IOException {
        BufferedImage image = ImageIO.read(new File(ROOT, name));
        int w=image.getWidth(), h=image.getHeight();
        return new Pixels(w,h,image.getRGB(0,0,w,h,null,0,w));
    }
    private static void check(Vision vision, String name, DuelEngine.Screen screen, Integer tickets) throws Exception {
        Vision.Result got=vision.analyze(load(name));
        if(got.screen!=screen)throw new AssertionError(name+": expected "+screen+", got "+got.screen+" confidence="+got.confidence);
        assertions++;
        if(tickets==null?got.tickets!=null:!tickets.equals(got.tickets))throw new AssertionError(name+": expected tickets "+tickets+", got "+got.tickets);
        assertions++;
        TicketState expectedState=TicketState.fromCount(tickets);
        if(got.ticketState!=expectedState)throw new AssertionError(name+": expected availability "+expectedState+", got "+got.ticketState);
        assertions++;
        if(got.confidence<0 || got.confidence>1 || Double.isNaN(got.confidence))throw new AssertionError("invalid confidence");
        assertions++;
        System.out.println(name+" => "+got.screen+" tickets="+got.tickets+" confidence="+String.format(java.util.Locale.ROOT,"%.3f",got.confidence));
    }
    private static Pixels normalized(String name) throws IOException {
        BufferedImage source=ImageIO.read(new File(ROOT,name));
        BufferedImage output=new BufferedImage(1170,540,BufferedImage.TYPE_INT_RGB);
        java.awt.Graphics2D graphics=output.createGraphics();
        graphics.setRenderingHint(java.awt.RenderingHints.KEY_INTERPOLATION,java.awt.RenderingHints.VALUE_INTERPOLATION_BILINEAR);
        graphics.drawImage(source,0,0,1170,540,null);graphics.dispose();
        return new Pixels(1170,540,output.getRGB(0,0,1170,540,null,0,1170));
    }
    private static boolean visibleStart(Vision.Result result) throws Exception {
        return result.startButtonVisible;
    }
    private static void enabledStartEvidence(Vision vision) throws Exception {
        Pixels actual=normalized("start_stall_v215/actual.jpg");
        Vision.Result enabled=vision.analyze(actual);
        if(enabled.screen!=DuelEngine.Screen.TEAM)throw new AssertionError("reported ignored-START screen must classify as TEAM");assertions++;
        if(!visibleStart(enabled))throw new AssertionError("reported enabled START must provide positive retry evidence");assertions++;
        int[] grey=actual.argb.clone();
        for(int y=460;y<510;y++)for(int x=829;x<955;x++){
            int c=grey[y*1170+x],red=c>>16&255,green=c>>8&255,blue=c&255;
            if(green>120&&blue>120&&green>red*1.25&&blue>red*1.25)grey[y*1170+x]=0xff999999;
        }
        Vision.Result disabled=vision.analyze(new Pixels(1170,540,grey));
        if(disabled.screen!=DuelEngine.Screen.TEAM)throw new AssertionError("grey START mutation retains the independently matched TEAM context");assertions++;
        if(visibleStart(disabled))throw new AssertionError("TEAM text alone cannot authorize retry when START is grey");assertions++;
        for(String fixture:new String[]{"team_014.jpg","team_019.jpg","team_050.jpg","team_start_v018/team_android.png","team_start_v018/team_q75_android.png"}){
            if(!visibleStart(vision.analyze(load(fixture))))throw new AssertionError("enabled team START lost: "+fixture);assertions++;
        }
        for(String fixture:new String[]{"loading_027.jpg","battle_035.jpg","win_041.jpg","result_044.jpg","synthetic_black.png","synthetic_yellow.png","goddess_016.jpg"}){
            if(visibleStart(vision.analyze(load(fixture))))throw new AssertionError("non-TEAM fixture cannot authorize START retry: "+fixture);assertions++;
        }
    }
    private static Pixels withoutLeagueTitle(Pixels source) {
        int[] pixels=source.argb.clone();
        // Test-only removal of a variable label; the real VS and loading field stay intact.
        for(int y=112;y<158;y++)for(int x=148;x<460;x++)pixels[y*1170+x]=0xff000000;
        return new Pixels(1170,540,pixels);
    }
    private static void loadingWithoutFixedLeague(Vision vision) throws Exception {
        for(String fixture:new String[]{"loading_027.jpg","loading_029.jpg","loading_051.jpg","loading_055.jpg"}) {
            Pixels varied=withoutLeagueTitle(load(fixture));
            Vision.Result result=vision.analyze(varied);
            if(result.screen!=DuelEngine.Screen.LOADING)throw new AssertionError("positive black VS loading must not require a fixed league title: "+fixture+" got "+result.screen);assertions++;
            int[] noVs=varied.argb.clone();
            for(int y=158;y<215;y++)for(int x=148;x<290;x++)noVs[y*1170+x]=0xff000000;
            if(vision.analyze(new Pixels(1170,540,noVs)).screen==DuelEngine.Screen.LOADING)throw new AssertionError("black field without positive VS is not loading: "+fixture);assertions++;
            int[] bright=varied.argb.clone();
            for(int y=45;y<95;y++)for(int x=450;x<550;x++)bright[y*1170+x]=0xffffffff;
            if(vision.analyze(new Pixels(1170,540,bright)).screen==DuelEngine.Screen.LOADING)throw new AssertionError("VS alone with a bright non-loading field is insufficient: "+fixture);assertions++;
        }
        Vision.Result actual=vision.analyze(normalized("loading_start_v216/team_actual.jpg"));
        if(actual.screen!=DuelEngine.Screen.TEAM||!actual.startButtonVisible)throw new AssertionError("4896 is still TEAM, never black loading");assertions++;
        for(String fixture:new String[]{"synthetic_black.png","synthetic_yellow.png","main_001.jpg","mode_002.jpg","entry_9_045.jpg","team_019.jpg","battle_035.jpg","win_041.jpg","result_044.jpg","quiz_007.jpg"}) {
            if(vision.analyze(load(fixture)).screen==DuelEngine.Screen.LOADING)throw new AssertionError("non-loading must not pass black VS check: "+fixture);assertions++;
        }
    }
    private static void disabledEntryEvidence(Vision vision)throws Exception {
        Pixels actual=load("entry_empty_v110/actual.png");
        TicketReader reader=new TicketReader(path->new FileInputStream(new File("app/src/main/assets",path)));
        if(reader.observe(actual).state!=TicketState.ZERO)throw new AssertionError("retained empty-entry HUD independently proves zero");assertions++;
        Pixels positive=load("entry_6_user_4793.png");
        Vision.Result contradiction=vision.analyze(actual,positive,positive.height);
        if(contradiction.screen!=DuelEngine.Screen.UNKNOWN||contradiction.ticketState!=TicketState.UNKNOWN)throw new AssertionError("disabled warning plus a positive native HUD must stay UNKNOWN");assertions++;
        int[] unreadable=new int[1170*48];java.util.Arrays.fill(unreadable,0xff111111);
        if(vision.analyze(actual,new Pixels(1170,48,unreadable),540).screen!=DuelEngine.Screen.UNKNOWN)throw new AssertionError("disabled warning without readable native zero must stay UNKNOWN");assertions++;
        for(int color:new int[]{0xff999999,0xff9b968b,0xff00ddee,0xff8b744e}){
            int[] flat=new int[1170*540];java.util.Arrays.fill(flat,color);
            if(vision.analyze(new Pixels(1170,540,flat)).screen!=DuelEngine.Screen.UNKNOWN)throw new AssertionError("flat RGB is never disabled ENTRY");assertions++;
        }
        // Preserve the genuine header/HUD, and remove one independent marker.
        int[][] erased={{674,145,833,178,0xff8b744e},{723,435,921,499,0xff9b968b},{723,435,921,499,0xff00ddee},{240,48,344,90,0xff51452c}};
        for(int[] area:erased){
            int[] pixels=actual.argb.clone();for(int y=area[1];y<area[3];y++)java.util.Arrays.fill(pixels,y*1170+area[0],y*1170+area[2],area[4]);
            if(vision.analyze(new Pixels(1170,540,pixels)).screen!=DuelEngine.Screen.UNKNOWN)throw new AssertionError("disabled ENTRY needs genuine warning, button lettering and title markers");assertions++;
        }
        // Derived compression robustness uses the original native HUD separately;
        // it is not independent evidence of an unseen real native raster.
        BufferedImage image=new BufferedImage(1170,540,BufferedImage.TYPE_INT_RGB);image.setRGB(0,0,1170,540,actual.argb,0,1170);
        ByteArrayOutputStream encoded=new ByteArrayOutputStream();ImageIO.write(image,"jpg",encoded);
        BufferedImage decoded=ImageIO.read(new ByteArrayInputStream(encoded.toByteArray()));
        Vision.Result compressed=vision.analyze(new Pixels(1170,540,decoded.getRGB(0,0,1170,540,null,0,1170)),actual,540);
        if(compressed.screen!=DuelEngine.Screen.ENTRY||compressed.ticketState!=TicketState.ZERO)throw new AssertionError("derived compressed disabled ENTRY retains independent zero evidence");assertions++;
        for(String name:new String[]{"main_001.jpg","mode_002.jpg","opponent_010.jpg","team_014.jpg","result_044.jpg","quiz_007.jpg"}){
            if(vision.analyze(load(name)).screen==DuelEngine.Screen.ENTRY)throw new AssertionError("wrong screen cannot match disabled ENTRY: "+name);assertions++;
        }
    }
    public static void main(String[] args) throws Exception {
        Vision vision=new Vision(path -> new FileInputStream(new File("app/src/main/assets",path)));
        check(vision,"entry_empty_v110/actual.png",DuelEngine.Screen.ENTRY,0);
        disabledEntryEvidence(vision);
        loadingWithoutFixedLeague(vision);
        enabledStartEvidence(vision);
        check(vision,"main_001.jpg",DuelEngine.Screen.MAIN,null);
        check(vision,"mode_002.jpg",DuelEngine.Screen.MODE_SELECT,null);
        check(vision,"mode_003.jpg",DuelEngine.Screen.MODE_SELECT,null);
        check(vision,"entry_10_image.png",DuelEngine.Screen.ENTRY,10);
        check(vision,"entry_8_user_4767.png",DuelEngine.Screen.ENTRY,8);
        check(vision,"entry_6_user_4793.png",DuelEngine.Screen.ENTRY,6);
        for(int quality:new int[]{75,90}){
            check(vision,"entry_8_user_4767_q"+quality+".jpg",DuelEngine.Screen.ENTRY,8);
            check(vision,"synthetic_entry_0_q"+quality+".jpg",DuelEngine.Screen.ENTRY,0);
            check(vision,"synthetic_entry_1_q"+quality+".jpg",DuelEngine.Screen.ENTRY,1);
        }
        check(vision,"entry_9_045.jpg",DuelEngine.Screen.ENTRY,9);
        check(vision,"entry_9_046.jpg",DuelEngine.Screen.ENTRY,9);
        check(vision,"entry_9_047.jpg",DuelEngine.Screen.ENTRY,9);
        check(vision,"opponent_010.jpg",DuelEngine.Screen.OPPONENT,null);
        check(vision,"counter_8_47_25.png",DuelEngine.Screen.OPPONENT,null);
        Vision.Result realEightEntry=vision.analyze(load("entry_8_user_4767.png"));
        TicketConsensus stable=new TicketConsensus();DuelEngine entryEngine=new DuelEngine();
        int first=stable.observe(realEightEntry.tickets);
        if(entryEngine.update(realEightEntry.screen,first>=0?first:null,true,10000).action!=DuelEngine.Action.NONE)throw new AssertionError("first reading must wait for confirmation");
        assertions++;
        int second=stable.observe(realEightEntry.tickets);
        if(entryEngine.update(realEightEntry.screen,second>=0?second:null,true,10500).action!=DuelEngine.Action.ENTER)throw new AssertionError("confirmed real8 must proceed to admission");
        assertions++;
        // Exercise the exact service API: classification pixels plus an unscaled top band.
        for(int expected:new int[]{6,8,10}) {
            Pixels nativeFrame=load("ticket_v014/native_"+expected+".jpg");
            int bandHeight=(int)Math.ceil(nativeFrame.height*48.0/540);
            Pixels band=new Pixels(nativeFrame.width,bandHeight,java.util.Arrays.copyOf(nativeFrame.argb,nativeFrame.width*bandHeight));
            Pixels normalized=load(expected==6?"entry_6_user_4793.png":expected==8?"entry_8_user_4767.png":"entry_10_image.png");
            Vision.Result result=vision.analyze(normalized,band,nativeFrame.height);
            if(result.screen!=DuelEngine.Screen.ENTRY || result.ticketState!=TicketState.AVAILABLE)throw new AssertionError("native service path "+expected+" got "+result.screen+" "+result.ticketState);
            assertions++;
            TicketConsensus confirm=new TicketConsensus();DuelEngine engine=new DuelEngine();
            TicketState a=confirm.observeState(result.ticketState);
            if(engine.update(result.screen,a,null,true,10000).action!=DuelEngine.Action.NONE)throw new AssertionError("native first frame must wait");
            assertions++;
            TicketState b=confirm.observeState(result.ticketState);
            if(engine.update(result.screen,b,null,true,10500).action!=DuelEngine.Action.ENTER)throw new AssertionError("native confirmed frame must enter");
            assertions++;
        }
        TicketReader reader=new TicketReader(path -> new FileInputStream(new File("app/src/main/assets",path)));
        Integer realEight=reader.read(load("counter_8_47_25.png"));
        if(!Integer.valueOf(8).equals(realEight))throw new AssertionError("real video 8/6 counter: expected 8, got "+realEight);
        assertions++;
        for(String n:new String[]{"team_014.jpg","team_019.jpg","team_050.jpg"})check(vision,n,DuelEngine.Screen.TEAM,null);
        for(String n:new String[]{"team_start_v018/team_android.png","team_start_v018/team_q75_android.png"})check(vision,n,DuelEngine.Screen.TEAM,null);
        Vision.Result reportedTeam=vision.analyze(load("team_start_v018/team_android.png"));
        if(new DuelEngine().update(reportedTeam.screen,TicketState.UNKNOWN,null,true,10000).action!=DuelEngine.Action.START)throw new AssertionError("reported TEAM must request START without another ticket read");
        assertions++;
        for(String n:new String[]{"loading_027.jpg","loading_029.jpg","loading_051.jpg","loading_055.jpg"})check(vision,n,DuelEngine.Screen.LOADING,null);
        for(String n:new String[]{"battle_035.jpg","battle_039.jpg","battle_057.jpg","battle_063.jpg"})check(vision,n,DuelEngine.Screen.BATTLE,null);
        for(String n:new String[]{"win_041.jpg","win_042.jpg","win_064.jpg","win_066.jpg"})check(vision,n,DuelEngine.Screen.WIN,null);
        check(vision,"win_user_4803.png",DuelEngine.Screen.WIN,null);
        check(vision,"result_044.jpg",DuelEngine.Screen.RESULT,null);
        check(vision,"quiz_007.jpg",DuelEngine.Screen.QUIZ,null);
        check(vision,"goddess_016.jpg",DuelEngine.Screen.UNKNOWN,null);
        check(vision,"goddess_018.jpg",DuelEngine.Screen.UNKNOWN,null);
        for(int i=0;i<=8;i++)check(vision,"synthetic_entry_"+i+".png",DuelEngine.Screen.ENTRY,i);
        for(String n:new String[]{"synthetic_blank_numerator.png","synthetic_missing_context.png","synthetic_garbage_numerator.png"})check(vision,n,DuelEngine.Screen.ENTRY,null);
        check(vision,"synthetic_black.png",DuelEngine.Screen.UNKNOWN,null);
        check(vision,"synthetic_yellow.png",DuelEngine.Screen.UNKNOWN,null);
        System.out.println("PASS VisionTest: "+assertions+" assertions");
    }
}
