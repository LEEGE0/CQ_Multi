package android.graphics;
public final class Matrix {
 private float[] m={1,0,0,0,1,0,0,0,1};
 public void setValues(float[] v){m=v.clone();}
 public void mapPoints(float[] points){for(int i=0;i<points.length;i+=2){float x=points[i],y=points[i+1];points[i]=x*m[0]+y*m[1]+m[2];points[i+1]=x*m[3]+y*m[4]+m[5];}}
}
