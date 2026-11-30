package android.graphics;
public final class Rect {
 public int left,top,right,bottom;public Rect(){}public Rect(int l,int t,int r,int b){left=l;top=t;right=r;bottom=b;}public Rect(Rect r){this(r.left,r.top,r.right,r.bottom);}
 public int width(){return right-left;}public int height(){return bottom-top;}public boolean isEmpty(){return left>=right||top>=bottom;}
 public boolean intersect(Rect r){int l=Math.max(left,r.left),t=Math.max(top,r.top),rr=Math.min(right,r.right),b=Math.min(bottom,r.bottom);if(l>=rr||t>=b)return false;left=l;top=t;right=rr;bottom=b;return true;}
 @Override public boolean equals(Object o){if(!(o instanceof Rect))return false;Rect r=(Rect)o;return left==r.left&&top==r.top&&right==r.right&&bottom==r.bottom;}
 @Override public int hashCode(){return left+31*top+961*right+29791*bottom;}
}
