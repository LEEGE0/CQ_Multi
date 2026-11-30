package android.graphics;
import java.util.ArrayList;
public final class Path {
 public final ArrayList<float[]> points=new ArrayList<>();
 public Path(){}public Path(Path p){for(float[] v:p.points)points.add(v.clone());}
 public void moveTo(float x,float y){points.add(new float[]{x,y});}public void lineTo(float x,float y){points.add(new float[]{x,y});}
 public boolean isEmpty(){return points.isEmpty();}
 public void offset(float x,float y){for(float[] p:points){p[0]+=x;p[1]+=y;}}
 public void transform(Matrix m,Path out){for(float[] point:points){float[] copy=point.clone();m.mapPoints(copy);out.points.add(copy);}}
 public void computeBounds(RectF r,boolean exact){r.left=r.top=Float.POSITIVE_INFINITY;r.right=r.bottom=Float.NEGATIVE_INFINITY;for(float[] p:points){r.left=Math.min(r.left,p[0]);r.top=Math.min(r.top,p[1]);r.right=Math.max(r.right,p[0]);r.bottom=Math.max(r.bottom,p[1]);}}
}
