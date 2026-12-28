"""The little band: a MIDI file with six channels, written by hand. By Dr.B & Dr.C"""
import math
E=[]                                  # (tick, order, bytes)
Q=96
def ev(t,*b,o=1): E.append((round(t*Q),o,b))
def note(ch,t,l,k,v): ev(t,143+ch,k,v,o=2); ev(t+l,143+ch,k,0,o=0)
for ch,pr,vol,pan in((1,4,92,50),(2,33,110,64),(3,73,104,74),(4,48,20,30),(5,25,78,104),(10,0,104,64)):
    ev(0,191+ch,pr); ev(0,175+ch,7,vol); ev(0,175+ch,10,pan)
CH=[(45,(57,60,64,67)),(41,(57,60,65,69)),(48,(55,60,64,71)),(43,(55,59,62,69))]      # Am7 Fmaj7 Cmaj7 G9
MEL=[[(0,76,1.5),(1.5,74,.5),(2,72,1),(3,69,1)],[(0,72,1.5),(1.5,74,.5),(2,76,2)],[(0,79,1),(1,76,1),(2,74,1),(3,72,1)],[(0,74,3),(3.5,71,.5)],
     [(0,76,.5),(.5,77,.5),(1,76,1),(2,81,2)],[(0,79,1),(1,77,.5),(1.5,76,.5),(2,72,2)],[(0,76,1),(1,79,1),(2,83,1),(3,84,1)],[(0,83,1.5),(1.5,81,.5),(2,79,2)]]
for b in range(16):
    t=4*b; root,ch=CH[b%4]
    for s,l in((0,1.4),(1.5,.4),(2.5,1.3)):                                             # the keys
        for i,k in enumerate(ch): note(1,t+s+i*.012,l,k,78 if s else 88)
    for s,k,l in((0,0,.9),(1.5,0,.4),(2,12,.45),(2.5,7,.45),(3,10 if b%4==0 else 7,.9)): note(2,t+s,l,root-12+k,100 if s==0 else 84)
    if b>=2:
        if b==10: ev(t,194,65)                                                         # a program change in the middle: the flute becomes a saxophone
        for s,k,l in MEL[(b-2)%8]: note(3,t+s,l*.94,k,96)
    for i in range(3 if b<15 else 1): note(4,t,3.98,ch[i]+12,80)
    if b>=4:
        for i in range(8): note(5,t+i*.5+(.04 if i%2 else 0),.45,(ch[(0,2,1,3,2,3,1,2)[i]]+12),62 if i%2 else 76)
    for s in(0,2.5) if b%2==0 else(0,1.75,2.5): note(10,t+s,.1,36,112)
    for s in(1,3): note(10,t+s,.1,38,104)
    for i in range(8): note(10,t+i*.5,.1,46 if(i==7 and b%2) else 42,88 if i%2==0 else 60)
    if b%8==0: note(10,t,.1,49,92)
    if b%8==7:
        for i,k in enumerate((50,48,45,43)): note(10,t+3+i*.25,.1,k,96+i*5)
for i in range(65): ev(16+i*.25,179,7,min(100,20+int(i*1.4)))                          # the strings come nearer
for i in range(17): ev(56+i*.25,226,0,64+round(5*math.sin(i*1.57)))      # a little movement in the melody
note(1,64,3.5,57,80);note(1,64,3.5,64,80);note(2,64,3.5,33,100);note(3,64,3.5,81,90);note(4,64,3.9,69,80);note(10,64,.1,49,100);note(10,64,.1,36,112)
def vl(v):
    o=[v&127]
    while v>127: v>>=7; o.insert(0,v&127|128)
    return bytes(o)
def track(L):
    o=b'';l=0
    for t,_,b in sorted(L,key=lambda e:(e[0],e[1])): o+=vl(t-l)+bytes(b);l=t
    return b'MTrk'+(len(o)+4).to_bytes(4,'big')+o+b'\0\xff\x2f\0'
def by(ch): return[e for e in E if (e[2][0]&15)==ch-1]
def name(s): return(0,-1,(255,3,len(s),*s.encode()))
T=[track([name('The little band'),(0,0,(255,81,3,*int(6e7/104).to_bytes(3,'big'))),(0,0,(255,88,4,4,2,24,8))])]+[track([name(n)]+by(c)) for c,n in((1,'Keys'),(2,'Bass'),(3,'Melody'),(4,'Strings'),(5,'Guitar'),(10,'Drums'))]
open('little-band.mid','wb').write(b'MThd'+(6).to_bytes(4,'big')+(1).to_bytes(2,'big')+len(T).to_bytes(2,'big')+Q.to_bytes(2,'big')+b''.join(T))
print(len(E),len(b''.join(T)))
