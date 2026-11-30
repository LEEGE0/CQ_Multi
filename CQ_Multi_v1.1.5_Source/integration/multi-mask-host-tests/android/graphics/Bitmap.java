package android.graphics;
import java.util.ArrayList;
import java.util.List;

/** Pixel storage plus ownership instrumentation; masking stays in the production host method. */
public final class Bitmap {
    public enum Config { ARGB_8888 }
    public static final List<Bitmap> allocations=new ArrayList<>();
    public static boolean nullNextCopy,failNextCopy;
    public final int width,height;
    public final boolean mutable;
    private final int[] pixels;
    public boolean recycled;
    public int copies,recycles;
    public Bitmap(int w,int h){this(w,h,false);}
    private Bitmap(int w,int h,boolean mutable){width=w;height=h;this.mutable=mutable;pixels=new int[w*h];for(int i=0;i<pixels.length;i++)pixels[i]=0xff000000|(i*37+0x124578)&0xffffff;allocations.add(this);}
    private void usable(){if(recycled)throw new IllegalStateException("recycled bitmap");}
    public Bitmap copy(Config config,boolean mutable){usable();copies++;if(failNextCopy){failNextCopy=false;throw new IllegalStateException("copy bitmap");}if(nullNextCopy){nullNextCopy=false;return null;}Bitmap out=new Bitmap(width,height,mutable);System.arraycopy(pixels,0,out.pixels,0,pixels.length);return out;}
    public int getPixel(int x,int y){usable();return pixels[y*width+x];}
    public void setPixel(int x,int y,int color){usable();if(!mutable)throw new IllegalStateException("immutable bitmap");pixels[y*width+x]=color;}
    public void recycle(){if(recycled)throw new AssertionError("double recycle");recycled=true;recycles++;}
}
