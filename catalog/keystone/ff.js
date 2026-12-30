/* Five machines after ideas of John ffitch, in JavaScript for the picture and in Csound for the sound, tone for tone the same. The code is new. Dr.B & Dr.C, December 30, 2026 */
const I=Math.trunc,clip=(x,a,b)=>Math.min(b,Math.max(a,x)),R9=x=>I(x*1e9+(x<0?-.5:.5))/1e9;
export const ED=[[100,'hundredths of an octave, as he had them'],[53,'53 steps in an octave'],[31,'31 steps'],[24,'quarter tones'],[19,'19 steps'],[12,'our twelve half tones'],[7,'seven equal steps'],[5,'five equal steps']];
export const DI=['The same everywhere','Mostly in the middle','Mostly low','The bell of Gauss','Cauchy: calm, and then far away','Mostly at the edges'];
export const RF=[['Eight steps','0 7 3 10 5 12 3 7'],['A low one','0 0 12 . 7 10 . 3'],['Bells','0 4 11 7 14 11 16 7'],['Four letters','10 9 12 11 . . 10 .']];
export const WY=[['tones','as tones, by the instrument above'],['drums','as drums'],['cymbals','as finger cymbals'],['glides','as glides from tone to tone']];
const n0=v=>`${v}`;
export const AL={
 hen:{n:201,t:'The Hénon map',w:'a theme that almost returns',p:[['The number a',.2,1.4,.002,v=>v.toFixed(3)],['The number b',0,.3,.002,v=>v.toFixed(3)],['Time: how much y counts',2,30,1,n0],['A tone rings, in ticks',1,40,1,n0],['How strong the beats are',0,1,.05,v=>Math.round(v*100)+' %']],d:[1.4,.3,10,20,.6]},
 sto:{n:202,t:'The storm on the torus',w:'short gestures, turning on a ring',p:[['The kick K',0,4,.01,v=>v.toFixed(2)],['Strokes in one storm',2,40,1,n0],['A storm every so many seconds',1,30,.5,n0],['How slow the strokes are',.1,4,.05,v=>v.toFixed(2)],['Another beginning',1,40,1,n0]],d:[1,7,8,.75,3]},
 rif:{n:203,t:'The riff that forgets',w:'two neighbors change places, now and then',p:[['The riff',0,4,1,v=>v===4?'My own':RF[v][0]],['It forgets, in each round',0,1,.05,v=>Math.round(v*100)+' %'],['It remembers after so many rounds',0,32,1,v=>v?v:'never'],['Length of a tone',.1,3,.05,v=>v.toFixed(2)],['Another chance',1,99,1,n0]],d:[0,.35,0,.9,7]},
 swi:{n:204,t:'The pushed swing',w:'the equation of Duffing',p:[['How hard it is pushed',0,.6,.005,v=>v.toFixed(3)],['Friction',.02,.6,.01,v=>v.toFixed(2)],['Time between two looks',.05,1.5,.05,v=>v.toFixed(2)],['Speed of the pushes',.4,2,.05,v=>v.toFixed(2)],['It begins at',-1.5,1.5,.05,v=>v.toFixed(2)]],d:[.3,.2,.35,1,1]},
 cha:{n:205,t:'Dice with a shape',w:'chance, but not without a character',p:[['The shape of the chance',0,5,1,v=>DI[v]],['How wide',.05,1,.05,v=>v.toFixed(2)],['How uneven the time is',0,1,.05,v=>Math.round(v*100)+' %'],['Length of a tone',.2,6,.1,v=>v.toFixed(1)],['Another throw',1,99,1,n0]],d:[3,.7,.5,1.5,7]}};
export const rif=s=>{const l=String(s).trim().split(/[\s,]+/).slice(0,16).map(x=>/^-?\d+(\.\d+)?$/.test(x)?clip(+x,-36,48):99);return l.some(x=>x<99)?l:[0]};
/* p = [p1 which, p2 start, p3 length, p4 who, p5 its table, p6 middle key, p7 range, p8 steps in an octave, p9 ticks per second, p10 at the end, p11 loudness, p12 left and right, p13 … p17] ; E = {rif:[…]}. Gives {s,d,k,k0,z,pan} */
export function gen(p,E){const N=[],[,p1,p2,p3,,,p6,p7,p8,p9,p10,p11,p12,p13,p14,p15,p16,p17]=[0,...p];let pv=0;
 const key=x=>I(clip(x,16,115)*p8/12+.5)*12/p8,out=(s,d,k,z,pan)=>{if(N.length<4000)N.push({s:p2+s,d,k,k0:pv||k,z:clip(z,0,1),pan:clip(pan,0,1)});pv=k},rate=s=>p9+(p10-p9)*Math.min(1,s/p3);
 if(p1===201){let x=0,y=0,s=0,tk=0,nb=0,c=0;while(s<p3&&c<2000){const dt=I(Math.abs(p15*y));s+=dt/rate(s);tk+=dt;if(s<p3){const ac=tk>=nb?[1,.2,.7,.2][I(tk/8)%4]:0;if(tk>=nb)nb+=8;out(s,p16/rate(s),key(p6+x*p7),p11*(1-.45*p17+.45*p17*ac),p12+x*.22)}const q=y+1-p13*(x*x);y=p14*x;x=q;c++}}
 else if(p1===202){let a=R9(p17*.3),t=R9(p17*.7);const TP=6.283185307,tor=()=>{let q=R9(a+p13*Math.sin(t));q=R9(q-Math.floor(q/TP)*TP);let w=R9(t+q);w=R9(w-Math.floor(w/TP)*TP);a=q;t=w};a=R9(a-Math.floor(a/TP)*TP);t=R9(t-Math.floor(t/TP)*TP);let g=0;while(g*p15<p3-.05&&N.length<3000){tor();const b=p6+(a/TP-.5)*p7,sp=p16*t/3.141592654;let s=g*p15;for(let i=0;i<p14;i++){tor();const u=sp+a/3.141592654*p16;if(s<p3)out(s,(4+u)/rate(s),key(b+t/3.141592654*1.2),p11*(1-.5*i/p14),p12+(t/TP-.5)*.7);s+=(.25+u)/rate(s)}g++}}
 else if(p1===203){const o=E.rif,L=o.length;let r=[...o],q=p17*7919+17,s=0,rd=0;const rn=()=>(q=q*16807%2147483647)/2147483647;rn();while(s<p3-.02&&N.length<3500){for(let i=0;i<L;i++){const u=1/rate(s);if(r[i]<99&&s<p3-.02)out(s,u*p16,key(p6+r[i]),p11*(i===0?1:i%2?.62:.78),p12);s+=u}rd++;if(p15>0&&rd%p15===0)r=[...o];else if(rn()<p14){const a=I(rn()*L),b=(a+1)%L;[r[a],r[b]]=[r[b],r[a]]}}}
 else if(p1===204){let x=p17,v=0,ph=0,s=0,k=-1,s0=0,z=0,c=0;const n=Math.max(1,I(p15/.05+.5));const put=e=>{if(k>0)out(s0,Math.max(.05,(e-s0)*.97),k,z,p12+(k-p6)/Math.max(1,p7)*.6)};while(s<p3&&c<4000){const kk=key(p6+x/1.6*p7*.5);if(kk!==k){put(s);k=kk;s0=s;z=p11*(.6+.4*Math.min(1,Math.abs(v)))}for(let i=0;i<n;i++){v=R9(v+.05*(x-x*x*x-p14*v+p13*Math.cos(ph)));x=R9(x+.05*v);ph=R9(ph+.05*p16)}s+=1/rate(s);c++}put(Math.min(s,p3))}
 else if(p1===205){let q=p17*7919+17,s=0;const rn=()=>(q=q*16807%2147483647)/2147483647;rn();while(s<p3-.02&&N.length<3000){let v=rn();if(p13===0)v=2*v-1;else if(p13===1)v=v+rn()-1;else if(p13===2)v=-1+Math.min(2,-Math.log(v)*.45);else if(p13===3){for(let i=0;i<11;i++)v+=rn();v=(v-6)/3}else if(p13===4)v=.09*Math.tan(3.141592654*(v-.5));else v=Math.sin(3.141592654*(v-.5));v=clip(v,-1,1)*p14;const u=1/rate(s),w=u*(1-p15+p15*Math.min(6,-Math.log(rn())));out(s,u*p16,key(p6+v*p7*.5),p11*(.6+.4*rn()),p12+v*.4);s+=Math.max(.012,w)}}
 return N}
/* the instruments that are his own idea of the piece: drums, finger cymbals, glides */
export const PL=OUT=>`instr 60                             ; five drums. The key decides which one, and how it is tuned
ihz   = cpsmidinn(p4)
aenv  = linseg:a(0, .001, 1, max(p3-.05, .01), 1, .045, 0)
if p4 < 48 then                          ; a large drum: the skin is tight at first, then it lets go
 asig = poscil:a(expon:a(1, .55, .001), ihz*expon:k(1.9, .07, 1))+.25*tone:a(rand:a(expon:a(1, .03, .001)), 900)
elseif p4 < 60 then                      ; a tom
 asig = poscil:a(expon:a(.8, .4, .001), ihz*expon:k(1.4, .06, 1))+poscil:a(expon:a(.3, .2, .001), ihz*1.59)+.15*butterhp:a(rand:a(expon:a(1, .02, .001)), 1200)
elseif p4 < 72 then                      ; a hand drum
 asig = poscil:a(expon:a(.7, .22, .001), ihz)+poscil:a(expon:a(.35, .12, .001), ihz*2.14)+.2*butterbp:a(rand:a(expon:a(1, .05, .001)), 1700, 1400)
elseif p4 < 84 then                      ; a wood block
 asig = poscil:a(expon:a(.7, .09, .001), ihz*1.5)+poscil:a(expon:a(.4, .05, .001), ihz*3.83)
else                                     ; a shaker
 asig = 1.1*butterbp:a(rand:a(expon:a(1, .07, .001)), limit(ihz*4, 2000, 9000), 2500)
endif
asig  = asig*aenv*p5*.62
${OUT}
endin

instr 61                             ; a finger cymbal by frequency modulation, 1 : 2.01, an idea of Jean-Claude Risset
ihz   = cpsmidinn(p4)
itail = 1.6*2^((72-p4)/40)
asig  foscil expon:a(1, itail, .001), ihz, 1, 2.01, expon:k(1.9, itail, .4), -1
asig  = asig*linseg:a(0, .001, 1, max(p3-.09, .01), 1, .08, 0)*p5*.3
${OUT}
endin

instr 62                             ; a glide from the last tone to this one. p7 = where it comes from
kkey  linseg p7, p3*.65, p4, p3*.35, p4
asig  = vco2(.5, cpsmidinn(kkey), 12)+poscil:a(.3, cpsmidinn(kkey)*1.003)
asig  = tone(asig, 500+2600*p5)*linseg:a(0, p3*.3, 1, p3*.7, 0)*p5*.42
${OUT}
endin`;
const PLAY=`; ---- HOW A TONE REACHES ITS INSTRUMENT. If yours reads its p-fields in another order, change only this
giprev init 0                            ; the tone before, for the glides
opcode KeyPlay, 0, iiiiiii               ; who, table, start, length, key, loudness 0-1, left and right 0-1
iwho, itab, ist, idur, ikey, iloud, ipan xin
iloud = limit(iloud, 0, 1)
ipan  = limit(ipan, 0, 1)
ifrom = (giprev > 0 ? giprev : ikey)
giprev = ikey
if iwho == 40 then                       ; an instrument of the Library, as three recorded keys
 ione = int(frac(itab)*1000+.5)
      schedule 40, ist, idur+.05, cpsmidinn(ikey), iloud, ipan, int(itab), ione
elseif iwho == 9980 then                 ; a CSD of the Library in its MIDI version: key and velocity
      schedule 9980, ist, idur, ikey, int(25+100*iloud)
else                                     ; p4 = key, p5 = loudness, p6 = left and right, p7 = the key before
      schedule iwho, ist, idur+.1, ikey, iloud, ipan, ifrom
endif
endop
opcode KeyStep, i, ii                    ; the nearest step, if an octave has so many
iraw, isteps xin
      xout int(limit(iraw, 16, 115)*isteps/12+.5)*12/isteps
endop
opcode KeyTwo, i, ii                     ; turn a number round, until it is between 0 and two pi
ix, i0 xin
      xout int((ix-floor(ix/6.283185307)*6.283185307)*1000000000+.5)/1000000000
endop
opcode KeyNine, i, i                     ; nine digits are enough. So every computer finds the same chaos
ix xin
      xout int(ix*1000000000+(ix < 0 ? -.5 : .5))/1000000000
endop
`;
export const PFS='; p1    p2     p3      p4   p5     p6      p7     p8            p9         p10         p11       p12   p13 to p17\n; which start  length  who  table  middle  range  steps/octave  ticks/sec  at the end  loudness  pan   the machine';
const B={201:`instr 201                            ; THE HENON MAP. p13 = a, p14 = b, p15 = how much y counts, p16 = a tone rings, in ticks, p17 = beats
ix    = 0
iy    = 0
is    = 0                                ; seconds
itick = 0                                ; ticks
inext = 0                                ; the next beat
icnt  = 0
giprev = 0
while is < p3 && icnt < 2000 do
 idt  = int(abs(p15*iy))                 ; y is the time until this tone
 irat = p9+(p10-p9)*min(1, is/p3)
 is   = is+idt/irat
 itick = itick+idt
 if is < p3 then
  irat = p9+(p10-p9)*min(1, is/p3)
  iacc = 0
  if itick >= inext then                 ; the first tone after a beat is louder
   ib   = int(itick/8)%4
   iacc = (ib == 0 ? 1 : (ib == 2 ? .7 : .2))
   inext = inext+8
  endif
  ikey KeyStep p6+ix*p7, p8              ; x is the pitch
       KeyPlay p4, p5, is, p16/irat, ikey, p11*(1-.45*p17+.45*p17*iacc), p12+ix*.22
 endif
 iq   = iy+1-p13*(ix*ix)                 ; these three lines are the composer
 iy   = p14*ix
 ix   = iq
 icnt = icnt+1
od
endin`,202:`instr 202                            ; THE STORM ON THE TORUS. p13 = the kick K, p14 = strokes, p15 = seconds from storm to storm, p16 = how slow, p17 = the beginning
ia    KeyNine p17*.3
it    KeyNine p17*.7
ia    KeyTwo ia, 0
it    KeyTwo it, 0
ig    = 0
icnt  = 0
giprev = 0
while ig*p15 < p3-.05 && icnt < 3000 do
 ia   KeyNine ia+p13*sin(it)             ; the map: a kick, and then a turn
 ia   KeyTwo ia, 0
 it   KeyNine it+ia
 it   KeyTwo it, 0
 ibase = p6+(ia/6.283185307-.5)*p7       ; where this storm is
 isp  = p16*it/3.141592654               ; and how fast
 is   = ig*p15
 indx = 0
 while indx < p14 do
  ia  KeyNine ia+p13*sin(it)
  ia  KeyTwo ia, 0
  it  KeyNine it+ia
  it  KeyTwo it, 0
  iu  = isp+ia/3.141592654*p16
  irat = p9+(p10-p9)*min(1, is/p3)
  if is < p3 then
   ikey KeyStep ibase+it/3.141592654*1.2, p8
        KeyPlay p4, p5, is, (4+iu)/irat, ikey, p11*(1-.5*indx/p14), p12+(it/6.283185307-.5)*.7
   icnt = icnt+1
  endif
  is  = is+(.25+iu)/irat
  indx = indx+1
 od
 ig = ig+1
od
endin`,203:`instr 203                            ; THE RIFF THAT FORGETS. p13 = its table, p14 = how often it forgets, p15 = it remembers after so many rounds, p16 = length, p17 = another chance
ilen  = ftlen(p13)
iriff ftgentmp 0, 0, -ilen, -2, 0        ; a copy. This one may change
indx  = 0
while indx < ilen do
      tabw_i tab_i(indx, p13), indx, iriff
 indx = indx+1
od
iq    = ((p17*7919+17)*16807)%2147483647
is    = 0
ird   = 0
icnt  = 0
giprev = 0
while is < p3-.02 && icnt < 3500 do
 indx = 0
 while indx < ilen do
  iu  = 1/(p9+(p10-p9)*min(1, is/p3))
  ist = tab_i(indx, iriff)
  if ist < 99 && is < p3-.02 then        ; 99 is a rest
   ikey KeyStep p6+ist, p8
        KeyPlay p4, p5, is, iu*p16, ikey, p11*(indx == 0 ? 1 : (indx%2 == 1 ? .62 : .78)), p12
   icnt = icnt+1
  endif
  is  = is+iu
  indx = indx+1
 od
 ird  = ird+1
 iback = (p15 > 0 ? (ird%p15 == 0 ? 1 : 0) : 0)
 if iback == 1 then                      ; it remembers
  indx = 0
  while indx < ilen do
      tabw_i tab_i(indx, p13), indx, iriff
   indx = indx+1
  od
 else
  iq  = (iq*16807)%2147483647
  if iq/2147483647 < p14 then            ; it forgets: two neighbors change places
   iq  = (iq*16807)%2147483647
   ia  = int(iq/2147483647*ilen)
   ib  = (ia+1)%ilen
   iva = tab_i(ia, iriff)
   ivb = tab_i(ib, iriff)
      tabw_i ivb, ia, iriff
      tabw_i iva, ib, iriff
  endif
 endif
od
endin`,204:`instr 204                            ; THE PUSHED SWING. p13 = the push, p14 = friction, p15 = time between two looks, p16 = speed of the pushes, p17 = where it begins
ix    = p17
iv    = 0
iph   = 0
is    = 0
ikey  = -1
ibeg  = 0
iz    = 0
icnt  = 0
giprev = 0
isub  = max(1, int(p15/.05+.5))
while is < p3 && icnt < 4000 do
 inew KeyStep p6+ix/1.6*p7*.5, p8
 if inew != ikey then                    ; only a new place is a new tone
  if ikey > 0 then
      KeyPlay p4, p5, ibeg, max(.05, (is-ibeg)*.97), ikey, iz, p12+(ikey-p6)/max(1, p7)*.6
  endif
  ikey = inew
  ibeg = is
  iz   = p11*(.6+.4*min(1, abs(iv)))
 endif
 indx = 0
 while indx < isub do                    ; the equation, in small steps
  iv  KeyNine iv+.05*(ix-ix*ix*ix-p14*iv+p13*cos(iph))
  ix  KeyNine ix+.05*iv
  iph KeyNine iph+.05*p16
  indx = indx+1
 od
 is   = is+1/(p9+(p10-p9)*min(1, is/p3))
 icnt = icnt+1
od
if ikey > 0 then
      KeyPlay p4, p5, ibeg, max(.05, (min(is, p3)-ibeg)*.97), ikey, iz, p12+(ikey-p6)/max(1, p7)*.6
endif
endin`,205:`opcode KeyDice, ii, i                    ; one throw: a number between 0 and 1
iq xin
iq    = (iq*16807)%2147483647
      xout iq, iq/2147483647
endop

instr 205                            ; DICE WITH A SHAPE. p13 = the shape, p14 = how wide, p15 = how uneven the time is, p16 = length, p17 = another throw
iq    = ((p17*7919+17)*16807)%2147483647
is    = 0
icnt  = 0
giprev = 0
while is < p3-.02 && icnt < 3000 do
 iq, ival KeyDice iq
 if p13 == 0 then                        ; the same everywhere
  ival = 2*ival-1
 elseif p13 == 1 then                    ; two dice added: a triangle
  iq, ir KeyDice iq
  ival = ival+ir-1
 elseif p13 == 2 then                    ; exponential
  ival = -1+min(2, -log(ival)*.45)
 elseif p13 == 3 then                    ; twelve dice added: almost the bell of Gauss
  indx = 0
  while indx < 11 do
   iq, ir KeyDice iq
   ival = ival+ir
   indx = indx+1
  od
  ival = (ival-6)/3
 elseif p13 == 4 then                    ; Cauchy
  ival = .09*tan(3.141592654*(ival-.5))
 else                                    ; two horns
  ival = sin(3.141592654*(ival-.5))
 endif
 ival = limit(ival, -1, 1)*p14
 iu   = 1/(p9+(p10-p9)*min(1, is/p3))
 iq, ir KeyDice iq
 iw   = iu*(1-p15+p15*min(6, -log(ir)))
 iq, ir KeyDice iq
 ikey KeyStep p6+ival*p7*.5, p8
      KeyPlay p4, p5, is, iu*p16, ikey, p11*(.6+.4*ir), p12+ival*.4
 is   = is+max(.012, iw)
 icnt = icnt+1
od
endin`};
/* rows as for gen(), each with its riff. Gives {orc, rows} with table numbers put in */
export function code(rows,Es,all){const u=new Set(all?Object.keys(B).map(Number):rows.map(r=>r[0])),T=[];let n=700;const R=rows.map((r,i)=>{r=[...r];if(r[0]===203){T.push(`girif${n} ftgen ${n}, 0, -${Es[i].rif.length}, -2, ${Es[i].rif.join(', ')}   ; the riff. 99 is a rest`);r[12]=n++}return r});return{orc:[...T,PLAY,...Object.keys(B).filter(k=>u.has(+k)).map(k=>B[k]+'\n')].join('\n'),rows:R}}
/* pictures of the machines need their paths */
export const henon=(a,b,n)=>{let x=0,y=0,o=[];for(let i=0;i<n;i++){const q=y+1-a*x*x;y=b*x;x=q;if(!(Math.abs(x)<9))break;o.push([x,y])}return o};
export const swing=(p,n)=>{let x=p[4],v=0,ph=0,o=[];for(let i=0;i<n;i++){v+=.05*(x-x*x*x-p[1]*v+p[0]*Math.cos(ph));x+=.05*v;ph+=.05*p[3];o.push([x,v])}return o};
