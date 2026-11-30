package com.cq.popo;
import android.content.pm.*;
import java.util.*;
public final class VisibleApplicationPolicyTest {
 static int assertions;
 static void check(boolean condition,String label){assertions++;if(!condition)throw new AssertionError(label);}
 static final class Packages extends PackageManager {
  int queries;Integer flags;
  public ApplicationInfo getApplicationInfo(String pkg,int ignored)throws NameNotFoundException{queries++;if(flags==null)throw new NameNotFoundException(pkg);ApplicationInfo value=new ApplicationInfo();value.flags=flags;return value;}
 }
 public static void main(String[] args){
  Packages packages=new Packages();String clone="com.example.visiblecqclone";
  check(VisibleApplicationPolicy.manualApplication(clone,packages),"visible unknown APPLICATION remains selectable when PackageManager visibility throws NameNotFoundException");
  check(packages.queries==1,"production PackageManager boundary actually queried");
  GameWindowPolicy.Candidate candidate=new GameWindowPolicy.Candidate(clone,8,0,0,709,750,2);
  check(GameWindowPolicy.automaticCandidates(Collections.singletonList(candidate)).isEmpty(),"metadata-unavailable unknown package never auto-binds");
  check(!candidate.valid(),"explicit approval remains required for unknown identity");
  packages.flags=ApplicationInfo.FLAG_SYSTEM;check(!VisibleApplicationPolicy.manualApplication(clone,packages),"known system flag rejected");
  packages.flags=ApplicationInfo.FLAG_UPDATED_SYSTEM_APP;check(!VisibleApplicationPolicy.manualApplication(clone,packages),"updated system flag rejected");
  packages.flags=ApplicationInfo.FLAG_SYSTEM;check(!VisibleApplicationPolicy.manualApplication(GameWindowPolicy.CQ_PACKAGE,packages),"available system flag is rejected even for a known package");
  packages.flags=0;check(VisibleApplicationPolicy.manualApplication(clone,packages),"visible user application admitted for manual selection");
  int before=packages.queries;
  for(String excluded:new String[]{"android","com.android.settings","com.cq.popo.multi","com.vendor.launcher"})check(!VisibleApplicationPolicy.manualApplication(excluded,packages),"excluded package "+excluded);
  check(packages.queries==before,"excluded identities need no metadata query");
  System.out.println("VisibleApplicationPolicyTest: "+assertions+" assertions passed");
 }
}
