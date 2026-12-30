import struct,gzip,io,nbtlib,sys
from collections import Counter
def load(p):
    d=open(p,'rb').read(); assert struct.unpack('>I',d[:4])[0]==0x0AE5BB36; q=4;S=[]
    for i in range(3):
        n=struct.unpack('>I',d[q:q+4])[0];S.append(d[q+4:q+4+n]);q+=4+n
    H=nbtlib.File.parse(io.BytesIO(S[0])); B=nbtlib.File.parse(io.BytesIO(gzip.decompress(S[2])))
    H=H.get('',H) ; B=B.get('',B); V={}
    for r in B['BlockRegion']:
        st=r['BlockStates'];pal=[]
        for e in st['palette']:
            n=str(e.get('Name',e.get('id'))); pr=e.get('Properties',{})
            pal.append(n+('['+','.join(f'{k}={v}' for k,v in sorted(pr.items()))+']' if pr else ''))
        bits=max(4,(len(pal)-1).bit_length());per=64//bits;w=st.get('data',[])
        for i in range(4096):
            k=0 if len(pal)==1 else ((int(w[i//per])&(2**64-1))>>((i%per)*bits))&((1<<bits)-1)
            if pal[k].startswith('minecraft:structure_void'): continue
            V[int(r['X'])*16+(i&15),int(r['Y'])*16+(i>>8),int(r['Z'])*16+((i>>4)&15)]=pal[k]
    return H,S[1],B,V
if __name__=='__main__':
    H,T,B,V=load(sys.argv[1]); open('thumb.png','wb').write(T)
    print({k:v for k,v in H.items()}); print('keys',list(B.keys()),'BE',len(B.get('BlockEntities',[])),'Ent',len(B.get('Entities',[])),B.get('DataVersion'))
    lo=[min(k[i] for k in V) for i in range(3)];hi=[max(k[i] for k in V) for i in range(3)];print('min',lo,'max',hi,'cells',len(V))
    C=Counter(v.split('[')[0] for v in V.values());print(C.most_common())
    for k,v in sorted(V.items(),key=lambda t:(t[1],t[0])):
        if any(s in v for s in('amethyst','glass','lever','button','scorchia','blackboard','sign','lamp','lantern','lodestone','light','door','torch','chalk','board')) and C[v.split('[')[0]]<60: print(k,v)
    for b in B.get('BlockEntities',[])[:30]: print({k:(str(v)[:160]) for k,v in b.items()})
