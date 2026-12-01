package android.os;
public final class SystemClock {
    private static long now=10000;
    public static long uptimeMillis(){return now;}
    public static void set(long value){now=value;}
}
