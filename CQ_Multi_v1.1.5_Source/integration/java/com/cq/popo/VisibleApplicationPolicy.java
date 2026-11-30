package com.cq.popo;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
/** Admission boundary for a package already identified by a visible APPLICATION root. */
final class VisibleApplicationPolicy {
 private VisibleApplicationPolicy(){}
 static boolean manualApplication(String pkg,PackageManager packages){
  if(!GameWindowPolicy.manualPackage(pkg))return false;
  try{ApplicationInfo info=packages.getApplicationInfo(pkg,0);return (info.flags&(ApplicationInfo.FLAG_SYSTEM|ApplicationInfo.FLAG_UPDATED_SYSTEM_APP))==0;}
  catch(PackageManager.NameNotFoundException unavailable){
   // Accessibility already supplied this visible APPLICATION identity; package visibility
   // filtering is not evidence that its user-selected window is a system application.
   return true;
  }
 }
}
