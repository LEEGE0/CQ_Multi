package android.accessibilityservice;
import android.graphics.Path;
import java.util.ArrayList;
public class GestureDescription {
 public final ArrayList<StrokeDescription> strokes=new ArrayList<>();
 public static class StrokeDescription {public final Path path;public final long start,duration;public StrokeDescription(Path p,long s,long d){path=p;start=s;duration=d;}}
 public static class Builder {private final GestureDescription g=new GestureDescription();public Builder addStroke(StrokeDescription s){g.strokes.add(s);return this;}public GestureDescription build(){return g;}}
}
