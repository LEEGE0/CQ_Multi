package android.graphics;
public final class Canvas {
    public static boolean failNextDraw;
    private final Bitmap bitmap;
    public Canvas(Bitmap bitmap){this.bitmap=bitmap;}
    public void drawRect(Rect rect,Paint paint){
        if(failNextDraw){failNextDraw=false;throw new IllegalStateException("canvas draw");}
        for(int y=Math.max(0,rect.top);y<Math.min(bitmap.height,rect.bottom);y++)for(int x=Math.max(0,rect.left);x<Math.min(bitmap.width,rect.right);x++)bitmap.setPixel(x,y,paint.color);
    }
}
