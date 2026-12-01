#!/usr/bin/env python3
"""Execute archived original gesture/callback Smali against deterministic Android boundaries.

Default intentionally exits nonzero: an accepted Android gesture whose callback is
lost never schedules another capture in the archived v2.1.1 implementation. This
is a failure-mode reproducer, not part of the normal green regression suite.
The tiny interpreter executes the real method instructions; Android platform
objects, foreground lookup and Controller notifications are boundary doubles.
"""
from pathlib import Path
import argparse
import hashlib
import re

ROOT = Path(__file__).resolve().parents[1]
LEGACY = ROOT / 'integration/town-runtime/legacy'
SERVICE = 'Lcom/cq/popo/PopoService;'
CALLBACK = 'Lcom/cq/popo/PopoService$3;'


def types(proto):
    return re.findall(r'\[*L[^;]+;|\[*[ZBSCIJFD]', proto)


class Obj(dict):
    def __init__(self, class_kind, **fields):
        super().__init__(fields)
        self.kind = class_kind


class Smali:
    def __init__(self):
        self.methods = {}
        self.trace = []
        self.events = []
        self.now = 0
        self.capture_count = 0
        self.dispatches = []
        self.accept_dispatch = True
        self.cancelled = 0
        for filename in ('PopoService.smali', 'PopoService$3.smali', 'Controller.smali'):
            raw = (LEGACY / filename).read_text()
            cls = re.search(r'^\.class (?:.*? )?(L[^\n]+;)$', raw, re.M).group(1)
            for header, body in re.findall(r'^\.method ([^\n]+)\n(.*?)^\.end method$', raw, re.M | re.S):
                name = header.split()[-1].split('(')[0]
                code = [line.split('#')[0].strip() for line in body.splitlines()]
                code = [line for line in code if line and not line.startswith('.')]
                self.methods[cls, name] = (header, code)
        self.gate = Obj('gate', running=True, token=7)
        self.controller = Obj('controller', leftSearchDrags=1, rightSearchDrags=1, railMoved=True)
        self.handler = Obj('handler')
        self.service = Obj(SERVICE, gate=self.gate, controller=self.controller,
                           handler=self.handler, tick=Obj('tick'),
                           duelBridge=Obj('duel'), quizBridge=Obj('quiz'))

    def boundary(self, cls, name, args):
        receiver = args[0] if args else None
        if cls == SERVICE and name == 'currentPackage':
            return 'game'
        if cls == SERVICE and name == 'status':
            return None
        if name == '<init>' and cls not in (CALLBACK,):
            if 'StrokeDescription;' in cls:
                receiver['path'], receiver['duration'] = args[1], args[3]
            return None
        if cls == 'Lcom/cq/popo/core/SessionGate;':
            if name == 'token': return receiver['token']
            if name == 'running': return receiver['running']
            if name == 'accepts': return receiver['running'] and args[1] == receiver['token'] and args[2] == 'game'
        if cls == 'Lcom/cq/popo/core/Controller;' and name == 'onUnavailable': return None
        if cls == 'Ljava/lang/String;' and name == 'equals': return receiver == args[1]
        if name in ('onUnavailable', 'suspend') and cls in ('Lcom/cq/popo/PopoDuelBridge;', 'Lcom/cq/popo/PopoQuizBridge;'):
            return None
        if cls == 'Landroid/graphics/Rect;':
            return receiver['right'] - receiver['left'] if name == 'width' else receiver['bottom'] - receiver['top']
        if cls == 'Landroid/graphics/Path;':
            receiver[name] = args[1:]
            return None
        if cls == 'Landroid/accessibilityservice/GestureDescription$Builder;':
            if name == 'addStroke': receiver['stroke'] = args[1]; return receiver
            if name == 'build': return Obj('gesture', stroke=receiver['stroke'])
        if cls == SERVICE and name == 'dispatchGesture':
            self.dispatches.append((args[1], args[2]))
            self.trace.append('Android dispatchGesture returned ' + str(self.accept_dispatch))
            return self.accept_dispatch
        if cls == 'Landroid/os/Handler;':
            if name == 'removeCallbacks':
                self.events = [event for event in self.events if event[1] is not args[1]]
                return None
            if name == 'postDelayed':
                self.events.append((self.now + args[2], args[1]))
                self.trace.append('capture scheduled at ' + str(self.now + args[2]))
                return True
        raise AssertionError('Unsupported Android boundary: ' + cls + '->' + name)

    def call(self, cls, name, args):
        if cls == 'Lcom/cq/popo/core/Controller;' and name == 'onActionCancelled': self.cancelled += 1
        if (cls, name) not in self.methods or name in ('currentPackage', 'status', 'dispatchGesture', 'onUnavailable'):
            return self.boundary(cls, name, args)
        header, code = self.methods[cls, name]
        registers = {}
        proto = header.split('(', 1)[1].split(')', 1)[0]
        params = types(proto)
        if ' static ' not in ' ' + header + ' ': params = ['Lreceiver;'] + params
        slot = 0
        for typ, value in zip(params, args):
            registers['p' + str(slot)] = value
            if typ in ('J', 'D'): registers['p' + str(slot + 1)] = value; slot += 1
            slot += 1
        labels = {line: i for i, line in enumerate(code) if line.startswith(':')}
        result = None
        pc = 0
        for _ in range(10000):
            if pc >= len(code): raise AssertionError('Missing return: ' + name)
            line = code[pc]
            pc += 1
            if line.startswith(':'): continue
            op, _, rest = line.partition(' ')
            fields = [item.strip() for item in rest.split(',')]
            def val(register): return registers[register]
            if op in ('check-cast', 'nop'):
                pass
            elif op.startswith('move-result'):
                registers[rest] = result
            elif op.startswith('move'):
                registers[fields[0]] = val(fields[1])
            elif op.startswith('const-string'):
                registers[fields[0]] = bytes(rest.split(',', 1)[1].strip()[1:-1], 'ascii').decode('unicode_escape')
            elif op.startswith('const'):
                registers[fields[0]] = int(fields[1], 0)
            elif op == 'new-instance':
                registers[fields[0]] = Obj(fields[1])
            elif op.startswith('iget'):
                field = fields[2].split('->')[1].split(':')[0]
                registers[fields[0]] = val(fields[1])[field]
            elif op.startswith('iput'):
                field = fields[2].split('->')[1].split(':')[0]
                val(fields[1])[field] = val(fields[0])
            elif op.startswith('sget'):
                registers[fields[0]] = fields[1].split('->')[1].split(':')[0]
            elif op in ('cmpl-float', 'cmpg-float'):
                left, right = val(fields[1]), val(fields[2])
                registers[fields[0]] = (left > right) - (left < right)
            elif op == 'cmp-long':
                left, right = val(fields[1]), val(fields[2])
                registers[fields[0]] = (left > right) - (left < right)
            elif op == 'sub-long/2addr':
                registers[fields[0]] = val(fields[0]) - val(fields[1])
            elif op == 'add-int/lit8':
                registers[fields[0]] = val(fields[1]) + int(fields[2], 0)
            elif op in ('int-to-float', 'int-to-long'):
                registers[fields[0]] = float(val(fields[1])) if op == 'int-to-float' else int(val(fields[1]))
            elif op.endswith('float/2addr'):
                left, right = val(fields[0]), val(fields[1])
                registers[fields[0]] = {'mul-float/2addr': lambda: left * right,
                                      'div-float/2addr': lambda: left / right,
                                      'add-float/2addr': lambda: left + right,
                                      'sub-float/2addr': lambda: left - right}[op]()
            elif op.startswith('invoke-'):
                rawregs = rest.split('}', 1)[0][1:]
                if '..' in rawregs:
                    first, last = [x.strip() for x in rawregs.split('..')]
                    regnames = [first[0] + str(i) for i in range(int(first[1:]), int(last[1:]) + 1)]
                else: regnames = [x.strip() for x in rawregs.split(',') if x.strip()]
                target = rest.split('},', 1)[1].strip()
                tcls, signature = target.split('->')
                tname, tproto = signature.split('(', 1)
                tparams = types(tproto.split(')', 1)[0])
                if not op.startswith('invoke-static'): tparams = ['Lreceiver;'] + tparams
                callargs, slot = [], 0
                for typ in tparams:
                    callargs.append(val(regnames[slot]))
                    slot += 2 if typ in ('J', 'D') else 1
                result = self.call(tcls, tname, callargs)
            elif op.startswith('if-'):
                if op.endswith('z'):
                    take = {'if-nez': lambda x: bool(x), 'if-eqz': lambda x: not x, 'if-lez': lambda x: x <= 0, 'if-gez': lambda x: x >= 0, 'if-ltz': lambda x: x < 0, 'if-gtz': lambda x: x > 0}[op](val(fields[0]))
                else:
                    take = {'if-eq': lambda a,b: a == b, 'if-ne': lambda a,b: a != b,
                            'if-gt': lambda a,b: a > b, 'if-ge': lambda a,b: a >= b,
                            'if-lt': lambda a,b: a < b, 'if-le': lambda a,b: a <= b}[op](val(fields[0]), val(fields[1]))
                if take: pc = labels[fields[-1]]
            elif op.startswith('goto'):
                pc = labels[rest]
            elif op.startswith('return'):
                return None if op == 'return-void' else val(rest)
            else:
                raise AssertionError('Unsupported Smali instruction: ' + line)
        raise AssertionError('Unbounded Smali execution')

    def dispatch(self, right=False):
        action = Obj('action', kind='SWIPE', target='town_scroll', x=500., y=250., x2=170. if right else 830., y2=250., duration=1200, delay=1500)
        bounds = Obj('rect', left=0, top=0, right=1000, bottom=500)
        self.call(SERVICE, 'gesture', [self.service, 7, action, bounds, 1000., 500.])

    def advance(self, until):
        while self.events:
            at, runnable = min(self.events, key=lambda item: item[0])
            if at > until: break
            self.events.remove((at, runnable))
            self.now = at
            if runnable.kind == 'tick': self.capture_count += 1
            else: raise AssertionError('Unexpected runnable boundary')
        self.now = until


def run():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--controls-only', action='store_true', help='Run legacy completion/cancel/rejection controls only.')
    parser.add_argument('--expect-stall', action='store_true', help='Assert that the archived original still reproduces the known stall (green evidence check).')
    args = parser.parse_args()
    for fixture in sorted(LEGACY.glob('*.smali')):
        print('Legacy fixture SHA256 ' + fixture.name + ': ' + hashlib.sha256(fixture.read_bytes()).hexdigest(), flush=True)
    for right in (False, True):
        for name in ('completed', 'cancelled', 'rejected'):
            vm = Smali()
            vm.accept_dispatch = name != 'rejected'
            vm.dispatch(right)
            if name != 'rejected':
                gesture, callback = vm.dispatches[0]
                vm.call(CALLBACK, 'onCompleted' if name == 'completed' else 'onCancelled', [callback, gesture])
            vm.advance(5000)
            assert vm.capture_count == 1, name + ' did not schedule fresh capture'
            assert vm.cancelled == (0 if name == 'completed' else 1), name + ' has wrong cancellation notification'
            counted = 'rightSearchDrags' if right else 'leftSearchDrags'
            untouched = 'leftSearchDrags' if right else 'rightSearchDrags'
            assert vm.controller[counted] == (1 if name == 'completed' else 0), name + ' did not preserve/roll back actual Controller scan counter'
            assert vm.controller[untouched] == 1, name + ' changed the opposite search direction counter'
            print('PASS original Smali ' + ('right ' if right else 'left ') + name + ': one automatic capture; ' + '; '.join(vm.trace), flush=True)
    if args.controls_only: return
    vm = Smali()
    vm.dispatch()
    vm.advance(60000)
    print('REPRO original Smali lost callback: ' + '; '.join(vm.trace) + '; captures=' + str(vm.capture_count) + '; pending tasks=' + str(len(vm.events)), flush=True)
    if args.expect_stall:
        assert vm.capture_count == 0 and not vm.events, 'archived original no longer reproduces the expected callback stall'
        print('PASS archived original failure-mode evidence: missing callback leaves no automatic recovery', flush=True)
        return
    assert vm.capture_count > 0, 'accepted town drag with lost GestureResultCallback must schedule an automatic fresh capture; original Smali stayed idle for 60000ms'


if __name__ == '__main__': run()
