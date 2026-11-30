package android.graphics;
/** Android Rect boundary shared by real geometry and capture adapters. */
public class Rect {
 public int left,top,right,bottom;
 public Rect(){}public Rect(int l,int t,int r,int b){set(l,t,r,b);}public Rect(Rect r){this(r.left,r.top,r.right,r.bottom);}
 public void set(int l,int t,int r,int b){left=l;top=t;right=r;bottom=b;}
 public int width(){return right-left;}public int height(){return bottom-top;}public boolean isEmpty(){return left>=right||top>=bottom;}
 public boolean contains(int x,int y){return x>=left&&x<right&&y>=top&&y<bottom;}
 public boolean intersect(Rect r){return intersect(r.left,r.top,r.right,r.bottom);}
 public boolean intersect(int l,int t,int r,int b){if(left<r&&l<right&&top<b&&t<bottom){left=Math.max(left,l);top=Math.max(top,t);right=Math.min(right,r);bottom=Math.min(bottom,b);return true;}return false;}
 @Override public boolean equals(Object o){if(!(o instanceof Rect))return false;Rect r=(Rect)o;return left==r.left&&top==r.top&&right==r.right&&bottom==r.bottom;}
 @Override public int hashCode(){return left*31+top*7+right*3+bottom;}
 @Override public String toString(){return left+","+top+","+right+","+bottom;}
}
