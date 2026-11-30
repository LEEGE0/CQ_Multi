package com.cq.duel.core;

/** Combat authorization is independent from screenshot age. */
public final class CombatInputGate {
    public enum Foreground { GAME, OTHER, UNKNOWN }
    private boolean running,confirmedGame,armed;
    private Foreground latest=Foreground.UNKNOWN;
    private int width,height;
    private long observationEpoch,combatEpoch;

    public synchronized void begin(){
        stop();
        running=true;
    }
    public synchronized void stop(){
        observationEpoch++;combatEpoch++;
        running=false;
        confirmedGame=false;
        armed=false;
        latest=Foreground.UNKNOWN;
        width=0;
        height=0;
    }
    public synchronized void observeForeground(Foreground value){
        observationEpoch++;
        latest=value;
        if(value==Foreground.GAME)confirmedGame=true;
        else if(value==Foreground.OTHER){
            confirmedGame=false;
            combatEpoch++;
            armed=false;
        }
    }
    public synchronized long observationEpoch(){return observationEpoch;}
    public synchronized boolean observeForeground(long expectedEpoch,Foreground value){
        if(expectedEpoch!=observationEpoch)return false;
        observeForeground(value);
        return true;
    }
    public synchronized boolean updateGeometry(int width,int height){
        boolean changed=this.width!=width||this.height!=height;
        this.width=width;
        this.height=height;
        if(changed||!landscape()){combatEpoch++;armed=false;}
        return changed;
    }
    public synchronized boolean arm(DuelEngine.Screen scene){
        if((scene==DuelEngine.Screen.LOADING||scene==DuelEngine.Screen.BATTLE)&&running&&confirmedGame&&landscape()){combatEpoch++;armed=true;}
        return armed;
    }
    /** A delivered START release authorizes input without waiting for another capture. */
    public synchronized boolean armAfterStart(){
        if(running&&confirmedGame&&landscape()){if(!armed)combatEpoch++;armed=true;}
        return armed;
    }
    /** Safety/result revocation must win over a delayed START completion. */
    public synchronized boolean armAfterStart(long expectedEpoch){
        return combatEpoch==expectedEpoch&&armAfterStart();
    }
    public synchronized long combatEpoch(){return combatEpoch;}
    /** Loading confirmation starts input; unknown transitions preserve it only once armed. */
    public synchronized void observeScene(DuelEngine.Screen scene,long now){
        if(scene==DuelEngine.Screen.LOADING||scene==DuelEngine.Screen.BATTLE)arm(scene);
        else if(scene!=DuelEngine.Screen.UNKNOWN&&scene!=DuelEngine.Screen.WIN)endCombat();
    }
    public synchronized void endCombat(){combatEpoch++;armed=false;}
    public synchronized boolean combatAllowed(){return running&&armed&&confirmedGame&&landscape();}
    public synchronized boolean mayObserveGame(){return running&&confirmedGame;}
    public synchronized boolean commandsAllowed(){return running&&latest==Foreground.GAME&&landscape();}
    public synchronized boolean armed(){return armed;}
    private boolean landscape(){return height>0&&width>height;}
}
