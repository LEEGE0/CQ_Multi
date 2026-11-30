package android.graphics;

/** Half-open integer Android boundary; no host policy is implemented here. */
public final class Rect {
    public int left,top,right,bottom;
    public Rect(){this(0,0,0,0);}
    public Rect(int l,int t,int r,int b){set(l,t,r,b);}
    public Rect(Rect r){this(r.left,r.top,r.right,r.bottom);}
    public void set(int l,int t,int r,int b){left=l;top=t;right=r;bottom=b;}
    public void set(Rect r){set(r.left,r.top,r.right,r.bottom);}
    public int width(){return right-left;}
    public int height(){return bottom-top;}
    public boolean isEmpty(){return left>=right||top>=bottom;}
    public void offset(int dx,int dy){left+=dx;right+=dx;top+=dy;bottom+=dy;}
    @Override public boolean equals(Object o){if(!(o instanceof Rect))return false;Rect r=(Rect)o;return left==r.left&&top==r.top&&right==r.right&&bottom==r.bottom;}
    @Override public int hashCode(){return ((left*31+top)*31+right)*31+bottom;}
    @Override public String toString(){return "Rect("+left+","+top+","+right+","+bottom+")";}
}
