#!/usr/bin/env python3
"""Execute the production town Popo search Smali (Start/Village hop) on boundary doubles.

The search no longer drags the village. It taps the bottom-right Start button,
then taps the Village button at the mirrored bottom-left spot on the portal screen,
which snaps the village view to where Popo stands. After five round trips the
original final Start tap opens the challenge flow as before.
"""
from pathlib import Path
import re
from reproduce_town_stall import Smali, Obj

ROOT = Path(__file__).resolve().parents[1]
CONTROLLER = 'Lcom/cq/popo/core/Controller;'
POINT = 'Lcom/cq/popo/core/Observation$Point;'


class HopSmali(Smali):
    def __init__(self):
        super().__init__()
        raw = (ROOT / 'app/smali/com/cq/popo/core/Controller.smali').read_text()
        for header, body in re.findall(r'^\.method ([^\n]+)\n(.*?)^\.end method$', raw, re.M | re.S):
            name = header.split()[-1].split('(')[0]
            code = [line.split('#')[0].strip() for line in body.splitlines()]
            self.methods[CONTROLLER, name] = (header, [line for line in code if line and not line.startswith('.')])

    def boundary(self, cls, name, args):
        if cls == 'Lcom/cq/popo/core/Observation;' and name == 'p':
            return args[0]['points'].get(args[1])
        if cls == POINT and name == '<init>':
            args[0]['x'], args[0]['y'] = args[1], args[2]
            return None
        if cls == 'Lcom/cq/popo/core/Action;' and name == 'tap':
            if args[1] is None:
                return Obj('action', kind='NONE', target='', message=args[2])
            return Obj('action', kind='TAP', target=args[0], x=args[1]['x'], y=args[1]['y'], message=args[2])
        if cls == 'Lcom/cq/popo/core/Action;' and name == 'waitFor':
            return Obj('action', kind='NONE', target='', message=args[0])
        return super().boundary(cls, name, args)


def town(width=1000., height=500.):
    return Obj('obs', width=width, height=height, points={'townStart': Obj(POINT, x=880., y=440.)})


def portals(width=2000., height=1000.):
    return Obj('obs', width=width, height=height, points={'challenge': Obj(POINT, x=600., y=900.)})


def check(condition, message):
    if not condition:
        raise AssertionError(message)


def main():
    vm = HopSmali()
    c = Obj('controller', leftSearchDrags=0, rightSearchDrags=0, searchingRight=False,
            townHop=False, townHopX=0., townHopY=0.)
    assertions = 0
    for hop in range(1, 6):
        action = vm.call(CONTROLLER, 'townSearch', [c, town()])
        check(action['kind'] == 'TAP' and action['target'] == 'townStart', 'hop must tap Start')
        check((action['x'], action['y']) == (880., 440.), 'Start position')
        check(c['townHop'] and c['leftSearchDrags'] == hop, 'hop counted')
        back = vm.call(CONTROLLER, 'townHopReturn', [c, portals()])
        check(back['kind'] == 'TAP' and back['target'] == 'townReturn', 'portal must tap Village')
        # Mirrored bottom-left spot (Start is bottom-right), scaled to the portal capture size.
        check(abs(back['x'] - 240.) < 1e-3 and abs(back['y'] - 880.) < 1e-3, 'Village position %r,%r' % (back['x'], back['y']))
        check(not c['townHop'], 'hop consumed')
        check(not vm.call(CONTROLLER, 'townHopReturn', [c, portals()]), 'normal portal flow after hop')
        assertions += 7
    final = vm.call(CONTROLLER, 'townSearch', [c, town()])
    check(final['target'] == 'townStart' and not c['townHop'], 'final Start opens challenge flow')
    check(c['rightSearchDrags'] == 12 and c['searchingRight'], 'search marked done')
    check(not vm.call(CONTROLLER, 'townHopReturn', [c, portals()]), 'no Village tap after final Start')
    assertions += 3
    # After a purchase the original code marks the search done: no hop at all.
    done = Obj('controller', leftSearchDrags=0, rightSearchDrags=12, searchingRight=True,
               townHop=False, townHopX=0., townHopY=0.)
    action = vm.call(CONTROLLER, 'townSearch', [done, town()])
    check(action['target'] == 'townStart' and not done['townHop'], 'post-purchase goes straight to challenge')
    assertions += 1
    # A zero-size portal capture never taps (0,0).
    c2 = Obj('controller', leftSearchDrags=0, rightSearchDrags=0, searchingRight=False,
             townHop=False, townHopX=0., townHopY=0.)
    vm.call(CONTROLLER, 'townSearch', [c2, town()])
    check(not vm.call(CONTROLLER, 'townHopReturn', [c2, portals(0., 0.)]), 'empty capture falls back')
    assertions += 1
    # next() routes TOWN search and PORTALS through the helpers; no drag remains.
    raw = (ROOT / 'app/smali/com/cq/popo/core/Controller.smali').read_text()
    check('Action;->townDrag(' not in raw, 'town drag search removed')
    check(raw.count('->townSearch(') == 1 and raw.count('->townHopReturn(') == 1, 'helpers wired into next()')
    assertions += 2
    # Each pane scales independently: a narrow upper pane mirrors within its own width.
    c3 = Obj('controller', leftSearchDrags=0, rightSearchDrags=0, searchingRight=False,
             townHop=False, townHopX=0., townHopY=0.)
    vm.call(CONTROLLER, 'townSearch', [c3, town(923., 520.)])
    back = vm.call(CONTROLLER, 'townHopReturn', [c3, portals(923., 520.)])
    check(abs(back['x'] - 43.) < 1e-3 and abs(back['y'] - 440.) < 1e-3, 'per-pane Village %r,%r' % (back['x'], back['y']))
    assertions += 1
    # A missing Popo timer must stay missing for 3 town frames over 2 seconds
    # before the next Start/Village hop; one early or transitional frame is not enough.
    c4 = Obj('controller', leftSearchDrags=0, rightSearchDrags=0, searchingRight=False,
             townHop=False, townHopX=0., townHopY=0., townMisses=0, townMissSince=0, frameTime=0)
    for now in (100000, 100400, 100800, 101200, 101600):
        c4['frameTime'] = now
        wait = vm.call(CONTROLLER, 'townAbsent', [c4, town()])
        check(wait['kind'] == 'NONE' and not c4['townHop'] and c4['leftSearchDrags'] == 0, 'wait before hop at %d' % now)
        assertions += 1
    c4['frameTime'] = 102000
    hop = vm.call(CONTROLLER, 'townAbsent', [c4, town()])
    check(hop['kind'] == 'TAP' and hop['target'] == 'townStart' and c4['townHop'] and c4['townMisses'] == 0, 'hop after 2s of missing timer')
    # Three frames alone are not enough when they arrive faster than 2 seconds.
    c5 = Obj('controller', leftSearchDrags=0, rightSearchDrags=0, searchingRight=False,
             townHop=False, townHopX=0., townHopY=0., townMisses=0, townMissSince=0, frameTime=0)
    for now in (5000, 5100, 5200):
        c5['frameTime'] = now
        check(vm.call(CONTROLLER, 'townAbsent', [c5, town()])['kind'] == 'NONE', 'fast frames still wait')
    # After a purchase the search is done and Start is tapped at once, as before.
    c6 = Obj('controller', leftSearchDrags=0, rightSearchDrags=12, searchingRight=True,
             townHop=False, townHopX=0., townHopY=0., townMisses=0, townMissSince=0, frameTime=7000)
    check(vm.call(CONTROLLER, 'townAbsent', [c6, town()])['target'] == 'townStart', 'post-purchase Start is immediate')
    check(raw.count('->townAbsent(') == 1 and 'iput-wide p1, p0, Lcom/cq/popo/core/Controller;->frameTime:J' in raw, 'settle wired into next()')
    check(raw.count('->townMisses:I') >= 5, 'timer sighting and start() reset the miss count')
    assertions += 7
    print('TownHopTest: %d assertions passed' % assertions)


if __name__ == '__main__':
    main()
