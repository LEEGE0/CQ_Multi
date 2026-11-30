package com.cq.duel.core;

import java.io.DataInputStream;
import java.io.IOException;
import java.io.InputStream;

/** Offline, conservative recognition of the supplied game's normalized screenshots. */
public final class Vision {
    public interface AssetSource { InputStream open(String path) throws IOException; }
    public static final class Result {
        public final DuelEngine.Screen screen;
        /** Optional exact count; admission uses ticketState exclusively. */
        public final Integer tickets;
        public final TicketState ticketState;
        public final double confidence;
        /** Positive enabled-START evidence, meaningful only in verified TEAM context. */
        public final boolean startButtonVisible;
        Result(DuelEngine.Screen screen,Integer tickets,double confidence) {
            this(screen,tickets,TicketState.UNKNOWN,confidence);
        }
        Result(DuelEngine.Screen screen,Integer tickets,TicketState ticketState,double confidence) {
            this(screen,tickets,ticketState,confidence,false);
        }
        Result(DuelEngine.Screen screen,Integer tickets,TicketState ticketState,double confidence,boolean startButtonVisible) {
            this.screen=screen;this.tickets=tickets;this.ticketState=ticketState;this.confidence=confidence;
            this.startButtonVisible=startButtonVisible;
        }
    }
    private final Template[] templates;
    private final TicketReader ticketReader;

    public Vision(AssetSource source) throws IOException {
        try(DataInputStream in=new DataInputStream(source.open("vision/screens.bin"))) {
            if(in.readInt()!=0x43515631)throw new IOException("Unsupported vision asset");
            int count=in.readInt();
            if(count<1 || count>64)throw new IOException("Invalid template count");
            templates=new Template[count];
            for(int n=0;n<count;n++) {
                DuelEngine.Screen screen;
                String label=in.readUTF();
                boolean zeroOnly="ENTRY_DISABLED".equals(label);
                try { screen=zeroOnly?DuelEngine.Screen.ENTRY:DuelEngine.Screen.valueOf(label); }
                catch(IllegalArgumentException e) {throw new IOException("Invalid screen",e);}
                int size=in.readInt();
                if(size<1 || size>8)throw new IOException("Invalid patch count");
                Patch[] patches=new Patch[size];
                for(int i=0;i<size;i++)patches[i]=new Patch(in);
                templates[n]=new Template(screen,patches,zeroOnly);
            }
        }
        ticketReader=new TicketReader(source);
    }

    public Result analyze(Pixels pixels) {
        return analyze(pixels,pixels,pixels==null?0:pixels.height);
    }
    /** Classify normalized pixels, but read tickets from the unscaled native HUD. */
    public Result analyze(Pixels pixels,Pixels nativeTicketBand,int screenHeight) {
        if(pixels==null || pixels.width!=1170 || pixels.height!=540 || pixels.argb==null || pixels.argb.length!=1170*540)
            return new Result(DuelEngine.Screen.UNKNOWN,null,0);
        double loading=blackLoadingError(pixels);
        if(loading<=1)return new Result(DuelEngine.Screen.LOADING,null,confidence(loading));
        Template winner=null;
        double best=Double.POSITIVE_INFINITY,runner=Double.POSITIVE_INFINITY;
        for(Template template:templates) {
            double score=template.score(pixels);
            // A victory title overlays an otherwise unchanged battle HUD.
            if(template.screen==DuelEngine.Screen.WIN && score<=1)
                return new Result(DuelEngine.Screen.WIN,null,confidence(score));
            if(score<best) {runner=best;best=score;winner=template;}
            else if(score<runner)runner=score;
        }
        if(winner==null || best>1 || runner-best<.08)
            return new Result(DuelEngine.Screen.UNKNOWN,null,0);
        if(winner.screen==DuelEngine.Screen.RESULT){
            ResultButtons.State buttons=ResultButtons.classify(pixels);
            if(buttons==ResultButtons.State.EMPTY){
                // The sole enabled result action proves the empty-result layout.
                // A clearly positive HUD contradicts it; an unreadable HUD does
                // not add a new quantity-reading requirement to village return.
                if(ticketReader.observeBand(nativeTicketBand,screenHeight).state==TicketState.AVAILABLE)
                    return new Result(DuelEngine.Screen.RESULT_WAIT,null,confidence(best));
                return new Result(DuelEngine.Screen.RESULT_EMPTY,null,TicketState.ZERO,confidence(best));
            }
            if(buttons==ResultButtons.State.WAIT)
                return new Result(DuelEngine.Screen.RESULT_WAIT,null,confidence(best));
        }
        if(winner.screen==DuelEngine.Screen.ENTRY) {
            TicketReader.Observation found=ticketReader.observeBand(nativeTicketBand,screenHeight);
            // Disabled-entry chrome is useful only with independent explicit zero
            // HUD evidence. An unreadable or contradictory count stays UNKNOWN.
            if(winner.zeroOnly&&found.state!=TicketState.ZERO)
                return new Result(DuelEngine.Screen.UNKNOWN,null,0);
            return new Result(winner.screen,found.count,found.state,confidence(best));
        }
        return new Result(winner.screen,null,TicketState.UNKNOWN,confidence(best),
            winner.screen==DuelEngine.Screen.TEAM&&enabledStart(pixels));
    }
    private double blackLoadingError(Pixels image) {
        int dark=0,total=0;
        // This upper field remains black even as loading portraits arrive.
        // The lower left field does not, and the league title varies by rank.
        for(int y=45;y<95;y+=4)for(int x=450;x<550;x+=4) {
            if(brightness(image.argb[y*image.width+x])<35)dark++;
            total++;
        }
        if(dark<total*.90)return Double.POSITIVE_INFINITY;
        for(Template template:templates)if(template.screen==DuelEngine.Screen.LOADING&&template.patches.length>=2) {
            // The bundled loading asset ends with the invariant VS lettering.
            // A plain black or blank capture cannot match this positive marker.
            Patch mark=template.patches[template.patches.length-1];
            double error=mark.score(image)/mark.limit;
            if(error<=1)return error;
        }
        return Double.POSITIVE_INFINITY;
    }
    private static boolean enabledStart(Pixels image) {
        int cyan=0,total=0;
        // The template already checks the league dialog and START lettering.
        // Its independent enabled color rejects a grey/dim button with the same text.
        for(int y=466;y<504;y++)for(int x=834;x<950;x++) {
            int c=image.argb[y*image.width+x],r=c>>16&255,g=c>>8&255,b=c&255;
            if(g>120&&b>120&&g>r*1.25&&b>r*1.25)cyan++;
            total++;
        }
        return cyan>=total*.55;
    }
    private static double confidence(double error) {return Math.max(0,Math.min(1,1-error*.5));}

    private static final class Template {
        final DuelEngine.Screen screen;
        final Patch[] patches;
        final boolean zeroOnly;
        Template(DuelEngine.Screen screen,Patch[] patches,boolean zeroOnly){this.screen=screen;this.patches=patches;this.zeroOnly=zeroOnly;}
        double score(Pixels image) {
            double sum=0;
            for(Patch patch:patches) {
                double error=patch.score(image)/patch.limit;
                if(error>1)return Double.POSITIVE_INFINITY;
                sum+=error;
            }
            return sum/patches.length;
        }
    }
    private static boolean white(int color) {
        int r=color>>16&255,g=color>>8&255,b=color&255;
        return Math.min(r,Math.min(g,b))>170 && Math.max(r,Math.max(g,b))-Math.min(r,Math.min(g,b))<90;
    }
    private static boolean yellow(int color) {
        int r=color>>16&255,g=color>>8&255,b=color&255;
        return r>155 && g>110 && b<165 && r>b*1.3;
    }
    private static int brightness(int color) {
        return ((color>>16&255)*3+(color>>8&255)*6+(color&255))/10;
    }
    private static int difference(int a,int b) {
        return Math.abs((a>>16&255)-(b>>16&255))+Math.abs((a>>8&255)-(b>>8&255))+Math.abs((a&255)-(b&255));
    }
    private static final class Patch {
        final int x,y,w,h,mode;
        final double limit;
        final int[] rgb;
        final boolean[] ink,selected;
        final int inkCount,selectedCount;
        Patch(DataInputStream in) throws IOException {
            x=in.readInt();y=in.readInt();w=in.readInt();h=in.readInt();mode=in.readInt();limit=in.readFloat();
            if(w<1 || h<1 || w>600 || h>400 || x<0 || y<0 || x+w>1170 || y+h>540 || mode<0 || mode>3 || limit<=0)
                throw new IOException("Invalid screen patch");
            rgb=new int[w*h];ink=new boolean[rgb.length];selected=new boolean[rgb.length];
            int max=0;
            for(int i=0;i<rgb.length;i++){rgb[i]=in.readInt();max=Math.max(max,brightness(rgb[i]));}
            int count=0;
            for(int i=0;i<rgb.length;i++) {
                ink[i]=mode==2?brightness(rgb[i])>max*.45:mode==3?yellow(rgb[i]):white(rgb[i]);
                if(ink[i])count++;
            }
            inkCount=count;
            int points=0;
            for(int py=0;py<h;py++)for(int px=0;px<w;px++) {
                int i=py*w+px;
                if(mode==3) {
                    selected[i]=ink[i];
                    if(!selected[i] && brightness(rgb[i])<85) {
                        for(int yy=Math.max(0,py-2);yy<=Math.min(h-1,py+2) && !selected[i];yy++)
                            for(int xx=Math.max(0,px-2);xx<=Math.min(w-1,px+2);xx++)
                                if(ink[yy*w+xx]){selected[i]=true;break;}
                    }
                } else selected[i]=py%2==0 && px%2==0;
                if(selected[i])points++;
            }
            selectedCount=points;
        }
        double score(Pixels image) {
            double best=1;
            // The loading title slides right as the heroes arrive.
            for(int dy=-2;dy<=2;dy++)for(int dx=-2;dx<=(mode==2?48:2);dx++) {
                int ox=x+dx,oy=y+dy;
                if(ox<0 || oy<0 || ox+w>image.width || oy+h>image.height)continue;
                double error;
                if(mode==1 || mode==2) {
                    int maximum=0;
                    if(mode==2) {
                        for(int py=0;py<h;py++)for(int px=0;px<w;px++)maximum=Math.max(maximum,brightness(image.argb[(oy+py)*image.width+ox+px]));
                        if(maximum<25)continue;
                    }
                    int actual=0,intersection=0;
                    for(int py=0;py<h;py++)for(int px=0;px<w;px++) {
                        int color=image.argb[(oy+py)*image.width+ox+px];
                        boolean isInk=mode==2?brightness(color)>maximum*.45:white(color);
                        if(isInk){actual++;if(ink[py*w+px])intersection++;}
                    }
                    error=actual+inkCount==0?1:1-2.0*intersection/(actual+inkCount);
                } else if(mode==3) {
                    int matched=0,positive=0,negative=0;
                    long foreground=0,outline=0;
                    for(int py=0;py<h;py++)for(int px=0;px<w;px++) {
                        int i=py*w+px;
                        if(!selected[i])continue;
                        int color=image.argb[(oy+py)*image.width+ox+px];
                        if(ink[i]) {positive++;foreground+=brightness(color);if(yellow(color))matched++;}
                        else {negative++;outline+=brightness(color);}
                    }
                    // Gold letter coverage survives the victory glow. Its dark contour
                    // must still contrast with the letters, rejecting a flat gold image.
                    error=positive==0 || negative==0 || foreground/(double)positive-outline/(double)negative<25
                        ?1:1-matched/(double)positive;
                } else {
                    long delta=0;
                    for(int py=0;py<h;py++)for(int px=0;px<w;px++) {
                        int i=py*w+px;
                        if(selected[i])delta+=difference(rgb[i],image.argb[(oy+py)*image.width+ox+px]);
                    }
                    error=selectedCount==0?1:delta/(765.0*selectedCount);
                }
                best=Math.min(best,error);
            }
            return best;
        }
    }
}
