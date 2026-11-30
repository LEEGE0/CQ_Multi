import com.cq.duel.core.*;
import java.awt.Graphics2D;
import java.awt.RenderingHints;
import java.awt.image.BufferedImage;
import java.awt.image.ConvolveOp;
import java.awt.image.Kernel;
import java.io.*;
import java.util.*;
import javax.imageio.*;
import javax.imageio.stream.ImageOutputStream;

/** Public-API regressions using supplied screenshots and copied genuine HUD glyphs. */
public final class TicketReaderRegressionTest {
    private static final File FIXTURES=new File("tests/fixtures");
    private static final List<String> failures=new ArrayList<String>();
    private static int assertions;
    private static TicketReader reader;
    private static BufferedImage load(String path) throws IOException {
        BufferedImage image=ImageIO.read(new File(FIXTURES,path));
        if(image==null)throw new IOException("Invalid test image: "+path);
        return image;
    }
    private static Pixels pixels(BufferedImage image) {
        int w=image.getWidth(),h=image.getHeight();
        return new Pixels(w,h,image.getRGB(0,0,w,h,null,0,w));
    }
    private static BufferedImage copy(BufferedImage image) {
        BufferedImage result=new BufferedImage(image.getWidth(),image.getHeight(),BufferedImage.TYPE_INT_RGB);
        Graphics2D g=result.createGraphics();g.drawImage(image,0,0,null);g.dispose();return result;
    }
    private static BufferedImage scale(BufferedImage image,int w,int h) {
        BufferedImage result=new BufferedImage(w,h,BufferedImage.TYPE_INT_RGB);
        Graphics2D g=result.createGraphics();
        g.setRenderingHint(RenderingHints.KEY_INTERPOLATION,RenderingHints.VALUE_INTERPOLATION_BILINEAR);
        g.drawImage(image,0,0,w,h,null);g.dispose();return result;
    }
    private static BufferedImage jpeg(BufferedImage image,float quality) throws IOException {
        ByteArrayOutputStream bytes=new ByteArrayOutputStream();
        ImageWriter writer=ImageIO.getImageWritersByFormatName("jpeg").next();
        try(ImageOutputStream out=ImageIO.createImageOutputStream(bytes)) {
            writer.setOutput(out);ImageWriteParam param=writer.getDefaultWriteParam();
            param.setCompressionMode(ImageWriteParam.MODE_EXPLICIT);param.setCompressionQuality(quality);
            writer.write(null,new IIOImage(copy(image),null,null),param);
        }finally{writer.dispose();}
        return ImageIO.read(new ByteArrayInputStream(bytes.toByteArray()));
    }
    private static BufferedImage brightness(BufferedImage image,double factor) {
        BufferedImage result=copy(image);
        for(int y=0;y<result.getHeight();y++)for(int x=0;x<result.getWidth();x++) {
            int c=result.getRGB(x,y),r=Math.min(255,(int)Math.round((c>>16&255)*factor));
            int g=Math.min(255,(int)Math.round((c>>8&255)*factor)),b=Math.min(255,(int)Math.round((c&255)*factor));
            result.setRGB(x,y,(r<<16)|(g<<8)|b);
        }
        return result;
    }
    private static void expect(String name,BufferedImage image,Integer expected,boolean allowNull) {
        Integer got=reader.read(pixels(image));assertions++;
        if(!Objects.equals(got,expected) && !(allowNull && got==null))
            failures.add(name+": expected "+expected+(allowNull?" or null":"")+", got "+got);
    }
    private static void require(String name,boolean condition) {
        assertions++;if(!condition)failures.add(name);
    }
    private static BufferedImage movedPanel(BufferedImage image,int x,int width,int dx) {
        BufferedImage result=copy(image),panel=copy(image.getSubimage(x,0,width,46));
        Graphics2D g=result.createGraphics();g.setColor(new java.awt.Color(24,24,24));
        g.fillRect(880,0,result.getWidth()-880,46);g.drawImage(panel,x+dx,0,null);g.dispose();return result;
    }
    private static BufferedImage[] genuineGlyphs() throws IOException {
        BufferedImage[] glyphs=new BufferedImage[10];
        for(int d=0;d<=8;d++) {
            BufferedImage image=load("synthetic_entry_"+d+".png");
            int x=d==1?1098:1091,w=d==1?4:11;
            glyphs[d]=copy(image.getSubimage(x,19,w,11));
        }
        glyphs[9]=copy(load("entry_9_045.jpg").getSubimage(990,20,11,11));
        return glyphs;
    }
    private static BufferedImage number(BufferedImage base,BufferedImage[] glyphs,String value) {
        BufferedImage result=copy(base);Graphics2D g=result.createGraphics();
        g.setColor(new java.awt.Color(base.getRGB(1060,25)));g.fillRect(1053,17,50,15);
        int right=1102;
        for(int i=value.length()-1;i>=0;i--) {
            BufferedImage glyph=glyphs[value.charAt(i)-'0'];right-=glyph.getWidth();
            g.drawImage(glyph,right,19,null);right-=2;
        }
        g.dispose();return result;
    }
    private static BufferedImage erase(BufferedImage image,int x,int y,int w,int h) {
        BufferedImage result=copy(image);Graphics2D g=result.createGraphics();
        g.setColor(new java.awt.Color(image.getRGB(1060,25)));g.fillRect(x,y,w,h);g.dispose();return result;
    }
    private static DuelEngine.Action action(TicketConsensus consensus,DuelEngine engine,Integer value,long now) {
        int stable=consensus.observe(value);
        return engine.update(DuelEngine.Screen.ENTRY,stable>=0?stable:null,true,now).action;
    }
    public static void main(String[] args) throws Exception {
        ImageIO.setUseCache(false);
        reader=new TicketReader(path->new FileInputStream(new File("app/src/main/assets",path)));
        for(int count:new int[]{6,8,10}) {
            BufferedImage nativeImage=load("ticket_v014/native_"+count+".jpg");
            expect("native "+count,nativeImage,count,false);
            for(int[] size:new int[][]{{1170,540},{1536,709},{1920,886},{2340,1080}}) {
                BufferedImage resized=scale(nativeImage,size[0],size[1]);
                expect(count+" bilinear "+size[0]+"x"+size[1],resized,count,false);
                expect(count+" JPEG85 "+size[0],jpeg(resized,.85f),count,false);
            }
            expect(count+" native brightness88%",brightness(nativeImage,.88),count,false);
            expect(count+" native brightness108%",brightness(nativeImage,1.08),count,false);
            expect(count+" stress JPEG45",jpeg(nativeImage,.45f),count,true);
            BufferedImage tiny=scale(nativeImage,877,405);
            expect(count+" low-resolution 405",tiny,count,true);
            expect(count+" low-resolution 405 JPEG85",jpeg(tiny,.85f),count,true);
            expect(count+" stress brightness72%",brightness(nativeImage,.72),count,true);
            BufferedImage blur=new ConvolveOp(new Kernel(3,3,new float[]{0,.1f,0,.1f,.6f,.1f,0,.1f,0}),ConvolveOp.EDGE_NO_OP,null).filter(nativeImage,null);
            expect(count+" stress blur",blur,count,true);
        }
        BufferedImage six=load("entry_6_user_4793.png"),eight=load("entry_8_user_4767.png");
        expect("6 moved to right HUD",movedPanel(six,916,149,101),6,false);
        expect("8 moved to centered HUD",movedPanel(eight,1017,150,-101),8,false);
        BufferedImage nativeSix=load("ticket_v014/native_6.jpg");
        // The centered viewport is 16:9; do not stretch its glyphs into the wide HUD font.
        BufferedImage crop=copy(nativeSix.getSubimage(138,0,1260,nativeSix.getHeight()));
        expect("6 centered16:9 native crop",crop,6,false);
        expect("6 centered16:9 1920x1080",scale(crop,1920,1080),6,false);

        BufferedImage base=load("synthetic_entry_0.png");BufferedImage[] glyphs=genuineGlyphs();
        for(int count:new int[]{0,1,2,3,4,5,6,7,8,9,10,11,19,60,66,68,80,88,90,99,100,101,110,999}) {
            BufferedImage image=number(base,glyphs,String.valueOf(count));
            expect("copied-glyph complete "+count,image,count,false);
            if(count==0 || count==1) {
                BufferedImage centered=movedPanel(image,1017,150,-101);
                expect(count+" centered HUD",centered,count,false);
                for(BufferedImage variant:new BufferedImage[]{image,centered,scale(image,1536,709),scale(centered,2340,1080)}) {
                    expect(count+" boundary JPEG90",jpeg(variant,.9f),count,false);
                    expect(count+" boundary JPEG65",jpeg(variant,.65f),count,true);
                    expect(count+" boundary brightness80%",brightness(variant,.8),count,true);
                }
            }
        }
        for(String name:new String[]{"synthetic_blank_numerator.png","synthetic_missing_context.png","synthetic_garbage_numerator.png","synthetic_black.png","synthetic_yellow.png"})
            expect(name,load(name),null,false);
        expect("leading zero count01",number(base,glyphs,"01"),null,false);
        expect("leading zero count00",number(base,glyphs,"00"),null,false);
        BufferedImage hundred=number(base,glyphs,"100"),nines=number(base,glyphs,"999");
        // Deliberately incomplete left glyphs must not silently become a trailing count.
        expect("100 clipped first glyph",erase(hundred,1072,17,2,15),null,false);
        expect("999 clipped first glyph",erase(nines,1065,17,6,15),null,false);
        expect("truncated panel left boundary",erase(hundred,1017,0,65,45),null,false);
        expect("clipped final glyph",erase(nines,1097,17,6,15),null,false);
        expect("clipped denominator",erase(base,1121,17,7,15),null,false);
        BufferedImage conflicting=copy(eight);Graphics2D conflictGraphics=conflicting.createGraphics();
        conflictGraphics.drawImage(base.getSubimage(1017,0,150,46),817,0,null);conflictGraphics.dispose();
        expect("conflicting complete0 and8 ticket panels",conflicting,null,false);

        Integer realSix=reader.read(pixels(nativeSix));
        TicketConsensus consensus=new TicketConsensus();DuelEngine engine=new DuelEngine();
        require("one positive frame must wait",action(consensus,engine,realSix,10000)==DuelEngine.Action.NONE);
        require("two confirmed real6 frames must enter",action(consensus,engine,realSix,10500)==DuelEngine.Action.ENTER);
        consensus=new TicketConsensus();engine=new DuelEngine();
        require("one zero frame must wait",action(consensus,engine,0,10000)==DuelEngine.Action.NONE);
        require("confirmed zero uses future branch",action(consensus,engine,0,10500)==DuelEngine.Action.NO_TICKETS);
        consensus=new TicketConsensus();engine=new DuelEngine();
        require("first6 waits",action(consensus,engine,6,10000)==DuelEngine.Action.NONE);
        require("unreadable frame resets streak",action(consensus,engine,null,10500)==DuelEngine.Action.NONE);
        require("new6 after null waits",action(consensus,engine,6,11000)==DuelEngine.Action.NONE);
        require("changed count waits",action(consensus,engine,8,11500)==DuelEngine.Action.NONE);
        require("stable changed count enters",action(consensus,engine,8,12000)==DuelEngine.Action.ENTER);
        if(!failures.isEmpty()) {
            for(String failure:failures)System.err.println("FAIL: "+failure);
            throw new AssertionError(failures.size()+" / "+assertions+" ticket regression assertions failed");
        }
        System.out.println("PASS TicketReaderRegressionTest: "+assertions+" assertions");
    }
}
