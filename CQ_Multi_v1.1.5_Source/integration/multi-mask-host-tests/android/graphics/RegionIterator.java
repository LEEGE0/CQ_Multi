package android.graphics;
/** Emits exact horizontal runs; Android may coalesce these into taller rectangles. */
public final class RegionIterator {
    public static boolean failNext;
    private final Region region;
    private final Rect bounds;
    private int x,y;
    public RegionIterator(Region source){region=new Region(source);bounds=source.getBounds();x=bounds.left;y=bounds.top;}
    public boolean next(Rect out){
        if(failNext){failNext=false;throw new IllegalStateException("iterate mask");}
        while(y<bounds.bottom){
            while(x<bounds.right&&!region.contains(x,y))x++;
            if(x<bounds.right){int left=x;while(x<bounds.right&&region.contains(x,y))x++;out.set(left,y,x,y+1);return true;}
            y++;x=bounds.left;
        }
        return false;
    }
}
