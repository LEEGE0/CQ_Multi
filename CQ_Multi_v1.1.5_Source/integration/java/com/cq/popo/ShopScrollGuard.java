package com.cq.popo;

import com.cq.popo.core.Action;
import com.cq.popo.core.Controller;
import com.cq.popo.core.Observation;
import com.cq.popo.core.RgbImage;

/** Per-pane evidence for merchant swipes. Delivery is not proof that a card moved. */
final class ShopScrollGuard {
    static final String RETRY="상품목록 이동 재확인 중 · 자동 재시도";
    private static final long CAPTURE_GAP_MS=15000;
    private long captureDeadline;
    private Action awaiting;
    private Sample source;
    private long sourceAt;
    private enum Probe { SCAN, REVERSE, RETURN, CONFIRM }
    private Probe awaitingKind=Probe.SCAN,probeKind=Probe.SCAN;
    private Action override,probeAction;
    private Sample candidate,edgeProof;
    private boolean candidateForward,proofForward;
    private int recovery,returnCorrections;
    private Action coreAction;
    private int[] corePixels;
    private long coreSignature;

    /** Fixed-size grayscale card sample; no screenshot or growing history is retained. */
    static final class Sample {
        static final int COLS=160,ROWS=48;
        final int[] gray;
        final int width,height;
        final float offset;
        Sample(int[] gray,int width,int height,float offset){this.gray=gray;this.width=width;this.height=height;this.offset=offset;}
        boolean compatible(Sample other){return other!=null&&width==other.width&&height==other.height&&offset==other.offset;}
        double error(Sample other,int shift,int band){
            long total=0;int count=0;
            // Ignore fixed panel borders; compare only the overlapping card contents.
            for(int y=band*ROWS/4;y<(band+1)*ROWS/4;y++)for(int x=6;x<COLS-6;x++){
                int previous=x+shift;if(previous<6||previous>=COLS-6)continue;
                total+=Math.abs(gray[y*COLS+previous]-other.gray[y*COLS+x]);count++;
            }
            return count==0?255:(double)total/count;
        }
        boolean stable(Sample next){
            if(!compatible(next))return false;
            for(int band=0;band<4;band++)if(error(next,0,band)>6)return false;
            return true;
        }
        boolean translated(Sample next,boolean forward){return displacement(next,forward,3)>0;}
        private int displacement(Sample next,boolean forward,int minimum){
            if(!compatible(next)||stable(next))return 0;
            // A shared displacement across three image bands rejects isolated
            // text/icon animation, purchase highlights and unrelated screen changes.
            int direction=forward?1:-1;
            for(int delta=minimum;delta<=100;delta++){
                int shift=delta*direction,agree=0;
                for(int band=0;band<4;band++){
                    double zero=error(next,0,band),moved=error(next,shift,band);
                    if(zero>10&&moved<14&&moved<zero*.55)agree++;
                }
                if(agree>=3)return delta;
            }
            return 0;
        }
    }
    static Sample capture(RgbImage image,float offset){
        int[] pixels=new int[Sample.COLS*Sample.ROWS];
        for(int y=0;y<Sample.ROWS;y++)for(int x=0;x<Sample.COLS;x++){
            int px=Math.round(image.width*(.54f+.44f*x/(Sample.COLS-1))-offset);
            int py=Math.round(image.height*(.225f+.365f*y/(Sample.ROWS-1)));
            px=Math.max(0,Math.min(image.width-1,px));py=Math.max(0,Math.min(image.height-1,py));
            int rgb=image.pixels[py*image.width+px];
            pixels[y*Sample.COLS+x]=(((rgb>>16)&255)*77+((rgb>>8)&255)*150+(rgb&255)*29)>>8;
        }
        return new Sample(pixels,image.width,image.height,offset);
    }
    private void clearCore(){coreAction=null;corePixels=null;}
    private void cancelCore(Controller controller){if(coreAction!=null)controller.onActionCancelled(coreAction);clearCore();}
    void reset(Controller controller){cancelCore(controller);interrupt();recovery=0;}
    /** Revoke endpoint authorization, but defer the original rail reconciliation
     * until the next fresh SHOP. An away probe may already have moved the cards. */
    void interrupt(){awaiting=null;source=null;candidate=null;edgeProof=null;override=null;probeAction=null;captureDeadline=0;returnCorrections=0;}
    /** A discarded capture is read-only. Keep delivered work briefly, but do not
     * let repeated slow frames renew its authority indefinitely. */
    void deferCapture(long now){if(captureDeadline==0&&(awaiting!=null||candidate!=null||edgeProof!=null||coreAction!=null))captureDeadline=now+CAPTURE_GAP_MS;}
    void cancelled(Action action){if(action==coreAction)clearCore();}
    /** Exact original Controller.sameRail contract, read-only. This does not
     * classify movement: it only ensures the original core will clear ignored
     * product slots rather than increment its stable-boundary counter. */
    private boolean coreChanged(Observation observation){
        int[] next=observation.railPixels;
        if(corePixels==null||next==null||corePixels.length!=next.length)return coreSignature!=observation.railSignature;
        long sum=0;int changed=0;
        for(int i=0;i<next.length;i++){int delta=Math.abs(corePixels[i]-next[i]);sum+=delta;if(delta>18)changed++;}
        return sum>=3L*next.length||changed>=.025*next.length;
    }
    private String resume(Controller controller,Observation observation,String details){
        // Keep railMoved through a coherent helper exit/interruption. The actual
        // original next() then sees its own changed rail and clears ignored.
        if(coreAction!=null&&coreChanged(observation)){clearCore();return "evidence=core-rail-changed"+details;}
        cancelCore(controller);return "evidence=unverified-probe"+details;
    }
    private Action probe(Probe kind,Sample sample){
        probeKind=kind;
        float left=sample.width*.73f,right=sample.width*.91f,y=sample.height*.36f;
        boolean forward=kind==Probe.REVERSE?!candidateForward:candidateForward;
        probeAction=Action.swipe(forward?right:left,y,forward?left:right,y,RETRY);
        return probeAction;
    }
    Action override(){return override;}
    /** Called only after the existing source-age and post-input settle fences. */
    String beforeNext(Controller controller,Observation observation,Sample sample,long capturedAt,long now){
        override=null;
        if(observation.screen!=Observation.Screen.SHOP){interrupt();return null;}
        if(captureDeadline!=0){boolean expired=now>captureDeadline;captureDeadline=0;if(expired)interrupt();}
        if(awaiting==null)return coreAction==null?null:resume(controller,observation," reason=interrupted offset="+(sample==null?"none":sample.offset));
        Action previous=awaiting;Sample before=source;long age=capturedAt-sourceAt;Probe kind=awaitingKind;
        awaiting=null;source=null;
        boolean forward=previous.x2<previous.x;
        boolean moved=age>0&&(kind==Probe.RETURN&&returnCorrections>0?before.displacement(sample,forward,1)>0:before.translated(sample,forward)),stable=age>0&&before.stable(sample);
        String details=" forward="+forward+" age="+age+" offset="+before.offset+" probe="+kind;
        if(kind!=Probe.SCAN){
            // Probe actions never advance Controller. Every phase requires fresh,
            // coherent card evidence; a callback or old motion cannot prove an edge.
            if(kind==Probe.REVERSE&&moved&&candidate!=null){override=probe(Probe.RETURN,sample);return "evidence=reverse-translation"+details;}
            if(kind==Probe.RETURN&&moved&&candidate!=null&&candidate.stable(sample)){
                override=probe(Probe.CONFIRM,sample);return "evidence=returned-to-candidate"+details;
            }
            if(kind==Probe.RETURN&&moved&&candidate!=null&&returnCorrections<2){
                int prior=candidate.displacement(before,!candidateForward,1),remaining=candidate.displacement(sample,!candidateForward,1);
                // A short return may be corrected only while it demonstrably
                // approaches the candidate from the original side. Overshoot,
                // unrelated changes and a stalled correction return to the core.
                if(remaining>0&&prior>remaining){returnCorrections++;override=probe(Probe.RETURN,sample);return "evidence=corrective-return"+details+" remaining="+remaining+" attempt="+returnCorrections;}
            }
            if(kind==Probe.CONFIRM&&stable&&candidate!=null&&candidate.stable(sample)){
                if(coreChanged(observation))clearCore();else cancelCore(controller);
                edgeProof=candidate;proofForward=candidateForward;candidate=null;recovery=0;return "evidence=verified-endpoint"+details;
            }
            candidate=null;edgeProof=null;recovery=recovery%3+1;
            return resume(controller,observation,details);
        }
        if(coreChanged(observation)){clearCore();candidate=null;edgeProof=null;recovery=0;return (moved?"evidence=translation":"evidence=core-rail-changed")+details;}
        // Neither the initial left reset nor a later right stop may use
        // repeated missed drags as an endpoint. Verify both directions alike.
        if(stable&&edgeProof!=null&&proofForward==forward&&edgeProof.stable(sample)){clearCore();return "evidence=verified-stable-end"+details;}
        edgeProof=null;
        if(stable){candidate=sample;candidateForward=forward;returnCorrections=0;override=probe(Probe.REVERSE,sample);return "evidence=candidate-end"+details;}
        candidate=null;recovery=recovery%3+1;
        cancelCore(controller);return "evidence=unverified"+details;
    }
    static final class Drag {
        final float x,y,x2,y2;final int duration,settle;final boolean recovery;final Probe kind;
        Drag(float x,float y,float x2,float y2,int duration,int settle,boolean recovery,Probe kind){this.x=x;this.y=y;this.x2=x2;this.y2=y2;this.duration=duration;this.settle=settle;this.recovery=recovery;this.kind=kind;}
    }
    Drag plan(Action action,Observation observation,Sample sample,float width,float height){
        if(observation.screen!=Observation.Screen.SHOP||sample==null||action.kind!=Action.Kind.SWIPE)return null;
        if(action==probeAction)return new Drag(action.x,action.y,action.x2,action.y2,900,1500,true,probeKind);
        coreAction=action;corePixels=observation.railPixels==null?null:observation.railPixels.clone();coreSignature=observation.railSignature;
        if(recovery==0)return new Drag(action.x,action.y,action.x2,action.y2,action.duration,action.delay,false,Probe.SCAN);
        float start=recovery==1?.94f:recovery==2?.92f:.90f,end=recovery==1?.71f:recovery==2?.73f:.74f;
        float lane=recovery==1?.36f:recovery==2?.52f:.28f;
        int duration=recovery==1?900:recovery==2?1200:650;
        boolean forward=action.x2<action.x;
        return new Drag(width*(forward?start:end),height*lane,width*(forward?end:start),height*lane,duration,1500,true,Probe.SCAN);
    }
    boolean helper(Drag drag){return drag!=null&&drag.kind!=Probe.SCAN;}
    void delivered(Action action,Sample sample,long capturedAt,Drag drag){
        if(sample==null||action.kind!=Action.Kind.SWIPE)return;
        awaiting=action;source=sample;sourceAt=capturedAt;awaitingKind=drag.kind;
    }
}
