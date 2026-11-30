#!/usr/bin/env python3
"""Independent image trials for shop-only recognition; no device-image claim."""
from pathlib import Path
from collections import deque
import hashlib, json, os, shutil, subprocess, sys
from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parents[2]
HERE = Path(__file__).resolve().parent
OUT = ROOT / 'build/shop-item-integration-tests'
CASES = OUT / 'cases'
ASSETS = ROOT / 'app/assets/templates'


def subject(name):
    """Trial-generation mask, independent of the production matcher.

    Text is the light neutral ink. Icons remove border-connected warm brown or
    dark card pixels. This deliberately replaces original card backgrounds;
    these are synthetic renderings, not screenshots of actual purchases.
    """
    im = Image.open(ASSETS / (name + '.png')).convert('RGBA')
    if name.endswith('_word'):
        alpha = Image.new('L', im.size)
        alpha.putdata([255 if min(p[:3]) >= 118 and max(p[:3])-min(p[:3]) <= 75 else 0
                       for p in (im.getpixel((x,y)) for y in range(im.height) for x in range(im.width))])
    else:
        w, h = im.size
        removed, q = set(), deque()
        def background(x, y):
            r, g, b, _ = im.getpixel((x, y))
            return (r-g > 6 and g-b > 6) or max(r, g, b) < 100
        for y in range(h):
            for x in range(w):
                if x in (0, w-1) or y in (0, h-1):
                    if background(x, y):
                        removed.add((x, y)); q.append((x, y))
        while q:
            x, y = q.popleft()
            for xx, yy in ((x-1,y),(x+1,y),(x,y-1),(x,y+1)):
                if 0 <= xx < w and 0 <= yy < h and (xx,yy) not in removed and background(xx,yy):
                    removed.add((xx,yy));q.append((xx,yy))
        alpha = Image.new('L', im.size, 255)
        for xy in removed: alpha.putpixel(xy, 0)
    im.putalpha(alpha)
    return im


def background(im, box, style):
    draw = ImageDraw.Draw(im)
    colors = {'blue': (24,72,140), 'light': (226,222,210), 'dark': (28,24,32), 'pattern': (58,99,98)}
    draw.rectangle(box, fill=colors[style])
    if style == 'pattern':
        x0,y0,x1,y1 = box
        for y in range(y0,y1,7):
            for x in range(x0,x1,9):
                if ((x-x0)//9+(y-y0)//7)%2:draw.rectangle((x,y,min(x+8,x1),min(y+6,y1)),fill=(91,48,107))


def paste(im, name, center, sx, sy, filtering):
    icon = subject(name)
    icon = icon.resize((max(1,round(icon.width*sx)),max(1,round(icon.height*sy))),filtering)
    left,top = round(center[0]-icon.width/2),round(center[1]-icon.height/2)
    im.paste(icon,(left,top),icon)
    return left+icon.width/2,top+icon.height/2


def blank_buy():
    im = Image.new('RGB',(768,355),(16,16,16))
    # An exact original title supplies independent BUY screen evidence.
    im.paste(Image.open(ASSETS/'buy_title.png').convert('RGB'),(344,60))
    return im


def generate():
    CASES.mkdir(parents=True,exist_ok=True)
    rows=[]
    def save(name,im,kind,item='',x=0,y=0):
        filename=name+'.png';im.save(CASES/filename)
        rows.append((name,filename,kind,item,str(x),str(y)))
    merchant = Image.open(ROOT/'integration/shop-viewport-tests/fixtures/merchant-bilinear.png').convert('RGB')
    for filter_name in ('bilinear','nearest'):
        save('actual_merchant_'+filter_name,Image.open(ROOT/f'integration/shop-viewport-tests/fixtures/merchant-{filter_name}.png').convert('RGB'),'SHOP_NEGATIVE')
        save('actual_arena_'+filter_name,Image.open(ROOT/f'integration/shop-viewport-tests/fixtures/arena-{filter_name}.png').convert('RGB'),'ARENA_NEGATIVE')
    variants=(('blue_100',1,1,'blue',Image.Resampling.NEAREST),
              ('light_080',.8,.8,'light',Image.Resampling.BILINEAR),
              ('dark_125',1.25,1.25,'dark',Image.Resampling.NEAREST),
              ('pattern_wide',1.2,.85,'pattern',Image.Resampling.BILINEAR),
              ('blue_tall',.85,1.15,'blue',Image.Resampling.NEAREST))
    names=('ticket_icon','key_icon','ticket_word','key_word','buy_ticket_icon','buy_key_icon','buy_ticket_word','buy_key_word')
    for name in names:
        buy = name.startswith('buy_');item = 'ticket' if 'ticket' in name else 'key';word=name.endswith('_word')
        for suffix,sx,sy,style,filtering in variants:
            im = blank_buy() if buy else merchant.copy()
            background(im,(185,100,490,215) if buy else (365,77,451,181),style)
            center=(394,117) if buy and word else (254,164) if buy else (407,93) if word else (407,140)
            x,y=paste(im,name,center,sx,sy,filtering)
            if word and not buy:y+=47
            save(name+'_'+suffix,im,'BUY_POSITIVE' if buy else 'SHOP_POSITIVE',item,x,y)
    for style in ('blue','light','dark','pattern'):
        im=merchant.copy();background(im,(365,77,685,181),style);save('shop_background_'+style,im,'SHOP_NEGATIVE')
        im=blank_buy();background(im,(185,100,490,215),style);save('buy_background_'+style,im,'BUY_NEGATIVE')
    # Both types have independently visible, disjoint evidence. Neither is safe
    # to authorize as the single item in the purchase dialog.
    for mode in ('words','icons','contradiction','contradiction_other'):
        im=blank_buy();background(im,(185,100,490,215),'blue')
        if mode=='words':
            paste(im,'buy_ticket_word',(353,117),1,1,Image.Resampling.NEAREST)
            paste(im,'buy_key_word',(445,117),1,1,Image.Resampling.NEAREST)
        elif mode=='icons':
            paste(im,'buy_ticket_icon',(229,164),1,1,Image.Resampling.NEAREST)
            paste(im,'buy_key_icon',(295,164),1,1,Image.Resampling.NEAREST)
        elif mode=='contradiction':
            paste(im,'buy_key_word',(394,117),1,1,Image.Resampling.NEAREST)
            paste(im,'buy_ticket_icon',(254,164),1,1,Image.Resampling.NEAREST)
        else:
            paste(im,'buy_ticket_word',(394,117),1,1,Image.Resampling.NEAREST)
            paste(im,'buy_key_icon',(254,164),1,1,Image.Resampling.NEAREST)
        save('buy_ambiguous_'+mode,im,'BUY_AMBIGUOUS')
    for trusted,opposite in (('key','ticket'),('ticket','key')):
        im=blank_buy();background(im,(185,100,490,215),'blue')
        paste(im,'buy_'+opposite+'_icon',(254,164),1,1,Image.Resampling.NEAREST)
        save('trusted_buy_'+trusted+'_vs_'+opposite,im,'TRUSTED_BUY_CONFLICT',trusted)
        im=merchant.copy();background(im,(365,77,451,181),'blue')
        # Exact opaque text retains an independent original-core trusted product;
        # the new opposite icon occupies the same card.
        word=Image.open(ASSETS/(trusted+'_word.png')).convert('RGB')
        im.paste(word,(round(407-word.width/2),round(93-word.height/2)))
        paste(im,opposite+'_icon',(407,140),1,1,Image.Resampling.NEAREST)
        save('trusted_shop_'+trusted+'_vs_'+opposite,im,'TRUSTED_SHOP_CONFLICT',trusted)
    for name,center in (('strawberry',407),('helmet',507),('orb',605)):
        # Actual non-target goods, cropped from the retained merchant image and
        # composed into both role ROIs. These compositions are synthetic controls.
        item=merchant.crop((center-22,118,center+22,164))
        im=blank_buy();background(im,(185,100,490,215),'blue');im.paste(item,(232,141))
        save('buy_unrelated_'+name,im,'BUY_NEGATIVE')
        im=merchant.copy();background(im,(365,77,451,181),'blue');im.paste(item,(385,117))
        save('shop_unrelated_'+name,im,'SHOP_NEGATIVE')
    # The object alone is insufficient to identify the surrounding screen.
    im=Image.new('RGB',(768,355),(16,16,16));paste(im,'ticket_icon',(407,140),1,1,Image.Resampling.NEAREST)
    save('ungated_ticket',im,'UNGATED')
    manifest=OUT/'cases.tsv';manifest.write_text('\n'.join('\t'.join(row) for row in rows)+'\n')
    metadata={'imagery':'Actual merchant/arena resamplings plus explicitly synthetic foreground/background/size/aspect trials; no live BUY screenshots.',
              'variants':[{'name':v[0],'scale_x':v[1],'scale_y':v[2],'background':v[3],'filter':str(v[4])} for v in variants],
              'original_assets_sha256':{n+'.png':hashlib.sha256((ASSETS/(n+'.png')).read_bytes()).hexdigest() for n in names},
              'actual_fixtures_sha256':{name:hashlib.sha256((ROOT/'integration/shop-viewport-tests/fixtures'/name).read_bytes()).hexdigest() for name in ('merchant-bilinear.png','merchant-nearest.png','arena-bilinear.png','arena-nearest.png')},
              'case_sha256':{row[1]:hashlib.sha256((CASES/row[1]).read_bytes()).hexdigest() for row in rows},
              'generator_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
              'case_count':len(rows)}
    (OUT/'trial-provenance.json').write_text(json.dumps(metadata,indent=2)+'\n')
    return manifest


def comparison():
    result=json.loads((OUT/'results.json').read_text())
    selected=('ticket_icon_pattern_wide','key_icon_blue_tall','buy_ticket_word_light_080','buy_key_icon_dark_125','buy_ambiguous_contradiction','actual_merchant_bilinear')
    by_id={r['id']:r for r in result['cases']}
    font_path=Path('/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf')
    font=ImageFont.truetype(str(font_path),15) if font_path.exists() else ImageFont.load_default()
    small=ImageFont.truetype(str(font_path),13) if font_path.exists() else ImageFont.load_default()
    canvas=Image.new('RGB',(1120,100+len(selected)*175),(246,248,250));d=ImageDraw.Draw(canvas)
    d.text((24,18),'Shop item recognition — independent image trials',font=font,fill=(20,30,44))
    d.text((24,46),'Transformed rows are simulations made from original item assets. No device purchase was tested.',font=small,fill=(70,78,90))
    for i,name in enumerate(selected):
        row=by_id[name];y=90+i*175;im=Image.open(CASES/(name+'.png')).convert('RGB')
        if name.startswith('actual_'):crop=im.crop((345,73,692,183))
        elif name.startswith('buy_'):crop=im.crop((185,98,490,215))
        else:crop=im.crop((365,77,451,181))
        crop.thumbnail((340,130));canvas.paste(crop,(24,y+22));d.text((380,y+6),name,font=font,fill=(20,30,44))
        d.text((380,y+39),'Expected: '+row['expected'],font=small,fill=(70,78,90))
        d.text((380,y+66),'Original: '+row['original'],font=small,fill=(145,66,45))
        d.text((380,y+93),'Updated: '+row['updated'],font=small,fill=(35,100,58))
        d.text((380,y+120),'PASS' if row['passed'] else 'FAIL',font=small,fill=(35,100,58) if row['passed'] else (180,35,35))
        d.line((20,y+163,1100,y+163),fill=(215,220,227))
    canvas.save(OUT/'shop-item-comparison.png')


def main():
    original_templates={entry['file']:entry['sha256'] for entry in json.loads((ROOT/'integration/shop-viewport-tests/provenance/template-provenance.json').read_text())}
    for name in ('ticket_icon','key_icon','ticket_word','key_word','buy_ticket_icon','buy_key_icon','buy_ticket_word','buy_key_word'):
        filename=name+'.png'
        assert hashlib.sha256((ASSETS/filename).read_bytes()).hexdigest()==original_templates[filename], 'original item asset changed: '+filename
    OUT.mkdir(parents=True,exist_ok=True);manifest=generate()
    signatures=OUT/'signatures';classes=OUT/'classes'
    for p in (signatures,classes):
        if p.exists():shutil.rmtree(p)
        p.mkdir()
    java=Path(shutil.which('java')).resolve();javac=[str(java),'-m','jdk.compiler/com.sun.tools.javac.Main','--release','8','-encoding','UTF-8']
    stubs=[ROOT/'integration/stubs/com/cq/popo/core'/name for name in ('RgbImage.java','Observation.java','Recognizer.java','Controller.java','Action.java')]
    stubs+=list((ROOT/'integration/shop-viewport-tests/signatures').rglob('*.java'))
    subprocess.run(javac+['-d',str(signatures),*map(str,stubs)],check=True)
    sources=list((HERE/'tests').rglob('*.java'))+[ROOT/'integration/java/com/cq/popo/ShopViewportAdapter.java',ROOT/'integration/java/com/cq/popo/ShopAvailabilityAdapter.java']
    matcher=ROOT/'integration/java/com/cq/popo/ShopItemMatcher.java'
    if matcher.exists():sources.append(matcher)
    subprocess.run(javac+['-cp',str(signatures),'-d',str(classes),*map(str,sources)],check=True)
    compiled={'source_sha256':{str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest() for p in sources},
              'class_sha256':{str(p.relative_to(classes)):hashlib.sha256(p.read_bytes()).hexdigest() for p in classes.rglob('*.class')}}
    (OUT/'compiled-inputs.json').write_text(json.dumps(compiled,indent=2)+'\n')
    jar=ROOT/'integration/shop-viewport-tests/provenance/v105-core-original.jar'
    record=json.loads((jar.parent/'toolchain-provenance.json').read_text())
    assert hashlib.sha256(jar.read_bytes()).hexdigest()==record['original_core_jar_sha256']
    result=OUT/'results.json'
    for previous in (result,OUT/'shop-item-comparison.png'):
        if previous.exists():previous.unlink()
    run=subprocess.run([str(java),'-Xverify:all','-Djava.awt.headless=true','-cp',str(jar)+os.pathsep+str(classes),'com.cq.popo.ShopItemIntegrationTest',str(ROOT),str(manifest),str(result)])
    if result.exists():comparison()
    return run.returncode


if __name__=='__main__':sys.exit(main())
