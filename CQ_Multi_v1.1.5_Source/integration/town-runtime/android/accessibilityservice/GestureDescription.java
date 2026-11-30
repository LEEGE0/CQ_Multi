package android.accessibilityservice;
import android.graphics.Path;
import java.util.ArrayList;
public final class GestureDescription {
    public final ArrayList<StrokeDescription> strokes=new ArrayList<StrokeDescription>();
    public static final class StrokeDescription {public final Path path;public final long start,duration;public StrokeDescription(Path p,long s,long d){path=p;start=s;duration=d;}}
    public static final class Builder {private final GestureDescription g=new GestureDescription();public Builder addStroke(StrokeDescription s){g.strokes.add(s);return this;}public GestureDescription build(){return g;}}
}
