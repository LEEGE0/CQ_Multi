package android.content;
/** Compile-time boundary required by the untouched Duel Config preference API. */
public interface SharedPreferences {
    String getString(String key,String fallback);
    int getInt(String key,int fallback);
    Editor edit();
    interface Editor {
        Editor putString(String key,String value);
        Editor putInt(String key,int value);
        void apply();
    }
}
