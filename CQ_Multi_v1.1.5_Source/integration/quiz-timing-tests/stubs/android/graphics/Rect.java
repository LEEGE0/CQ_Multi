package android.graphics;
public final class Rect {
    public int left,top,right,bottom;
    public Rect(){this(0,0,0,0);}public Rect(int l,int t,int r,int b){left=l;top=t;right=r;bottom=b;}
    public Rect(Rect r){this(r.left,r.top,r.right,r.bottom);}
    public int width(){return right-left;}public int height(){return bottom-top;}public boolean isEmpty(){return width()<=0||height()<=0;}
    @Override public boolean equals(Object o){if(!(o instanceof Rect))return false;Rect r=(Rect)o;return left==r.left&&top==r.top&&right==r.right&&bottom==r.bottom;}
    @Override public int hashCode(){return left*31+top*17+right*7+bottom;}
}
