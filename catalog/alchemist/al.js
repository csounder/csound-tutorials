/* The Csound Alchemist: a poor sound goes through seven vessels, and a point in a square moves all of them. After ideas of Iain McCurdy: small opcodes in a chain, everything alive with rspline, and one picture for many numbers. The code is new. Dr.B & Dr.C, December 30, 2026 */
export const MAT={dish:'A plate from the kitchen',can:'A tin can',paper:'Crumpled paper',ice:'Breaking ice',machine:'A machine',voice:'A sentence',laugh:'A laugh',wood:'One knock on wood',noise:'Nothing but noise'};
const x=(a,b,u=1)=>v=>a*Math.pow(b/a,v),l=(a,b)=>v=>a+(b-a)*v,pc=v=>Math.round(v*100)+' %',hz=v=>v>=1000?(v/1000).toFixed(1)+' kHz':Math.round(v)+' Hz',se=v=>v<1?Math.round(v*1000)+' ms':v.toFixed(1)+' s';
/* name, from, to, 1 = the ear counts in proportions, how it is written */
export const VS=[
['mortar','The mortar','It breaks the material into pieces and throws them in.',[['How often it strikes',.3,45,1,v=>v.toFixed(1)+' a second'],['How long each piece is',.015,2.4,1,se],['How high',-24,24,0,v=>(v>0?'+':'')+v.toFixed(1)+' half tones'],['How scattered',0,24,0,v=>v.toFixed(1)+' half tones'],['How irregular',0,1,0,pc],['From which place',0,1,0,pc],['From how many places',0,1,0,pc]]],
['fire','The fire','It bends the wave until it glows. Technically: tanh.',[['How hot',0,1,0,pc],['What is left of the brightness',300,14000,1,hz]]],
['bell','The bell jar','Six strings hang in it. They ring with whatever comes near.',[['How much',0,1,0,pc],['The lowest string',30,69,0,v=>'key '+v.toFixed(1)],['Pure or bent',.86,1.3,0,v=>v.toFixed(2)],['They ring for',.1,12,1,se]]],
['silver','The quicksilver','All frequencies slide by the same number of hertz, again and again.',[['How much',0,1,0,pc],['How far',-400,400,0,v=>Math.round(v)+' Hz'],['Again and again',0,.9,0,pc]]],
['still','The still','It draws the spectrum out into a mist.',[['How much',0,1,0,pc],['How slowly it drips',.05,3,1,se]]],
['mirror','The mirror','An echo that wanders from left to right.',[['How much',0,1,0,pc],['After',.03,1.4,1,se],['How often',0,.92,0,pc]]],
['light','The light','A room, and in it every tone comes back an octave higher.',[['The room',0,1,0,pc],['How large',.6,.97,0,v=>Math.round((v-.6)/.37*100)+' %'],['The light',0,1,0,pc]]]];
export const PR=VS.flatMap(v=>v[3].map(p=>({k:v[0],n:p[0],lo:p[1],hi:p[2],e:p[3],f:p[4]}))),NP=PR.length,AT={};{let i=0;for(const v of VS){AT[v[0]]=i;i+=v[3].length}}
export const map=(i,u)=>PR[i].e?PR[i].lo*Math.pow(PR[i].hi/PR[i].lo,u):PR[i].lo+(PR[i].hi-PR[i].lo)*u,un=(i,v)=>Math.min(1,Math.max(0,PR[i].e?Math.log(v/PR[i].lo)/Math.log(PR[i].hi/PR[i].lo):(v-PR[i].lo)/(PR[i].hi-PR[i].lo)));
export const mixp=(C,i,X,Y)=>C[0][i]*(1-X)*(1-Y)+C[1][i]*X*(1-Y)+C[2][i]*(1-X)*Y+C[3][i]*X*Y;
const P=(i,b=1)=>`AlchP(${i}, ${PR[i].lo}, ${PR[i].hi}, ${PR[i].e}, ${b})`,a=AT;
export const ORC=OUT=>`opcode AlchP, k, iiiii                 ; one value: from the four metals, by the place of the point, and it breathes. p: number, from, to, proportion, breath
inum, ilo, ihi, iprop, ibr xin
kv    = tab:k(inum, 310)*(1-gkX)*(1-gkY)+tab:k(inum, 311)*gkX*(1-gkY)+tab:k(inum, 312)*(1-gkX)*gkY+tab:k(inum, 313)*gkX*gkY
kv    = limit(port(kv, .06)+gkBrea*ibr*jspline:k(.22, .08, .5), 0, 1)
      xout (iprop == 1 ? ilo*(ihi/ilo)^kv : ilo+(ihi-ilo)*kv)
endop
opcode AlchOct, a, a                     ; an octave higher: two readers in a delay, one after the other
ain xin
aph   phasor -1/.09
abuf  delayr .2
a1    deltapi aph*.09+.002
a2    deltapi (aph+.5)%1*.09+.002
      delayw ain
      xout a1*sin(aph*3.14159265)+a2*sin(((aph+.5)%1)*3.14159265)
endop
instr 1                              ; THE MORTAR: when does a piece fall?
krat  = ${P(a.mortar)}
klen  = ${P(a.mortar+1)}
kpit  = ${P(a.mortar+2)}
ksca  = ${P(a.mortar+3)}
kirr  = ${P(a.mortar+4)}
kplc  = ${P(a.mortar+5)}
kwid  = ${P(a.mortar+6)}
kwob  = randh:k(1, krat)
ktrg  metro krat*2^(kwob*kirr*1.6)
kdns  = 1/sqrt(1+krat*klen*.8)
      schedkwhen ktrg, 0, 0, 2, 0, klen, limit(kplc+(random:k(0, 1)-.5)*kwid, 0, .98), kpit+(random:k(0, 2)-1)*ksca, kdns*(1-kirr*random:k(0, .7)), krat*klen
endin
instr 2                              ; one piece. p4 = from which place, p5 = half tones, p6 = loudness, p7 = how dense
ilen  = ftlen(giMat)
aidx  line p4*ilen, p3, p4*ilen+p3*sr*semitone(p5)
asig  tablei aidx, giMat, 0, 0, 1
if p7 > 2 then
 aenv = .5-.5*cos(6.2831853*line:a(0, p3, 1))    ; many pieces: soft at both ends
else
 aenv = transeg:a(0, .002, 0, 1, max(p3-.012, .001), -2.5, .08, .01, 0, 0)
endif
gaM   = gaM+asig*aenv*p6*.8
endin
instr 3                              ; THE SEVEN VESSELS, one after the other
ain   = gaM
gaM   = 0
khot  = ${P(a.fire)}                 ; the fire
kbri  = ${P(a.fire+1)}
asig  = ain*(1-khot)+tanh(ain*(1+khot*khot*40))*khot*.42
asig  = tone(asig, kbri)
kbel  = ${P(a.bell)}                 ; the bell jar: six strings in fixed proportions
kkey  = ${P(a.bell+1,.12)}
kstr  = ${P(a.bell+2,.4)}
krng  = ${P(a.bell+3)}
kf0   = cpsmidinn(kkey)
abel  = 0
aexc  = dcblock2(asig)*.22
${[1,1.5,2,2.5,3,4].map((r,i)=>`kf${i+1}   = limit(kf0*${r}^kstr*cent(jspline:k(6, .1, .4)), 25, 9000)\naw${i+1}   streson aexc, kf${i+1}, limit(.001^(1/(kf${i+1}*krng)), 0, .9995)`).join('\n')}
abel  = dcblock2(aw1+aw2*.9+aw3*.8+aw4*.7+aw5*.6+aw6*.5)*.5
asig  = asig*(1-kbel)+abel*kbel
kqui  = ${P(a.silver)}               ; the quicksilver: the spectrum slides
kfsh  = ${P(a.silver+1)}
kagn  = ${P(a.silver+2,.4)}
afbk  init 0
are, aim hilbert asig+afbk*kagn
asli  = are*poscil:a(1, kfsh, -1, .25)-aim*poscil:a(1, kfsh, -1, 0)
afbk  = delay(tanh(asli), .083)
asig  = asig*(1-kqui)+asli*kqui
kmis  = ${P(a.still)}                ; the still: the spectrum becomes a mist
kdrp  = ${P(a.still+1)}
fsig  pvsanal asig, 1024, 256, 1024, 1
fmis  pvsmooth fsig, limit(.02/kdrp, .002, 1), limit(.03/kdrp, .002, 1)
amis  pvsynth fmis
asig  = asig*(1-kmis)+amis*kmis*2.2
kmir  = ${P(a.mirror)}               ; the mirror: from left to right and back
kdel  = ${P(a.mirror+1,.05)}
kfee  = ${P(a.mirror+2,.3)}
adel  = a(port(kdel, .3))
abfL  delayr 3
aeL   deltapi adel
abfR  delayr 3
aeR   deltapi adel
      delayw tone(aeL, 6500)*kfee
      delayw asig+tone(aeR, 6500)*kfee
aL    = asig+aeL*kmir
aR    = asig+aeR*kmir
klvl  = rms((aL+aR)*.5, 1.5)             ; a good hand: not too loud, not too soft
kgan  = port(limit(.13/(klvl+.012), .4, 5), .4, .6)
gaL   = gaL+aL*kgan
gaR   = gaR+aR*kgan
endin`;
export const ROOM=`instr 90                             ; THE LIGHT: a room in which everything comes back an octave higher
krom  = ${P(a.light)}
ksiz  = ${P(a.light+1,.3)}
klig  = ${P(a.light+2)}
auL   init 0
auR   init 0
awL, awR reverbsc gaL+auL*klig*.55, gaR+auR*klig*.55, ksiz, 9500
auL   = tone(AlchOct(dcblock2(awL)), 7000)
auR   = tone(AlchOct(dcblock2(awR)), 7000)
aoL   = (gaL*(1-krom*.55)+awL*krom*.8)*gkVol
aoR   = (gaR*(1-krom*.55)+awR*krom*.8)*gkVol
      outs tanh(aoL*1.5)*.7, tanh(aoR*1.5)*.7
gaL   = 0
gaR   = 0
endin`;
export const GLOB=(S,file)=>`gkX    init ${S.P[0][0]}\ngkY    init ${S.P[0][1]}\ngkBrea init ${S.brea}\ngaM    init 0\ngiMat  ${S.mat==='noise'?'ftgen 300, 0, 131072, 21, 1, .7   ; noise':`ftgen 300, 0, 0, 1, "${file}", 0, 0, 1   ; the material`}\n; the four metals: ${NP} numbers between 0 and 1 for each one\n${S.C.map((c,i)=>`gicor${i} ftgen ${310+i}, 0, -${NP}, -2, ${c.map(v=>+v.toFixed(3)).join(', ')}`).join('\n')}`;
/* the way of the point: straight lines between its stations, equally long */
export const way=(P,T,t)=>{if(P.length<2)return P[0];const u=Math.min(.99999,Math.max(0,t/T))*(P.length-1),i=Math.floor(u),f=u-i,e=f*f*(3-2*f);return[P[i][0]+(P[i+1][0]-P[i][0])*e,P[i][1]+(P[i+1][1]-P[i][1])*e]};
export const WAY=(S)=>`instr 4                              ; the point goes its way through the square
kpos  = limit(timeinsts()/${S.T}, 0, .99999)*${Math.max(1,S.P.length-1)}
kint  = int(kpos)
kfr   = kpos-kint
kfr   = kfr*kfr*(3-2*kfr)
gkX   = tab:k(kint*2, 314)*(1-kfr)+tab:k(min(kint+1, ${S.P.length-1})*2, 314)*kfr
gkY   = tab:k(kint*2+1, 314)*(1-kfr)+tab:k(min(kint+1, ${S.P.length-1})*2+1, 314)*kfr
endin
giWay  ftgen 314, 0, -${S.P.length*2}, -2, ${S.P.flat().map(v=>+v.toFixed(3)).join(', ')}`;
