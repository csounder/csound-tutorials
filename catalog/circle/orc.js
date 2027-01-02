/* What a Circle Sings: the outline of a shape is its sound wave. Left ear: how far to the side the pen is. Right ear: how high it is. Dr.B & Dr.C, January 2027 */
export const ORC=`giMax   = 12
gkX[]  init giMax
gkY[]  init giMax
gkR[]  init giMax
gkKey[] init giMax
gkOn[] init giMax
gkIn[] init giMax*giMax
gkSd[] init giMax*16

instr 1                              ; one number on a page changes: p4 table, p5 place, p6 value
 tablew p6, p5, p4
endin

instr 10                             ; a shape. p4 which one, p5 the time of the piece at its beginning, p6 its full length, p7 how long it is here already
in_    = int(p4)
iw     = in_*16
iwx    = 100+in_                     ; its outline: to the side
iwy    = 120+in_                     ; its outline: up
ipx    = 140+in_                     ; its way: to the side
ipy    = 160+in_                     ; its way: up
kt     = p5+timeinsts:k()
kcx    table iw, 90
kcy    table iw+1, 90
krx    table iw+2, 90
kry    table iw+3, 90
kT     table iw+4, 90                ; seconds for one round
kph    table iw+5, 90
ksz    table iw+6, 90
kspin  table iw+7, 90                ; turns in one second
kcol   table iw+8, 90
ku     = (kt/max(.05, kT)+kph)*128
kdx    tablei ku, ipx, 0, 0, 1
kdy    tablei ku, ipy, 0, 0, 1
kx     = limit(kcx+kdx*krx, 0, 1)
ky     = limit(kcy+kdy*kry, 0, 1)
ksz    portk ksz, .03, i(ksz)
; ---- how high it stands is the tone
kraw   = gkLow+gkSpan*(1-ky)
ksnap  table kraw+.5, 91
kkey   = (gkFree > .5 ? kraw : ksnap)
kkey   portk kkey, .004+gkGlide*.25, i(kkey)
kcps   = cpsmidinn(kkey)
; ---- the pen goes around the outline, so many times in a second
aph    phasor kcps
ax     table3 aph, iwx, 1, 0, 1
ay     table3 aph, iwy, 1, 0, 1
if kcol == 2 then                    ; orange: three pens, a little out of tune
aph2   phasor kcps*1.006, .3
aph3   phasor kcps*.9945, .6
ax2    table3 aph2, iwx, 1, 0, 1
ay2    table3 aph2, iwy, 1, 0, 1
ax3    table3 aph3, iwx, 1, 0, 1
ay3    table3 aph3, iwy, 1, 0, 1
ax     = (ax+ax2+ax3)*.6
ay     = (ay+ay2+ay3)*.6
elseif kcol == 6 then                ; violet: an octave above and an octave below
aph4   phasor kcps*2
aph5   phasor kcps*.5
ax4    table3 aph4, iwx, 1, 0, 1
ay4    table3 aph4, iwy, 1, 0, 1
ax5    table3 aph5, iwx, 1, 0, 1
ay5    table3 aph5, iwy, 1, 0, 1
kshim  lfo .4, 5.3
ax     = ax*.6+ax4*(.3+kshim*.5)+ax5*.5
ay     = ay*.6+ay4*(.3-kshim*.5)+ay5*.5
endif
; ---- the shape turns, and the two ears turn with it
kang   = 6.2831853*kspin*kt
aL     = ax*cos(kang)-ay*sin(kang)
aR     = ax*sin(kang)+ay*cos(kang)
if kcol == 1 then                    ; red: too loud for its tube
aL     = tanh(aL*5)*.62
aR     = tanh(aR*5)*.62
elseif kcol == 4 then                ; green: breath
anz    rand 1
anb    reson anz, kcps*2, kcps*.25, 2
anc    reson anz, kcps*3.01, kcps*.3, 2
aL     = aL*.45+anb*.35
aR     = aR*.45+anc*.35
elseif kcol == 5 then                ; blue: soft
aL     tone aL, kcps*1.6
aR     tone aR, kcps*1.6
aL     = aL*1.35
aR     = aR*1.35
elseif kcol == 7 then                ; pink: folded
aL     = sin(aL*(3.4+1.6*sin(kt*.9)))*.62
aR     = sin(aR*(3.4+1.6*sin(kt*.9)))*.62
endif
kst    = 1
if kcol == 3 then                    ; yellow: struck, again and again
kst    = exp(-5*frac(kt*gkPulse/60*2))
endif
kst    port kst, .003, 1
; ---- big is loud. Low tones need a little more
kamp   = .30*(ksz/.2)^.75*(1+.5*limit((52-kkey)/24, 0, 1))*(1-.45*limit((kkey-76)/20, 0, 1))
ifade  = min(.6, p6*.25)
ktin   = p7+timeinsts:k()
kfade  = limit(ktin/ifade, 0, 1)*limit((p6-ktin)/ifade, 0, 1)
aedge  linsegr 0, .01, 1, .06, 0
aamp   interp kamp*kst*kfade
aamp   = aamp*aedge
kpl    = cos(kx*1.5707963)*1.25
kpr    = sin(kx*1.5707963)*1.25
apl    interp kpl
apr    interp kpr
gaL    = gaL+aL*aamp*apl
gaR    = gaR+aR*aamp*apr
gkX[in_] = kx
gkY[in_] = ky
gkR[in_] = ksz
gkKey[in_] = kkey
gkOn[in_] = (release:k() == 1 || kfade < .05 ? 0 : 1)
if release:k() == 1 then
gkOn[in_] = 0
endif
endin

instr 30                             ; who meets whom? It looks 86 times in a second
ktick  metro 86
kage   timeinsts
if ktick == 1 then
ki     = 0
while ki < giMax do
if gkOn[ki] > 0 then
 if gkMeet > .01 then
 kj    = ki+1
 while kj < giMax do
  kd   = sqrt(((gkX[ki]-gkX[kj])*1.7778)^2+(gkY[ki]-gkY[kj])^2)
  kin  = (gkOn[kj] > 0 && kd < (gkR[ki]+gkR[kj])*.85 ? 1 : 0)
  if kin == 1 && gkIn[ki*giMax+kj] == 0 && kage > .1 then
  event "i", 31, 0, 3.5, gkKey[ki]+12, .11*gkMeet, gkX[ki]
  event "i", 31, .03, 3.5, gkKey[kj]+12, .11*gkMeet, gkX[kj]
  endif
  gkIn[ki*giMax+kj] = kin
  kj   = kj+1
 od
 endif
 if gkStr > .5 then
 ks    = 0
 while ks < int(gkStr+.5) do
  kside = (gkX[ki] < (ks+1)/(int(gkStr+.5)+1) ? 1 : 2)
  if kside != gkSd[ki*16+ks] && gkSd[ki*16+ks] > 0 && kage > .1 then
  ksk  table gkLow+gkSpan*(.25+.5*(ks+.5)/int(gkStr+.5))+.5, 91
  event "i", 32, 0, 2.6, ksk, .2+.4*gkR[ki], (ks+1)/(int(gkStr+.5)+1)
  endif
  gkSd[ki*16+ks] = kside
  ks   = ks+1
 od
 endif
else
 ks    = 0
 while ks < 16 do
 gkSd[ki*16+ks] = 0
 ks    = ks+1
 od
endif
ki     = ki+1
od
endif
endin

instr 31                             ; two shapes meet: a bell. p4 key, p5 loudness, p6 left and right
icps   = cpsmidinn(p4)
aenv   expsegr p5, p3, .0002, .1, .0001
kix    expseg 2.6, .5, .5, p3, .1
amod   poscil icps*3.5*kix, icps*3.5
asig   poscil aenv, icps+amod
asig   linen asig, .002, p3, .05
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 32                             ; a shape crosses a string. p4 key, p5 loudness, p6 left and right
icps   = cpsmidinn(p4)
asig   pluck p5, icps, icps, 0, 1
asig   linenr asig, .001, .1, .01
aenv   linseg 1, p3*.5, 1, p3*.5, 0
aL, aR pan2 asig*aenv, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin`;
/* ---- the shapes. Round ones are sums of sines: [partial, side, up]. The others have corners */
const P2=Math.PI*2,poly=(n,r=()=>1,a=-.25)=>Array.from({length:n},(_,i)=>{const z=P2*(i/n+a),q=r(i);return[+(Math.cos(z)*q).toFixed(3),+(Math.sin(z)*q).toFixed(3)]});
const heart=Array.from({length:32},(_,i)=>{const t=P2*i/32,s=Math.sin(t);return[+(s*s*s).toFixed(3),+(-(13*Math.cos(t)-5*Math.cos(2*t)-2*Math.cos(3*t)-Math.cos(4*t))/16.5).toFixed(3)]});
const moon=[...Array.from({length:17},(_,i)=>{const t=Math.PI*(.5+i/16);return[+(Math.cos(t)+.3).toFixed(3),+Math.sin(t).toFixed(3)]}),...Array.from({length:12},(_,i)=>{const t=Math.PI*(1.5-(i+1)/13);return[+(Math.cos(t)*.45+.3).toFixed(3),+Math.sin(t).toFixed(3)]})];
export const SHAPE={circle:['Circle',{w:[[1,1,1]]},'one pure tone, and nothing else'],triangle:['Triangle',{p:poly(3)},'three corners, and a little edge in the sound'],square:['Square',{p:poly(4,()=>1,-.125)},'four corners: only odd partials, a little hollow'],star:['Star',{p:poly(10,i=>i%2?.42:1)},'ten corners: the fifth partial shines'],flower:['Flower',{w:[[1,.72,.72],[6,.28,.28]]},'two circles on one another: two tones at once'],web:['Cobweb',{w:[[1,.5,.5],[7,.3,-.3],[13,.2,.2]]},'three circles, one on the back of the other: three tones'],heart:['Heart',{p:heart},'round on one side, sharp on the other one'],moon:['Moon',{p:moon},'two arcs and two sharp points'],bolt:['Lightning',{p:[[.25,-1],[-.55,.12],[-.05,.12],[-.3,1],[.6,-.22],[.1,-.22]]},'long ways and short ways: a sharp sound'],line:['Line',{p:[[-1,0],[1,0]]},'there and back. The other ear hears nothing, until it turns']};
/* one point of the outline, u 0..1 */
const len=p=>{const n=p.length,l=p.map((a,i)=>{const b=p[(i+1)%n];return Math.max(1,Math.round(Math.hypot(b[0]-a[0],b[1]-a[1])*1000))}),s=l.reduce((a,b)=>a+b);let q=l.map(x=>Math.max(1,Math.round(x/s*1024))),d=1024-q.reduce((a,b)=>a+b);const k=q.indexOf(Math.max(...q));q[k]+=d;return q};
const LM=new Map;export const segs=p=>{const k=JSON.stringify(p);if(!LM.has(k))LM.set(k,len(p));return LM.get(k)};
export const pen=(G,u)=>{u=((u%1)+1)%1;if(G.w){let x=0,y=0;for(const[n,a,b]of G.w){x+=a*Math.cos(P2*u*n);y+=b*Math.sin(P2*u*n)}return[x,y]}const q=segs(G.p);let t=u*1024,i=0;while(i<q.length-1&&t>=q[i])t-=q[i++];const a=G.p[i],b=G.p[(i+1)%G.p.length],f=t/q[i];return[a[0]+(b[0]-a[0])*f,a[1]+(b[1]-a[1])*f]};
export const outline=(G,i)=>{if(G.w)return`giOx${i}  ftgen ${100+i}, 0, 1024, -9, ${G.w.map(([n,a])=>`${n},${a},90`).join(', ')}\ngiOy${i}  ftgen ${120+i}, 0, 1024, -9, ${G.w.map(([n,,b])=>`${n},${Math.abs(b)},${b<0?0:180}`).join(', ')}`;const q=segs(G.p),z=(c,sg)=>G.p.map((a,j)=>`${+(a[c]*sg).toFixed(3)},${q[j]}`).join(', ')+`, ${+(G.p[0][c]*sg).toFixed(3)}`;return`giOx${i}  ftgen ${100+i}, 0, 1024, -7, ${z(0,1)}\ngiOy${i}  ftgen ${120+i}, 0, 1024, -7, ${z(1,-1)}`};
/* ---- the ways. u 0..1 is one round, and the answer is -1..1 to the side and down */
const tri=x=>{x=((x%1)+1)%1;return x<.25?4*x:x<.75?2-4*x:4*x-4},hold=(l,u)=>l[Math.floor(u*l.length)%l.length];
export const WAY={still:['stands still',()=>[0,0]],round:['in a circle',u=>[Math.cos(P2*u),Math.sin(P2*u)]],swing:['a pendulum',u=>{const a=Math.sin(P2*u);return[a,-.45*a*a]}],lift:['up and down',u=>[0,Math.sin(P2*u)]],side:['from side to side',u=>[Math.sin(P2*u),0]],eight:['in an eight',u=>[Math.sin(P2*u),Math.sin(2*P2*u)]],ball:['like a ball',u=>{const z=(u*4)%1;return[tri(u),1-8*z*(1-z)]}],bounce:['from wall to wall',u=>[tri(2*u),tri(3*u+.1)]],stairs:['on the stairs',u=>[hold([-1,-.71,-.43,-.14,.14,.43,.71,1],u),hold([1,.43,.71,-.14,.14,-.71,-.43,-1],u)]],leaf:['like a falling leaf',u=>{const z=u<.9?u/.9:1-(u-.9)/.1;return[Math.sin(P2*3*u)*.8*(1-z*.3),z*2-1]}],lost:['as if it had lost something',u=>[.6*Math.sin(P2*u)+.4*Math.sin(P2*5*u+1),.6*Math.cos(P2*2*u)+.4*Math.sin(P2*7*u)]]};
export const wayTab=(s,c)=>{const o=[];for(let i=0;i<128;i++)o.push(+(s.way==='own'?s.path[i][c]:WAY[s.way][1](i/128)[c]).toFixed(3));return o};
export const SCALE={five:['five tones',[0,2,4,7,9]],moll:['five tones, darker',[0,3,5,7,10]],major:['major',[0,2,4,5,7,9,11]],dorian:['dorian',[0,2,3,5,7,9,10]],whole:['whole tones',[0,2,4,6,8,10]],japan:['five tones with half steps',[0,1,5,7,8]],chord:['one chord',[0,4,7,11,14]],all:['all twelve tones',[0,1,2,3,4,5,6,7,8,9,10,11]],free:['no steps at all',[0,1,2,3,4,5,6,7,8,9,10,11]]};
export const snapTab=(sc,root)=>{const l=SCALE[sc][1].map(x=>x%12);return Array.from({length:128},(_,k)=>{for(let d=0;d<7;d++)for(const q of[k-d,k+d])if(l.includes((((q-root)%12)+12)%12))return clampK(q);return k})};function clampK(k){return Math.min(127,Math.max(0,k))}
