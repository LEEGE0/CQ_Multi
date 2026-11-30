#!/usr/bin/env python3
"""Execute archived v2.1.1 capture() to reproduce its missing-callback latch.

Default intentionally fails the desired recovery assertion. --expect-stall is a
green evidence check of the archived failure, separate from production regressions.
Android screenshot delivery is withheld by the boundary double; this does not
claim a measured Android callback-loss frequency.
"""
import argparse,hashlib
from reproduce_town_stall import Smali,Obj,SERVICE,LEGACY

class CaptureVM(Smali):
    def __init__(self):
        super().__init__()
        self.screenshots=[];self.game=True
        self.service.update(processing=False,worker=Obj('worker'),wm=Obj('wm'),panel=None)
    def call(self,cls,name,args):
        if cls==SERVICE and name=='gameBounds':return Obj('rect',left=0,top=0,right=args[1],bottom=args[2])
        return super().call(cls,name,args)
    def boundary(self,cls,name,args):
        if cls==SERVICE and name=='getSystemService':return Obj(args[1])
        if cls=='Landroid/os/PowerManager;' and name=='isInteractive':return True
        if cls=='Landroid/app/KeyguardManager;' and name=='isKeyguardLocked':return False
        if cls=='Lcom/cq/popo/PopoDuelBridge;' and name=='acceptsHost':return self.game
        if cls=='Landroid/view/WindowManager;' and name=='getDefaultDisplay':return Obj('display')
        if cls=='Landroid/view/Display;' and name=='getRealMetrics':args[1].update(widthPixels=1000,heightPixels=500);return None
        if cls==SERVICE and name=='takeScreenshot':self.screenshots.append(args[3]);return None
        return super().boundary(cls,name,args)

p=argparse.ArgumentParser(description=__doc__)
p.add_argument('--expect-stall',action='store_true',help='Verify the archived original still reproduces the known stall.')
a=p.parse_args()
print('Legacy capture fixture SHA256: '+hashlib.sha256((LEGACY/'PopoService.smali').read_bytes()).hexdigest())
control=CaptureVM();control.game=False;control.call(SERVICE,'capture',[control.service])
assert not control.service['processing'] and len(control.events)==1 and not control.screenshots
print('PASS original capture foreground rejection schedules an automatic retry')
vm=CaptureVM();vm.call(SERVICE,'capture',[vm.service]);assert len(vm.screenshots)==1 and vm.service['processing']
vm.advance(60000);vm.call(SERVICE,'capture',[vm.service])
stalled=len(vm.screenshots)==1 and vm.service['processing'] and not vm.events
print('REPRO original missing screenshot callback: after60000ms and forced tick screenshots='+str(len(vm.screenshots))+' processing='+str(bool(vm.service['processing']))+' scheduled='+str(len(vm.events)))
if a.expect_stall:
    assert stalled,'archived original no longer reproduces capture latch'
    print('PASS archived original capture failure-mode evidence')
else:
    assert not stalled,'missing screenshot callback must release processing and resubmit automatically; original capture remains permanently latched'
