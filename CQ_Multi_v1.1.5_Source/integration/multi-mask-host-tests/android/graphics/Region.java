package android.graphics;
import java.awt.Rectangle;
import java.awt.geom.Area;

/** Exact integer region boundary backed by JDK Area, including disjoint pieces and holes. */
public final class Region {
    public enum Op { DIFFERENCE,INTERSECT,UNION }
    private final Area area;
    public boolean failOnRead,failOnCopy,failOnOp;
    public Region(){area=new Area();}
    public Region(Rect rect){area=rectangle(rect);}
    public Region(Region other){if(other.failOnCopy)throw new IllegalStateException("copy region");area=new Area(other.area);failOnOp=other.failOnOp;}
    private static Area rectangle(Rect r){return r.isEmpty()?new Area():new Area(new Rectangle(r.left,r.top,r.width(),r.height()));}
    public boolean isEmpty(){if(failOnRead)throw new IllegalStateException("read region");return area.isEmpty();}
    public boolean op(Rect rect,Op op){return apply(rectangle(rect),op);}
    public boolean op(Region other,Op op){if(other.failOnOp)throw new IllegalStateException("other region operation");return apply(other.area,op);}
    private boolean apply(Area other,Op op){if(failOnOp)throw new IllegalStateException("region operation");if(op==Op.INTERSECT)area.intersect(other);else if(op==Op.UNION)area.add(other);else area.subtract(other);return !area.isEmpty();}
    public boolean contains(int x,int y){return area.contains(x+.5,y+.5);}
    public Rect getBounds(){Rectangle r=area.getBounds();return new Rect(r.x,r.y,r.x+r.width,r.y+r.height);}
    @Override public boolean equals(Object other){if(!(other instanceof Region))return false;Area delta=new Area(area);delta.exclusiveOr(((Region)other).area);return delta.isEmpty();}
    @Override public int hashCode(){return getBounds().hashCode();}
}
