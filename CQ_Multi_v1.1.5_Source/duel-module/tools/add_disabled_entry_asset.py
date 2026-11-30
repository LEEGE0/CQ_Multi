#!/usr/bin/env python3
"""Append/replace only the zero-only ENTRY variant from the retained R1 capture."""
from pathlib import Path
import hashlib,json,struct
from PIL import Image

root=Path(__file__).resolve().parents[1]
fixture=root/'tests/fixtures/entry_empty_v110/actual.png'
image=Image.open(fixture).convert('RGB')
assert image.size==(1170,540)
label='ENTRY_DISABLED'
# Existing screen templates and thresholds are preserved byte for byte.
patches=[(244,52,95,35,0,.075),(678,149,151,25,0,.04),(770,451,102,31,0,.03)]
asset=root/'app/src/main/assets/vision/screens.bin'
data=asset.read_bytes();magic,count=struct.unpack_from('>ii',data);assert magic==0x43515631
position=8;records=[]
for _ in range(count):
    start=position
    length=struct.unpack_from('>H',data,position)[0];position+=2
    name=data[position:position+length].decode('ascii');position+=length
    size=struct.unpack_from('>i',data,position)[0];position+=4
    for _ in range(size):
        x,y,w,h,mode,limit=struct.unpack_from('>iiiiif',data,position);position+=24+w*h*4
    if name!=label:records.append(data[start:position])
assert position==len(data)
encoded=label.encode('ascii');record=bytearray(struct.pack('>H',len(encoded))+encoded+struct.pack('>i',len(patches)))
for x,y,w,h,mode,limit in patches:
    record.extend(struct.pack('>iiiiif',x,y,w,h,mode,limit))
    crop=image.crop((x,y,x+w,y+h))
    pixels=crop.get_flattened_data() if hasattr(crop,'get_flattened_data') else crop.getdata()
    for r,g,b in pixels:record.extend(struct.pack('>i',(r<<16)|(g<<8)|b))
records.append(bytes(record));result=struct.pack('>ii',magic,len(records))+b''.join(records)
metadata=root/'app/src/main/assets/vision/provenance.json'
provenance=json.loads(metadata.read_text())
provenance['disabled_entry']={'label':label,'screen':'ENTRY','required_ticket_state':'ZERO','source':'tests/fixtures/entry_empty_v110/actual.png','source_sha256':hashlib.sha256(fixture.read_bytes()).hexdigest(),'patches':patches,'generator':'tools/add_disabled_entry_asset.py','description':'Actual disabled button and no-ticket warning, plus independent native HUD zero. Existing enabled templates unchanged.'}
for folder in (root/'app/src/main/assets/vision',root.parent/'app/assets/vision'):
    folder.mkdir(parents=True,exist_ok=True)
    (folder/'screens.bin').write_bytes(result)
    (folder/'provenance.json').write_text(json.dumps(provenance,indent=2)+'\n')
print('Wrote zero-only disabled ENTRY variant; retained '+str(len(records)-1)+' original templates unchanged.')
