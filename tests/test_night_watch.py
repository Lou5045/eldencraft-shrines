# Plays Night Watch in a small simulated world built from the blueprint.
# It checks the rules, not how Minecraft looks or feels. Run: python tests/test_night_watch.py
import re,random,json
import os,glob
HERE=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ROOT=HERE+'/datapack/data/eldencraft/function/'
cache={}
def fn(n):
    n=n.split(':')[1]
    if n not in cache: cache[n]=[l.strip() for l in open(ROOT+n+'.mcfunction') if l.strip() and l[0]!='#']
    return cache[n]
class E:
    def __init__(s,t,p,tags=(),rot=(0,0),name=None): s.t=t;s.p=list(p);s.tags=set(tags);s.rot=rot;s.name=name;s.veh=None;s.slot=0;s.online=True;s.target=None;s.log=[]
ents=[];score={};blocks={};be={};storage={};coin=[None]
def split(s):
    out=[];d=0;q=None;c=''
    for i,ch in enumerate(s):
        if q:
            c+=ch
            if ch==q: q=None
            continue
        if ch in'"\'': q=ch
        if ch in'[{': d+=1
        if ch in']}': d-=1
        if ch==' ' and d==0: out.append(c);c=''
        else: c+=ch
    return out+[c]
def dist(a,b): return sum((x-y)**2 for x,y in zip(a,b))**.5
def sel(s,me,pos):
    if s[0]!='@': return[s]
    k=s[1]; a=re.findall(r'(\w+)=(\{[^}]*\}|[^,\]]+)',s[3:-1]) if len(s)>2 else []
    L=[me] if k=='s' else [e for e in ents if (k=='e' or e.t=='player') and e.online]
    lim=None;box={}
    for K,v in a:
        if K=='type': L=[e for e in L if 'minecraft:'+e.t==v]
        elif K=='gamemode': pass
        elif K=='tag': L=[e for e in L if (v[1:] not in e.tags if v[0]=='!' else v in e.tags)]
        elif K=='distance': L=[e for e in L if dist(e.p,pos)<=float(v[2:])]
        elif K=='scores':
            o,r=v[1:-1].split('='); L=[e for e in L if rng(score.get((e,o)),r)]
        elif K in('dx','dy','dz'): box[K]=int(v)
        elif K=='limit': lim=int(v)
        elif K=='sort': L.sort(key=lambda e:dist(e.p,pos))
        else: raise Exception(K)
    if box: L=[e for e in L if all(o-.3<=e.p[i]<=o+d+1.3 for i,(o,d) in enumerate(zip(pos,(box['dx'],box['dy'],box['dz']))))]
    return L[:lim]
def match(b,w):
    P=lambda s:(s.split('[')[0],set(re.findall(r'(\w+=\w+)',s)));b=P(b);w=P(w);return (b[0]==w[0] or (w[0]=='#minecraft:buttons' and b[0].endswith('_button'))) and w[1]<=b[1]
def rng(v,r):
    if v is None: return False
    if '..' not in r: return v==int(r)
    a,b=r.split('..'); return (a==''or v>=int(a)) and (b==''or v<=int(b))
def co(t,pos): return[pos[i]+float(x[1:] or 0) if x[0]=='~' else float(x) for i,x in enumerate(t)]
def holder(s,me,pos): return sel(s,me,pos)
def cmd(t,me,pos):
    c=t[0]
    if c=='execute': return ex(t[1:],[(me,pos)],None)
    if c=='function':
        if t[1][0]=='#':
            for v in json.load(open(HERE+'/datapack/data/eldencraft/tags/function/'+t[1].split(':')[1]+'.json'))['values']: cmd(['function',v],me,pos)
            return
        D={} if len(t)<3 else {k:str(v).replace(' ','') for k,v in storage[t[5]].items()} if t[3]=='storage' else sel(t[4],me,pos)[0].data
        for l in fn(t[1]):
            if l[0]=='$': l=re.sub(r'\$\((\w+)\)',lambda m:D[m[1]],l[1:])
            cmd(split(l),me,pos)
    elif c=='scoreboard':
        if t[1]=='objectives': return
        op=t[2]
        for h in holder(t[3],me,pos):
            k=(h,t[4])
            if op=='set': score[k]=int(t[5])
            elif op=='add': score[k]=score.get(k,0)+int(t[5])
            elif op=='remove': score[k]=score.get(k,0)-int(t[5])
            elif op=='operation':
                v=score.get((holder(t[6],me,pos)[0],t[7]),0); o=score.get(k,0);score[k]={'=':lambda:v,'-=':lambda:o-v,'%=':lambda:o%v,'*=':lambda:o*v,'/=':lambda:o//v}[t[5]]()
            elif op=='get': return score.get(k,0)
    elif c=='tag':
        for e in sel(t[1],me,pos): (e.tags.add if t[2]=='add' else e.tags.discard)(t[3])
    elif c=='tp':
        if t[2][0]=='~':
            for e in sel(t[1],me,pos): e.p=co(t[2:5],pos)
            return
        d=sel(t[2],me,pos)
        assert d or 'monster' in t[1] or 'foxy' in t[1],('tp target missing',t)
        for e in sel(t[1],me,pos): e.p=list(d[0].p);e.rot=d[0].rot;e.veh=None
    elif c=='ride':
        e=sel(t[1],me,pos)
        if not e: return
        e=e[0]
        if t[2]=='dismount': e.veh=None
        else:
            v=sel(t[3],me,pos); assert v,'no seat'; assert not any(x.veh is v[0] and x is not e for x in ents); e.veh=v[0]
    elif c=='kill':
        for e in sel(t[1],me,pos):
            ents.remove(e)
            for x in ents:
                if x.veh is e:x.veh=None
    elif c=='summon':
        n=t[5] if len(t)>5 else ''; tags=re.findall(r'"([^"]+)"',re.search(r'Tags:\[([^\]]*)',n)[1])
        r=re.search(r'Rotation:\[([-\d.]+)f,([-\d.]+)f',n); ents.append(E(t[1][10:],co(t[2:5],pos),tags,(float(r[1]),float(r[2])) if r else (0,0)));d=re.search(r'data:\{([^}]*)\}',n);ents[-1].data={k:v.strip('"').removesuffix('d') if k!='id' else v.strip('"') for k,v in (p.split(':',1) for p in d[1].split(','))} if d else {}
    elif c in('fill','setblock'):
        a=co(t[1:4],pos); b=co(t[4:7],pos) if c=='fill' else a; bl=t[7 if c=='fill' else 4]
        nb=re.fullmatch(r'(.*?)\{values:\(([\d,]+)\),glow:(\d),waxed:(\d)\}',bl)
        if nb: bl=nb[1]
        r=[range(*sorted((int(p//1),int(q//1)))[:1],max(int(p//1),int(q//1))+1) for p,q in zip(a,b)]
        assert len(r[0])*len(r[1])*len(r[2])<=32768
        if bl.startswith('minecraft:light') and any((x,y,z) in blocks and blocks[x,y,z] not in('minecraft:air',) for x in r[0] for y in r[1] for z in r[2]): raise Exception('light would replace a block')
        for x in r[0]:
            for y in r[1]:
                for z in r[2]:
                    if blocks.get((x,y,z),'').split('[')[0]!=bl.split('[')[0]: be.pop((x,y,z),None)
                    blocks[x,y,z]=bl
                    if nb: be[x,y,z]={'values':tuple(map(int,nb[2].split(','))),'glow':int(nb[3]),'waxed':int(nb[4])}
    elif c=='title':
        for e in sel(t[1],me,pos): e.log.append(' '.join(t[2:]))
    elif c=='playsound':
        for e in sel(t[3],me,pos): e.log.append('SND '+t[1])
    elif c=='data':
        if t[1]=='remove': sel(t[3],me,pos)[0].target=None
        elif t[1]=='get':
            e=sel(t[3],me,pos)[0]; return e.slot if t[4]=='SelectedItemSlot' else int(e.rot[int(t[4][-2])]//1)
        elif t[1]=='merge': one('ec.nw.prompt').shown='1.0f' in t[4]
        elif t[1:3]==['modify','storage']:
            if t[6]=='from': storage[t[4]]=dict(be.get(tuple(int(v//1) for v in co(t[8:11],pos)),{}))
            elif t[4]=='usage': storage['usage']=t[7]
            else: path,key=t[4].rsplit('.',1); storage[path][key]=t[7].strip('"')
        else: raise Exception(t)
    elif c in('effect','bossbar'): pass
    elif c=='tellraw':
        for e in sel(t[1],me,pos): e.log.append(' '.join(t[2:]))
    elif c=='random': a,b=t[2].split('..'); return random.randint(int(a),int(b))
    else: raise Exception(t)
def ex(t,ctx,store):
    while True:
        k=t[0]
        if k=='run':
            for m,p in ctx:
                r=cmd(t[1:],m,p)
                if store: score[store]=r
            return
        if k=='as': ctx=[(e,p) for m,p in ctx for e in sel(t[1],m,p)];t=t[2:]
        elif k=='at': ctx=[(m,list(e.p)) for m,p in ctx for e in sel(t[1],m,p)];t=t[2:]
        elif k=='align': ctx=[(m,[x//1 for x in p]) for m,p in ctx];t=t[2:]
        elif k=='positioned': ctx=[(m,co(t[1:4],p)) for m,p in ctx];t=t[4:]
        elif k=='on': ctx=[(getattr(m,{'vehicle':'veh','target':'target'}[t[1]],None),p) for m,p in ctx];ctx=[c for c in ctx if c[0]];t=t[2:]
        elif k=='store' and t[2]=='bossbar': t=t[5:]
        elif k=='store' and t[1]=='success':
            key=(holder(t[3],*ctx[0])[0],t[4]);w=t[6:];assert w[0]=='block';score[key]=int(match(blocks.get(tuple(int(v//1) for v in co(w[1:4],ctx[0][1])),'minecraft:air'),w[4]));return
        elif k=='store': store=(holder(t[3],*ctx[0])[0],t[4]) if ctx else None;t=t[5:]
        elif k in('if','unless'):
            w=k=='if'
            if t[1]=='entity': f=lambda m,p,a=t[2]:bool(sel(a,m,p));n=3
            elif t[1]=='predicate': f=lambda m,p:coin[0] if coin[0] is not None else random.random()<.6;n=3
            elif t[1]=='block': f=lambda m,p,a=t:match(blocks.get(tuple(int(v//1) for v in co(a[2:5],p)),'minecraft:air'),a[5]);n=6
            elif t[1]=='data': f=lambda m,p:m.target is not None;n=5
            elif t[4]=='matches': f=lambda m,p,a=t:rng(score.get((holder(a[2],m,p)[0],a[3])),a[5]);n=6
            else:
                import operator;O={'=':operator.eq,'<=':operator.le,'>=':operator.ge,'>':operator.gt}[t[4]]
                f=lambda m,p,a=t,O=O:O(score.get((holder(a[2],m,p)[0],a[3]),0),score.get((holder(a[5],m,p)[0],a[6]),0));n=7
            ctx=[c for c in ctx if f(*c)==w];t=t[n:]
            if not t: raise Exception
        else: raise Exception(t)

def tick(n=1):
    for _ in range(n): cmd(['function','eldencraft:engine/tick'],None,[0,0,0])
g=lambda k:score.get((k,'ec.nw'))
one=lambda tag: next(e for e in ents if tag in e.tags)
# ---------------------------------------------------------------- world
import sys; sys.path.insert(0,HERE+'/tools')
from readbp import load
BP=load(HERE+'/blueprints/night_watch/fnaf4.bp');V=BP[3]
OFF=(-512,70,333)
norm=lambda s:(s.split('[')[0],frozenset(p for p in re.findall(r'(\w+=\w+)',s) if not p.endswith('=false')))
def snap(): return {k:norm(v) for k,v in blocks.items() if v!='minecraft:air'}
blocks.update({tuple(a+b for a,b in zip(k,OFF)):v for k,v in V.items() if 'void_air' not in v})
for b in BP[2]['BlockEntities']:
    if 'blackboard' in str(b['id']): be[tuple(int(b[c])+o for c,o in zip('xyz',OFF))]={'values':tuple(int(v) for v in b['values']),'glow':int(b['glow']),'waxed':int(b['waxed'])}
ART={k:dict(v) for k,v in be.items()};assert len(ART)==10
ORIG=snap(); at=lambda x,y,z:blocks.get((x+OFF[0],y+OFF[1],z+OFF[2]),'minecraft:air')
for f in glob.glob(ROOT+'**/*.mcfunction',recursive=True):
    for m in re.findall(r'function (eldencraft:[\w/]+)(?=\s|$)',open(f).read()): assert os.path.exists(ROOT+m.split(':')[1]+'.mcfunction'),(f,m)
W=lambda x,y,z:[x+OFF[0]+.5,y+OFF[1],z+OFF[2]+.5]
A=E('player',W(0,-1,40),name='A');B=E('player',W(0,-1,40),name='B');ents+=[A,B]
for p in(A,B): p.data={}
cmd(['function','eldencraft:engine/load'],None,[0,0,0])
for k,v in(('#full_turn',360),('#minus',-1),('#ten',10),('#four',4)): assert score[k,'ec.nw']==v
INST=['function','eldencraft:shrines/night_watch/install']
cmd(INST,A,A.p);assert any('Could not find' in l for l in A.log) and len(ents)==2 and snap()==ORIG;print('install refuses outside the office')
n=0
for x in range(-16,-9):
    for z in range(-3,4):
        A.p=W(x,-1,z);cmd(INST,A,A.p);assert one('ec.nw.anchor').p==W(-12,-1,0);n+=1
parts=len(ents);print('install works from',n,'spots, parts',parts-2)
READY=snap();diff=set(ORIG)-set(READY);assert all('amethyst' in ORIG[k][0] or ORIG[k][0] in('minecraft:glass','create:scorchia_pillar') for k in diff) and all(ORIG[k]==READY[k] for k in READY);print('install only hid',len(diff),'blocks: amethyst, glass and the two doors')
seat=one('ec.nw.chair').p;S=one('ec.nw.south');NN=one('ec.nw.north')
def lever(side,on):
    z={'north':-3,'south':3}[side];k=(-14+OFF[0],0+OFF[1],z+OFF[2]);blocks[k]=re.sub(r'powered=\w+','powered='+('true' if on else 'false'),blocks[k])
def button(side,on=True):
    z={'north':-3,'south':3}[side];k=(-11+OFF[0],0+OFF[1],z+OFF[2]);blocks[k]=re.sub(r'powered=\w+','powered='+('true' if on else 'false'),blocks[k])
isup=lambda side:'powered=false' in at(-14,0,{'north':-3,'south':3}[side])
CB=(-9+OFF[0],0+OFF[1],-1+OFF[2])
def click(p=None):
    blocks[CB]=blocks[CB].replace('powered=false','powered=true');tick();blocks[CB]=blocks[CB].replace('powered=true','powered=false');tick()
def clean():
    assert be==ART,'drawings changed'
    assert one('ec.nw.prompt').shown
    assert g('#state')==0 and snap()==READY,[(k,READY.get(k),snap().get(k)) for k in set(READY)|set(snap()) if READY.get(k)!=snap().get(k)][:4]
    assert not A.veh and 'ec.nw.playing' not in A.tags and 'ec.playing' not in A.tags and S.p==one('ec.nw.south0').p
# bounds
an=one('ec.nw.anchor');act=lambda:score.get((an,'ec.active'))
A.p=W(-17,-1,-17.6);tick();assert not act();A.p=W(18,-1,0);tick();assert act()==1;A.p=W(19.8,-1,0);tick();assert act()==0;A.p=list(seat);tick();assert act()==1;print('runs only inside the bounds')
random.seed(2);click(A);assert g('#state')==1 and 'barrier' in at(-13,0,-4) and 'barrier' in at(-12,1,4);
blocks[CB]=blocks[CB].replace('powered=false','powered=true');tick(5);v0=A.veh;assert v0;A.veh=None;tick(15);assert not A.veh;blocks[CB]=blocks[CB].replace('powered=true','powered=false');tick();print('one press opens the cameras once, even while the button is still down')
score[S,'ec.nw.level']=score[NN,'ec.nw.level']=0
lever('north',1);tick();assert all('scorchia' in at(x,y,-4) for x in(-13,-12) for y in(-1,0,1)) and 'barrier' in at(-13,0,4);lever('north',0);tick();assert 'barrier' in at(-13,0,-4);print('lever closes and opens its own door')
button('south');tick();assert 'glass_pane' in at(-10,0,4) and 'glass_pane' in at(-9,1,4) and 'light' in at(-10,1,5) and 'blackboard' in at(-10,0,-4);button('south',0);tick(45);assert 'blackboard' in at(-10,0,4) and at(-10,1,5)=='minecraft:air' and be==ART;print('light turns the window to glass, then the blackboards come back with their drawings')
for s in range(6):
    A.slot=s;click(A) if s==0 else tick(2);assert g('#cam')==s+1 and A.veh and A.p==one(f'ec.nw.cam{s+1}').p
A.veh=None;tick(12);assert A.p==seat and 'ec.nw.viewer' not in A.tags;print('all 6 cameras, sneak returns to office')
def solid_at(x,y,z):
    b=blocks.get((int(x//1),int(y//1),int(z//1)),'minecraft:air').split('[')[0].split(':')[1];return not(b in('air','light','barrier','cobweb') or 'curtain' in b or 'bunting' in b or 'lantern' in b)
# look limit
A.slot=3;click(A);cam=one('ec.nw.cam4');assert A.veh and A.rot==cam.rot
for dy,dp,snaps in((30,0,0),(-34,18,0),(40,0,1),(-50,0,1),(0,25,1),(0,-25,1),(180,0,1)):
    A.rot=(((cam.rot[0]+dy+180)%360)-180,cam.rot[1]+dp);tick();assert (A.rot==cam.rot)==bool(snaps),(dy,dp,A.rot);assert A.veh and 'ec.nw.viewer' in A.tags;A.rot=cam.rot
A.slot=1;tick(2);c2=one('ec.nw.cam2');assert c2.p[2]==W(0,0,6)[2] and one('ec.nw.cam1').p[2]==W(0,0,-6)[2];A.rot=(c2.rot[0]-60,c2.rot[1]);tick();assert A.rot==c2.rot and A.p==c2.p;print('look limit snaps back, small glances are fine');A.veh=None;tick(12)
# prompt
assert not one('ec.nw.prompt').shown;A.p=W(0,-1,60);tick(3);A.p=W(5,-1,0);B.p=W(0,-1,60);A.log.clear();tick(80);assert any('Press the camera button' in l for l in A.log) and one('ec.nw.prompt').shown;print('start prompt shows inside the building when no night is running');A.p=list(seat);A.log.clear();tick(2);click(A);A.log.clear();score[S,'ec.nw.level']=score[NN,'ec.nw.level']=-99;tick(60);assert not any('Press the camera' in l for l in A.log)
# window, then door, then in
SEQ=[]
score[S,'ec.nw.spot']=3;score[S,'ec.nw.timer']=1;score[S,'ec.nw.level']=99;n=0
while g('#state')==1:
    tick();n+=1
    if not SEQ or SEQ[-1][0]!=score[S,'ec.nw.spot']: SEQ.append((score[S,'ec.nw.spot'],n))
assert [a for a,_ in SEQ]==[4,5] and 78<=SEQ[1][1]-SEQ[0][1]<=82 and 78<=n-SEQ[1][1]<=82;tick(50);clean();print('4 seconds at the window, 4 seconds in the doorway, then it gets in')
# curtain
F=one('ec.nw.foxy');home=one('ec.nw.foxy_home').p;op=lambda:'open=true' in at(5,0,-8)
def start():
    A.p=W(0,-1,60);tick(2);A.p=list(seat);tick(2);A.slot=0;click(A);score[S,'ec.nw.level']=score[NN,'ec.nw.level']=-99
def look(cam,n):
    A.slot=cam-1;click(A);tick(n);A.veh=None;tick(2)
start();assert F.p==home and not op();tick(250);look(5,3);tick(250);assert not op();tick(75);assert op() and all('open=true' in at(x,y,-8) for x in(4,5,6) for y in(0,1));print('curtain opens only after 16 seconds without a look')
look(5,34);assert not op();print('watching the open curtain closes it');tick(325);assert op();look(6,40);assert op();tick(162);assert g('#foxy')==2 and F.p!=home
lever('north',1);path=[]
while g('#foxy')==2: pw=g('#power');tick();path.append(tuple(F.p))
assert 100<=pw-g('#power')<=112,pw-g('#power')
for x,y,z in path[7:]: assert not any(solid_at(x,y+h,z) for h in(.2,1,1.7)),(x-OFF[0],y-OFF[1],z-OFF[2])
assert dist(path[-1],one('ec.nw.north4').p)<.6,(path[-1],one('ec.nw.north4').p);A.log.clear();tick(40);assert g('#state')==1 and g('#foxy')==0 and F.p==home and not op();print('it runs the left hallway in',len(path)/20,'seconds, knocks on a closed door, takes 10% power, and goes back');lever('north',0)
start();n=0
while g('#state')==1: tick();n+=1
assert 590<n<620;print(f'never checking the curtain loses in {n/20:.0f} seconds')
tick(30);assert any('left hallway' in l for l in A.log);tick(30);clean();print('open left door: it gets in')
# usage meter
click(A);score[S,'ec.nw.level']=score[NN,'ec.nw.level']=-99;tick(2);bars=lambda:storage['usage'].count('\u25ae') or storage['usage'].count('\\u25ae');U=[bars()];lever('north',1);tick(2);U.append(bars());lever('south',1);tick(2);U.append(bars());button('north');tick(2);U.append(bars());button('north',0);click(A);tick(1);U.append(bars());lever('north',0);lever('south',0);tick(45);U.append(bars());A.veh=None;tick(2);U.append(bars());assert U==[1,2,3,4,5,2,1],U;assert any('usage' in l and 'percent' in l for l in A.log);A.p=W(0,-1,60);tick(2);A.p=list(seat);tick(2);print('usage meter counts doors, lights and cameras')
# kitchen
def kitchen(roll):
    click(A);score[S,'ec.nw.level']=score[NN,'ec.nw.level']=-99;score['#kitchen_chance','ec.nw']=roll;score['#foxy_open','ec.nw']=10**6;score[S,'ec.nw.spot']=2;A.log.clear();tick(70);a=sum('note_block' in l for l in A.log);tick(130);b=sum('note_block' in l for l in A.log)
    score[S,'ec.nw.spot']=3;tick(2);A.log.clear();tick(60);c=sum('note_block' in l for l in A.log);A.p=W(0,-1,60);tick(2);A.p=list(seat);tick(2);return a,b>20,c
assert kitchen(100)==(0,True,0) and kitchen(0)==(0,False,0);print('kitchen music waits, plays, and stops when it leaves')
# leave mid night
A.p=W(0,-1,40);tick(2);clean();print('leaving resets the build');A.p=list(seat);tick()
click(A);lever('south',1);tick(5);A.online=False;tick(3);clean_ok=g('#state')==0 and snap()==READY;assert clean_ok;A.online=True;tick(3);clean();print('logging off resets')
click(A);click(A);A.p=[90000,0,0];A.veh=None;tick(3);assert 'ec.nw.viewer' not in A.tags and g('#state')==0;A.p=list(seat);tick(2);clean();print('teleported away while on camera resets')
B.p=W(8,-1,2);C=E('player',W(0,-1,40),name='C');C.data={};ents.append(C);tick(2);click(A);tick(5);assert B.p==seat and all('ec.nw.playing' in p.tags for p in(A,B)) and 'ec.nw.playing' not in C.tags and C.p==W(0,-1,40);print('starting brings everyone in the building to the office, but nobody outside it');B.p=W(0,-1,60);tick(1);ents.remove(C);A.p=W(0,-1,60);tick(2);assert g('#state')==0;A.p=list(seat);B.p=W(0,-1,60);tick(2)
REACT={'slow':85,'okay':60,'fast':25} # ticks to react after it reaches a door
AMB=[0,0,0]
def play(strat,seed):
    random.seed(seed);A.p=list(seat);A.log.clear();A.slot=3;click(A);n=0;st={'north':0,'south':0};cl=dict(st);last=(0,0)
    while g('#state'):
        n+=1
        if g('#state')==1:
            if strat=='both' and n==10: lever('north',1);lever('south',1)
            if strat in REACT:
                for sd,m in(('south',S),('north',NN)):
                    st[sd]=st[sd]+1 if score[m,'ec.nw.spot']==score[m,'ec.nw.last'] else 0
                    if st[sd]==REACT[strat]: lever(sd,1)
                    cl[sd]=cl[sd]+1 if st[sd]==0 and not isup(sd) else 0
                    if cl[sd]>40: lever(sd,0)
                if n>200 and n%280==0 and not A.veh and g('#state')==1: A.slot=4;blocks[CB]=blocks[CB].replace('powered=false','powered=true')
                if n%280==8: blocks[CB]=blocks[CB].replace('powered=true','powered=false')
                if A.veh and n%280==40: A.veh=None
                if n%100==0: button('north' if n%200 else 'south')
                if n%100==20: button('north',0);button('south',0)
        last=(g('#hour'),g('#power'));L0=len(A.log);tick();new=A.log[L0:];AMB[0]+=any('ambient.cave' in l for l in new);AMB[1]+=any(x in l for l in new for x in('sniff','phantom','vex','chain.step','wooden_door','shriek','ominous','allay'));AMB[2]+=1;assert n<5000
    button('north',0);button('south',0);blocks[CB]=blocks[CB].replace('powered=true','powered=false');A.veh=None if g('#state')==0 else A.veh
    win=any('You survived' in l for l in A.log);tick(30);clean();return win,n/20,last[1]
for s in('nothing','both','slow','okay','fast'):
    Rz=[play(s,k) for k in range(12)];print(f"{s:8} wins {sum(r[0] for r in Rz):2}/12  avg {sum(r[1] for r in Rz)/12:4.0f}s  power left {sum(r[2] for r in Rz)/12:4.0f}")
print(f'per minute of play: {AMB[0]/AMB[2]*1200:.1f} cave sounds, {AMB[1]/AMB[2]*1200:.1f} scares')
cmd(['function','eldencraft:shrines/night_watch/uninstall'],A,A.p);X=lambda s:{k:(v[0],frozenset(p for p in v[1] if 'false' not in p)) for k,v in s.items()};assert X(snap())==X(ORIG) and be==ART and [e for e in ents if e.t!='player']==[];print('uninstall puts the build back exactly')
