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
ents=[];score={};blocks={};coin=[None]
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
        D=sel(t[4],me,pos)[0].data if len(t)>2 else {}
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
                v=score.get((holder(t[6],me,pos)[0],t[7]),0); score[k]=v if t[5]=='=' else score.get(k,0)-v
                assert t[5] in('=','-=')
            elif op=='get': return score.get(k,0)
    elif c=='tag':
        for e in sel(t[1],me,pos): (e.tags.add if t[2]=='add' else e.tags.discard)(t[3])
    elif c=='tp':
        d=sel(t[2],me,pos)
        assert d or 'monster' in t[1],('tp target missing',t)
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
        r=[range(*sorted((int(p//1),int(q//1)))[:1],max(int(p//1),int(q//1))+1) for p,q in zip(a,b)]
        assert len(r[0])*len(r[1])*len(r[2])<=32768
        for x in r[0]:
            for y in r[1]:
                for z in r[2]: blocks[x,y,z]=bl
    elif c=='title':
        for e in sel(t[1],me,pos): e.log.append(' '.join(t[2:]))
    elif c=='playsound':
        for e in sel(t[3],me,pos): e.log.append('SND '+t[1])
    elif c=='data':
        if t[1]=='remove': sel(t[3],me,pos)[0].target=None
        elif t[1]=='get': return me.slot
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
                import operator;O={'=':operator.eq,'<=':operator.le,'>=':operator.ge}[t[4]]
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
V=load(HERE+'/blueprints/night_watch/fnaf-buildonly2.bp')[3]
OFF=(-512,70,333)
norm=lambda s:(s.split('[')[0],frozenset(re.findall(r'(\w+=\w+)',s)))
def snap(): return {k:norm(v) for k,v in blocks.items() if v!='minecraft:air'}
blocks.update({tuple(a+b for a,b in zip(k,OFF)):v for k,v in V.items() if 'void_air' not in v})
ORIG=snap(); at=lambda x,y,z:blocks.get((x+OFF[0],y+OFF[1],z+OFF[2]),'minecraft:air')
for f in glob.glob(ROOT+'**/*.mcfunction',recursive=True):
    for m in re.findall(r'function (eldencraft:[\w/]+)(?=\s|$)',open(f).read()): assert os.path.exists(ROOT+m.split(':')[1]+'.mcfunction'),(f,m)
W=lambda x,y,z:[x+OFF[0]+.5,y+OFF[1],z+OFF[2]+.5]
A=E('player',W(0,-1,40),name='A');B=E('player',W(0,-1,40),name='B');ents+=[A,B]
for p in(A,B): p.data={}
cmd(['function','eldencraft:engine/load'],None,[0,0,0])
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
    assert g('#state')==0 and snap()==READY,[(k,READY.get(k),snap().get(k)) for k in set(READY)|set(snap()) if READY.get(k)!=snap().get(k)][:4]
    assert not A.veh and 'ec.nw.playing' not in A.tags and 'ec.playing' not in A.tags and S.p==one('ec.nw.south0').p
# bounds
an=one('ec.nw.anchor');act=lambda:score.get((an,'ec.active'))
A.p=W(-17,-1,-17.6);tick();assert not act();A.p=W(18,-1,0);tick();assert act()==1;A.p=W(19.8,-1,0);tick();assert act()==0;A.p=list(seat);tick();assert act()==1;print('runs only inside the bounds')
random.seed(2);click(A);assert g('#state')==1 and 'barrier' in at(-13,0,-4) and 'barrier' in at(-12,1,4);
blocks[CB]=blocks[CB].replace('powered=false','powered=true');tick(5);v0=A.veh;assert v0;A.veh=None;tick(15);assert not A.veh;blocks[CB]=blocks[CB].replace('powered=true','powered=false');tick();print('one press opens the cameras once, even while the button is still down')
score[S,'ec.nw.level']=score[NN,'ec.nw.level']=0
lever('north',1);tick();assert all('scorchia' in at(x,y,-4) for x in(-13,-12) for y in(-1,0,1)) and 'barrier' in at(-13,0,4);lever('north',0);tick();assert 'barrier' in at(-13,0,-4);print('lever closes and opens its own door')
button('south');tick();assert 'light' in at(-10,0,5) and 'light' in at(-9,1,5) and at(-10,0,-5)=='minecraft:black_concrete';button('south',0);tick(45);assert at(-10,0,5)=='minecraft:black_concrete';print('button lights its own window, then goes dark')
for s in range(6):
    A.slot=s;click(A) if s==0 else tick(2);assert g('#cam')==s+1 and A.veh and A.p==one(f'ec.nw.cam{s+1}').p
A.veh=None;tick(12);assert A.p==seat and 'ec.nw.viewer' not in A.tags;print('all 6 cameras, sneak returns to office')
# leave mid night
A.p=W(0,-1,40);tick(2);clean();print('leaving resets the build');A.p=list(seat);tick()
click(A);lever('south',1);tick(5);A.online=False;tick(3);clean_ok=g('#state')==0 and snap()==READY;assert clean_ok;A.online=True;tick(3);clean();print('logging off resets')
click(A);click(A);A.p=[90000,0,0];A.veh=None;tick(3);assert 'ec.nw.viewer' not in A.tags and g('#state')==0;A.p=list(seat);tick(2);clean();print('teleported away while on camera resets')
B.p=W(5,-1,0);click(A);tick(5);assert 'ec.nw.playing' not in B.tags and not B.veh;print('someone in the dining room is not pulled into the night');A.p=W(0,-1,60);tick(2);assert g('#state')==0;A.p=list(seat);B.p=W(0,-1,60);tick(2)
REACT={'slow':65,'okay':45,'fast':25} # ticks to react after it reaches a window
def play(strat,seed):
    random.seed(seed);A.p=list(seat);A.log.clear();A.slot=3;click(A);n=0;st={'north':0,'south':0};cl=dict(st);last=(0,0)
    while g('#state'):
        n+=1
        if g('#state')==1:
            if strat=='both' and n==10: lever('north',1);lever('south',1)
            if strat in REACT:
                for sd,m in(('south',S),('north',NN)):
                    st[sd]=st[sd]+1 if score[m,'ec.nw.spot']==3 else 0
                    if st[sd]==REACT[strat]: lever(sd,1)
                    cl[sd]=cl[sd]+1 if st[sd]==0 and not isup(sd) else 0
                    if cl[sd]>40: lever(sd,0)
                if n%100==0: button('north' if n%200 else 'south')
                if n%100==20: button('north',0);button('south',0)
        last=(g('#hour'),g('#power'));tick();assert n<5000
    button('north',0);button('south',0)
    win=any('You survived' in l for l in A.log);tick(30);clean();return win,n/20,last[1]
for s in('nothing','both','slow','okay','fast'):
    Rz=[play(s,k) for k in range(12)];print(f"{s:8} wins {sum(r[0] for r in Rz):2}/12  avg {sum(r[1] for r in Rz)/12:4.0f}s  power left {sum(r[2] for r in Rz)/12:4.0f}")
cmd(['function','eldencraft:shrines/night_watch/uninstall'],A,A.p);X=lambda s:{k:(v[0],frozenset(p for p in v[1] if 'false' not in p)) for k,v in s.items()};assert X(snap())==X(ORIG) and [e for e in ents if e.t!='player']==[];print('uninstall puts the build back exactly')
