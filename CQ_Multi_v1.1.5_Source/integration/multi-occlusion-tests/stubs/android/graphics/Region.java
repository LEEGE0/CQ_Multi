package android.graphics;

import java.awt.Rectangle;
import java.awt.geom.Area;

/** Test boundary: JDK Area implements Region's exact integer rectangular pieces. */
public final class Region {
    public enum Op { DIFFERENCE,INTERSECT,UNION }
    private final Area shape;
    // Fault injection belongs only to this Android boundary, never production.
    public boolean failOnRead,failOnCopy,failOnOp;
    public Region(){shape=new Area();}
    public Region(int left,int top,int right,int bottom){shape=area(new Rect(left,top,right,bottom));}
    public Region(Rect source){shape=area(source);}
    public Region(Region source){
        if(source.failOnCopy)throw new IllegalStateException("unreadable region copy");
        shape=new Area(source.shape);failOnOp=source.failOnOp;
    }
    private static Area area(Rect bounds){
        return bounds.isEmpty()?new Area():new Area(new Rectangle(bounds.left,bounds.top,bounds.right-bounds.left,bounds.bottom-bounds.top));
    }
    public boolean isEmpty(){if(failOnRead)throw new IllegalStateException("unreadable region");return shape.isEmpty();}
    public boolean op(Rect bounds,Op operation){
        if(failOnOp)throw new IllegalStateException("unreadable region intersection");
        Area rectangle=area(bounds);
        if(operation==Op.INTERSECT)shape.intersect(rectangle);
        else if(operation==Op.UNION)shape.add(rectangle);
        else shape.subtract(rectangle);
        return !shape.isEmpty();
    }
    public boolean op(Region other,Op operation){
        if(failOnOp||other.failOnOp)throw new IllegalStateException("unreadable region operation");
        if(operation==Op.INTERSECT)shape.intersect(other.shape);
        else if(operation==Op.UNION)shape.add(other.shape);
        else shape.subtract(other.shape);
        return !shape.isEmpty();
    }
    public boolean contains(int x,int y){return shape.contains(x+.5,y+.5);}
    public Rect getBounds(){Rectangle r=shape.getBounds();return new Rect(r.x,r.y,r.x+r.width,r.y+r.height);}
    @Override public boolean equals(Object value){
        if(!(value instanceof Region))return false;
        Area difference=new Area(shape);difference.exclusiveOr(((Region)value).shape);return difference.isEmpty();
    }
    @Override public int hashCode(){return getBounds().hashCode();}
}
