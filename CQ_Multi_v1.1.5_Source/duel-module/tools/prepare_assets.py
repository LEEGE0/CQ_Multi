#!/usr/bin/env python3
"""Prepare offline templates using only the user's real game pixels.

Usage: python tools/prepare_assets.py --source-root /path/to/original/workspace
No fonts, generated characters, networks, or runtime libraries are involved.
The source tree must contain upload/*.jpg and tmp/video/frame_NNN.jpg.
The original bank uses source-video crops. A separate appended disabled-entry
variant uses the explicitly labeled retained R1 diagnostic in tests/fixtures.
"""
from pathlib import Path
import argparse
import json
import struct
from PIL import Image

parser=argparse.ArgumentParser()
parser.add_argument('--source-root',type=Path,default=Path(__file__).resolve().parents[2])
args=parser.parse_args()
out=Path(__file__).resolve().parents[1]/'app/src/main/assets/vision'
out.mkdir(parents=True,exist_ok=True)

def image(source):
    im=Image.open(args.source_root/source).convert('RGB')
    if im.size!=(1170,540):im=im.resize((1170,540),Image.Resampling.BILINEAR)
    return im

def frame(n):return f'tmp/video/frame_{n:03d}.jpg'
def pixels(im):
    return im.get_flattened_data() if hasattr(im,"get_flattened_data") else im.getdata()
def integer(f,v):f.write(struct.pack('>i',v))
def utf(f,v):
    b=v.encode('ascii');f.write(struct.pack('>H',len(b)));f.write(b)

# (x,y,width,height,mode,max error), modes: RGB, white ink, adaptive ink, WIN ink.
# Entry and ready use their actual distinct button lettering, not shared blue fill.
specs=[
 ('MAIN','upload/01-4747.jpg',[(340,174,130,42,0,.10),(160,494,85,33,0,.10)]),
 ('MODE_SELECT','upload/02-4749.jpg',[(280,341,75,32,0,.10),(552,341,75,32,0,.10)]),
 ('ENTRY',frame(4),[(732,443,103,42,1,.39),(244,52,95,35,0,.075)]),
 ('OPPONENT',frame(9),[(732,443,170,42,1,.39),(244,52,95,35,0,.075)]),
 ('TEAM',frame(11),[(218,15,270,36,0,.09),(838,465,62,39,1,.40)]),
 ('LOADING',frame(28),[(158,124,188,27,2,.28),(158,162,64,44,2,.28)]),
 ('BATTLE',frame(33),[(560,0,50,25,0,.07),(560,0,50,25,1,.32)]),
 ('WIN',frame(40),[(499,231,152,46,3,.28)]),
 ('RESULT',frame(43),[(592,423,200,64,1,.36),(515,63,141,23,0,.10)]),
 ('QUIZ',frame(5),[(515,60,145,31,0,.10),(415,92,340,27,0,.10)]),
]
with (out/'screens.bin').open('wb') as f:
    integer(f,0x43515631);integer(f,len(specs))
    for state,source,patches in specs:
        utf(f,state);integer(f,len(patches));im=image(source)
        for x,y,w,h,mode,limit in patches:
            for v in (x,y,w,h,mode):integer(f,v)
            f.write(struct.pack('>f',limit))
            for r,g,b in pixels(im.crop((x,y,x+w,y+h))):integer(f,(r<<16)|(g<<8)|b)

# All digits are cropped from this game's same top HUD counter font.
# 0/1/2/3/4/5/6/7 are real numerals in 10/6 and currency amounts 163,642/35,147.
# 9 is from the first result, 8 from the second opponent screen.
glyphs={
 '0':(frame(4),(1091,19,1102,30)),
 '1':(frame(4),(1084,19,1088,30)),
 '2':(frame(4),(804,19,815,30)),
 '3':(frame(4),(761,19,772,30)),
 '4':(frame(4),(791,19,802,30)),
 '5':(frame(4),(938,19,949,30)),
 '6':(frame(4),(778,19,789,30)),
 '7':(frame(4),(976,19,987,30)),
 '8':(frame(48),(990,20,1001,31)),
 '9':(frame(43),(990,20,1001,31)),
 '/6':(frame(4),(1104,19,1128,30)),
}
def pale(rgb):return min(rgb)>150 and max(rgb)-min(rgb)<90
# Preserve a second raster of every digit from the original 2340x1080 video.
# These tiny native HUD strips are bundled with provenance; runtime is offline.
entries=[]
for name,(source,box) in glyphs.items():
    entries.append((name,image(source).crop(box)))
    if name!='/6':
        n=int(source.split('_')[-1].split('.')[0])
        native=Image.open(Path(__file__).resolve().parent/'source'/f'ticket_hud_{n:03d}.png').convert('RGB')
        entries.append((name,native.crop(tuple(v*2 for v in box))))
with (out/'tickets.bin').open('wb') as f:
    integer(f,0x43515431);integer(f,len(entries))
    for name,im in entries:
        utf(f,name);integer(f,im.width);integer(f,im.height)
        f.write(bytes(int(pale(rgb)) for rgb in pixels(im)))

metadata={
 'normalization':'1170x540, bilinear; patches tolerate ±2 px; loading title slides 0..48 px right',
 'screen_templates':[{'screen':s,'source':src,'patches':p} for s,src,p in specs],
 'ticket_glyphs':{k:{'source':src,'crop_xyxy':box} for k,(src,box) in glyphs.items()},
 'native_ticket_glyphs':'tools/source/ticket_hud_{004,043,048}.png: unscaled 2340x80 top strips, FFmpeg at 3,42,47 seconds in 4753.mp4; glyph coordinates are exactly twice the normalized crop. Same-frame /6 supplies an additional native 6 reference.',
 'runtime':'Pure Java 8, offline; custom pixel data, no PNG decoding or OCR dependency.',
 'held_out':'See tests/fixtures/PROVENANCE.md. Synthetic counter fixtures use copied genuine game glyphs, never a system font.'
}
(out/'provenance.json').write_text(json.dumps(metadata,indent=2)+'\n')
print('Wrote screens.bin, tickets.bin, provenance.json')
# Keep the retained disabled-ENTRY variant when regenerating the original bank.
import subprocess,sys
subprocess.run([sys.executable,str(Path(__file__).resolve().with_name('add_disabled_entry_asset.py'))],check=True)
