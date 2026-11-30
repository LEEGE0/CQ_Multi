package android.content.pm;
public abstract class PackageManager {
 public static class NameNotFoundException extends Exception {public NameNotFoundException(String name){super(name);}}
 public abstract ApplicationInfo getApplicationInfo(String pkg,int flags)throws NameNotFoundException;
}
