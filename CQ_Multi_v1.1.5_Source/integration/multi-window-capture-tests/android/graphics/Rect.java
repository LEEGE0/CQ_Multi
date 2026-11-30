package android.graphics;
/** Mutable Android boundary only; production discovery/crop/policy methods remain real. */
public final class Rect {
    public int left,top,right,bottom;
    public Rect(){this(0,0,0,0);}
    public Rect(int l,int t,int r,int b){set(l,t,r,b);}
    public Rect(Rect other){this(other.left,other.top,other.right,other.bottom);}
    public void set(int l,int t,int r,int b){left=l;top=t;right=r;bottom=b;}
    public void set(Rect other){set(other.left,other.top,other.right,other.bottom);}
    public void setEmpty(){set(0,0,0,0);}
    public int width(){return right-left;}
    public int height(){return bottom-top;}
    public boolean isEmpty(){return width()<=0||height()<=0;}
    public boolean contains(int x,int y){return !isEmpty()&&x>=left&&x<right&&y>=top&&y<bottom;}
    public boolean contains(Rect other){return !isEmpty()&&left<=other.left&&top<=other.top&&right>=other.right&&bottom>=other.bottom;}
    public static boolean intersects(Rect a,Rect b){return a.left<b.right&&b.left<a.right&&a.top<b.bottom&&b.top<a.bottom;}
    public boolean intersect(Rect other){return intersect(other.left,other.top,other.right,other.bottom);}
    public boolean intersect(int l,int t,int r,int b){
        if(left<r&&l<right&&top<b&&t<bottom){set(Math.max(left,l),Math.max(top,t),Math.min(right,r),Math.min(bottom,b));return true;}
        return false;
    }
    @Override public boolean equals(Object value){if(!(value instanceof Rect))return false;Rect other=(Rect)value;return left==other.left&&top==other.top&&right==other.right&&bottom==other.bottom;}
    @Override public int hashCode(){return left+31*top+961*right+29791*bottom;}
}
