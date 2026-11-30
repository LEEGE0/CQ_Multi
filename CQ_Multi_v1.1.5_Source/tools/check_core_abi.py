#!/usr/bin/env python3
"""Check compiled host references against the retained production farm Smali."""
from pathlib import Path
import argparse,re,struct,zipfile

ROOT=Path(__file__).resolve().parents[1]

def references(data):
    if data[:4]!=b'\xca\xfe\xba\xbe':raise ValueError('Not a class file')
    count=struct.unpack_from('>H',data,8)[0];cp=[None]*count;offset=10;i=1
    while i<count:
        tag=data[offset];offset+=1
        if tag==1:
            n=struct.unpack_from('>H',data,offset)[0];offset+=2
            cp[i]=(tag,data[offset:offset+n].decode('utf-8',errors='replace'));offset+=n
        elif tag in (7,8,16,19,20):cp[i]=(tag,struct.unpack_from('>H',data,offset)[0]);offset+=2
        elif tag in (9,10,11,12,17,18):cp[i]=(tag,*struct.unpack_from('>HH',data,offset));offset+=4
        elif tag in (3,4):offset+=4
        elif tag in (5,6):offset+=8;i+=1
        elif tag==15:offset+=3
        else:raise ValueError('Unknown constant pool tag '+str(tag))
        i+=1
    for item in cp:
        if item and item[0] in (9,10,11):
            owner=cp[cp[item[1]][1]][1];pair=cp[item[2]]
            if owner.startswith('com/cq/popo/core/'):
                yield item[0],owner,cp[pair[1]][1],cp[pair[2]][1]

def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--jar',type=Path,default=ROOT/'build/multi-compile/multi.jar');a=p.parse_args()
    members={};supers={}
    for f in (ROOT/'app/smali/com/cq/popo/core').glob('*.smali'):
        source=f.read_text();owner=re.search(r'^\.class .* L(.+);$',source,re.M).group(1)
        fields=set(re.findall(r'^\.field[^\n]*? ([^ :]+):([^\s=]+)',source,re.M))
        methods=set(re.findall(r'^\.method[^\n]*? ([^ (]+)(\([^\n]+)',source,re.M))
        members[owner]=(fields,methods);supers[owner]=re.search(r'^\.super L(.+);$',source,re.M).group(1)
    errors=[];checked=set()
    with zipfile.ZipFile(a.jar) as z:
        for name in z.namelist():
            if not name.endswith('.class'):continue
            for kind,owner,member,desc in references(z.read(name)):
                checked.add((kind,owner,member,desc));current=owner;found=False
                while current in members:
                    fields,methods=members[current]
                    if (member,desc) in (fields if kind==9 else methods):found=True;break
                    current=supers[current]
                if not found and kind!=9 and current=='java/lang/Enum' and member in {'ordinal','name','compareTo','getDeclaringClass'}:found=True
                if not found and kind!=9 and member in {'equals','hashCode','toString','getClass','wait','notify','notifyAll','clone','finalize'}:found=True
                if not found:errors.append(f'{name}: missing {owner}.{member}{desc}')
    if errors:raise SystemExit('\n'.join(sorted(set(errors))))
    print('PASS retained farm core ABI: '+str(len(checked))+' compiled references')

if __name__=='__main__':main()
