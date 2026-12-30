/* The ship and its crew, in JavaScript for the picture and in Csound for the sound, tone for tone the same. After ideas of Victor Lazzarini: instruments that call each other without a score, arrays, the net of tones, and modified FM. The code is new. Dr.B & Dr.C, December 30, 2026 */
const I=Math.trunc,F=Math.floor,clip=(x,a,b)=>Math.min(b,Math.max(a,x));
export const NM=['C','C♯','D','E♭','E','F','F♯','G','A♭','A','B♭','B'],r3=x=>+(+x).toFixed(3);
/* a course: points [a, b] on the net of tones (a = fifths, b = major thirds) become [time, a, b], the ship keeps its speed */
export function plan(P,T,m=1){const D=(p,q)=>{const x=q[0]-p[0]+m*.5*(q[1]-p[1]),y=.8660254*(q[1]-p[1]);return m?Math.hypot(x,y):Math.hypot((q[0]-p[0])/650,(q[1]-p[1])/1900)},L=[0];for(let i=1;i<P.length;i++)L.push(L[i-1]+D(P[i-1],P[i]));const all=L.at(-1)||1;return P.map((p,i)=>[r3(L[i]/all*T),r3(p[0]),r3(p[1])])}
export const pos=(W,t)=>{let i=0;while(i<W.length-2&&t>=W[i+1][0])i++;const p=W[i],q=W[i+1]||p,d=q[0]-p[0],u=d>0?clip((t-p[0])/d,0,1):0;return[p[1]+(q[1]-p[1])*u,p[2]+(q[2]-p[2])*u]};
/* where the ship is, there is a triangle, and a triangle is a chord: [root, 1 = major] */
export const chord=(W,t)=>{const[a,b]=pos(W,t),x=F(a+1e-6),y=F(b+1e-6),r=(((x*7+y*4)%12)+120)%12;return a-x+(b-y)<1?[r,1]:[(r+4)%12,0]};
export const name=c=>NM[c[0]]+(c[1]?'':'m');
export const near=(k,c)=>{const o=j=>{const q=(j-c[0]+240)%12;return q===0||q===7||q===(c[1]?4:3)};for(let j=0;j<7;j++){if(o(k+j))return k+j;if(o(k-j))return k-j}return k};
export const AR=[['Four steps up','0 2 4 7'],['Waves','0 2 4 5 7 5 4 2'],['Against the stream','0 . 4 7 . 2 9 .'],['Knots','0 7 . 7 4 . 11 7 . 4 0 .']];
export const arr=s=>{const l=String(s).trim().split(/[\s,]+/).slice(0,24).map(x=>/^-?\d+$/.test(x)?clip(+x,-24,36):99);return l.some(x=>x<99)?l:[0]};
const n0=v=>`${v}`,pc=v=>Math.round(v*100)+' %';
export const AL={
 hold:{n:211,t:'The watch',w:'long chords, from one shore to the next',p:[['How many voices',1,7,1,n0],['They enter one after the other, seconds',0,1.5,.05,v=>v.toFixed(2)]],d:[4,.1]},
 call:{n:212,t:'The callers',w:'each tone calls the next one',p:[['How many callers',1,6,1,n0],['How far a voice may leap',1,14,1,v=>v+(v===1?' half tone':' half tones')],['How uneven',0,1,.05,pc],['Other callers',1,99,1,n0]],d:[2,5,.5,7]},
 arr:{n:213,t:'The pattern in an array',w:'a row of numbers that goes round',p:[['The array',0,4,1,v=>v===4?'My own':AR[v][0]],['Later at each round, in steps',0,3,1,n0]],d:[1,0]},
 bass:{n:214,t:'The keel',w:'the root of each chord, below everything',p:[['How often in each chord',1,8,1,n0],['The fifth, too',0,1,1,v=>v?'yes':'no']],d:[1,0]}};
/* p = [p1 which, p2 start, p3 length, p4 who, p5 its table, p6 lowest key, p7 how many keys, p8 steps per second, p9 length of a tone, p10 loudness, p11 left and right, p12 … p15]. E = {W: the course, H: the helm, arr}. Gives {s,d,k,z,pan,f:[f1 at the beginning, at the end, f2, f2]} */
export function gen(p,E){const N=[],[,p1,p2,p3,,,p6,p7,p8,p9,p10,p11,p12,p13,p14,p15]=[0,...p],u=1/p8,out=(s,d,k,z,pan)=>{if(N.length<4000){const a=pos(E.H,p2+s),b=pos(E.H,p2+s+d);N.push({s:p2+s,d,k,z:clip(z,0,1),pan:clip(pan,0,1),f:[a[0],b[0],a[1],b[1]]})}},ch=s=>chord(E.W,p2+s),
 seg=f=>{let s=0,c=ch(0),t=0;while(t<p3){t+=.05;const q=t<p3?ch(t):null;if(!q||q[0]!==c[0]||q[1]!==c[1]){f(s,Math.min(t,p3)-s,c);s=t;c=q}}};
 if(p1===211)seg((s,d,c)=>{for(let v=0;v<p12;v++){const w=Math.min(v*p13,d*.5),x=p12>1?v/(p12-1):.5;out(s+w,Math.max(.15,d-w+p9*.4),near(I(p6+x*p7+.5),c),p10*(1-.25*x),p11+(p12>1?(x-.5)*.8:0))}});
 else if(p1===212){for(let v=0;v<p12;v++){let q=(p15+v*13)*7919+17,s=v*u*2,k=p6+p7*(p12>1?v/(p12-1):.5);const rn=()=>(q=q*16807%2147483647)/2147483647;rn();while(s<p3-.05&&N.length<3500){const l=1+I(rn()*rn()*4*p14+.5*p14);k=clip(k+I((rn()*2-1)*p13*1.5),p6,p6+p7);const key=near(I(k+.5),ch(s));out(s,l*u*p9,key,p10*(.6+.4*rn()),p11+(p12>1?(v/(p12-1)-.5)*.8:0));if(rn()<.12*p14)s+=2*u;s+=l*u}}}
 else if(p1===213){const a=E.arr,L=a.length;let i=0,s=0;while(s<p3-.02&&N.length<3500){for(let j=0;j<L;j++){if(a[j]<99&&s<p3-.02)out(s,u*p9,near(p6+a[j]+(i%2?0:0),ch(s)),p10*(j===0?1:j%2?.66:.82),p11+(j/L-.5)*.5);s+=u}s+=p13*u;i++}}
 else if(p1===214)seg((s,d,c)=>{const w=d/p12;for(let h=0;h<p12;h++){let k=p6;while(k%12!==c[0])k++;if(p13&&h%2)k+=7;out(s+h*w,Math.max(.12,w*Math.min(1,p9)),k,p10*(h?.75:1),p11)}});
 return N}
/* ---- the instruments ---- */
export const SN=[['sing','A voice of modified FM: the helm steers its vowel'],['glass','Struck modified FM, bright and soft'],['string','A plucked string, a delay that hears itself'],['ops','Electric piano, two pairs of operators'],['strings','String machine, many phases'],['reed','A reed that the helm opens'],['lib','Another instrument, or one from the Library']];
export const UD=`giexpT ftgen 0, 0, 65537, "exp", 0, -14, 1   ; e to the power of 0 … -14
giCos  ftgen 0, 0, 65536, 11, 1
; ---- MODIFIED FM. One peak of the spectrum, without any filter. Theory: Victor Lazzarini and Joseph Timoney, 2010
opcode HelmPeak, a, akkk                 ; the phase of the tone, its frequency, the center of the peak, its width
aph, kfo, kfc, kbw xin
kg    = exp(-kfo/(.29*kbw*4*exp(-1)))
kndx  = min(2*kg/((1-kg)*(1-kg)), 60)    ; the index that gives this width
kn    = int(kfc/kfo)
ka    = kfc/kfo-kn
aenv  tablei kndx*(1-tablei:a(aph, giCos, 1, 0, 1))/14, giexpT, 1
      xout ((1-ka)*tablei:a(aph*kn, giCos, 1, 0, 1)+ka*tablei:a(aph*(kn+1), giCos, 1, 0, 1))*aenv
endop
`;
export const INS=OUT=>({
sing:`instr 71                             ; the voice. p7 and p8 = the first formant at the beginning and at the end, p9 and p10 = the second one
aenv  linseg 0, min(.12, p3*.3), 1, max(p3-min(.12, p3*.3)-min(.25, p3*.4), .001), 1, min(.25, p3*.4), 0
kvib  = 1+.006*linseg:k(0, .4, 0, .5, 1, 1, 1)*oscili:k(1, 5.1+.4*p6)+.002*randi:k(1, 7)
kfo   = cpsmidinn(p4)*kvib
kf1   = max(line:k(p7, p3, p8), kfo)
kf2   = max(line:k(p9, p3, p10), kfo*1.5)
aph   phasor kfo
asig  = HelmPeak(aph, kfo, kf1, 80+kf1*.06)+.5*HelmPeak(aph, kfo, kf2, 100+kf2*.05)+.22*HelmPeak(aph, kfo, 2900, 260)+.35*tablei:a(aph, giCos, 1, 0, 1)
asig  = asig*aenv*p5*.17
${OUT}
endin`,
glass:`instr 72                             ; struck: the index falls, and with it the brightness
ihz   = cpsmidinn(p4)
aph   phasor ihz
kndx  = expon:k(2+9*p5, 1.2*2^((60-p4)/24), .3)
aenv  tablei kndx*(1-tablei:a(aph, giCos, 1, 0, 1))/14, giexpT, 1
asig  = aenv*(tablei:a(aph, giCos, 1, 0, 1)+.5*tablei:a(aph*3, giCos, 1, 0, 1))
asig  = asig*expon:a(1, 2.4*2^((60-p4)/26), .001)*linseg:a(0, .002, 1, max(p3-.12, .01), 1, .11, 0)*p5*.42
${OUT}
endin`,
string:`instr 73                             ; a string: a delay with feedback
ihz   = cpsmidinn(p4)
asig  wgpluck2 .18, .9, ihz, .25, .55-.25*p5
asig  = asig*linseg:a(0, .001, 1, max(p3-.1, .01), 1, .09, 0)*p5*.72
${OUT}
endin`,
ops:`instr 74                             ; phase modulation: two pairs of operators
ihz   = cpsmidinn(p4)
adec  = expon:a(1, 5*2^((48-p4)/26), .001)
amod  = tablei:a(phasor:a(ihz*1.001), giCos, 1, .25, 1)*expon:k(.02+.22*p5, 1.4, .02)
abel  = tablei:a(phasor:a(limit(ihz*14, 20, 9000)), giCos, 1, .25, 1)*expon:k(.06*p5+.001, .25, .001)
asig  = tablei:a(phasor:a(ihz)+amod, giCos, 1, .25, 1)*.6+tablei:a(phasor:a(ihz*.999)+abel, giCos, 1, .25, 1)*.45
asig  = asig*adec*linseg:a(0, .002, 1, max(p3-.13, .01), 1, .12, 0)*p5*.42
${OUT}
endin`,
strings:`instr 75                             ; the string machine
ihz   = cpsmidinn(p4)
asig  = vco2(.3, ihz*(1+.0035*oscili:k(1, .61+p6*.2)))+vco2(.3, ihz*(1+.0042*oscili:k(1, .83, -1, .33)))+vco2(.22, ihz*2.003*(1+.003*oscili:k(1, .47, -1, .66)))
asig  tone asig, 900+line:k(p9, p3, p10)*.9
aenv  linseg 0, min(.35, p3*.35), 1, max(p3-min(.35, p3*.35)-min(.5, p3*.45), .001), 1, min(.5, p3*.45), 0
asig  = asig*aenv*p5*.3
${OUT}
endin`,
reed:`instr 76                             ; a reed: only odd partials, and the helm says how many
ihz   = cpsmidinn(p4)
kbri  = limit(line:k(p9, p3, p10)/2600, .1, 1)
aph   phasor ihz*(1+.004*linseg:k(0, .5, 0, .6, 1, 1, 1)*oscili:k(1, 4.7))
asig  = tanh(tablei:a(aph, giCos, 1, .25, 1)*(1+5*kbri))+.12*kbri*tablei:a(aph*5, giCos, 1, .25, 1)
aenv  linseg 0, min(.06, p3*.3), 1, max(p3-min(.06, p3*.3)-min(.12, p3*.4), .001), .85, min(.12, p3*.4), 0
asig  = tone(asig, 600+4200*kbri)*aenv*p5*.27
${OUT}
endin`});
const TB=(n,W,c)=>`${n} ftgen 0, 0, -${W.length*3}, -2, ${W.flat().join(', ')}   ; ${c}`;
const PLAY=E=>`${TB('gicrs',E.W,'the course: time, fifths, thirds')}
${TB('gihlm',E.H,'the helm: time, first formant, second formant')}

; ---- WHERE ARE WE? The place between two points of a table
opcode HelmPos, ii, ii
itab, it xin
iln   = ftlen(itab)/3
indx  = 0
while indx < iln-2 && it >= tab_i(min(indx+1, iln-1)*3, itab) do
 indx = indx+1
od
inext   = min(indx+1, iln-1)
id    = tab_i(inext*3, itab)-tab_i(indx*3, itab)
iu    = (id > 0 ? limit((it-tab_i(indx*3, itab))/id, 0, 1) : 0)
ia    = tab_i(indx*3+1, itab)+(tab_i(inext*3+1, itab)-tab_i(indx*3+1, itab))*iu
iz    = tab_i(indx*3+2, itab)+(tab_i(inext*3+2, itab)-tab_i(indx*3+2, itab))*iu
      xout ia, iz
endop
; ---- THE NET OF TONES. To the right: a fifth. Upwards: a major third. Every triangle is a chord
opcode HelmChord, ii, i                  ; the time gives the root, and 1 = major, 0 = minor
it xin
ia, iz HelmPos gicrs, it
ix    = floor(ia+.000001)
iy    = floor(iz+.000001)
iro   = ((ix*7+iy*4)%12+120)%12
if ia-ix+(iz-iy) < 1 then
 imj  = 1
else
 imj  = 0
 iro  = (iro+4)%12
endif
      xout iro, imj
endop
opcode HelmKey, i, iii                   ; the nearest key that belongs to this chord
ik, iro, imj xin
ires  = -1
ij    = 0
while ij < 7 && ires < 0 do
 iq   = (ik+ij-iro+240)%12
 iw   = (ik-ij-iro+240)%12
 if iq == 0 || iq == 7 || iq == (imj == 1 ? 4 : 3) then
  ires = ik+ij
 elseif iw == 0 || iw == 7 || iw == (imj == 1 ? 4 : 3) then
  ires = ik-ij
 endif
 ij   = ij+1
od
      xout (ires < 0 ? ik : ires)
endop
; ---- HOW A TONE REACHES ITS INSTRUMENT. If yours reads its p-fields in another order, change only this
opcode HelmPlay, 0, iiiiiiii             ; who, table, when does this crew begin, start, length, key, loudness, left and right
iwho, itab, ibeg, ist, idur, ikey, iloud, ipan xin
iloud = limit(iloud, 0, 1)
ipan  = limit(ipan, 0, 1)
if iwho == 40 then
 ione = int(frac(itab)*1000+.5)
      schedule 40, ist, idur+.05, cpsmidinn(ikey), iloud, ipan, int(itab), ione
elseif iwho == 9980 then
      schedule 9980, ist, idur, ikey, int(25+100*iloud)
else                                     ; the helm gives the two formants
 if1, if3 HelmPos gihlm, ibeg+ist
 if2, if4 HelmPos gihlm, ibeg+ist+idur
      schedule iwho, ist, idur+.1, ikey, iloud, ipan, if1, if2, if3, if4
endif
endop
`;
const B={211:`instr 211                            ; THE WATCH: long chords. p12 = voices, p13 = seconds from voice to voice
is    = 0
it    = 0
iro, imj HelmChord p2
while it < p3 do
 it   = it+.05
 inr  = -1
 inm  = -1
 if it < p3 then
  inr, inm HelmChord p2+it
 endif
 if inr != iro || inm != imj then        ; the ship has crossed a line: a new chord
  id  = min(it, p3)-is
  iv  = 0
  while iv < p12 do
   iw  = min(iv*p13, id*.5)
   ix  = (p12 > 1 ? iv/(p12-1) : .5)
   ikey HelmKey int(p6+ix*p7+.5), iro, imj
        HelmPlay p4, p5, p2, is+iw, max(.15, id-iw+p9*.4), ikey, p10*(1-.25*ix), p11+(p12 > 1 ? (ix-.5)*.8 : 0)
   iv  = iv+1
  od
  is  = it
  iro = inr
  imj = inm
 endif
od
endin`,212:`opcode HelmDice, ii, i                   ; one throw: a number between 0 and 1
iq xin
iq    = (iq*16807)%2147483647
      xout iq, iq/2147483647
endop

instr 212                            ; THE CALLERS: each tone calls the next one. p12 = callers, p13 = leaps, p14 = uneven, p15 = others
iu    = 1/p8
icnt  = 0
iv    = 0
while iv < p12 do
 iq   = (p15+iv*13)*7919+17
 iq, ir HelmDice iq
 is   = iv*iu*2
 ik   = p6+p7*(p12 > 1 ? iv/(p12-1) : .5)
 while is < p3-.05 && icnt < 3500 do
  iq, ia HelmDice iq
  iq, ib HelmDice iq
  il  = 1+int(ia*ib*4*p14+.5*p14)        ; how long until the next one is called
  iq, ir HelmDice iq
  ik  = limit(ik+int((ir*2-1)*p13*1.5), p6, p6+p7)
  iro, imj HelmChord p2+is
  ikey HelmKey int(ik+.5), iro, imj
  iq, ir HelmDice iq
       HelmPlay p4, p5, p2, is, il*iu*p9, ikey, p10*(.6+.4*ir), p11+(p12 > 1 ? (iv/(p12-1)-.5)*.8 : 0)
  icnt = icnt+1
  iq, ir HelmDice iq
  if ir < .12*p14 then                   ; now and then it takes a breath
   is = is+2*iu
  endif
  is  = is+il*iu
 od
 iv   = iv+1
od
endin`,213:`instr 213                            ; THE PATTERN IN AN ARRAY. p12 = its table, p13 = later at each round
iu    = 1/p8
iln   = ftlen(p12)
iArr[] init iln
copyf2array iArr, p12
is    = 0
icnt  = 0
while is < p3-.02 && icnt < 3500 do
 ij   = 0
 while ij < iln do
  if iArr[ij] < 99 && is < p3-.02 then   ; 99 is a rest
   iro, imj HelmChord p2+is
   ikey HelmKey p6+iArr[ij], iro, imj
        HelmPlay p4, p5, p2, is, iu*p9, ikey, p10*(ij == 0 ? 1 : (ij%2 == 1 ? .66 : .82)), p11+(ij/iln-.5)*.5
   icnt = icnt+1
  endif
  is  = is+iu
  ij  = ij+1
 od
 is   = is+p13*iu
od
endin`,214:`instr 214                            ; THE KEEL: the root of each chord. p12 = how often, p13 = the fifth, too
is    = 0
it    = 0
iro, imj HelmChord p2
while it < p3 do
 it   = it+.05
 inr  = -1
 inm  = -1
 if it < p3 then
  inr, inm HelmChord p2+it
 endif
 if inr != iro || inm != imj then
  iw  = (min(it, p3)-is)/p12
  ih  = 0
  while ih < p12 do
   ik  = p6
   while ik%12 != iro do
    ik = ik+1
   od
   ik  = ik+(p13 == 1 && ih%2 == 1 ? 7 : 0)
       HelmPlay p4, p5, p2, is+ih*iw, max(.12, iw*min(1, p9)), ik, p10*(ih > 0 ? .75 : 1), p11
   ih  = ih+1
  od
  is  = it
  iro = inr
  imj = inm
 endif
od
endin`};
export const PFS='; p1    p2     p3      p4   p5     p6      p7    p8         p9      p10       p11   p12 to p15\n; which start  length  who  table  lowest  keys  steps/sec  length  loudness  pan   the crew';
export function code(rows,Es,all){const u=new Set(all?[211,212,213,214]:rows.map(r=>r[0])),T=[];let n=700;const R=rows.map((r,i)=>{r=[...r];if(r[0]===213){T.push(`giarr${n} ftgen ${n}, 0, -${Es[i].arr.length}, -2, ${Es[i].arr.join(', ')}   ; the array. 99 is a rest`);r[11]=n++}return r});return{orc:[...T,PLAY(Es[0]),...Object.keys(B).filter(k=>u.has(+k)).map(k=>B[k]+'\n')].join('\n'),rows:R}}
