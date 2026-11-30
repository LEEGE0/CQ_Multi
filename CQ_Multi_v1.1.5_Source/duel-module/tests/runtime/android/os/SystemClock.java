package android.os;
/** Deterministic uptime shared by the runtime test handlers. */
public final class SystemClock {
    private static long now;
    public static long uptimeMillis(){return now;}
    public static void reset(){now=0;}
    public static void setUptimeMillis(long value){if(value<now)throw new IllegalArgumentException("backwards clock");now=value;}
    public static void advanceTo(long value){setUptimeMillis(value);}
}
