/* Csound Mix & Master: the instruments. One instrument for each track, and one for the master. Dr.B & Dr.C, January 1, 2027 */
const f=x=>String(+(+x).toFixed(4)),RAD=Math.PI/180;
/* the boxes that one can put into a track: name, what it is for, and up to four knobs: label, from, to, step, at the beginning, unit */
export const BOX={
eq:{t:'Equalizer',d:'Three hands: the deep tones, one place in the middle, and the high ones. Take away first.',k:[['Deep',-15,15,.1,0,'dB'],['Middle',-15,15,.1,0,'dB'],['Where the middle is',150,6000,1,900,'Hz'],['High',-15,15,.1,0,'dB']],c:'aL, aR Equal aL, aR'},
cut:{t:'Low cut and high cut',d:'What is deeper than the one, and higher than the other, goes out.',k:[['From',20,1200,1,90,'Hz'],['To',400,18000,1,16000,'Hz']],c:'aL, aR Cuts aL, aR'},
comp:{t:'Compressor',d:'A quick hand on the fader: loud places are pressed down, and then all of it may be louder.',k:[['Presses from',-45,0,.1,-24,'dB'],['How strongly',1,12,.1,3,': 1'],['Lets go after',.02,.8,.01,.15,'s'],['And then louder',0,18,.1,4,'dB']],c:'aL, aR, kred Press aL, aR',red:1},
ess:{t:'De-esser',d:'Waits for an S, and presses only the hissing.',k:[['Begins to bother at',-50,-5,.1,-30,'dB'],['Where it hisses',3000,10000,10,5600,'Hz']],c:'aL, aR, kred Ess aL, aR',red:1},
gate:{t:'Gate',d:'Shuts the door when nobody speaks.',k:[['Opens from',-70,-10,.1,-45,'dB'],['Shuts after',.01,.8,.01,.12,'s']],c:'aL, aR Door aL, aR'},
drive:{t:'Distortion',d:'From warm to broken.',k:[['How much',0,1,.01,.3,'%'],['Dark or bright',800,16000,10,9000,'Hz'],['Mixed in',0,1,.01,1,'%']],c:'aL, aR Burn aL, aR'},
crush:{t:'Bit crusher',d:'Fewer steps, and fewer samples: an old toy.',k:[['Bits',2,16,.1,8,'bits'],['Only every so many samples',1,40,.1,6,''],['Mixed in',0,1,.01,1,'%']],c:'aL, aR Crush aL, aR'},
sweep:{t:'Filter that moves',d:'It whistles, and it goes up and down by itself.',k:[['Where',80,9000,1,900,'Hz'],['How sharp',0,.95,.01,.5,'%'],['Up and down by',0,4,.01,1.5,'octaves'],['How fast',.02,8,.01,.2,'Hz']],c:'aL, aR Sweep aL, aR'},
echo:{t:'Echo',d:'From the left to the right and back.',k:[['After',.03,1.5,.005,.375,'s'],['How often',0,.92,.01,.45,'%'],['Dark or bright',500,12000,10,4000,'Hz'],['Mixed in',0,1,.01,.3,'%']],c:'aL, aR Echo aL, aR'},
chor:{t:'Chorus and width',d:'Copies that wander a little. One voice becomes three.',k:[['How far they wander',0,1,.01,.4,'%'],['How fast',.05,4,.01,.4,'Hz'],['Mixed in',0,1,.01,.5,'%']],c:'aL, aR Chorus aL, aR'},
chop:{t:'Chopper',d:'Open, shut, open, shut.',k:[['Times in a second',.5,24,.1,8,''],['Open for',.05,.95,.01,.5,'%'],['How deep',0,1,.01,1,'%']],c:'aL, aR Chop aL, aR'},
grain:{t:'Cloud of grains',d:'Four hands throw small pieces of the last half second.',k:[['Pieces in a second',2,90,.1,18,''],['How scattered',0,1,.01,.5,'%'],['Mixed in',0,1,.01,.8,'%']],c:'aL, aR Cloud aL, aR'},
pitch:{t:'Higher or lower',d:'Another pitch, and the same speed.',k:[['By',-24,24,.01,-12,'half tones'],['Mixed in',0,1,.01,1,'%']],c:'aL, aR Higher aL, aR'},
blur:{t:'Blur',d:'The spectrum is smeared over time. Words become a pad.',k:[['Over how long',0,2,.01,.5,'s'],['Mixed in',0,1,.01,1,'%']],c:'aL, aR Blur aL, aR'},
ring:{t:'Ring modulator',d:'Times a sine. Bells and robots.',k:[['Times',1,2000,.1,180,'Hz'],['Mixed in',0,1,.01,.7,'%']],c:'aL, aR Ring aL, aR'},
hall:{t:'A hall of its own',d:'Only for this track.',k:[['How large',.5,.98,.005,.82,''],['Dark or bright',800,15000,10,7000,'Hz'],['Mixed in',0,1,.01,.3,'%']],c:'aL, aR Hall aL, aR'}};
/* what every box is made of */
const UD={
eq:`opcode Equal, aa, aakkkk             ; deep, middle, where, high. In decibels
aL, aR, k1, k2, kf, k3 xin
aL     pareq aL, 130, ampdbfs(k1), .7, 1
aR     pareq aR, 130, ampdbfs(k1), .7, 1
aL     pareq aL, kf, ampdbfs(k2), 1, 0
aR     pareq aR, kf, ampdbfs(k2), 1, 0
aL     pareq aL, 5500, ampdbfs(k3), .7, 2
aR     pareq aR, 5500, ampdbfs(k3), .7, 2
       xout aL, aR
endop`,
cut:`opcode Cuts, aa, aakk                 ; only what lies between the two
aL, aR, k1, k2 xin
aL     butterhp butterlp:a(aL, k2), k1
aR     butterhp butterlp:a(aR, k2), k1
       xout aL, aR
endop`,
comp:`opcode Press, aak, aakkkk             ; from, how strongly, lets go after, louder by
aL, aR, kthr, krat, krel, kup xin
kin    rms aL+aR, 50
kred   = max(0, dbfsamp(kin*.5+.000001)-kthr)*(1-1/max(1, krat))
kred   lagud kred, .004, krel
aL     = aL*a(ampdbfs(kup-kred))
aR     = aR*a(ampdbfs(kup-kred))
       xout aL, aR, kred
endop`,
ess:`opcode Ess, aak, aakk                 ; only the hissing is pressed down, and only while it hisses
aL, aR, kthr, kf xin
ahi    butterhp butterhp:a(aL+aR, kf), kf
kred   = min(18, max(0, dbfsamp(rms:k(ahi, 90)*.5+.000001)-kthr)*.85)
kred   lagud kred, .001, .05
aL     pareq aL, kf, ampdbfs(-kred), .7, 2
aR     pareq aR, kf, ampdbfs(-kred), .7, 2
       xout aL, aR, kred
endop`,
gate:`opcode Door, aa, aakk                 ; open from, shut after
aL, aR, kthr, krel xin
kopen  = (dbfsamp(rms:k(aL+aR, 30)*.5+.000001) > kthr ? 1 : 0)
kopen  lagud kopen, .004, krel
       xout aL*a(kopen), aR*a(kopen)
endop`,
drive:`opcode Burn, aa, aakkk                ; how much, dark or bright, mixed in
aL, aR, ka, kf, kmix xin
kg     = 1+40*ka*ka
ax     butterlp tanh(aL*kg)/(1+3*ka), kf
ay     butterlp tanh(aR*kg)/(1+3*ka), kf
       xout aL+(ax-aL)*a(kmix), aR+(ay-aR)*a(kmix)
endop`,
crush:`opcode Crush, aa, aakkk               ; bits, every so many samples, mixed in
aL, aR, kbits, kevery, kmix xin
kst    = 2^(kbits-1)
ax     fold aL, max(1, kevery)
ay     fold aR, max(1, kevery)
ax     = int(ax*kst+1000.5)/kst-int(1000)/kst
ay     = int(ay*kst+1000.5)/kst-int(1000)/kst
       xout aL+(ax-aL)*a(kmix), aR+(ay-aR)*a(kmix)
endop`,
sweep:`opcode Sweep, aa, aakkkk              ; where, how sharp, up and down by so many octaves, how fast
aL, aR, kf, kq, koct, krate xin
kc     limit kf*2^(koct*.5*lfo:k(1, krate)), 40, 14000
ax     moogladder aL, kc, kq
ay     moogladder aR, kc, kq
       xout ax*a(1+kq), ay*a(1+kq)
endop`,
echo:`opcode Echo, aa, aakkkk               ; after, how often, dark or bright, mixed in
aL, aR, kt, kfb, kf, kmix xin
kt     port kt, .05, i(kt)
abL    init 0
abR    init 0
ax     delayr 1.6
aeL    deltap3 kt
       delayw (aL+aR)*.5+abR*kfb
ay     delayr 1.6
aeR    deltap3 kt
       delayw aeL*.9
abL    butterlp aeL, kf
abR    butterlp aeR, kf
       xout aL+abL*a(kmix), aR+abR*a(kmix)
endop`,
chor:`opcode Chorus, aa, aakkk              ; how far, how fast, mixed in
aL, aR, kd, krate, kmix xin
a1     vdelay3 aL, a(14+9*kd*lfo:k(1, krate)), 60
a2     vdelay3 aR, a(19+11*kd*lfo:k(1, krate*.83)), 60
a3     vdelay3 aL+aR, a(26+13*kd*lfo:k(1, krate*1.17)), 60
       xout aL*a(1-kmix*.4)+(a1+a3*.5)*a(kmix*.8), aR*a(1-kmix*.4)+(a2-a3*.5)*a(kmix*.8)
endop`,
chop:`opcode Chop, aa, aakkk                ; times in a second, open for, how deep
aL, aR, krate, kon, kdeep xin
kg     = (phasor:k(krate) < kon ? 1 : 1-kdeep)
kg     port kg, .0015
       xout aL*a(kg), aR*a(kg)
endop`,
grain:`opcode Hand, a, akki                  ; one of four hands, with pieces of the last half second
ain, krate, ksc, i1 xin
ax     delayr .6
aph    phasor krate*(1+.07*i1)
kph    downsamp aph
kold   init 1
kdel   init .05+.07*i1
kgo    init 1
if kph < kold then
  kdel random .004, .006+.58*ksc
  kgo  = (random:k(0, 1) < ksc*.5 ? 0 : 1)
endif
kold   = kph
ay     deltapi kdel
       delayw ain
aw     = sin(aph*3.14159265)
       xout ay*aw*aw*kgo
endop

opcode Cloud, aa, aakkk               ; pieces in a second, how scattered, mixed in
aL, aR, krate, ksc, kmix xin
a1     Hand aL, krate, ksc, 0
a2     Hand aR, krate, ksc, 1
a3     Hand aL, krate, ksc, 2
a4     Hand aR, krate, ksc, 3
       xout aL*a(1-kmix)+(a1+a3*.7+a4*.3)*a(kmix*1.5), aR*a(1-kmix)+(a2+a4*.7+a3*.3)*a(kmix*1.5)
endop`,
pitch:`opcode Higher, aa, aakk               ; by so many half tones, mixed in
aL, aR, kst, kmix xin
f1     pvsanal aL, 2048, 256, 2048, 1
f2     pvsanal aR, 2048, 256, 2048, 1
f3     pvscale f1, semitone(kst)
f4     pvscale f2, semitone(kst)
ax     pvsynth f3
ay     pvsynth f4
       xout aL*a(1-kmix)+ax*a(kmix*1.5), aR*a(1-kmix)+ay*a(kmix*1.5)
endop`,
blur:`opcode Blur, aa, aakk                 ; over so many seconds, mixed in
aL, aR, kt, kmix xin
f1     pvsanal aL, 2048, 512, 2048, 1
f2     pvsanal aR, 2048, 512, 2048, 1
f3     pvsblur f1, kt, 2.1
f4     pvsblur f2, kt, 2.1
ax     pvsynth f3
ay     pvsynth f4
       xout aL*a(1-kmix)+ax*a(kmix*1.8), aR*a(1-kmix)+ay*a(kmix*1.8)
endop`,
ring:`opcode Ring, aa, aakk                 ; times a sine, mixed in
aL, aR, kf, kmix xin
am     poscil 1.3, kf
       xout aL*a(1-kmix)+aL*am*a(kmix), aR*a(1-kmix)+aR*am*a(kmix)
endop`,
hall:`opcode Hall, aa, aakkk                ; how large, dark or bright, mixed in
aL, aR, ksize, kf, kmix xin
ax, ay reverbsc aL*.5, aR*.5, ksize, kf
       xout aL*a(1-kmix*.5)+ax*a(kmix), aR*a(1-kmix*.5)+ay*a(kmix)
endop`};
/* where the loudspeakers stand. Without a direction, it is a subwoofer */
export const OUTS={
st:{t:'Stereo, for two loudspeakers',n:'stereo',sp:[['L',-30,0],['R',30,0]]},
ph:{t:'Headphones, with your ears in it (binaural)',n:'headphones',sp:[['L',-90,0],['R',90,0]],ears:1},
quad:{t:'Quad: four corners',n:'quad',sp:[['L',-45,0],['R',45,0],['Ls',-135,0],['Rs',135,0]]},
s51:{t:'5.1',n:'5-1',sp:[['L',-30,0],['R',30,0],['C',0,0],['LFE'],['Ls',-110,0],['Rs',110,0]]},
c8:{t:'A circle of eight',n:'circle8',sp:[-22.5,22.5,67.5,112.5,157.5,-157.5,-112.5,-67.5].map((a,i)=>[String(i+1),a,0])},
a714:{t:'7.1.4, on the way to Dolby Atmos',n:'7-1-4',sp:[['L',-30,0],['R',30,0],['C',0,0],['LFE'],['Lss',-100,0],['Rss',100,0],['Lrs',-142,0],['Rrs',142,0],['Ltf',-45,45],['Rtf',45,45],['Ltb',-135,45],['Rtb',135,45]]},
am1:{t:'Ambisonics, first order (AmbiX, 4 channels)',n:'ambix-1',amb:4},
am3:{t:'Ambisonics, third order (AmbiX, 16 channels)',n:'ambix-3',amb:16}};
export const chans=o=>OUTS[o].amb||OUTS[o].sp.length;
const AMB=['1','ky','kz','kx','1.7320508*kx*ky','1.7320508*ky*kz','.5*(3*kz*kz-1)','1.7320508*kx*kz','.8660254*(kx*kx-ky*ky)','.7905694*ky*(3*kx*kx-ky*ky)','3.8729833*kx*ky*kz','.6123724*ky*(5*kz*kz-1)','.5*kz*(5*kz*kz-3)','.6123724*kx*(5*kz*kz-1)','1.9364917*kz*(kx*kx-ky*ky)','.7905694*kx*(kx*kx-3*ky*ky)'];
/* the ways on which a sound can walk. The page draws the same */
export const WAYS={no:'It stands still',ring:'Around you, in a circle',swing:'To and fro, like a pendulum',roam:'It wanders about',near:'It comes, and it goes away',rise:'Around you, and up into the air'};
export function walk(T,t,az=T.az,dist=T.dist,hi=T.hi){const w=T.speed/60*t,s=T.size;switch(T.way){case'ring':az+=360*w;break;case'swing':az+=90*s*Math.sin(2*Math.PI*w);break;case'roam':az+=70*s*(Math.sin(2*Math.PI*w)+Math.sin(2*Math.PI*w*.618+1));dist*=1+s*.5*(1+Math.sin(2*Math.PI*w*.437));break;case'near':dist*=1+s*6*(.5-.5*Math.cos(2*Math.PI*w));break;case'rise':az+=360*w;hi+=s*40*(1-Math.cos(2*Math.PI*w*.25))}return[((az+180)%360+360)%360-180,dist,Math.max(-30,Math.min(90,hi))]}
const WK={no:'',ring:'kaz    = kaz+360*kw',swing:'kaz    = kaz+90*ksize*sin(6.2831853*kw)',roam:'kaz    = kaz+70*ksize*(sin(6.2831853*kw)+sin(6.2831853*kw*.618+1))\nkdist  = kdist*(1+ksize*.5*(1+sin(6.2831853*kw*.437)))',near:'kdist  = kdist*(1+ksize*6*(.5-.5*cos(6.2831853*kw)))',rise:'kaz    = kaz+360*kw\nkhi    = khi+ksize*40*(1-cos(6.2831853*kw*.25))'};
/* how a sound gets from its direction to the outputs */
function POINT(o){const O=OUTS[o],N=chans(o),F='"hrtf-44100-left.dat", "hrtf-44100-right.dat"';
 if(o==='st')return`opcode Point, 0, akk                  ; a sound, its angle and its height. Between two loudspeakers
asig, kaz, khi xin
kaz    = abs(kaz) > 90 ? (kaz > 0 ? 180-kaz : -180-kaz) : kaz ; what is behind you comes from the front as well
aL, aR pan2 asig, limit(.5+kaz/60, 0, 1)
gaS[0] = gaS[0]+aL
gaS[1] = gaS[1]+aR
endop`;
 if(O.ears)return`opcode Point, 0, akk                  ; a sound, its angle and its height. What do your two ears hear of it?
asig, kaz, khi xin
aL, aR hrtfmove2 asig, kaz, limit(khi, -40, 90), ${F}
gaS[0] = gaS[0]+aL*1.6
gaS[1] = gaS[1]+aR*1.6
endop`;
 const real=O.sp?.filter(s=>s.length>1)||[],idx=(O.sp||[]).map((s,i)=>s.length>1?i:-1).filter(i=>i>=0);
 if(O.amb)return`opcode Point, 0, akk                  ; a sound, its angle and its height, as a part of the whole sphere
asig, kaz, khi xin
kx     = cos(khi*.0174533)*cos(kaz*.0174533) ; front
ky     = -cos(khi*.0174533)*sin(kaz*.0174533) ; left
kz     = sin(khi*.0174533)            ; up
${AMB.slice(0,N).map((g,i)=>`gaS[${i}] = gaS[${i}]+asig*${g==='1'?'1':g.includes('*')?'a('+g+')':'a('+g+')'}`).join('\n')}
endop`;
 return`; where the loudspeakers stand: ${real.map(s=>s[0]+' '+s[1]+(s[2]?'/'+s[2]:'')).join(', ')}
giX[]  fillarray ${real.map(s=>f(Math.cos(s[2]*RAD)*Math.cos(s[1]*RAD))).join(', ')}
giY[]  fillarray ${real.map(s=>f(Math.cos(s[2]*RAD)*Math.sin(s[1]*RAD))).join(', ')}
giZ[]  fillarray ${real.map(s=>f(Math.sin(s[2]*RAD))).join(', ')}

opcode Point, 0, akk                  ; the nearer a loudspeaker is to this direction, the more it gets
asig, kaz, khi xin
kx     = cos(khi*.0174533)*cos(kaz*.0174533)
ky     = cos(khi*.0174533)*sin(kaz*.0174533)
kz     = sin(khi*.0174533)
kg[]   init ${real.length}
ksum   = 0
ki     = 0
while ki < ${real.length} do
  kg[ki] pow max(.5+.5*(kx*giX[ki]+ky*giY[ki]+kz*giZ[ki]), .0001), 9
  ksum = ksum+kg[ki]*kg[ki]
  ki   += 1
od
${idx.map((c,i)=>`gaS[${c}] = gaS[${c}]+asig*a(kg[${i}]/sqrt(ksum))`).join('\n')}${O.sp.some(s=>s.length<2)?'\ngaLow  = gaLow+asig':''}
endop`}
/* ---- one track ---- */
const nums={};export const AUT=['vol','pan','hall','echo','az','dist','hi'];
/* the number of the table in which a line of automation lies */
export const tab=(i,k)=>{const j=AUT.indexOf(k);if(j>=0)return 1000+i*40+j;const m=k.match(/^(\d)(\d)$/);return 1000+i*40+10+ +m[1]*4+ +m[2]};
export const ftab=(i,k,P,LEN)=>{const N=2048,p=[...P].sort((a,b)=>a[0]-b[0]),o=[];let l=-1;for(const[t,v]of p){let x=Math.round(t/LEN*N);x=Math.max(l+1,Math.min(N,x));if(x>N)break;if(!o.length&&x>0)o.push([0,v]);o.push([x,v]);l=x}if(o.at(-1)[0]<N)o.push([N,o.at(-1)[1]]);return`f ${tab(i,k)} 0 ${N+1} -27 ${o.map(([x,v])=>x+' '+f(v)).join(' ')}`};
/* o: {live, out, LEN} */
export function track(T,i,o){const n=i+1,L=[],val=(vn,k,v)=>{const a=T.auto?.[k];if(a?.length)L.push(`${vn.padEnd(6)} tablei ktime/${f(o.LEN)}, ${tab(i,k)}, 1`);else if(o.live)L.push(`${vn.padEnd(6)} chnget "${n}_${k}"`,`${vn.padEnd(6)} port ${vn}, .025, chnget:i("${n}_${k}")`);else L.push(`${vn.padEnd(6)} = ${f(v)}`)};
 L.push(`instr ${n}                               ; ${T.n}`,'ktime  = p4+timeinsts()',`aL, aR diskin2 "t${n}.wav", 1, p4`);if(o.live)L.push(`kred   = 0`);
 T.ins.forEach((b,j)=>{if(!b||!b.t||b.off)return;const B=BOX[b.t];L.push(`; --- ${B.t}: ${B.k.map(k=>k[0].toLowerCase()).join(', ')}`);B.k.forEach((k,q)=>val(`k${j+1}${'abcd'[q]}`,`${j}${q}`,b.k[q]));L.push(`${B.c}, ${B.k.map((_,q)=>`k${j+1}${'abcd'[q]}`).join(', ')}`);if(B.red&&o.live)L.push(`       chnset kred, "${n}_red"`)});
 L.push('; --- the fader, in decibels');val('kvol','vol',T.vol);if(o.live)L.push(`kon    chnget "${n}_on"`,`kon    port kon, .012, chnget:i("${n}_on")`,'kvol   = ampdbfs(kvol)*kon');else L.push('kvol   = ampdbfs(kvol)');
 L.push('aL     = aL*a(kvol)','aR     = aR*a(kvol)');if(o.live)L.push(`       chnset rms:k(aL+aR, 12)*.5, "${n}_m"`);
 L.push('; --- how much goes into the hall, and how much into the echo');val('khall','hall',T.hall);val('kecho','echo',T.echo);
 if(T.place){L.push('; --- its place in the room: the angle, the distance in meters, the height');val('kaz','az',T.az);val('kdist','dist',T.dist);val('khi','hi',T.hi);if(WK[T.way]){L.push(`; ${WAYS[T.way].toLowerCase()}, ${f(T.speed)} times in a minute`);if(o.live)L.push(`ksize  chnget "${n}_size"`,`kw     = ktime*${f(T.speed)}/60`);else L.push(`ksize  = ${f(T.size)}`,`kw     = ktime*${f(T.speed)}/60`);L.push(WK[T.way])}
  L.push('kaz    = ((kaz+180) % 360+360) % 360-180','kdist  = max(.5, kdist)');
  if(T.dop)L.push('ain    = (aL+aR)*.7                  ; the sound needs time for its way: 343 meters in a second','ain    vdelay3 ain, interp(port:k(kdist, .05)/.343), 400','aL     = ain*.72','aR     = ain*.72');
  L.push('aL     butterlp aL, limit(19000/(1+kdist*.12), 1500, 18000) ; the air takes the high tones','aR     butterlp aR, limit(19000/(1+kdist*.12), 1500, 18000)');
  if(o.out==='st')L.push('kback  = max(0, abs(kaz)-90)/90      ; behind you it is darker: your ears open to the front','aL     pareq aL, 4500, ampdbfs(-6*kback+khi*.04), .7, 2','aR     pareq aR, 4500, ampdbfs(-6*kback+khi*.04), .7, 2');
  L.push('gaHL   = gaHL+aL*(khall+.25*(1-1/max(1, kdist)))','gaHR   = gaHR+aR*(khall+.25*(1-1/max(1, kdist)))','gaEc   = gaEc+(aL+aR)*.5*kecho','aL     = aL*a(1/max(1, kdist)^.8)','aR     = aR*a(1/max(1, kdist)^.8)');
  if(o.live)L.push(`kwid   chnget "${n}_wid"`);else L.push(`kwid   = ${f(T.wid)}`);L.push('       Point aL, kaz-18*kwid, khi','       Point aR, kaz+18*kwid, khi')}
 else{L.push('; --- left and right, and how wide');val('kpan','pan',T.pan);if(o.live)L.push(`kwid   chnget "${n}_wid"`,`kwid   port kwid, .03, chnget:i("${n}_wid")`);else L.push(`kwid   = ${f(T.wid)}`);L.push('amid   = (aL+aR)*.5','aside  = (aL-aR)*.5*a(kwid)','aL     = (amid+aside)*a(min(1, 2-2*kpan))','aR     = (amid-aside)*a(min(1, 2*kpan))','gaHL   = gaHL+aL*khall','gaHR   = gaHR+aR*khall','gaEc   = gaEc+(aL+aR)*.5*kecho');
  L.push(o.out==='st'||o.out==='ph'?'gaS[0] = gaS[0]+aL\ngaS[1] = gaS[1]+aR':'       Point aL, -30, 0\n       Point aR, 30, 0')}
 L.push('endin');return L.join('\n')}
/* ---- the master ---- name, label, from, to, step, at the beginning, unit */
export const MK=[['hsize','The hall: how large',.5,.98,.005,.86,''],['htone','The hall: dark or bright',1000,15000,10,7000,'Hz'],['hpre','The hall: it comes later by',0,.15,.001,.025,'s'],['hlev','The hall: how loud',0,2,.01,.8,'%'],['etime','The echo: after',.05,1.2,.005,.375,'s'],['efb','The echo: how often',0,.9,.01,.45,'%'],['etone','The echo: dark or bright',500,10000,10,3000,'Hz'],['elev','The echo: how loud',0,2,.01,.7,'%'],['low','Deep',-9,9,.1,0,'dB'],['mid','Middle, at 900 Hz',-9,9,.1,0,'dB'],['air','Air',-9,9,.1,0,'dB'],['gthr','Glue: presses from',-40,0,.1,-18,'dB'],['grat','Glue: how strongly',1,6,.01,1,': 1'],['width','How wide',0,2,.01,1,'%'],['warm','Warmth',0,1,.01,0,'%'],['loud','Louder, into the ceiling',0,18,.1,0,'dB'],['ceil','The ceiling',-6,-.1,.1,-1,'dB']];
export function master(M,o){const N=chans(o.out),O=OUTS[o.out],I=[...Array(N).keys()],sub=O.sp?I.filter(i=>O.sp[i].length<2):[],ch=I.filter(i=>!sub.includes(i)),two=N===2,g=k=>'kM'+k,L=['instr 90                              ; the hall, the echo, and the master'];
 for(const[k,,,,,,u]of MK){if(k==='width'&&!two)continue;L.push(o.live?`${g(k).padEnd(6)} chnget "M${k}"\n${g(k).padEnd(6)} port ${g(k)}, .03, chnget:i("M${k}")`:`${g(k).padEnd(6)} = ${f(M[k])}`)}
 L.push('; --- the hall for everybody','a1     butterhp gaHL, 180','a2     butterhp gaHR, 180','ahL, ahR reverbsc delay:a(a1, .0005)*.5, delay:a(a2, .0005)*.5, kMhsize, kMhtone');L[L.length-1]='a1     vdelay a1*.5, a(kMhpre*1000+.1), 200\na2     vdelay a2*.5, a(kMhpre*1000+.1), 200\nahL, ahR reverbsc a1, a2, kMhsize, kMhtone';
 L.push('ahL    = ahL*a(kMhlev)','ahR    = ahR*a(kMhlev)','; --- the echo for everybody, from the left to the right','abR    init 0','ax     delayr 1.3','aeL    deltap3 kMetime','       delayw gaEc+abR*kMefb','ay     delayr 1.3','aeR    deltap3 kMetime','       delayw aeL*.9','abL    butterlp butterhp:a(aeL, 200), kMetone','abR    butterlp butterhp:a(aeR, 200), kMetone','aeL    = abL*a(kMelev)','aeR    = abR*a(kMelev)');
 if(O.amb){const P=[[-45,0],[45,0],[-135,0],[135,0],[0,40],[180,40]];P.forEach(([a,h],i)=>L.push(`       Point delay:a(${i%2?'ahR':'ahL'}, ${f(.003+i*.011)})*.6, ${a}, ${h}`));L.push('       Point aeL, -80, 0','       Point aeR, 80, 0')}
 else if(two)L.push('gaS[0] = gaS[0]+ahL+aeL','gaS[1] = gaS[1]+ahR+aeR');
 else ch.forEach((c,i)=>{const s=O.sp[c];L.push(`gaS[${c}] = gaS[${c}]+delay:a(${s[1]<0?'ahL':'ahR'}, ${f(.001+i*.009)})*${f(1.5/Math.sqrt(ch.length))}${Math.abs(s[1])>20&&Math.abs(s[1])<120&&!s[2]?`+${s[1]<0?'aeL':'aeR'}*.6`:''}`)});
 L.push('; --- the sound of the whole');for(const i of ch)L.push(`am${i+1}    pareq gaS[${i}], 100, ampdbfs(kMlow), .7, 1`,`am${i+1}    pareq am${i+1}, 900, ampdbfs(kMmid), .7, 0`,`am${i+1}    pareq am${i+1}, 7000, ampdbfs(kMair), .7, 2`);
 const lin=O.amb?[1]:ch.map(i=>i+1);
 L.push('; --- the glue: all of them breathe together',`kgl    rms ${lin.slice(0,8).map(i=>'am'+i).join('+')}, 12`,`kgl    = max(0, dbfsamp(kgl*${f(1/Math.sqrt(Math.min(8,lin.length)*1.6))}+.000001)-kMgthr)*(1-1/max(1, kMgrat))`,'kgl    lagud kgl, .02, .22');for(const i of ch)L.push(`am${i+1}    = am${i+1}*a(ampdbfs(kMloud-kgl))`);
 if(two)L.push('; --- how wide','amid   = (am1+am2)*.5','aside  = (am1-am2)*.5*a(kMwidth)','aside  = aside-butterlp:a(aside, 120)*a(max(0, kMwidth-1)) ; the deep tones stay in the middle','am1    = amid+aside','am2    = amid-aside');
 L.push('; --- a little warmth');for(const i of ch)L.push(`am${i+1}    = am${i+1}+(tanh(am${i+1}*1.8)/1.35-am${i+1})*a(kMwarm)`);
 if(sub.length)L.push('; --- the subwoofer gets what is deeper than 90 Hertz',`am${sub[0]+1}    butterlp butterlp:a(gaLow, 90), 90`,`am${sub[0]+1}    = am${sub[0]+1}*a(ampdbfs(kMloud-kgl-4))`);
 L.push('; --- the maximizer: it looks five milliseconds ahead, and nothing gets through the ceiling','kceil  = ampdbfs(kMceil)',`apk    = abs(am1)`);for(const i of I.slice(1))L.push(`apk    = max(apk, abs(am${i+1}))`);L.push('kpk    max_k apk, 1, 1','kgn    = min(1, kceil*.97/(kpk+.000001))','khold  init 1','khold  = (kgn < khold ? kgn : khold+(1-khold)*.0009) ; down at once, and slowly up again','kgn    lagud khold, .09, .0009');
 for(const i of I)L.push(`am${i+1}    = limit(delay:a(am${i+1}, .005)*a(kgn), -kceil, kceil)`);
 if(o.live)L.push('; --- how loud is it, for an ear?','a1     butterhp pareq:a(am1, 1600, 1.585, .7, 2), 40','a2     butterhp pareq:a(am2, 1600, 1.585, .7, 2), 40','ks     port downsamp(a1*a1+a2*a2, 32), .2','       chnset -.691+10*log10(ks+.0000001), "lufs"','       chnset kgl, "glue"','       chnset -dbfsamp(kgn), "max"','kvol   chnget "vol"','kvol   port kvol, .03');
 for(const i of I)L.push(`       outch ${i+1}, am${i+1}${o.live?'*a(kvol)':''}`);for(const i of I)L.push(`gaS[${i}] = 0`);L.push('gaHL   = 0','gaHR   = 0','gaEc   = 0');if(sub.length)L.push('gaLow  = 0');L.push('endin');return L.join('\n')}
export const globals=o=>`gaS[]  init ${chans(o.out)}                       ; one bus for each ${OUTS[o.out].amb?'channel of the sphere':'loudspeaker'}\ngaHL   init 0                         ; what goes into the hall\ngaHR   init 0\ngaEc   init 0                         ; what goes into the echo${OUTS[o.out].sp?.some(s=>s.length<2)?'\ngaLow  init 0':''}`;
export const boxes=l=>[...new Set(l)].map(k=>UD[k]).join('\n\n');
export const point=POINT,ALLBOX=Object.keys(UD);
export function CSDOF(S,o){const T=S.tr.filter(t=>!o.skip?.(t)),us=T.flatMap(t=>t.ins.filter(b=>b&&b.t&&!b.off).map(b=>b.t)),N=chans(o.out),tail=o.tail??3,fl=`${o.name||'my-mix'}-${OUTS[o.out].n}.wav`;
 return`<CsoundSynthesizer>\n; ${S.title.trim()||'Untitled'}${S.by.trim()?', mixed by '+S.by.trim():''}\n; Mixed and mastered in Csound Mix & Master, Dr.B's Csound Instrument Library\n; One instrument for each track, and instr 90 is the master. Output: ${OUTS[o.out].t}\n<CsOptions>\n${o.out==='st'||o.out==='ph'?'-odac':`-o ${fl} -W --format=24bit`}\n</CsOptions>\n<CsInstruments>\nsr     = 44100\nksmps  = 32\nnchnls = ${N}\n0dbfs  = 1\n\n${globals(o)}\n\n${POINT(o.out)}\n\n${boxes(us)}${us.length?'\n\n':''}${S.tr.map((t,i)=>o.skip?.(t)?'':track(t,i,o)+'\n').filter(Boolean).join('\n')}\n${master(S.M,o)}\n</CsInstruments>\n<CsScore>\n${S.tr.flatMap((t,i)=>o.skip?.(t)?[]:Object.entries(t.auto||{}).filter(([k,p])=>p.length&&used(t,k)).map(([k,p])=>`; ${t.n}: ${label(t,k)}, point by point\n${ftab(i,k,p,o.LEN)}`)).join('\n')}\n${S.tr.map((t,i)=>o.skip?.(t)?'':`i ${i+1} 0 ${f(o.LEN)} 0\n`).join('')}i 90 0 ${f(o.LEN+tail)}\ne\n</CsScore>\n</CsoundSynthesizer>\n`}
export const label=(T,k)=>({vol:'the fader',pan:'left and right',hall:'into the hall',echo:'into the echo',az:'the place around you',dist:'the distance',hi:'the height'})[k]||(()=>{const b=T.ins[+k[0]];return b?.t?`${BOX[b.t].t}, ${BOX[b.t].k[+k[1]]?.[0].toLowerCase()}`:''})();
export const used=(T,k)=>k.length>2?(['az','dist','hi'].includes(k)?!!T.place:k==='pan'?!T.place:true):k==='az'||k==='hi'?!!T.place:!!(T.ins[+k[0]]?.t&&!T.ins[+k[0]].off&&BOX[T.ins[+k[0]].t].k[+k[1]]);
