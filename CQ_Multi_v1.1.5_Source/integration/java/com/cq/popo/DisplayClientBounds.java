package com.cq.popo;

import android.graphics.Rect;
import java.util.List;

/** Supplements service-context insets with explicitly identified visible system bars. */
public final class DisplayClientBounds {
    private DisplayClientBounds(){}

    public static final class Bar {
        private final int type;
        private final String title;
        private final Rect bounds;
        public Bar(int type,CharSequence title,Rect bounds){
            this.type=type;this.title=title==null?"":title.toString();
            this.bounds=bounds==null?new Rect():new Rect(bounds);
        }
    }

    /**
     * Keep task/root/metrics clipping, then exclude observed named bar strips.
     * A title is not sufficient by itself: the strip must span this client's
     * corresponding edge and be thinner than a quarter of the task's short side.
     * Broad status/shade windows and partial floating controls remain occlusions.
     */
    public static Rect applicationBounds(Rect task,Rect root,Rect metricsClient,List<Bar> bars){
        Rect client=PaneGeometry.applicationBounds(task,root,metricsClient);
        if(client.isEmpty()||bars==null)return client;
        // Resolve perpendicular bars in either input order: navigation can own
        // the corner omitted from the status window's horizontal bounds.
        for(int pass=0;pass<4;pass++){
            Rect before=new Rect(client);
            for(Bar bar:bars){
                if(bar==null||bar.type!=3||bar.bounds.isEmpty())continue; // TYPE_SYSTEM
                Rect edge=bar.bounds;
                boolean status="StatusBar".equals(bar.title),navigation=navigationTitle(bar.title);
                if(!status&&!navigation)continue;
                int shortSide=Math.min(task.width(),task.height());
                if((long)edge.height()*4<shortSide&&edge.left<=client.left&&edge.right>=client.right){
                    if(edge.top<=client.top&&edge.bottom>client.top&&edge.bottom<client.bottom)client.top=edge.bottom;
                    else if(navigation&&edge.bottom>=client.bottom&&edge.top<client.bottom&&edge.top>client.top)client.bottom=edge.top;
                }
                if(navigation&&(long)edge.width()*4<shortSide&&edge.top<=client.top&&edge.bottom>=client.bottom){
                    if(edge.left<=client.left&&edge.right>client.left&&edge.right<client.right)client.left=edge.right;
                    else if(edge.right>=client.right&&edge.left<client.right&&edge.left>client.left)client.right=edge.left;
                }
            }
            if(client.equals(before))break;
        }
        return client;
    }
    private static boolean navigationTitle(String title){
        if(!title.startsWith("NavigationBar"))return false;
        for(int i="NavigationBar".length();i<title.length();i++)if(title.charAt(i)<'0'||title.charAt(i)>'9')return false;
        return true;
    }
}
