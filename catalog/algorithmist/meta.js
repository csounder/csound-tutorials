/* The MetaInstruments: eight instruments in the Csound language that play other instruments. Beside each one stands the same thing in JavaScript, tone for tone, for the picture. After ideas of Michael Gogins; the code is new. Dr.B & Dr.C, December 30, 2026 */
export const SC=[['The chords of the walk',null],['Major',[0,2,4,5,7,9,11]],['Minor',[0,2,3,5,7,8,10]],['Dorian',[0,2,3,5,7,9,10]],['Lydian',[0,2,4,6,7,9,11]],['Pentatonic',[0,2,4,7,9]],['Whole tones',[0,2,4,6,8,10]],['Blues',[0,3,5,6,7,10]],['Octatonic',[0,1,3,4,6,7,9,10]],['All twelve',[0,1,2,3,4,5,6,7,8,9,10,11]]];
/* iterated function systems: [a,b,c,d,e,f,weight]: x' = ax+by+e, y' = cx+dy+f */
export const IFS=[['A triangle',[[.5,0,0,.5,0,0,1],[.5,0,0,.5,.5,0,1],[.5,0,0,.5,.25,.5,1]]],['A fern',[[0,0,0,.16,0,0,2],[.85,.04,-.04,.85,0,1.6,85],[.2,-.26,.23,.22,0,1.6,7],[-.15,.28,.26,.24,0,.44,7]]],['A dragon',[[.5,-.5,.5,.5,0,0,1],[-.5,-.5,.5,-.5,1,0,1]]],['Stairs that carry stairs',[[.3333,0,0,.3333,0,0,1],[.3333,0,0,.3333,.3333,.3333,1],[.3333,0,0,.3333,.6667,.6667,1],[.3333,0,0,.3333,.6667,0,1]]],['A tree',[[.05,0,0,.6,0,0,1],[.05,0,0,-.5,0,1,1],[.46,-.32,.39,.38,0,.6,2],[.47,-.15,.17,.42,0,1.1,2],[.43,.28,-.25,.45,0,1,2],[.42,.26,-.35,.31,0,.7,2]]]];
/* grammars for the pen: [name, axiom, {letter: what it becomes}, generations] */
export const GR=[['A branch','A',{A:'A+F[<<B]A-',B:'F++F-F+F--F'},5],['Question and answer','AB',{A:'A[<+B]F+A-',B:'F+F-B[<++F-F]'},4],['The same, twice as slow','[AA][>-------A]',{A:'A+BA-',B:'F+F--F+F'},4],['Koch','F',{F:'F+F--F+F'},3],['Long under short','[>>>>F-F+F--F<<<<]A',{A:'A[++F]+FA-'},6]];
export const WK={'':['It stays on one chord'],RL:['Falling fifths'],LR:['Rising fifths'],PL:['Six chords in a ring'],PR:['Eight chords in a ring'],PLR:['One change after the other'],RLRP:['Down, and into the shadow'],LPR:['A long way round']};
/* what the four last p-fields of each one are: [label, from, to, step, how it is written] */
const n0=v=>`${v}`,un=v=>v<1?'all the same':`up to ${v+1} units`;
export const AL={log:{n:101,t:'The logistic equation',w:'one number between rest and chaos',p:[['The number c at the beginning',.5,1,.0005,v=>v.toFixed(4)],['c at the end',.5,1,.0005,v=>v.toFixed(4)],['Low tones are longer',0,6,1,un]],d:[.88,.97,2,0]},julia:{n:102,t:'A Julia set as a score',w:'a picture that is read like a piano roll',p:[['c, from left to right',-1.8,.5,.0005,v=>v.toFixed(4)],['c, up and down',-1.2,1.2,.0005,v=>v.toFixed(4)],['How close to the coast',3,30,1,n0],['How many lines',4,24,1,n0]],d:[-.74,.18,14,12]},ifs:{n:103,t:'The chaos game',w:'chance throws points, and a figure appears',p:[['The figure',0,4,1,v=>IFS[v][0]],['How many points',40,1500,10,n0],['Another throw',1,99,1,n0]],d:[0,300,7,0]},pen:{n:104,t:'A pen that follows a grammar',w:'a sentence grows, and is played',p:[['The grammar',0,5,1,v=>v===5?'My own':GR[v][0]],['Generations',1,8,1,n0],['One step up is',1,12,1,v=>v+(v===1?' half tone':' half tones')]],d:[0,4,3,0]},cell:{n:105,t:'Cells that drift apart',w:'the same thing, never together for long',p:[['The cell',0,5,1,v=>v===5?'My own':CE[v][0]],['How many voices',1,6,1,n0],['Later at each return, in units',0,2,.125,n0],['From voice to voice, in half tones',-12,12,1,n0]],d:[0,3,.5,7]},hop:{n:106,t:'Hopalong',w:'a point hops across the plane',p:[['a',-10,10,.05,n0],['b',-3,3,.01,n0],['c',-10,10,.05,n0],['Tones outside are longer',0,6,1,un]],d:[.4,1,0,2]},img:{n:107,t:'A picture',w:'clouds, or a photograph of yours',p:[['How bright a place must be',.2,.95,.01,v=>v.toFixed(2)]],d:[.62,0,0,0]},cho:{n:108,t:'The chords themselves',w:'the walk through the harmony',p:[['How many voices',1,8,1,n0],['How often in each chord',1,8,1,n0],['One after the other, seconds',0,.4,.01,v=>v.toFixed(2)]],d:[4,1,.03,0]}};
export const CE=[['A turn','0 2 4 7 4 2 9 7'],['Four against the grain','0 7 . 12 . 5 7'],['A knock','0 . 0 7 . 12 .'],['Up the ladder','0 4 7 11 14 11'],['Twelve steps','0 12 7 . 4 16 . 12 7 . 2 9']];
export const CB=[64,24],cellOf=s=>{const l=String(s).trim().split(/[\s,]+/).slice(0,32).map(x=>/^-?\d+(\.\d+)?$/.test(x)?Math.max(-24,Math.min(36,+x)):99);return l.some(x=>x!==99)?l:[0]};
const clip=(x,a,b)=>Math.min(b,Math.max(a,x)),I=Math.trunc;
/* the walk through the triads: P, L and R change one tone of a triad. Gives the root and the mode of 128 chords */
export function walk(H){const o=[];let r=H.root%12,m=H.min?0:1;const w=H.w||'';for(let i=0;i<128;i++){const t=[r,(r+(m?4:3))%12,(r+7)%12];if(H.sev)t.push((r+(m?9:10))%12);o.push({r,m,t});const c=w?w[i%w.length]:'';if(c==='P')m=1-m;else if(c==='L'){r=(r+(m?4:8))%12;m=1-m}else if(c==='R'){r=(r+(m?9:3))%12;m=1-m}}return o}
export const chordName=c=>['C','C♯','D','E♭','E','F','F♯','G','A♭','A','B♭','B'][c.r]+(c.m?'':'m');
/* ---- the same eight, in JavaScript. A row is [p1 … p15]; gives {s,d,k,z,pan} ---- */
export function gen(p,E){const N=[],[,p1,p2,p3,,,p6,p7,p8,p9,p10,p11,p12,p13,p14,p15]=[0,...p],W=E.W,ht=E.H.t,key=(raw,t)=>{const k=I(raw+.5),m=p8===0?W[I(t/ht+1e-6)%128].t:SC[p8][1].map(x=>(x+E.H.root)%12);for(let j=0;j<7;j++){if(m.includes((k+j)%12))return k+j;if(m.includes((k-j+120)%12))return k-j}return k},out=(s,d,k,z,pan)=>{if(N.length<4000)N.push({s:p2+s,d,k,z:clip(z,0,1),pan:clip(pan,0,1)})},u=1/p9,n=I(p3*p9+1e-4);
 if(p1===101){let y=.3,i=0;while(i<n){const c=p12+(p13-p12)*i/n;y=4*c*y*(1-y);const l=1+I((1-y)*p14);out(i*u,l*u*.95,key(p6+y*p7,p2+i*u),p10*(.55+.45*y),p11+(y-.5)*.5);i+=l}}
 else if(p1===102||p1===107){const im=p1===107,C=im?CB[0]:Math.min(n,240),R=im?CB[1]:p15,w=p3/C;let prev=[];for(let r=0;r<R;r++){let a=-1,z=0;for(let i=0;i<=C;i++){const x=i<C?(im?E.img[r*C+i]:julia(-1.65+3.3*i/C,-1.1+2.2*r/(R-1),p12,p13)):0,on=im?x>p12:x>=p14&&x<40;if(on&&a<0){a=i;z=im?x:.5+.5*x/40}if(!on&&a>=0){out(a*w,(i-a)*w*.97,key(p6+r/(R-1)*p7,p2+a*w),p10*z,p11+(r/(R-1)-.5)*.6);a=-1}}}}
 else if(p1===103){const F=IFS[p12][1],tot=F.reduce((a,f)=>a+f[6],0),run=(f)=>{let s=p14*7919+17,x=0,y=0;for(let i=0;i<p13+20;i++){s=(s*16807)%2147483647;let q=s/2147483647*tot,j=0;while(j<F.length-1&&q>=F[j][6]){q-=F[j][6];j++}const m=F[j],a=m[0]*x+m[1]*y+m[4];y=m[2]*x+m[3]*y+m[5];x=a;if(i>=20)f(x,y,j)}};let x0=1e9,x1=-1e9,y0=1e9,y1=-1e9;run((x,y)=>{x0=Math.min(x0,x);x1=Math.max(x1,x);y0=Math.min(y0,y);y1=Math.max(y1,y)});const seen=new Set;run((x,y,j)=>{const i=I((x-x0)/(x1-x0)*(n-1)+.5),k=key(p6+(y-y0)/(y1-y0)*p7,p2+i*u),h=i*128+k;if(seen.has(h))return;seen.add(h);out(i*u,u*(1+j%3)*.95,k,p10*(.5+.4*(y-y0)/(y1-y0)),p11+(j/(F.length-1)-.5)*.7)})}
 else if(p1===104){const g=E.gr[p12]||E.gr[0],go=(f,mode)=>{let t=0,k=0,l=1,mx=0,c=0;const st=[];const G=(s,q)=>{for(const h of s){const ru=q>0?g[2][h]:null;if(ru&&!(ru===h))G(ru,q-1);else if(/[ABF]/.test(h)){if(c<3000){c++;if(mode)f(t,l,k)}t+=l;mx=Math.max(mx,t)}else if(h==='r')t+=l;else if(h==='+')k+=p14;else if(h==='-')k-=p14;else if(h==='>')l*=2;else if(h==='<')l/=2;else if(h==='[')st.push([t,k,l]);else if(h===']'&&st.length)[t,k,l]=st.pop()}};G(g[1],p13);return mx},tot=go(()=>{},0)||1,f=p3/tot;go((t,l,k)=>{let q=k+I(p7/2);const w=2*p7;q=((q%w)+w)%w;if(q>p7)q=w-q;out(t*f,l*f*.95,key(p6+q,p2+t*f),p10*(.55+.45*q/p7),p11+(q/p7-.5)*.6)},1)}
 else if(p1===105){const c=E.cell[p12]||E.cell[0],L=c.length;for(let v=0;v<p13;v++){let t=0;while(t<n){for(let i=0;i<L;i++){const a=(t+i)*u;if(c[i]<99&&a<p3-.01)out(a,u*.95,key(p6+c[i]+v*p15,p2+a),p10*(i===0?1:.75),p13>1?p11+(v/(p13-1)-.5)*.8:p11)}t+=L+v*p14}}}
 else if(p1===106){const run=f=>{let x=0,y=0,i=0;while(i<n){const a=y-Math.sign(x)*Math.sqrt(Math.abs(p13*x-p14)),b=p12-x;x=a;y=b;const q=f(x,y,i);i+=q}};let x0=1e9,x1=-1e9,y0=1e9,y1=-1e9;run((x,y)=>{x0=Math.min(x0,x);x1=Math.max(x1,x);y0=Math.min(y0,y);y1=Math.max(y1,y);return 1});const dx=Math.max(1e-9,x1-x0),dy=Math.max(1e-9,y1-y0);run((x,y,i)=>{const a=clip((x-x0)/dx,0,1),b=clip((y-y0)/dy,0,1),l=1+I(Math.abs(a-.5)*2*p15);out(i*u,l*u*.95,key(p6+b*p7,p2+i*u),p10*(.6+.4*b),p11+(a-.5)*.8);return l})}
 else if(p1===108){const C=Math.max(1,Math.ceil(p3/ht-1e-6)),w=ht/p13;for(let c=0;c<C;c++)for(let h=0;h<p13;h++)for(let v=0;v<p12;v++){const a=c*ht+h*w+v*p14;if(a<p3-.05)out(a,Math.max(.1,Math.min(w-v*p14,p3-a))*.97,key(p6+(p12>1?v/(p12-1):.5)*p7,p2+c*ht+.01),p10*(h===0?1:.72),p11+(p12>1?(v/(p12-1)-.5)*.7:0))}}
 return N}
export const julia=(x,y,a,b)=>{let i=0;while(i<40&&x*x+y*y<=4){const q=x*x-y*y+a;y=2*x*y+b;x=q;i++}return i};
/* ---- in Csound ---- */
const TB=(n,l,s='')=>`${n} ftgen 0, 0, -${l.length}, -2, ${l.join(', ')}${s?'   ; '+s:''}`;
const HAR=H=>`; ---- THE WALK THROUGH THE HARMONY. P, L and R change one tone of a triad, and it becomes another triad
gihT   = ${H.t}                          ; one chord lasts so many seconds
gSwalk = "${H.w||'-'}"
gihar  ftgen 0, 0, -1536, -2, 0          ; 128 chords, 12 places each: 1 = this tone belongs to it
iroot  = ${H.root%12}
imaj   = ${H.min?0:1}
indx   = 0
while indx < 128 do
 tabw_i 1, indx*12+iroot, gihar
 tabw_i 1, indx*12+(iroot+(imaj == 1 ? 4 : 3))%12, gihar
 tabw_i 1, indx*12+(iroot+7)%12, gihar${H.sev?`
 tabw_i 1, indx*12+(iroot+(imaj == 1 ? 9 : 10))%12, gihar   ; a fourth tone: the sixth, or the seventh`:''}
 istep strchar gSwalk, indx%strlen(gSwalk)
 if istep == 80 then                     ; P: major and minor on the same root
  imaj  = 1-imaj
 elseif istep == 76 then                 ; L: C major and E minor
  iroot = (iroot+(imaj == 1 ? 4 : 8))%12
  imaj  = 1-imaj
 elseif istep == 82 then                 ; R: C major and A minor
  iroot = (iroot+(imaj == 1 ? 9 : 3))%12
  imaj  = 1-imaj
 endif
 indx = indx+1
od
`;
const SCA=r=>TB('gisca ',SC.flatMap(s=>Array.from({length:12},(_,i)=>s[1]&&s[1].includes((i-r+120)%12)?1:0)),'the scales, twelve places each');
const PLAY=`; ---- HOW A TONE REACHES ITS INSTRUMENT. If your instrument reads its p-fields in another order, change only this
opcode MetaPlay, 0, iiiiiii              ; who, table, start, length, key, loudness 0-1, left and right 0-1
iwho, itab, ist, idur, ikey, iloud, ipan xin
iloud = limit(iloud, 0, 1)
ipan  = limit(ipan, 0, 1)
if iwho == 40 then                       ; an instrument of the Library, as three recorded keys
 ione = int(frac(itab)*1000+.5)
      schedule 40, ist, idur+.05, cpsmidinn(ikey), iloud, ipan, int(itab), ione
elseif iwho == 9980 then                 ; a CSD of the Library in its MIDI version: key and velocity
      schedule 9980, ist, idur, ikey, int(25+100*iloud)
else                                     ; p4 = key, p5 = loudness, p6 = left and right
      schedule iwho, ist, idur+.1, ikey, iloud, ipan
endif
endop

; ---- THE NEAREST KEY THAT IS ALLOWED: in a scale, or, with scale 0, in the chord of this moment
opcode MetaKey, i, iii
iraw, iscl, itime xin
ikey  = int(iraw+.5)
iat   = (iscl == 0 ? (int(itime/gihT+.000001)%128)*12 : iscl*12)
itb   = (iscl == 0 ? gihar : gisca)
ires  = -1
ij     = 0
while ij < 7 && ires < 0 do
 if tab_i(iat+(ikey+ij)%12, itb) > 0 then
  ires = ikey+ij
 elseif tab_i(iat+(ikey-ij+120)%12, itb) > 0 then
  ires = ikey-ij
 endif
 ij = ij+1
od
      xout (ires < 0 ? ikey : ires)
endop
`;
export const PFS='; p1    p2     p3      p4   p5     p6      p7    p8     p9        p10       p11   p12 to p15\n; which start  length  who  table  lowest  keys  scale  units/sec  loudness  pan   the algorithm';
const PF=`; p4 who plays   p5 its table, or 0   p6 lowest key   p7 how many keys   p8 scale, 0 = the chords of the walk
; p9 units per second   p10 loudness 0-1   p11 left and right 0-1   p12 to p15 belong to the algorithm`;
const B={101:`instr 101                            ; THE LOGISTIC EQUATION. p12 = c at the beginning, p13 = c at the end, p14 = low tones last longer
iu    = 1/p9
inum  = int(p3*p9+.0001)
iy    = .3
indx  = 0
while indx < inum do
 ic   = p12+(p13-p12)*indx/inum
 iy   = 4*ic*iy*(1-iy)                   ; this line is the composer
 ilen = 1+int((1-iy)*p14)
 ikey MetaKey p6+iy*p7, p8, p2+indx*iu
      MetaPlay p4, p5, indx*iu, ilen*iu*.95, ikey, p10*(.55+.45*iy), p11+(iy-.5)*.5
 indx = indx+ilen
od
endin`,102:`opcode MetaJulia, i, iiii                ; how long does this point stay, before it runs away?
ix, iy, ia, ib xin
icnt  = 0
while icnt < 40 && ix*ix+iy*iy <= 4 do
 iq   = ix*ix-iy*iy+ia
 iy   = 2*ix*iy+ib
 ix   = iq
 icnt = icnt+1
od
      xout icnt
endop

instr 102                            ; A JULIA SET AS A SCORE. p12 and p13 = the number c, p14 = how close to the coast, p15 = how many lines
icol  = min(int(p3*p9+.0001), 240)
iw    = p3/icol
irow  = 0
while irow < p15 do
 iup  = irow/(p15-1)
 ion  = -1
 iz   = 0
 indx = 0
 while indx <= icol do
  ix  = 0
  if indx < icol then
   ix MetaJulia -1.65+3.3*indx/icol, -1.1+2.2*irow/(p15-1), p12, p13
  endif
  iyes = (ix >= p14 && ix < 40 ? 1 : 0)
  if iyes == 1 && ion < 0 then
   ion = indx
   iz  = .5+.5*ix/40
  endif
  if iyes == 0 && ion >= 0 then
   ikey MetaKey p6+iup*p7, p8, p2+ion*iw
        MetaPlay p4, p5, ion*iw, (indx-ion)*iw*.97, ikey, p10*iz, p11+(iup-.5)*.6
   ion = -1
  endif
  indx = indx+1
 od
 irow = irow+1
od
endin`,103:`opcode MetaDice, iiiii, iiii             ; one move of the chaos game: chance chooses a map, and the map moves the point
is, ix, iy, ifn xin
is    = (is*16807)%2147483647
imaps = ftlen(ifn)/7
itot  = 0
ij     = 0
while ij < imaps do
 itot = itot+tab_i(ij*7+6, ifn)
 ij    = ij+1
od
iq    = is/2147483647*itot
im    = 0
while im < imaps-1 && iq >= tab_i(im*7+6, ifn) do
 iq   = iq-tab_i(im*7+6, ifn)
 im   = im+1
od
ia    = tab_i(im*7, ifn)*ix+tab_i(im*7+1, ifn)*iy+tab_i(im*7+4, ifn)
iy    = tab_i(im*7+2, ifn)*ix+tab_i(im*7+3, ifn)*iy+tab_i(im*7+5, ifn)
      xout is, ia, iy, im, imaps
endop

instr 103                            ; THE CHAOS GAME. p12 = the table with the maps, p13 = how many points, p14 = another throw
iu    = 1/p9
inum  = int(p3*p9+.0001)
isn   ftgentmp 0, 0, -(inum*128), -2, 0  ; what is written already
ix0   = 1000000000
ix1   = -1000000000
iy0   = 1000000000
iy1   = -1000000000
ipass = 0
while ipass < 2 do                       ; first we only look how large the figure is. Then we write
 is   = p14*7919+17
 ix   = 0
 iy   = 0
 indx = 0
 while indx < p13+20 do
  is, ix, iy, im, imaps MetaDice is, ix, iy, p12
  if indx >= 20 && ipass == 0 then
   ix0 = min(ix0, ix)
   ix1 = max(ix1, ix)
   iy0 = min(iy0, iy)
   iy1 = max(iy1, iy)
  elseif indx >= 20 then
   iat = int((ix-ix0)/(ix1-ix0)*(inum-1)+.5)
   iup = (iy-iy0)/(iy1-iy0)
   ikey MetaKey p6+iup*p7, p8, p2+iat*iu
   if tab_i(iat*128+ikey, isn) == 0 then
        tabw_i 1, iat*128+ikey, isn
        MetaPlay p4, p5, iat*iu, iu*(1+im%3)*.95, ikey, p10*(.5+.4*iup), p11+(im/(imaps-1)-.5)*.7
   endif
  endif
  indx = indx+1
 od
 ipass = ipass+1
od
endin`,105:`instr 105                            ; CELLS THAT DRIFT APART. p12 = the table of the cell, p13 = voices, p14 = later at each return, p15 = half tones from voice to voice
iu    = 1/p9
inum  = int(p3*p9+.0001)
ilen  = ftlen(p12)
iv    = 0
while iv < p13 do
 ipan = (p13 > 1 ? p11+(iv/(p13-1)-.5)*.8 : p11)
 it   = 0
 while it < inum do
  indx = 0
  while indx < ilen do
   ist = tab_i(indx, p12)
   iat = (it+indx)*iu
   if ist < 99 && iat < p3-.01 then      ; 99 is a rest
    ikey MetaKey p6+ist+iv*p15, p8, p2+iat
         MetaPlay p4, p5, iat, iu*.95, ikey, p10*(indx == 0 ? 1 : .75), ipan
   endif
   indx = indx+1
  od
  it = it+ilen+iv*p14
 od
 iv = iv+1
od
endin`,106:`instr 106                            ; HOPALONG. p12 = a, p13 = b, p14 = c, p15 = tones outside last longer
iu    = 1/p9
inum  = int(p3*p9+.0001)
ix0   = 1000000000
ix1   = -1000000000
iy0   = 1000000000
iy1   = -1000000000
ipass = 0
while ipass < 2 do
 ix   = 0
 iy   = 0
 indx = 0
 while indx < inum do
  isg = (ix > 0 ? 1 : (ix < 0 ? -1 : 0))
  iq  = iy-isg*sqrt(abs(p13*ix-p14))     ; the hop
  iy  = p12-ix
  ix  = iq
  if ipass == 0 then
   ix0 = min(ix0, ix)
   ix1 = max(ix1, ix)
   iy0 = min(iy0, iy)
   iy1 = max(iy1, iy)
   ilen = 1
  else
   ia = limit((ix-ix0)/max(.000000001, ix1-ix0), 0, 1)
   ib = limit((iy-iy0)/max(.000000001, iy1-iy0), 0, 1)
   ilen = 1+int(abs(ia-.5)*2*p15)
   ikey MetaKey p6+ib*p7, p8, p2+indx*iu
        MetaPlay p4, p5, indx*iu, ilen*iu*.95, ikey, p10*(.6+.4*ib), p11+(ia-.5)*.8
  endif
  indx = indx+ilen
 od
 ipass = ipass+1
od
endin`,107:`instr 107                            ; A PICTURE. p12 = how bright a place must be, p13 = the table: ${CB[1]} lines from below, ${CB[0]} places each
icol  = ${CB[0]}
irows = ${CB[1]}
iw    = p3/icol
irow  = 0
while irow < irows do
 iup  = irow/(irows-1)
 ion  = -1
 iz   = 0
 indx = 0
 while indx <= icol do
  ix  = (indx < icol ? tab_i(irow*icol+min(indx, icol-1), p13) : 0)
  if ix > p12 && ion < 0 then
   ion = indx
   iz  = ix
  endif
  if ix <= p12 && ion >= 0 then
   ikey MetaKey p6+iup*p7, p8, p2+ion*iw
        MetaPlay p4, p5, ion*iw, (indx-ion)*iw*.97, ikey, p10*iz, p11+(iup-.5)*.6
   ion = -1
  endif
  indx = indx+1
 od
 irow = irow+1
od
endin`,108:`instr 108                            ; THE CHORDS THEMSELVES. p12 = voices, p13 = how often in each chord, p14 = seconds from voice to voice
icho  = ceil(p3/gihT-.000001)
iw    = gihT/p13
ic    = 0
while ic < icho do
 ih   = 0
 while ih < p13 do
  iv  = 0
  while iv < p12 do
   iup = (p12 > 1 ? iv/(p12-1) : .5)
   iat = ic*gihT+ih*iw+iv*p14
   if iat < p3-.05 then
    ikey MetaKey p6+iup*p7, p8, p2+ic*gihT+.01
         MetaPlay p4, p5, iat, max(.1, min(iw-iv*p14, p3-iat))*.97, ikey, p10*(ih == 0 ? 1 : .72), p11+(p12 > 1 ? (iup-.5)*.7 : 0)
   endif
   iv = iv+1
  od
  ih = ih+1
 od
 ic = ic+1
od
endin`};
const PEN=G=>`; ---- THE PEN. A F B = write a tone   r = rest   + - = up, down   > < = twice as long, half as long   [ ] = remember this place, go back to it
gipenT init 0                            ; where the pen is: time, key, length of a tone
gipenK init 0
gipenL init 1
gipenM init 0                            ; how far it came
gipenC init 0                            ; how many tones
gipenS init 0                            ; how many places it remembers
gistk  ftgen 0, 0, -3000, -2, 0
opcode MetaRule, S, ii                   ; which grammar, which letter: what does it become?
igr, ich xin
Sr     = ""
${G.map(([i,g])=>Object.entries(g[2]).filter(([a,b])=>a!==b).map(([a,b])=>`if igr == ${i} && ich == ${a.charCodeAt(0)} then            ; ${g[0]}: ${a} becomes\n Sr    = "${b}"\nendif`).join('\n')).join('\n')}
       xout Sr
endop
opcode MetaStart, S, i
igr xin
Sr     = "F"
${G.map(([i,g])=>`if igr == ${i} then\n Sr    = "${g[1]}"\nendif`).join('\n')}
       xout Sr
endop
opcode MetaPen, 0, iiiiiiiiiii           ; one tone
iwho, itab, ilow, irng, iscl, iloud, ipan, istp, isec, ibeg, iwr xin
if gipenC < 3000 then
 gipenC = gipenC+1
 if iwr == 1 then
  iq   = gipenK+int(irng/2)
  iw   = 2*irng
  iq   = ((iq%iw)+iw)%iw                 ; at the edge of its range the pen turns round
  iq   = (iq > irng ? iw-iq : iq)
  ikey MetaKey ilow+iq, iscl, ibeg+gipenT*isec
       MetaPlay iwho, itab, gipenT*isec, gipenL*isec*.95, ikey, iloud*(.55+.45*iq/irng), ipan+(iq/irng-.5)*.6
 endif
endif
gipenT = gipenT+gipenL
gipenM = max(gipenM, gipenT)
endop
opcode MetaGrow, 0, Siiiiiiiiiiiii       ; a sentence is read letter by letter. If a letter has a rule, the rule is read in its place
Stx, igen, igr, iwho, itab, ilow, irng, iscl, iloud, ipan, istp, isec, ibeg, iwr xin
ilen   strlen Stx
ij      = 0
while ij < ilen do
 ich   strchar Stx, ij
 Sr    = ""
 if igen > 0 then
  Sr   MetaRule igr, ich
 endif
 ihas  strlen Sr
 if ihas > 0 then
       MetaGrow Sr, igen-1, igr, iwho, itab, ilow, irng, iscl, iloud, ipan, istp, isec, ibeg, iwr
 elseif ich == 65 || ich == 66 || ich == 70 then
       MetaPen iwho, itab, ilow, irng, iscl, iloud, ipan, istp, isec, ibeg, iwr
 elseif ich == 114 then
  gipenT = gipenT+gipenL
 elseif ich == 43 then
  gipenK = gipenK+istp
 elseif ich == 45 then
  gipenK = gipenK-istp
 elseif ich == 62 then
  gipenL = gipenL*2
 elseif ich == 60 then
  gipenL = gipenL/2
 elseif ich == 91 && gipenS < 990 then
       tabw_i gipenT, gipenS*3, gistk
       tabw_i gipenK, gipenS*3+1, gistk
       tabw_i gipenL, gipenS*3+2, gistk
  gipenS = gipenS+1
 elseif ich == 93 && gipenS > 0 then
  gipenS = gipenS-1
  gipenT = tab_i(gipenS*3, gistk)
  gipenK = tab_i(gipenS*3+1, gistk)
  gipenL = tab_i(gipenS*3+2, gistk)
 endif
 ij     = ij+1
od
endop

instr 104                            ; A PEN THAT FOLLOWS A GRAMMAR. p12 = which grammar, p13 = generations, p14 = half tones for one step
Sax   MetaStart p12
isec  = 1
ipass = 0
while ipass < 2 do                       ; first we only measure how long it becomes. Then we write
 gipenT = 0
 gipenK = 0
 gipenL = 1
 gipenM = 0
 gipenC = 0
 gipenS = 0
      MetaGrow Sax, p13, p12, p4, p5, p6, p7, p8, p10, p11, p14, isec, p2, ipass
 isec = p3/max(gipenM, .0001)
 ipass = ipass+1
od
endin`;
/* the code for these layers. rows: [[p1…p15]…] as for gen(); E as for gen(). Gives {orc, rows} with table names already put in */
export function code(rows,E,{all}={}){const u=new Set(all?Object.keys(B).map(Number).concat(104):rows.map(r=>r[0])),o=[HAR(E.H),SCA(E.H.root%12),PLAY,PF,''],T=[];let tn=700;const tb=(l,s)=>{T.push(`gitb${tn} ftgen ${tn}, 0, -${l.length}, -2, ${l.join(', ')}${s?'   ; '+s:''}`);return tn++},R=rows.map(r=>[...r]),mem={};for(const r of R){const m=(k,f)=>mem[k]??=f();if(r[0]===103)r[11]=m('f'+r[11],()=>tb(IFS[r[11]][1].flat(),IFS[r[11]][0]+': seven numbers for each map'));if(r[0]===105)r[11]=m('c'+r[11],()=>tb(E.cell[r[11]]||E.cell[0],'the cell. 99 is a rest'));if(r[0]===107)r[12]=m('i',()=>tb([...E.img].map(x=>+(+x).toFixed(3)),'the picture'))}
 const G=all?E.gr.map((g,i)=>[i,g]).filter(([,g])=>g):[...new Set(rows.filter(r=>r[0]===104).map(r=>r[11]))].map(i=>[i,E.gr[i]||E.gr[0]]);o.splice(2,0,...T);for(const n of[101,102,103,104,105,106,107,108])if(u.has(n))o.push(n===104?PEN(G):B[n],'');return{orc:o.join('\n'),rows:R}}
