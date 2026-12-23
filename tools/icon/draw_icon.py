# Малює іконку додатку (за ескізом Ігоря): python3 tools/icon/draw_icon.py
import math
from PIL import Image, ImageDraw
BG=(13,39,66); HL=(64,163,228); HD=(35,82,124); RED=(231,84,92)
BR=(226,84,104); BY=(246,182,77); BB=(62,158,221)
# original coords (136x147)
hexes=[((68,25),HL),((26,48),HL),((110,48),HL),((26,100),HD),((110,100),HD),((68,123),RED)]
cols=[25,42,59,76,93,110]; rows=[28,36,44,53,61,69,78,86,95,104,112,120]
grid={0:{2:'R'},1:{2:'R'},2:{2:'R',3:'R',5:'R'},3:{0:'Y',2:'Y',3:'Y',5:'Y'},
      4:{0:'Y',1:'Y',2:'Y',3:'Y',5:'Y'},5:{c:'Y' for c in range(6)},
      6:{c:'B' for c in range(6)},7:{c:'B' for c in range(6)},8:{0:'B',2:'B',3:'B',5:'B'},
      9:{0:'Y',2:'Y',3:'Y',5:'Y'},10:{2:'Y',3:'Y'},11:{2:'Y'}}
CMAP={'R':BR,'Y':BY,'B':BB}
def art(size, frac, bg=True):
    S=size*4; im=Image.new('RGBA',(S,S),BG+(255,) if bg else (0,0,0,0)); d=ImageDraw.Draw(im)
    s=S*frac/147; ox=S/2-68*s; oy=S/2-73.5*s
    P=lambda x,y:(ox+x*s,oy+y*s)
    R=24.6*s; ky=1.1
    for (cx,cy),col in hexes:
        X,Y=P(cx,cy)
        d.polygon([(X+R*math.cos(math.radians(a)),Y+R*ky*math.sin(math.radians(a))) for a in range(0,360,60)],fill=col)
    for r,row in grid.items():
        for c,k in row.items():
            X,Y=P(cols[c],rows[r]); w=6*s; h=2.6*s
            d.rounded_rectangle([X-w,Y-h,X+w,Y+h],radius=0.8*s,fill=CMAP[k],outline=BG,width=max(1,int(0.5*s)))
    return im.resize((size,size),Image.LANCZOS)
# Видання USA (python3 tools/icon/draw_icon.py usa): кольори прапора США.
def use_usa_colours():
    global BG,HL,HD,RED,BR,BY,BB,hexes,CMAP
    BG=(10,35,80); W=(240,240,244); RD=(191,32,52); NB=(60,90,170)
    BR=(214,40,62); BY=(250,250,252); BB=(92,140,224)
    hexes=[((68,25),W),((26,48),RD),((110,48),RD),((26,100),NB),((110,100),NB),((68,123),RD)]
    CMAP={'R':BR,'Y':BY,'B':BB}
    # смужки на білому шестикутнику мають бути видні: червоні замість білих
    return BG
# Видання DE (python3 tools/icon/draw_icon.py de): кольори прапора Німеччини.
def use_de_colours():
    global BG,HL,HD,RED,BR,BY,BB,hexes,CMAP
    BG=(22,22,24); GOLD=(255,204,0); RD=(221,0,0); DK=(70,70,74)
    BR=(230,30,30); BY=(255,206,0); BB=(150,150,156)
    hexes=[((68,25),DK),((26,48),RD),((110,48),RD),((26,100),GOLD),((110,100),GOLD),((68,123),RD)]
    CMAP={'R':BR,'Y':BY,'B':BB}
    return BG
# Видання FR (python3 tools/icon/draw_icon.py fr): кольори прапора Франції.
def use_fr_colours():
    global BG,HL,HD,RED,BR,BY,BB,hexes,CMAP
    BG=(0,28,92); W=(244,244,248); RD=(225,30,50); BL=(40,96,214)
    BR=(255,120,132); BY=(168,198,255); BB=(104,150,250)
    # зліва синій, посередині білий, справа червоний — як смуги прапора
    hexes=[((68,25),W),((26,48),BL),((110,48),RD),((26,100),BL),((110,100),RD),((68,123),W)]
    CMAP={'R':BR,'Y':BY,'B':BB}
    return BG
# Видання ES (python3 tools/icon/draw_icon.py es): кольори прапора Іспанії.
def use_es_colours():
    global BG,HL,HD,RED,BR,BY,BB,hexes,CMAP
    BG=(92,10,18); GOLD=(250,190,20); RD=(200,22,34)
    BR=(255,120,110); BY=(255,246,224); BB=(206,36,42)
    # згори червоний, посередині жовтий, знизу червоний — як смуги прапора
    hexes=[((68,25),RD),((26,48),GOLD),((110,48),GOLD),((26,100),GOLD),((110,100),GOLD),((68,123),RD)]
    CMAP={'R':BR,'Y':BY,'B':BB}
    return BG
# Видання IT (python3 tools/icon/draw_icon.py it): кольори прапора Італії.
def use_it_colours():
    global BG,HL,HD,RED,BR,BY,BB,hexes,CMAP
    BG=(8,56,34); W=(244,244,240); RD=(206,43,55); GR=(0,146,70)
    BR=(255,120,124); BY=(255,214,120); BB=(120,214,150)
    # зліва зелений, посередині білий, справа червоний — як смуги прапора
    hexes=[((68,25),W),((26,48),GR),((110,48),RD),((26,100),GR),((110,100),RD),((68,123),W)]
    CMAP={'R':BR,'Y':BY,'B':BB}
    return BG
if __name__=='__main__':
    import sys,os
    ed = sys.argv[1] if len(sys.argv)>1 else ''
    usa = ed=='usa'
    if usa: use_usa_colours()
    if ed=='de': use_de_colours()
    if ed=='fr': use_fr_colours()
    if ed=='es': use_es_colours()
    if ed=='it': use_it_colours()
    R=os.path.join(os.path.dirname(os.path.abspath(__file__)),'../../android/app/src/'+(ed if ed in ('usa','de','fr','es','it') else 'main')+'/res')
    for d in ['mdpi','hdpi','xhdpi','xxhdpi','xxxhdpi']: os.makedirs(f'{R}/mipmap-{d}',exist_ok=True)
    for d,n in [('mdpi',48),('hdpi',72),('xhdpi',96),('xxhdpi',144),('xxxhdpi',192)]:
        art(n,0.94).convert('RGB').save(f'{R}/mipmap-{d}/ic_launcher.png')
    for d,n in [('mdpi',108),('hdpi',162),('xhdpi',216),('xxhdpi',324),('xxxhdpi',432)]:
        art(n,0.62,bg=False).save(f'{R}/mipmap-{d}/ic_launcher_foreground.png')
    art(512,0.94).convert('RGB').save(''+os.path.dirname(os.path.abspath(__file__))+(f'/play_512_{ed}.png' if ed in ('usa','de','fr','es','it') else '/play_512.png'))
