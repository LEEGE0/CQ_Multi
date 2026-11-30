package android.graphics;

/** Integer, half-open Android rectangle boundary used by the portable harness. */
public final class Rect {
    public int left,top,right,bottom;
    public Rect(){this(0,0,0,0);}
    public Rect(int left,int top,int right,int bottom){this.left=left;this.top=top;this.right=right;this.bottom=bottom;}
    public Rect(Rect source){this(source.left,source.top,source.right,source.bottom);}
    public int width(){return right-left;}
    public int height(){return bottom-top;}
    public boolean isEmpty(){return left>=right||top>=bottom;}
    public static boolean intersects(Rect a,Rect b){return a.left<b.right&&b.left<a.right&&a.top<b.bottom&&b.top<a.bottom;}
    @Override public boolean equals(Object value){
        if(!(value instanceof Rect))return false;Rect other=(Rect)value;
        return left==other.left&&top==other.top&&right==other.right&&bottom==other.bottom;
    }
    @Override public int hashCode(){return ((left*31+top)*31+right)*31+bottom;}
}
