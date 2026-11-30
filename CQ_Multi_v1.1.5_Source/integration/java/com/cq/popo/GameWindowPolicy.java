package com.cq.popo;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/** Package identity comes only from Android window roots, never from screenshots. */
public final class GameWindowPolicy {
    public static final String CQ_PACKAGE="com.nhnent.SKQUEST";
    private GameWindowPolicy(){}
    public static int clampPanelAxis(int position,int displaySize,int panelSize){return Math.max(0,Math.min(position,Math.max(0,displaySize-panelSize)));}
    public static boolean gamePackage(String name){return CQ_PACKAGE.equals(name);}
    public static boolean manualPackage(String name){
        return name!=null&&!name.isEmpty()&&!"android".equals(name)&&!name.startsWith("com.android.")&&
                !"com.cq.popo.multi".equals(name)&&!name.toLowerCase(java.util.Locale.ROOT).contains("launcher");
    }
    public static final class Candidate {
        public final String packageName;
        public final int id,left,top,right,bottom,layer;
        public final boolean userApproved;
        public Candidate(String name,int id,int left,int top,int right,int bottom,int layer){
            this(name,id,left,top,right,bottom,layer,false);
        }
        public Candidate(String name,int id,int left,int top,int right,int bottom,int layer,boolean userApproved){
            packageName=name;this.id=id;this.left=left;this.top=top;this.right=right;this.bottom=bottom;this.layer=layer;this.userApproved=userApproved;
        }
        public boolean valid(){return (gamePackage(packageName)||(userApproved&&manualPackage(packageName)))&&id>=0&&(long)right-left>=2&&bottom>top;}
        public boolean matches(String name,int windowId){return id==windowId&&packageName.equals(name);}
    }
    public static final class Cover {
        public final int id,layer,left,top,right,bottom;
        public final boolean ownOverlay;
        public Cover(int id,int layer,int left,int top,int right,int bottom,boolean ownOverlay){
            this.id=id;this.layer=layer;this.left=left;this.top=top;this.right=right;this.bottom=bottom;this.ownOverlay=ownOverlay;
        }
    }
    /** Higher windows covering any content pixel revoke this slot, regardless of focus. */
    public static boolean unobscured(Candidate selected,int left,int top,int right,int bottom,List<Cover> windows){
        for(Cover other:windows){
            if(other.id==selected.id||other.layer<=selected.layer||other.ownOverlay)continue;
            if(left<other.right&&other.left<right&&top<other.bottom&&other.top<bottom)return false;
        }
        return true;
    }
    /** Both focused and nonfocused APPLICATION windows are admitted by the caller. */
    public static List<Candidate> candidates(List<Candidate> windows){
        List<Candidate> answer=new ArrayList<>();
        for(Candidate next:windows){
            if(!next.valid())continue;
            boolean duplicate=false;
            for(Candidate old:answer)if(old.id==next.id){duplicate=true;break;}
            if(!duplicate)answer.add(next);
        }
        Collections.sort(answer,new Comparator<Candidate>(){
            public int compare(Candidate a,Candidate b){int y=Integer.compare(a.top,b.top);return y!=0?y:Integer.compare(a.left,b.left);}
        });
        return answer;
    }
    public static List<Candidate> automaticCandidates(List<Candidate> windows){
        List<Candidate> known=new ArrayList<>();for(Candidate window:windows)if(gamePackage(window.packageName))known.add(window);return candidates(known);
    }
    /** A missing selected identity stays missing; another window is never substituted. */
    public static Candidate selected(List<Candidate> windows,String name,int id){
        for(Candidate next:windows)if(next.valid()&&next.matches(name,id))return next;
        return null;
    }
    public static String position(Candidate selected,List<Candidate> windows){
        if(selected==null)return "창 미연결";
        for(Candidate other:windows)if(other.id!=selected.id){
            int dx=(selected.left+selected.right)-(other.left+other.right);
            int dy=(selected.top+selected.bottom)-(other.top+other.bottom);
            return Math.abs(dx)>Math.abs(dy)?(dx<0?"왼쪽":"오른쪽"):(dy<0?"위쪽":"아래쪽");
        }
        return "게임 창";
    }
}
