package android.widget;
public final class LinearLayout {
    public int visibility=8,x,y,width,height;
    public int getVisibility(){return visibility;}public int getWidth(){return width;}public int getHeight(){return height;}
    public void getLocationOnScreen(int[] out){out[0]=x;out[1]=y;}
}
