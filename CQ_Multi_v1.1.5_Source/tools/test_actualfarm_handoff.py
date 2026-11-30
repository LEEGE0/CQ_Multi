#!/usr/bin/env python3
"""Execute actual farm Smali at the duel ownership boundary.

The interpreter comes from the archived gesture failure reproducer, while the
gesture and callback methods below are loaded from the production APK sources.
Android dispatch and the duel bridge are boundary doubles. These checks do not
claim that ignoring a callback cancels an already dispatched physical gesture.
"""
from pathlib import Path
import argparse
import re
from reproduce_town_stall import Smali, Obj, SERVICE, CALLBACK

ROOT = Path(__file__).resolve().parents[1]


class FarmHandoffSmali(Smali):
    def __init__(self, source):
        super().__init__()
        self.duel_active = False
        self.duel_command_epoch = 0
        self.town_calls = 0
        self.service['townGesture'] = Obj('town')
        for filename in ('PopoService.smali', 'PopoService$3.smali'):
            raw = (source / filename).read_text()
            cls = re.search(r'^\.class[^\n]*?(L[^ \n]+;)$', raw, re.M).group(1)
            for header, body in re.findall(r'^\.method ([^\n]+)\n(.*?)^\.end method$', raw, re.M | re.S):
                name = header.split()[-1].split('(')[0]
                code = [line.split('#')[0].strip() for line in body.splitlines()]
                self.methods[cls, name] = (header, [line for line in code if line and not line.startswith('.')])

    def boundary(self, cls, name, args):
        if cls == 'Lcom/cq/popo/PopoDuelBridge;':
            if name == 'active':
                return self.duel_active
            if name == 'onUnavailable':
                # The real bridge advances commandEpoch, invalidating a queued
                # menu's source guard. The VM executes the real path to this call.
                self.duel_command_epoch += 1
                return None
        if cls == 'Lcom/cq/popo/PopoTownGesture;':
            if name == 'onAction':
                self.town_calls += 1
                return False
            if name == 'reset':
                return None
        return super().boundary(cls, name, args)

    def dispatch_farm(self, target='farm'):
        action = Obj('action', kind='TAP', target=target, x=100., y=150., x2=100., y2=150., duration=35, delay=700)
        bounds = Obj('rect', left=0, top=0, right=1000, bottom=500)
        self.call(SERVICE, 'gesture', [self.service, 7, action, bounds, 1000., 500.])


def run():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--smali-dir', type=Path, default=ROOT / 'app/smali/com/cq/popo')
    args = parser.parse_args()
    checks = 0

    def check(value, message):
        nonlocal checks
        if not value:
            raise AssertionError(message)
        checks += 1

    # An ordinary action was dispatched before a manually opened duel was
    # recognized. Its late callback must not replace the new duel schedule or
    # revoke the freshly queued duel menu by calling unavailable().
    # Policy lifecycle (including OFF during a paid bout) is tested by the
    # bridge/policy suite. This host boundary follows its active ownership.
    for result in ('onCancelled', 'onCompleted'):
        vm = FarmHandoffSmali(args.smali_dir)
        vm.dispatch_farm()
        check(len(vm.dispatches) == 1, 'normal farm input must dispatch before adoption')
        gesture, callback = vm.dispatches[0]
        vm.duel_active = True
        due = 450
        vm.events = [(due, vm.service['tick'])]
        vm.call(CALLBACK, result, [callback, gesture])
        check(vm.duel_command_epoch == 0,
              result + ' from a prior farm gesture must not revoke the adopted duel menu')
        check(vm.cancelled == 0 and vm.events == [(due, vm.service['tick'])],
              result + ' from a prior farm gesture must leave duel scheduling and farm state intact')

    # An old farm action reaching the dispatch method after ownership changes
    # must be dropped before even the town-swipe extension can claim it.
    for target in ('farm', 'town_scroll'):
        vm = FarmHandoffSmali(args.smali_dir)
        vm.duel_active = True
        vm.dispatch_farm(target)
        check(not vm.dispatches and vm.town_calls == 0 and not vm.events,
              'duel ownership must reject stale ' + target + ' input before dispatch')

    # Ending duel ownership restores the original farm pipeline; explicit stop
    # and old-session callback checks must still fence scheduling as before.
    for result in ('onCancelled', 'onCompleted'):
        vm = FarmHandoffSmali(args.smali_dir)
        vm.dispatch_farm()
        gesture, callback = vm.dispatches[0]
        vm.call(CALLBACK, result, [callback, gesture])
        check(len(vm.events) == 1, 'inactive duel preserves original ' + result + ' retry/capture')
        check(vm.cancelled == (result == 'onCancelled'), 'inactive duel preserves original cancellation accounting')
        for stale in ('stop', 'restart'):
            vm = FarmHandoffSmali(args.smali_dir)
            vm.dispatch_farm()
            gesture, callback = vm.dispatches[0]
            if stale == 'stop':
                vm.gate['running'] = False
            else:
                vm.gate['token'] += 1
            vm.call(CALLBACK, result, [callback, gesture])
            check(not vm.events and vm.cancelled == 0,
                  result + ' after ' + stale + ' must remain fenced')

    print('PASS actual farm Smali handoff ' + str(checks) + ' checks')


if __name__ == '__main__':
    run()
