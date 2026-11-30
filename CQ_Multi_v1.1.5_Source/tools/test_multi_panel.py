#!/usr/bin/env python3
"""Run the production close-panel body against Android window/dialog boundaries."""
from pathlib import Path
import os, shutil, subprocess

root = Path(__file__).resolve().parents[1]
source = (root/'integration/java/com/cq/popo/MultiService.java').read_text()
signature = 'public void closePanel()'
assert signature in source, 'The overlay has no close action; closing the Activity leaves it visible'
start = source.index(signature)
opening = source.index('{', start)
depth, end = 1, opening + 1
while depth:
    depth += (source[end] == '{') - (source[end] == '}')
    end += 1
method = source[start:end]
dismiss_listener = next(line.strip() for line in source.splitlines() if 'dialog.setOnDismissListener' in line)
out = root/'build/multi-panel-tests'
out.mkdir(parents=True, exist_ok=True)
harness = r'''
public final class PanelCloseTest {
    static int checks;
    static void check(boolean ok,String message){checks++;if(!ok)throw new AssertionError(message);}
    static class Rect { boolean empty=true; }
    static class SystemClock { static long uptimeMillis(){return 1000;} }
    static class View {}
    static class Dialog {
        int dismissals; java.util.function.Consumer<Dialog> listener;
        void setOnDismissListener(java.util.function.Consumer<Dialog> value){listener=value;}
        void dismiss(){dismissals++;}
        void deliverDismiss(){if(listener!=null)listener.accept(this);}
    }
    static class Windows {
        int removals; boolean detached;
        void removeView(View v){removals++;if(detached)throw new IllegalArgumentException("already detached");}
    }
    View panel=new View(),expandedContent=new View(),panelHandle=new View(),collapseButton=new View();
    Object panelParams=new Object();
    Object[] labels=new Object[2],runButtons=new Object[2],duelButtons=new Object[2],compactRunButtons=new Object[2];
    Rect overlaySnapshot=new Rect();
    Dialog bindingDialog;
    boolean bindingDialogOpen,firstRunning=true,secondRunning=true,stoppedBeforeRemoval;
    long inputBlockedUntil=Long.MAX_VALUE;
    int panelWindowId=90;
    Windows wm=new Windows();
    int stops;
    void stopAll(){stops++;firstRunning=false;secondRunning=false;stoppedBeforeRemoval=wm.removals==0;}
    void bindDialog(Dialog dialog){bindingDialog=dialog;bindingDialogOpen=true;inputBlockedUntil=Long.MAX_VALUE;
        // PRODUCTION_DISMISS_LISTENER
    }
    // PRODUCTION_METHOD
    void checkClosed(){
        check(!firstRunning&&!secondRunning,"close stops both game routes");
        check(stoppedBeforeRemoval,"stop both routes before hiding their controls");
        check(panel==null&&expandedContent==null&&panelParams==null,"removed panel can be created again");
        check(labels==null&&runButtons==null&&duelButtons==null&&compactRunButtons==null,"late refresh cannot mutate detached controls");
        check(overlaySnapshot.empty,"hidden panel no longer blocks game inputs");
        check(panelWindowId==-1,"closing revokes the detached panel window identity");
        check(inputBlockedUntil==1350,"closing a binding dialog cannot leave inputs blocked forever on reopen");
    }
    public static void main(String[] args){
        PanelCloseTest live=new PanelCloseTest();
        Dialog dialog=new Dialog();live.bindDialog(dialog);
        live.closePanel();live.checkClosed();
        check(live.wm.removals==1,"remove Android overlay window");
        check(dialog.dismissals==1&&!live.bindingDialogOpen&&live.bindingDialog==null,"close binding dialog too");
        dialog.deliverDismiss();check(live.inputBlockedUntil==1350,"queued dismissal leaves finite deadline after close");
        Dialog reopened=new Dialog();live.bindDialog(reopened);dialog.deliverDismiss();
        check(live.bindingDialog==reopened&&live.bindingDialogOpen&&live.inputBlockedUntil==Long.MAX_VALUE,"old dismissal cannot unblock a new dialog");
        live.closePanel();check(live.wm.removals==1,"repeat close does not remove twice");
        PanelCloseTest detached=new PanelCloseTest();detached.wm.detached=true;
        detached.closePanel();detached.checkClosed();
        System.out.println("PanelCloseTest PASS "+checks+" checks");
    }
}
'''.replace('// PRODUCTION_METHOD', method).replace('// PRODUCTION_DISMISS_LISTENER', dismiss_listener)
(out/'PanelCloseTest.java').write_text(harness)
java = Path(shutil.which('java')).resolve()
env = dict(os.environ)
lib = java.parent.parent/'lib'
env['LD_LIBRARY_PATH'] = os.pathsep.join((str(lib),str(lib/'server'),env.get('LD_LIBRARY_PATH','')))
subprocess.run([str(java),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-d',str(out),str(out/'PanelCloseTest.java')],check=True,env=env)
subprocess.run([str(java),'-cp',str(out),'PanelCloseTest'],check=True,env=env)
