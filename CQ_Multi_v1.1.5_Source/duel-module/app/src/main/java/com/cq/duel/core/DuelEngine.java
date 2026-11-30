package com.cq.duel.core;

/** A screen-driven controller. A ticket is checked only before a NEW admission. */
public final class DuelEngine {
    public enum Screen { UNKNOWN, MAIN, MODE_SELECT, ENTRY, OPPONENT, TEAM, LOADING, BATTLE, WIN, RESULT, RESULT_EMPTY, RESULT_WAIT, QUIZ }
    public enum Action { NONE, OPEN_MODE, OPEN_DUEL, ENTER, READY, START, NEXT, RETURN_VILLAGE, COMBAT, QUIZ, NO_TICKETS }
    public static final class Decision {
        public final Action action;
        public final String status;
        Decision(Action action, String status) { this.action=action; this.status=status; }
    }
    private Action lastMenu=Action.NONE;
    private long lastMenuAt=-100000;
    private int ticketsBeforeAdmission=-1;
    private boolean pendingAdmission, chargedAdmission;
    private boolean combatActive;
    private volatile boolean villageReturnPending;
    public Decision update(Screen screen, Integer tickets, boolean allowed, long now) {
        return update(screen,TicketState.fromCount(tickets),tickets,allowed,now);
    }
    public Decision update(Screen screen,TicketState ticketState,Integer optionalCount,boolean allowed,long now) {
        if(ticketState==null)ticketState=TicketState.UNKNOWN;
        if(TicketState.fromCount(optionalCount)!=ticketState)optionalCount=null;
        if (!allowed) return new Decision(Action.NONE,"선택한 게임의 가로 화면을 기다리는 중");
        // Recognition gaps do not mean that a started battle has ended.
        // Clear intent on recognized exits before ticket/cooldown early returns.
        if(villageReturnPending)combatActive=false;
        else if(screen==Screen.LOADING || screen==Screen.BATTLE)combatActive=true;
        else if(screen!=Screen.UNKNOWN && screen!=Screen.WIN)combatActive=false;
        if(villageReturnPending&&screen!=Screen.RESULT_EMPTY){
            if(screen==Screen.QUIZ)return new Decision(Action.QUIZ,"퀴즈 소스 연결 대기");
            if(screen==Screen.MAIN)return new Decision(Action.NO_TICKETS,"마을 귀환 확인 · 티켓 0개 분기 소스 연결 대기");
            return new Decision(Action.NONE,"티켓 0개 · 마을 귀환 확인 중");
        }
        Action a;
        String status;
        switch(screen) {
            case MAIN: a=Action.OPEN_MODE; status="결투 메뉴 열기"; break;
            case MODE_SELECT: a=Action.OPEN_DUEL; status="왼쪽 결투장 선택"; break;
            case ENTRY:
                if(ticketState==TicketState.UNKNOWN) return new Decision(Action.NONE,"티켓 유무 재확인 중");
                if(pendingAdmission && (ticketState==TicketState.ZERO || (optionalCount!=null && ticketsBeforeAdmission>=0 && optionalCount<ticketsBeforeAdmission)))chargedAdmission=true;
                if(chargedAdmission)return new Decision(Action.NONE,"티켓 사용 확인 · 상대 표시 대기");
                if(lastMenu==Action.ENTER && now-lastMenuAt<2200) return new Decision(Action.NONE,"입장 처리 확인 중");
                if(ticketState==TicketState.ZERO) return new Decision(Action.NO_TICKETS,"티켓 0개 · 다른 분기 소스 연결 대기");
                a=Action.ENTER; status="티켓 있음 · 결투 입장"; break;
            case OPPONENT: pendingAdmission=false;chargedAdmission=false;a=Action.READY; status="선택된 상대와 결투 준비"; break;
            case TEAM: a=Action.START; status="미리 설정된 편성으로 시작"; break;
            case LOADING: return new Decision(Action.COMBAT,"로딩 · 두 지점 터치 중");
            case BATTLE: return new Decision(Action.COMBAT,"전투 · 두 지점 터치 중");
            case QUIZ: return new Decision(Action.QUIZ,"퀴즈 소스 연결 대기");
            case WIN: return new Decision(combatActive?Action.COMBAT:Action.NONE,combatActive?"승리 연출 · 결과창까지 터치 유지":"승리 연출 · 결과창 대기");
            case RESULT: pendingAdmission=false;chargedAdmission=false;a=Action.NEXT; status="다음 경기 준비"; break;
            case RESULT_EMPTY:
                pendingAdmission=false;chargedAdmission=false;ticketsBeforeAdmission=-1;villageReturnPending=true;
                a=Action.RETURN_VILLAGE;status="티켓 0개 · 마을 귀환";break;
            case RESULT_WAIT: return new Decision(Action.NONE,"결과 버튼 상태 재확인 중");
            default: return new Decision(combatActive?Action.COMBAT:Action.NONE,combatActive?"전투 화면 변화 · 두 지점 터치 유지":"화면 재확인 중");
        }
        if(a==lastMenu && now-lastMenuAt<2200) return new Decision(Action.NONE,"화면 전환 확인 중");
        if(a==Action.ENTER){
            if(!pendingAdmission || optionalCount!=null)ticketsBeforeAdmission=optionalCount==null?-1:optionalCount;
            pendingAdmission=true;
        }
        if(a==Action.OPEN_MODE||a==Action.OPEN_DUEL){pendingAdmission=false;chargedAdmission=false;}
        lastMenu=a; lastMenuAt=now;
        return new Decision(a,status);
    }
    public void endCombat(){combatActive=false;}
    public boolean returningToVillage(){return villageReturnPending;}
    public void reset(){ lastMenu=Action.NONE;lastMenuAt=-100000;pendingAdmission=false;chargedAdmission=false;ticketsBeforeAdmission=-1;combatActive=false;villageReturnPending=false; }
}
