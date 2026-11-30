package android.graphics;
import java.util.ArrayList;
/** Narrow straight-path boundary with Skia's nonfinite bounds reset. */
public final class Path {
    private final ArrayList<float[]> points=new ArrayList<>();
    public Path(){}
    public Path(Path other){for(float[] p:other.points)points.add(p.clone());}
    public void moveTo(float x,float y){points.add(new float[]{x,y});}
    public void lineTo(float x,float y){if(points.isEmpty())moveTo(0,0);points.add(new float[]{x,y});}
    public boolean isEmpty(){return points.isEmpty();}
    public void offset(float x,float y){for(float[] p:points){p[0]+=x;p[1]+=y;}}
    public void transform(Matrix matrix,Path out){for(float[] p:points){float[] copy=p.clone();matrix.mapPoints(copy);out.points.add(copy);}}
    public void computeBounds(RectF out,boolean exact){
        out.left=out.top=out.right=out.bottom=0;if(points.isEmpty())return;
        float l=Float.POSITIVE_INFINITY,t=l,r=Float.NEGATIVE_INFINITY,b=r;
        for(float[] p:points){if(!Float.isFinite(p[0])||!Float.isFinite(p[1]))return;l=Math.min(l,p[0]);r=Math.max(r,p[0]);t=Math.min(t,p[1]);b=Math.max(b,p[1]);}
        out.left=l;out.top=t;out.right=r;out.bottom=b;
    }
}
