#!/usr/bin/env python3
"""Execute production screenshot admission/result fences, with Android/helper boundaries doubled.

The companion Java test executes the real watchdog. This test executes the actual
Smali branches that call it, including stale HardwareBuffer disposal.
"""
from pathlib import Path
import re
from reproduce_town_stall import Smali,Obj,SERVICE

ROOT=Path(__file__).resolve().parents[1]
CALLBACK='Lcom/cq/popo/PopoService$2;'
REQUEST='Lcom/cq/popo/PopoCaptureWatchdog$Request;'

class CaptureSmali(Smali):
    def __init__(self):
        super().__init__()
        self.finishes=0;self.buffers_closed=0;self.active=None
        self.service['processing']=True
        self.service['captureWatchdog']=Obj('watchdog')
        self.service['townGesture']=Obj('town')
        for filename in ('PopoService.smali','PopoService$2.smali'):
            raw=(ROOT/'app/smali/com/cq/popo'/filename).read_text()
            cls=re.search(r'^\.class[^\n]*?(L[^ \n]+;)$',raw,re.M).group(1)
            for header,body in re.findall(r'^\.method ([^\n]+)\n(.*?)^\.end method$',raw,re.M|re.S):
                name=header.split()[-1].split('(')[0]
                code=[line.split('#')[0].strip() for line in body.splitlines()]
                self.methods[cls,name]=(header,[line for line in code if line and not line.startswith('.')])
    def boundary(self,cls,name,args):
        if cls=='Lcom/cq/popo/PopoCaptureWatchdog;' and name=='begin':
            self.active=Obj(REQUEST,session=args[1]);return self.active
        if cls=='Lcom/cq/popo/PopoCaptureWatchdog;' and name=='cancel':self.active=None;return None
        if cls==REQUEST:
            current=self.active is args[0] and self.gate['running'] and self.gate['token']==args[0]['session']
            if name=='current':return current
            if name=='finish':
                self.finishes+=1
                if self.active is args[0]:self.active=None
                return current
        if cls=='Lcom/cq/popo/QuizSnapshot;' and name=='captureToken':return Obj('quiz-token')
        if cls=='Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;' and name=='getHardwareBuffer':return args[0]['buffer']
        if cls=='Landroid/hardware/HardwareBuffer;' and name=='close':self.buffers_closed+=1;return None
        if cls=='Lcom/cq/popo/PopoDuelBridge;' and name=='acceptsHost':return False
        if cls=='Lcom/cq/popo/PopoTownGesture;' and name=='reset':return None
        return super().boundary(cls,name,args)
    def callback(self,request):return Obj(CALLBACK,**{'this$0':self.service,'val$captureRequest':request})

checks=0
def check(value,message):
    global checks
    if not value:raise AssertionError(message)
    checks+=1

for method,extra in (('lambda$0$com-cq-popo-PopoService$2',[Obj('observation'),Obj('bounds')]),
                     ('lambda$1$com-cq-popo-PopoService$2',[Obj('exception')]),
                     ('lambda$2$com-cq-popo-PopoService$2',[1])):
    vm=CaptureSmali();old=Obj(REQUEST,session=7);new=Obj(REQUEST,session=7);vm.active=new
    vm.call(CALLBACK,method,[vm.callback(old),7,*extra])
    check(vm.finishes==1 and vm.service['processing'] and vm.active is new and not vm.events,
          method+' late same-session delivery must not clear successor processing or dispatch/schedule')
    vm=CaptureSmali();old=Obj(REQUEST,session=6);vm.active=old
    vm.call(CALLBACK,method,[vm.callback(old),6,*extra])
    check(vm.service['processing'] and not vm.events,method+' prior-session delivery must not change current run')

vm=CaptureSmali();old=Obj(REQUEST,session=7);vm.active=Obj(REQUEST,session=7)
vm.call(CALLBACK,'onSuccess',[vm.callback(old),Obj('screenshot',buffer=Obj('hardware-buffer',open=True))])
check(vm.buffers_closed==1 and vm.service['processing'] and not vm.events,
      'stale worker success closes HardwareBuffer and exits before Bitmap conversion/recognition')
vm=CaptureSmali();current=Obj(REQUEST,session=7);vm.active=current
vm.call(CALLBACK,'lambda$0$com-cq-popo-PopoService$2',[vm.callback(current),7,Obj('observation'),Obj('bounds')])
check(not vm.service['processing'] and len(vm.events)==1 and vm.finishes==1,
      'current callback releases processing and reaches original foreground retry branch')
vm=CaptureSmali();cb=Obj(CALLBACK);bounds=Obj('rect',left=0,top=0,right=1000,bottom=500)
vm.call(CALLBACK,'<init>',[cb,vm.service,bounds,bounds,7])
check(cb['val$captureRequest'] is vm.active and vm.active['session']==7,
      'actual screenshot callback constructor creates and retains a per-request session lease')
vm.call(SERVICE,'captureAbort',[vm.service]);check(vm.active is None,'actual synchronous submission exception hook cancels request deadline')
print('PASS actual capture Smali '+str(checks)+' checks')
