package com.cq.popo;

import com.cq.popo.core.Action;
import com.cq.popo.core.Controller;
import com.cq.popo.core.Observation;

/** The configured IDs must retain old choices and route new choices to their own row. */
public final class StageSettingsTest {
    private static int checks;
    private static Class<?> choices;
    private static void check(boolean ok,String why){checks++;if(!ok)throw new AssertionError(why);}
    private static int count()throws Exception{return choices==null?3:choices.getField("COUNT").getInt(null);}
    private static String name(int id)throws Exception{return choices==null?Controller.stageName(id):(String)choices.getMethod("name",int.class).invoke(null,id);}
    private static int row(int id)throws Exception{return choices==null?id:(Integer)choices.getMethod("coreStage",int.class).invoke(null,id);}
    public static void main(String[] args)throws Exception{
        try{choices=Class.forName("com.cq.popo.ChallengeStages");}catch(ClassNotFoundException missing){}
        String[] names={"석벽과 성문","준엄한 정원","웅장한 황실","혼란한 동부 삼국 · 첩첩산중","혼란한 동부 삼국 · 아수라장","혼란한 동부 삼국 · 능곡지변"};
        int[] rows={1,2,3,1,2,3};
        check(count()==names.length,"settings must expose the three existing and three requested stage choices");
        for(int id=1;id<=names.length;id++){
            check(names[id-1].equals(name(id)),"choice "+id+" preserves its exact user-facing label");
            Controller core=new Controller();core.setTargetStage(row(id));core.start();
            Observation menu=new Observation(Observation.Screen.STAGE);menu.width=768;menu.height=355;
            for(int n=1;n<=3;n++)menu.at("stage"+n,200,70+50*n);
            menu.at("boost",500,300).at("prepare",600,300).flag("boostOn");
            Action select=core.next(100000,menu);
            check(select.kind==Action.Kind.TAP&&select.target.equals("stage"+rows[id-1])&&select.y==70+50*rows[id-1],"choice "+id+" reaches its own actual Controller stage row");
            menu.flag("stage"+rows[id-1]);Action prepare=core.next(101000,menu);
            check(prepare.kind==Action.Kind.TAP&&prepare.target.equals("prepare"),"choice "+id+" prepares only after its row is selected");
        }
        System.out.println("PASS StageSettingsTest "+checks+" checks; six choices through the unchanged original Controller");
    }
}
