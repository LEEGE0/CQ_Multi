import com.cq.duel.core.*;
/** Explicit interior targets, deliberately smaller than each visible clickable button. */
public final class MenuTargetsTest {
    private static int assertions;
    private static void check(boolean value,String label){if(!value)throw new AssertionError(label);assertions++;}
    private static void inside(DuelEngine.Action action,float x,float y){
        TapTarget t=MenuTargets.forAction(action);
        check(t!=null,"mapped target "+action);
        check(t.left<x&&x<t.right&&t.top<y&&y<t.bottom,"original known point stays inside "+action);
        check(t.right-t.left>=10&&t.bottom-t.top>=10,"nonzero random area "+action);
    }
    public static void main(String[] args){
        inside(DuelEngine.Action.OPEN_MODE,409,319);inside(DuelEngine.Action.OPEN_DUEL,315,282);
        inside(DuelEngine.Action.ENTER,820,468);inside(DuelEngine.Action.READY,820,468);
        inside(DuelEngine.Action.START,890,486);inside(DuelEngine.Action.NEXT,691,457);
        inside(DuelEngine.Action.RETURN_VILLAGE,480,452);
        for(DuelEngine.Action a:new DuelEngine.Action[]{DuelEngine.Action.NONE,DuelEngine.Action.COMBAT,DuelEngine.Action.QUIZ,DuelEngine.Action.NO_TICKETS})check(MenuTargets.forAction(a)==null,"no invented target "+a);
        TapTarget town=MenuTargets.forAction(DuelEngine.Action.RETURN_VILLAGE),next=MenuTargets.forAction(DuelEngine.Action.NEXT);
        check(town.right<next.left,"return target cannot reach disabled next button");
        check(town.left>=397&&town.right<=556&&town.top>=429&&town.bottom<=476,"return target lies inside supplied result's green button");
        check(next.left>=608&&next.right<=781&&next.top>=429&&next.bottom<=476,"next target lies inside enabled normal result button");
        System.out.println("PASS MenuTargetsTest: "+assertions+" assertions");
    }
}
