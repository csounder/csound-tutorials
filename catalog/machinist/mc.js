/* The belt: a list of partials runs through machines, and each machine changes the list and plays it. In JavaScript for the picture and in Csound for the sound, tone for tone the same. After ideas of Joachim Heintz: the partials of a sound in an array, and lists that are permuted. The code is new. Dr.B & Dr.C, December 30, 2026 */
const I=Math.trunc,R3=x=>I(x*1000+.5)/1000,MX=24;
const n0=v=>`${v}`;
/* [name, what it does, the value: from, to, step, at the beginning, how it is written] */
export const OP=[['Leave it','The list stays as it is.'],['Reverse','The last one becomes the first one.'],['Rotate','The first ones go to the end.',[1,12,1,1,v=>v+(v===1?' place':' places')]],['Sort upward','From the lowest to the highest.'],['Sort downward','From the highest to the lowest.'],['The loudest first','The list is sorted by loudness.'],['Shuffle','Chance makes a new order. The same number gives the same order.',[1,99,1,7,v=>'number '+v]],['Riffle','Cut it in the middle, and let the two halves run into each other, as with a pack of cards.'],['Take every second one','The others fall off the belt.',[2,4,1,2,v=>v===2?'every second':v===3?'every third':'every fourth']],['Keep the loudest','Only the strongest ones stay, in their old order.',[1,16,1,6,n0]],['Stretch','All distances grow or shrink. 1.00 changes nothing.',[.5,1.6,.01,1.15,v=>v.toFixed(2)]],['Mirror','What was low becomes high.'],['Transpose','All of them move together.',[-24,24,1,-5,v=>(v>0?'+':'')+v+' half tones']],['Fold it','Everything that is too high comes down by octaves.',[1,4,1,1,v=>v===1?'into one octave':`into ${v} octaves`]],['Split','Each one becomes two, a little apart.',[5,300,5,40,v=>v+' cents']],['To the nearest key','Each one moves to a key of the piano.'],['Bring back the original','The first list comes back.']];
export const MO=['One after the other','All together','They enter, and stay','A cloud','From both ends','A pulse','Silence'],SD=['Sines that are alive','Glass','Bows','Bands of noise','Plucked strings','Wood','The instrument that you choose'];
/* L = the object: [[frequency, loudness 0-1] …]; T = the steps {op, v, mo, sd, d, z}. Gives {ev:[{s,d,f,z,pan,i,j}], st:[the list after each step]} */
export function run(L,T){const O=L.slice(0,MX).map((q,i)=>[R3(q[0]),R3(q[1]),i]),base=Math.min(...O.map(q=>q[0]));let A=O.map(q=>[...q]),t=0;const ev=[],st=[];
 const sort=f=>{for(let i=1;i<A.length;i++){const x=A[i];let j=i-1;while(j>=0&&f(A[j],x)){A[j+1]=A[j];j--}A[j+1]=x}},rng=s=>{let q=s*7919+17;return()=>(q=q*16807%2147483647)/2147483647};
 T.forEach((s,i)=>{const n=A.length,v=s.v;if(s.op===1)A.reverse();else if(s.op===2)A=A.map((_,j)=>A[(j+v)%n]);else if(s.op===3)sort((a,b)=>a[0]>b[0]);else if(s.op===4)sort((a,b)=>a[0]<b[0]);else if(s.op===5)sort((a,b)=>a[1]<b[1]);
  else if(s.op===6){const r=rng(v);r();for(let j=n-1;j>0;j--){const k=I(r()*(j+1));[A[j],A[k]]=[A[k],A[j]]}}
  else if(s.op===7){const h=I((n+1)/2),B=A.map(q=>q);A=B.map((_,j)=>j%2?B[h+I(j/2)]:B[I(j/2)])}
  else if(s.op===8)A=A.filter((_,j)=>j%v===0);
  else if(s.op===9){while(A.length>v){let k=0;for(let j=1;j<A.length;j++)if(A[j][1]<A[k][1])k=j;A.splice(k,1)}}
  else if(s.op===10)A=A.map(q=>[R3(base*Math.pow(q[0]/base,v)),q[1],q[2]]);
  else if(s.op===11){const a=Math.min(...A.map(q=>q[0])),b=Math.max(...A.map(q=>q[0]));A=A.map(q=>[R3(a*b/q[0]),q[1],q[2]])}
  else if(s.op===12)A=A.map(q=>[R3(q[0]*Math.pow(2,v/12)),q[1],q[2]]);
  else if(s.op===13){const m=base*Math.pow(2,v)*1.0001;A=A.map(q=>{let f=q[0];while(f>=m)f/=2;return[R3(f),q[1],q[2]]})}
  else if(s.op===14){const B=[];for(const q of A){if(B.length+2>MX)break;B.push([R3(q[0]*Math.pow(2,-v/2400)),R3(q[1]*.8),q[2]],[R3(q[0]*Math.pow(2,v/2400)),R3(q[1]*.8),q[2]])}A=B}
  else if(s.op===15)A=A.map(q=>[R3(440*Math.pow(2,I(12*Math.log(q[0]/440)/Math.log(2)+100.5)/12-100/12)),q[1],q[2]]);
  else if(s.op===16)A=O.map(q=>[...q]);
  A=A.map(q=>[R3(Math.min(16000,Math.max(25,q[0]))),q[1],q[2]]);st.push(A.map(q=>[...q]));
  const m=A.length,D=s.d,out=(a,d,j,z,p)=>ev.push({s:t+a,d,f:A[j][0],id:A[j][2],z:s.z*z*Math.sqrt(A[j][1]),pan:p,i,j}),P=j=>m>1?.2+.6*j/(m-1):.5;
  if(s.mo===0)for(let j=0;j<m;j++)out(j*D/m,Math.max(.12,D/m*1.6),j,.8,P(j));
  else if(s.mo===1)for(let j=0;j<m;j++)out(0,D*(1-.4*j/m),j,1.5/Math.sqrt(m),P(j));
  else if(s.mo===2)for(let j=0;j<m;j++)out(j*D*.75/m,D-j*D*.75/m,j,1.5/Math.sqrt(m),P(j));
  else if(s.mo===3){const r=rng(i+3),c=I(D*(3+m*.35));r();for(let k=0;k<c;k++){const a=r()*D*.94,j=I(r()*m),d=.15+r()*r()*D*.4,z=.35+.6*r();out(a,d,j,z*.62,.1+.8*r())}}
  else if(s.mo===4)for(let j=0;j<m;j++){const k=j%2?m-1-I(j/2):I(j/2);out(I(j/2)*D/Math.ceil(m/2),Math.max(.12,D/m*2.2),k,.68,j%2?.8:.2)}
  else if(s.mo===5){const c=Math.max(1,I(D*4));for(let k=0;k<c;k++)for(let j=0;j<Math.min(m,3);j++){const x=(k*3+j)%m;out(k*D/c,Math.max(.1,D/c*.9),x,(k%4===0?1.35:.85)/Math.sqrt(Math.min(m,3)),P(j))}}
  t+=D});return{ev,st,T:t}}
const E='aenv  = linseg:a(0, ';
export const INS=OUT=>[`instr 311                            ; a sine that is alive: its level and its pitch tremble a little
idur  = p3
kdb   randi 2.2, 4, 2
kce   randi 9, 3, 2
asig  poscil ampdb(kdb), p4*cent(kce)
asig  = asig*transeg:a(0, .003, 4, 1, max(p3-.043, .01), -4, .02, .04, 0, 0)*p5*1.3
${OUT}
endin`,`instr 312                            ; glass
asig  = poscil:a(1, p4)+poscil:a(expon:a(.35, max(p3*.4, .05), .001), limit(p4*2.32, 20, 17000))+poscil:a(expon:a(.2, max(p3*.2, .04), .001), limit(p4*4.25, 20, 17000))
asig  = asig*transeg:a(0, .002, 2, 1, max(p3-.042, .01), -7, .004, .04, 0, 0)*p5*1.5
${OUT}
endin`,`instr 313                            ; a bow
kvib  = 1+.004*oscili:k(1, 4.6+p6)
asig  = vco2(.35, p4*kvib)+vco2(.3, p4*1.003*kvib)
asig  = tone(asig, min(p4*3, 9000))*linseg:a(0, p3*.35, 1, p3*.3, .9, p3*.35, 0)*p5*1.3
${OUT}
endin`,`instr 314                            ; a band of noise
asig  = butterbp:a(rand:a(1), p4, p4*.02+4)
asig  = balance2(asig, poscil:a(.5, 1000))
asig  = asig*transeg:a(0, .01, 2, 1, max(p3-.06, .01), -3, .03, .05, 0, 0)*p5*1.5
${OUT}
endin`,`instr 315                            ; a string
asig  pluck .9, p4, p4, 0, 1
asig  = tone(asig, min(p4*5, 9000))*linseg:a(1, max(p3-.05, .01), 1, .05, 0)*p5*2.3
${OUT}
endin`,`instr 316                            ; wood
asig  = mode:a(mpulse:a(1, 0), limit(p4, 30, 9000), limit(p4*.16, 20, 160))+.5*mode:a(mpulse:a(1, 0), limit(p4*2.7, 30, 12000), limit(p4*.2, 16, 120))
asig  = tanh(asig*.3)*linseg:a(1, max(min(p3, .6)-.05, .01), 1, .05, 0)*p5*6
${OUT}
endin`];
export const BELT=`; ---- THE LIST. Two arrays: the frequencies, and how loud each one is. Every machine changes them
giF[] init ${MX}
giA[] init ${MX}
giX[] init ${MX}                          ; a second belt, for sorting and mixing
giY[] init ${MX}
giN   init 0                             ; how many are on the belt
giBas init 0
giTab init 0                             ; only for an instrument of the Library: its first table
giRoot init 0                            ; and its key, if there is only one
opcode MachRound, i, i
ix xin
      xout int(ix*1000+.5)/1000
endop
opcode MachDice, ii, i                   ; one throw: a number between 0 and 1
iq xin
iq    = (iq*16807)%2147483647
      xout iq, iq/2147483647
endop
opcode MachCopy, 0, 0                    ; put a copy of the list beside it
indx  = 0
while indx < giN do
 giX[indx] = giF[indx]
 giY[indx] = giA[indx]
 indx = indx+1
od
endop
opcode MachSwap, 0, ii                   ; two change places
ia, ib xin
ifr   = giF[ia]
iam   = giA[ia]
giF[ia] = giF[ib]
giA[ia] = giA[ib]
giF[ib] = ifr
giA[ib] = iam
endop
opcode MachLoad, 0, i                    ; the original, from a table: frequency, loudness, frequency, loudness …
itab xin
giN   = ftlen(itab)/2
giBas = 1000000
indx  = 0
while indx < giN do
 giF[indx] = tab_i(indx*2, itab)
 giA[indx] = tab_i(indx*2+1, itab)
 giBas = min(giBas, giF[indx])
 indx = indx+1
od
endop
opcode MachSort, 0, i                    ; 3 upward, 4 downward, 5 the loudest first
iway xin
indx  = 1
while indx < giN do
 ij   = indx
 igo  = 1
 while ij > 0 && igo == 1 do
  igo = 0
  if (iway == 3 && giF[ij-1] > giF[ij]) || (iway == 4 && giF[ij-1] < giF[ij]) || (iway == 5 && giA[ij-1] < giA[ij]) then
       MachSwap ij-1, ij
   igo = 1
   ij  = ij-1
  endif
 od
 indx = indx+1
od
endop
opcode MachWork, 0, iii                  ; which machine, its value, the table with the original
iop, iv, itab xin
indx  = 0
ihi   = 0
ilo   = 1000000
while indx < giN do
 ihi  = max(ihi, giF[indx])
 ilo  = min(ilo, giF[indx])
 indx = indx+1
od
      MachCopy
indx  = 0
if iop == 1 then                         ; REVERSE
 while indx < giN do
  giF[indx] = giX[giN-1-indx]
  giA[indx] = giY[giN-1-indx]
  indx = indx+1
 od
elseif iop == 2 then                     ; ROTATE
 while indx < giN do
  giF[indx] = giX[(indx+iv)%giN]
  giA[indx] = giY[(indx+iv)%giN]
  indx = indx+1
 od
elseif iop >= 3 && iop <= 5 then
      MachSort iop
elseif iop == 6 then                     ; SHUFFLE: from the end, each one changes places with somebody before it
 iq   = iv*7919+17
 iq, ir MachDice iq
 ij   = giN-1
 while ij > 0 do
  iq, ir MachDice iq
      MachSwap ij, int(ir*(ij+1))
  ij  = ij-1
 od
elseif iop == 7 then                     ; RIFFLE: two halves run into each other
 ihf  = int((giN+1)/2)
 while indx < giN do
  ij  = (indx%2 == 1 ? ihf : 0)+int(indx/2)
  giF[indx] = giX[ij]
  giA[indx] = giY[ij]
  indx = indx+1
 od
elseif iop == 8 then                     ; TAKE EVERY SECOND ONE
 inew = 0
 while indx < giN do
  if indx%iv == 0 then
   giF[inew] = giX[indx]
   giA[inew] = giY[indx]
   inew = inew+1
  endif
  indx = indx+1
 od
 giN  = inew
elseif iop == 9 then                     ; KEEP THE LOUDEST: the softest one falls off, again and again
 while giN > iv do
  iwk = 0
  indx = 1
  while indx < giN do
   iwk = (giA[indx] < giA[iwk] ? indx : iwk)
   indx = indx+1
  od
  while iwk < giN-1 do
      MachSwap iwk, iwk+1
   iwk = iwk+1
  od
  giN = giN-1
 od
elseif iop == 10 then                    ; STRETCH
 while indx < giN do
  giF[indx] = MachRound(giBas*(giF[indx]/giBas)^iv)
  indx = indx+1
 od
elseif iop == 11 then                    ; MIRROR
 while indx < giN do
  giF[indx] = MachRound(ilo*ihi/giF[indx])
  indx = indx+1
 od
elseif iop == 12 then                    ; TRANSPOSE
 while indx < giN do
  giF[indx] = MachRound(giF[indx]*2^(iv/12))
  indx = indx+1
 od
elseif iop == 13 then                    ; FOLD
 itop = giBas*2^iv*1.0001
 while indx < giN do
  ifr = giF[indx]
  while ifr >= itop do
   ifr = ifr/2
  od
  giF[indx] = MachRound(ifr)
  indx = indx+1
 od
elseif iop == 14 then                    ; SPLIT
 inew = 0
 while indx < giN && inew+2 <= ${MX} do
  giF[inew] = MachRound(giX[indx]*2^(-iv/2400))
  giA[inew] = MachRound(giY[indx]*.8)
  giF[inew+1] = MachRound(giX[indx]*2^(iv/2400))
  giA[inew+1] = MachRound(giY[indx]*.8)
  inew = inew+2
  indx = indx+1
 od
 giN  = inew
elseif iop == 15 then                    ; TO THE NEAREST KEY
 while indx < giN do
  giF[indx] = MachRound(440*2^(int(12*log(giF[indx]/440)/log(2)+100.5)/12-100/12))
  indx = indx+1
 od
elseif iop == 16 then
      MachLoad itab
endif
indx  = 0
while indx < giN do
 giF[indx] = MachRound(limit(giF[indx], 25, 16000))
 indx = indx+1
od
endop
opcode MachPlay, 0, iiiiii               ; which instrument, start, length, place in the list, loudness, left and right
iwho, ist, idur, ij, iloud, ipan xin
ifr   = giF[ij]
ifr   = (iwho < 40 ? 69+12*log(ifr/440)/log(2) : ifr)     ; an instrument that wants keys
      schedule iwho, ist, idur, ifr, iloud*sqrt(giA[ij]), ipan, giTab, giRoot
endop

instr 300                            ; the object is laid on the belt. p4 = its table
      MachLoad p4
endin

instr 301                            ; ONE MACHINE. p4 = which one, p5 = its value, p6 = how the list is played, p7 = the instrument, p8 = loudness, p9 = table of the original, p10 = number, p11, p12 = for the Library
giTab = p11
giRoot = p12
      MachWork p4, p5, p9
ij    = 0
if p6 == 0 then                          ; one after the other
 while ij < giN do
      MachPlay p7, ij*p3/giN, max(.12, p3/giN*1.6), ij, p8*.8, (giN > 1 ? .2+.6*ij/(giN-1) : .5)
  ij  = ij+1
 od
elseif p6 == 1 then                      ; all together
 while ij < giN do
      MachPlay p7, 0, p3*(1-.4*ij/giN), ij, p8*1.5/sqrt(giN), (giN > 1 ? .2+.6*ij/(giN-1) : .5)
  ij  = ij+1
 od
elseif p6 == 2 then                      ; they enter, and stay
 while ij < giN do
      MachPlay p7, ij*p3*.75/giN, p3-ij*p3*.75/giN, ij, p8*1.5/sqrt(giN), (giN > 1 ? .2+.6*ij/(giN-1) : .5)
  ij  = ij+1
 od
elseif p6 == 3 then                      ; a cloud
 iq   = (p10+3)*7919+17
 iq, ir MachDice iq
 icnt = int(p3*(3+giN*.35))
 ik   = 0
 while ik < icnt do
  iq, ia MachDice iq
  iq, ib MachDice iq
  iq, ic MachDice iq
  iq, id MachDice iq
  iq, ie MachDice iq
  iq, ig MachDice iq
      MachPlay p7, ia*p3*.94, .15+ic*id*p3*.4, int(ib*giN), p8*(.35+.6*ie)*.62, .1+.8*ig
  ik  = ik+1
 od
elseif p6 == 4 then                      ; from both ends
 while ij < giN do
  ik  = (ij%2 == 1 ? giN-1-int(ij/2) : int(ij/2))
      MachPlay p7, int(ij/2)*p3/ceil(giN/2), max(.12, p3/giN*2.2), ik, p8*.68, (ij%2 == 1 ? .8 : .2)
  ij  = ij+1
 od
elseif p6 == 5 then                      ; a pulse
 icnt = max(1, int(p3*4))
 inum = min(giN, 3)
 ik   = 0
 while ik < icnt do
  ij  = 0
  while ij < inum do
      MachPlay p7, ik*p3/icnt, max(.1, p3/icnt*.9), (ik*3+ij)%giN, p8*(ik%4 == 0 ? 1.35 : .85)/sqrt(inum), (giN > 1 ? .2+.6*ij/(giN-1) : .5)
   ij = ij+1
  od
  ik  = ik+1
 od
endif
endin
`;
