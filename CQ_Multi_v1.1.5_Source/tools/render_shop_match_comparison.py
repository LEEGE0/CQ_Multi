#!/usr/bin/env python3
"""Render exact assets, exported production masks and measured trial results."""
from pathlib import Path
import argparse,json
from PIL import Image,ImageDraw,ImageFont

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--font',required=True,type=Path,help='Korean-capable font')
    parser.add_argument('--output',required=True,type=Path)
    args=parser.parse_args()
    root=Path(__file__).resolve().parents[1]
    work=root/'build/shop-item-integration-tests'
    data=json.loads((work/'results.json').read_text())
    assert data['failures']==0,'Only verified final results may be rendered'
    records={row['id']:row for row in data['cases']}
    font=lambda size:ImageFont.truetype(str(args.font),size)
    canvas=Image.new('RGB',(1180,1630),'#eef2f6');draw=ImageDraw.Draw(canvas)
    draw.text((36,20),'상점 이미지 인식 개선',font=font(42),fill='#172b44')
    draw.text((38,79),'버전 1.0.8 유지 · 원본 8개로 만든 시험용 합성자료의 실제 인식 결과',font=font(23),fill='#526176')
    draw.rounded_rectangle((28,128,1152,445),radius=16,fill='white',outline='#d5deea',width=2)
    draw.text((48,143),'① 배경보다 품목의 특징과 윤곽을 비교',font=font(29),fill='#223d5f')
    for n,name in enumerate(('ticket_icon','key_icon')):
        x=52+n*556
        draw.text((x,193),'티켓' if n==0 else '열쇠',font=font(24),fill='#223d5f')
        source=Image.open(root/'app/assets/templates'/f'{name}.png').convert('RGBA')
        selected=Image.open(work/'masks'/f'{name}.png').convert('RGBA')
        for col,im in enumerate((source,selected)):
            tile=Image.new('RGBA',(190,166),'#f3f5f8');td=ImageDraw.Draw(tile)
            for yy in range(0,166,12):
                for xx in range(0,190,12):
                    if (xx//12+yy//12)%2:td.rectangle((xx,yy,xx+11,yy+11),fill='#dce2e9')
            factor=min(164/im.width,142/im.height)
            scaled=im.resize((round(im.width*factor),round(im.height*factor)),Image.Resampling.NEAREST)
            tile.alpha_composite(scaled,((190-scaled.width)//2,(166-scaled.height)//2))
            canvas.paste(tile.convert('RGB'),(x+col*240,232))
            draw.text((x+col*240,404),'원본' if col==0 else '비교에 쓰는 부분',font=font(21),fill='#526176')
    draw.text((40,470),'② 배경·크기·가로세로 비율을 바꿔도 품목 검색',font=font(29),fill='#223d5f')
    rows=[
        ('ticket_icon_blue_100','파란 배경 · 원본 크기',1,1),
        ('buy_key_word_light_080','밝은 배경 · 축소',.8,.8),
        ('ticket_word_dark_125','어두운 배경 · 확대',1.25,1.25),
        ('buy_key_icon_dark_125','열쇠 아이콘 확대',1.25,1.25),
        ('buy_ticket_word_pattern_wide','무늬 배경 · 가로 늘림',1.2,.85),
        ('key_icon_blue_tall','파란 배경 · 세로 늘림',.85,1.15),
    ]
    for i,(case,title,sx,sy) in enumerate(rows):
        row=records[case];assert row['passed'],case
        x=28+(i%2)*576;y=530+(i//2)*292
        draw.rounded_rectangle((x,y,x+548,y+274),radius=14,fill='white',outline='#d5deea',width=2)
        draw.text((x+16,y+12),title,font=font(23),fill='#223d5f')
        image=Image.open(work/'cases'/f'{case}.png').convert('RGB')
        buy=case.startswith('buy_');word='_word_' in case
        cropbox=(325,89,465,148) if buy and word else (185,115,325,211) if buy else (353,72,464,187)
        overlay=ImageDraw.Draw(image)
        matching=[d for d in row.get('detections',[]) if d['type']==('ticket' if 'ticket' in case else 'key')]
        if matching:
            hit=max(matching,key=lambda d:d['score']);offset=row.get('canvasOffsetX',0)
            bx=hit['x']-offset;by=hit['y']
            overlay.rectangle((bx,by,bx+hit['width']-1,by+hit['height']-1),outline='#19e79a',width=1)
        crop=image.crop(cropbox);factor=min(205/crop.width,180/crop.height)
        crop=crop.resize((round(crop.width*factor),round(crop.height*factor)),Image.Resampling.NEAREST)
        canvas.paste(crop,(x+14,y+58+(180-crop.height)//2))
        item='티켓' if 'ticket' in case else '열쇠';expected='ticket' if 'ticket' in case else 'key'
        original_ok=('item='+expected) in row['original'] or (expected+'@') in row['original']
        draw.text((x+236,y+68),'기존: '+('인식' if original_ok else '찾지 못함'),font=font(25),fill='#795641' if original_ok else '#b54b42')
        draw.text((x+236,y+109),'개선: '+item+' 인식',font=font(25),fill='#17774d')
        draw.text((x+236,y+169),f'가로 {sx:.2f}배',font=font(21),fill='#526176')
        draw.text((x+236,y+201),f'세로 {sy:.2f}배',font=font(21),fill='#526176')
    negatives=[r for r in data['cases'] if 'POSITIVE' not in r['kind']]
    draw.text((38,1435),f'시험 {len(data["cases"])}건 통과 · 상품 없음·다른 품목·상충하는 증거도 별도 검사',font=font(23),fill='#223d5f')
    draw.text((38,1482),'초록 테두리는 수정 코드가 반환한 위치입니다. 배경 체크무늬는 제외된 부분입니다.',font=font(21),fill='#526176')
    draw.text((38,1523),'합성 시험자료이며, 실기기에서의 구매 완료를 확인한 이미지는 아닙니다.',font=font(21),fill='#526176')
    args.output.parent.mkdir(parents=True,exist_ok=True);canvas.save(args.output)
    print(args.output)

if __name__=='__main__':main()
