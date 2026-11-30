package android.graphics;
public final class Matrix {
    private float[] values={1,0,0,0,1,0,0,0,1};
    public void setValues(float[] v){values=v.clone();}
    public void mapPoints(float[] p){for(int i=0;i<p.length;i+=2){float x=p[i],y=p[i+1];p[i]=x*values[0]+y*values[1]+values[2];p[i+1]=x*values[3]+y*values[4]+values[5];}}
}
