/* Csound in Space: one piece, saved for a room. It changes the CSD of a composing system so that every sound gets a direction.
   Used by UPICsound, the Csound Articulator, Csound Study 3 and the Composer's Desk. Dr.B & Dr.C, December 2026 */
const f3=x=>+(+x).toFixed(4),pad=(s,n)=>String(s).padEnd(n);
/* name, azimuth (right is positive), elevation; a loudspeaker without a direction is a subwoofer */
export const FMT={
quad:{t:'Quad: four loudspeakers in the corners',n:'quad',sp:[['L',-45,0],['R',45,0],['Ls',-135,0],['Rs',135,0]],d:'As in <i>Artikulation</i>, <i>Kontakte</i> and the pieces by John Chowning. Many quad rooms count round the circle instead, 1 2 4 3. If yours does, change the order.'},
c8:{t:'A circle of eight',n:'circle8',sp:[-22.5,22.5,67.5,112.5,157.5,-157.5,-112.5,-67.5].map((a,i)=>[String(i+1),a,0]),d:'Number 1 is on the left in front, number 2 on the right in front, and then it goes on clockwise. Other studios count in pairs. Then write 1 2 4 6 8 7 5 3.'},
a714:{t:'7.1.4, on the way to Dolby Atmos',n:'7-1-4',sp:[['L',-30,0],['R',30,0],['C',0,0],['LFE'],['Lss',-100,0],['Rss',100,0],['Lrs',-142,0],['Rrs',142,0],['Ltf',-45,45],['Rtf',45,45],['Ltb',-135,45],['Rtb',135,45]],d:'Seven loudspeakers at the height of the ears, a subwoofer, and four above you, in the order of Dolby. The bed of an Atmos project has only 7.1.2. So save one file for each loudspeaker, put the first eight into the bed, and let the four from above be objects that stand still. Logic or Pro Tools then writes the Atmos file.'},
h102:{t:'10.2, by Tomlinson Holman',n:'10-2',sp:[['L',-30,0],['R',30,0],['C',0,0],['LS',-110,0],['RS',110,0],['LW',-60,0],['RW',60,0],['BS',180,0],['LH',-45,45],['RH',45,45],['Sub L'],['Sub R']],d:'Five in front, three around the back, two high in front, and two subwoofers. The angles come from report BS.2159 of the ITU. Holman counts fourteen channels, because the surrounds at the sides exist twice, once direct and once diffuse. Here they are the direct ones. Ask in your studio which output feeds which loudspeaker.'},
am1:{t:'Ambisonics, first order (4 channels)',n:'ambix-1',amb:1,d:'No loudspeakers at all: the file describes the whole sphere, and a decoder calculates it for the room in which you happen to be. AmbiX: the channels are W Y Z X, the weights are SN3D.'},
am3:{t:'Ambisonics, third order (16 channels)',n:'ambix-3',amb:3,d:'Like the first order, but much sharper. AmbiX: 16 channels in the order ACN, with the weights SN3D. This is what the IEM plugins, the SPARTA plugins and Reaper expect.'},
hrtf:{t:'Headphones, by Csound itself (HRTF)',n:'hrtf',phones:1,sp:[...[-22.5,22.5,67.5,112.5,157.5,-157.5,-112.5,-67.5].map((a,i)=>[String(i+1),a,0]),['A',-45,45],['B',45,45],['C',-135,45],['D',135,45]],d:'Csound sends your piece to twelve loudspeakers that do not exist, and calculates what your two ears would hear. The opcode is <code>hrtfstat</code>. With the HRTF reverb, the walls of the room are calculated for your ears, too.'},
stems:{t:'Stems, in stereo',n:'stems',stem:2,d:'One file for each kind of sound in your piece, and one for the room. All of them begin at zero, so lay them under each other in your DAW, and you have the piece again.'},
mono:{t:'Stems, in mono, as objects',n:'objects',stem:1,d:'One dry mono file for each kind of sound. In an Atmos project, every one of them can become an object that you move with your hand.'}};
/* the reverb: how many rooms, and where they are heard */
export const ROOMS={ring:'Every loudspeaker has its own reverb',one:'One stereo reverb, in front',two:'Two stereo: front and back',hrtf:'HRTF reverb, a room for your ears',none:'No reverb'};
export const MOVE={stay:'Every sound stays where it is',turn:'The whole scene turns around you',walk:'Every sound walks on its own',throw:'Every sound comes from somewhere else'};
const chans=f=>f.amb?(f.amb+1)**2:f.stem||f.phones?2:f.sp.length;
/* the order in which the channels leave the computer. order[i] is the output of loudspeaker i */
export const order=(f,t)=>{const n=f.sp?.length||0,o=(t.match(/\d+/g)||[]).map(Number);return o.length===n&&new Set(o).size===n&&o.every(x=>x>0&&x<=n)?o:null};
const AMB=['1','ky','kz','kx','1.7320508*kx*ky','1.7320508*ky*kz','.5*(3*kz*kz-1)','1.7320508*kx*kz','.8660254*(kx*kx-ky*ky)','.7905694*ky*(3*kx*kx-ky*ky)','3.8729833*kx*ky*kz','.6123724*ky*(5*kz*kz-1)','.5*kz*(5*kz*kz-3)','.6123724*kx*(5*kz*kz-1)','1.9364917*kz*(kx*kx-ky*ky)','.7905694*kx*(kx*kx-3*ky*ky)'];
/* csd: the piece as it is. o: {fmt, move, spread, speed, high, focus, sub, room, order, files, name, stems:{names, tag}} */
export function space(csd,o){const F=FMT[o.fmt],N=chans(F),V={type:'ring',size:.86,tone:9000,pre:0,dry:1,size2:.93,wet2:1,...o.rv},NS=F.phones?F.sp.length:N,nm=(o.name||'my-piece')+'-'+F.n,sp=F.sp||[],real=sp.map((s,i)=>[...s,i]).filter(s=>s.length>3),M=real.length,out=o.order||sp.map((_,i)=>i+1);let t=csd;
 const need=(r,by,what)=>{if(!r.test(t))throw Error('This score cannot be put into a room: '+what);t=t.replace(r,by)};
 /* 1. the options and the header */
 need(/<CsOptions>[\s\S]*?<\/CsOptions>/,`<CsOptions>\n-o ${nm}.wav -W --format=24bit\n; in a room with ${N} loudspeakers: -odac\n</CsOptions>`,'options');need(/nchnls\s*=\s*2/,`nchnls = ${N}`,'nchnls');t=t.replace(/^ga[LRVW]\s+init 0.*\n/gm,'');if(V.wet!=null)t=t.replace(/^gkRoom\s+init\s+\S+/m,`gkRoom init ${f3(V.wet)}`);
 /* 2. every place where a sound went to the left and to the right */
 const go=(sig,pl,hi)=>F.stem?`Stem ${sig}, ${pl}, p1`:`Place ${sig}, ${pl}, ${hi}`;let hits=0;
 t=t.replace(/opcode Out, 0, ai[\s\S]*?endop\n/,'');
 t=t.replace(/^instr (\d+)[\s\S]*?^endin/gm,b=>{/* a system that knows the direction itself: kazim and kelev in degrees, kwet how much of it goes into the room */if(/\bkazim\b/.test(b))return b.replace(/^(\s*)aL, aR pan2 (\w+), (.+)\n\s*gaL.*\n\s*gaR.*\n(\s*gaW.*\n)?/gm,(_,s,x,p)=>(hits++,s+(F.stem?`Stem ${x}, ${p}, p1`:`Where ${x}, kazim, kelev, kwet`)+'\n'));const k=/\bkkey\b/.test(b)?'(kkey-24)/84':'(p4-24)/84';return b.replace(/^(\s*)Out (.+), p7\s*$/gm,(_,s,x)=>(hits++,s+go(x,'p7',k))).replace(/^(\s*)aL, aR pan2 (\w+), (.+)\n\s*gaL.*\n\s*gaR.*$/gm,(_,s,x,p)=>(hits++,s+go(x,p,/\bkkey\b/.test(b)?k:'p4/60')))});if(!hits)throw Error('This score cannot be put into a room.');
 /* 3. how a sound finds its place */
 const deg=x=>f3(x*Math.PI/180);let G='';
 if(F.stem){const S=o.stems.names;G=`
giStems init ${S.length}                    ; ${S.map((s,i)=>i+1+' '+s).join(', ')}
gaTL[]  init giStems+1
gaTR[]  init giStems+1

opcode Stem, 0, aki                  ; the number behind the point in p1 says which stem it is: i 11.03 is stem 3
  asig, kplace, ip1 xin
  iwhich = round(frac(ip1)*100)
  aL, aR pan2 asig, kplace
  gaTL[iwhich] = gaTL[iwhich]+aL
  gaTR[iwhich] = gaTR[iwhich]+aR
endop
`}else{const where={stay:`  kazi   = (kplace-.5)*giSpread`,turn:`  kazi   = (kplace-.5)*giSpread+2*$M_PI*giTurns/60*times:k()`,walk:`  iway   = random:i(0, 1) < .5 ? -1 : 1
  kazi   = (kplace-.5)*giSpread+2*$M_PI*giTurns/60*timeinsts()*iway`,throw:`  kazi   = random:i(-$M_PI, $M_PI)     ; the dice say where`}[o.move];
 G=`
giSpread init ${deg(o.spread)}                  ; from the place 0 to the place 1: ${o.spread} degrees around you
giTurns  init ${f3(o.speed)}                      ; so many turns in a minute, if it moves
giHigh   init ${deg(o.high)}                  ; the highest tones come from ${o.high} degrees above
giN      init ${NS}
gaS[]    init giN                    ; one signal for every ${F.amb?'channel of the sphere':'loudspeaker'}
gaRoom   init 0
gkDry    init ${f3(V.dry)}                      ; how much of the sound itself
${F.amb?'':`gaLowL   init 0
gaLowR   init 0
giFocus  init ${f3(o.focus)}                      ; large: a point. Small: a cloud
; where the loudspeakers stand: ${real.map(s=>`${s[0]} ${s[1]}${s[2]?'/'+s[2]:''}`).join(', ')}
giX[]    fillarray ${real.map(s=>f3(Math.cos(s[2]*Math.PI/180)*Math.cos(s[1]*Math.PI/180))).join(', ')} ; to the front
giY[]    fillarray ${real.map(s=>f3(-Math.cos(s[2]*Math.PI/180)*Math.sin(s[1]*Math.PI/180))).join(', ')} ; to the left
giZ[]    fillarray ${real.map(s=>f3(Math.sin(s[2]*Math.PI/180))).join(', ')} ; up
`}
opcode Point, 0, akkk                ; a sound, and the direction it comes from: front, left, up
  asig, kx, ky, kz xin
${F.amb?AMB.slice(0,N).map((g,i)=>`  gaS[${i}] = gaS[${i}]+asig*${g==='1'?'1':g.includes('(')||g.includes('*')?'('+g+')':g}`).join('\n'):`  kg[]   init giN
  ksum   = 0
  ki     = 0
  while ki < ${M} do                  ; the nearer a loudspeaker is to this direction, the more it gets
    kg[ki] pow max(.5+.5*(kx*giX[ki]+ky*giY[ki]+kz*giZ[ki]), .0001), giFocus
    ksum   = ksum+kg[ki]*kg[ki]
    ki     = ki+1
  od
${real.map((_,i)=>`  gaS[${i}] = gaS[${i}]+asig*(kg[${i}]/sqrt(ksum))`).join('\n')}`}
endop

opcode Place, 0, akk                 ; a sound, its place from left (0) to right (1), and its height (0 to 1)
  asig, kplace, khigh xin
${where}
  kele   = limit(khigh, 0, 1)*giHigh
         Point asig${F.amb?'*gkDry':''}, cos(kele)*cos(kazi), -cos(kele)*sin(kazi), sin(kele)
  gaRoom = gaRoom+asig${F.amb?'':`
  gaLowL = gaLowL+asig*(.5-.5*sin(kazi))
  gaLowR = gaLowR+asig*(.5+.5*sin(kazi))`}
endop
${/\bkazim\b/.test(csd)?`
opcode Where, 0, akkk                ; a sound, its direction in degrees (right is positive), its height in degrees, and how much room
  asig, kazim, kelev, kwet xin
  kaz    = kazim*.0174533
  kel    = limit(kelev, -10, 90)*.0174533
         Point asig${F.amb?'*gkDry':''}, cos(kel)*cos(kaz), -cos(kel)*sin(kaz), sin(kel)
  gaRoom = gaRoom+asig*kwet*2${F.amb?'':`
  gaLowL = gaLowL+asig*(.5-.5*sin(kaz))
  gaLowR = gaLowR+asig*(.5+.5*sin(kaz))`}
endop
`:''}`}
 need(/0dbfs\s*=\s*1\s*\n/,m=>m+G,'0dbfs');
 /* 4. the room, and the way out */
 const near=(a,not)=>real.map((q,i)=>[Math.abs(((q[1]-a+540)%360)-180)+(q[2]?200:0),i]).filter(q=>q[1]!==not).sort((x,y)=>x[0]-y[0])[0][1],ty=F.stem&&V.type==='two'||F.stem&&V.type==='ring'||V.type==='hrtf'&&!F.phones?'one':V.type,
  /* which loudspeaker hears which output of the reverbs */
  to=F.stem?[0,1]:ty==='none'?[]:F.amb?(ty==='one'?[-45,45]:ty==='two'?[-45,45,-135,135]:[-45,45,-135,135,0,180]):ty==='ring'?real.map((_,i)=>i):ty==='none'||ty==='hrtf'?[]:(q=>ty==='one'?q:[...q,...(b=>[b,near(135,b)])(near(-135))])((a=>[a,near(40,a)])(near(-40))),
  P=ty==='none'?0:Math.ceil(to.length/2),dl=[0,.013,.019,.031,.037,.043,.053,.061,.071,.079,.089,.097],
  rv=[...Array(P)].map((_,p)=>`ar${2*p+1}, ar${2*p+2} reverbsc delay(gaRoom*.35, ${f3(V.pre+dl[2*p]+.001)}), delay(gaRoom*.35, ${f3(V.pre+dl[2*p+1]+.001)}), ${f3(ty==='two'&&p?V.size2:V.size)}, ${Math.round(V.tone)}${ty==='two'?p?'   ; the room behind you':'   ; the room in front of you':''}`),lv=f3(1.6*Math.sqrt(2/Math.max(2,Math.min(12,to.length)))),wetOf=i=>to.map((q,n)=>q===i?`+ar${n+1}*gkRoom*${f3(lv*(ty==='two'&&n>1?V.wet2:1))}`:'').join('');let R;
 if(F.stem){const S=o.stems.names,slug=s=>s.toLowerCase().normalize('NFKD').replace(/[^a-z0-9]+/g,'-').replace(/^-|-$/g,'').slice(0,28);o.fileList=[...S.map((s,i)=>`${nm}-${String(i+1).padStart(2,'0')}-${slug(s)}.wav`),...F.stem===2?[`${nm}-room.wav`]:[]];
  R=`instr 90                             ; every stem goes into a file of its own. 18 means: WAV with 24 bits
gaRoom = 0
aL     = 0
aR     = 0
${S.map((_,i)=>F.stem===2?`       fout "${o.fileList[i]}", 18, gaTL[${i+1}]*gkVol, gaTR[${i+1}]*gkVol`:`       fout "${o.fileList[i]}", 18, (gaTL[${i+1}]+gaTR[${i+1}])*.7071*gkVol`).join('\n')}
kn     = 1
while kn <= giStems do
  aL     = aL+gaTL[kn]
  aR     = aR+gaTR[kn]
  gaTL[kn] = 0
  gaTR[kn] = 0
  kn     = kn+1
od
gaRoom = (aL+aR)*.7
${ty==='none'?'ar1    = 0\nar2    = 0':rv[0]}
${F.stem===2?`       fout "${o.fileList[S.length]}", 18, ar1*gkRoom*1.6*gkVol, ar2*gkRoom*1.6*gkVol\n`:''}       outs tanh((aL+ar1*gkRoom*1.6)*gkVol), tanh((aR+ar2*gkRoom*1.6)*gkVol)
endin`}
 else if(F.amb)R=`instr 90                             ; the room comes from six directions, and it is a part of the sphere, too
${rv.join('\n')}
${to.map((a,i)=>`       Point ar${i+1}*gkRoom*${f3(lv*.8*(ty==='two'&&i>1?V.wet2:1))}, ${f3(Math.cos(a*Math.PI/180)*Math.cos(i>3?.7:0))}, ${f3(-Math.sin(a*Math.PI/180)*Math.cos(i>3?.7:0))}, ${i>3?.6442:0}`).join('\n')}
${[...Array(N)].map((_,i)=>`       outch ${i+1}, gaS[${i}]*gkVol*.5`).join('\n')}
${[...Array(N)].map((_,i)=>`gaS[${i}] = 0`).join('\n')}
gaRoom = 0
endin`;
 else if(F.phones){const files='"hrtf-44100-left.dat", "hrtf-44100-right.dat"';R=`instr 90                             ; your two ears, in the middle of ${M} loudspeakers that do not exist
${rv.join('\n')}${rv.length?'\n':''}aL     = 0
aR     = 0
${real.map((q,i)=>`aL${i+1}, aR${i+1} hrtfstat gaS[${i}]*gkDry${wetOf(i)}, ${q[1]}, ${q[2]}, ${files}`).join('\n')}
${real.map((_,i)=>`aL     = aL+aL${i+1}\naR     = aR+aR${i+1}`).join('\n')}${ty==='hrtf'?`
; the walls, for each ear: how long the low and the high tones ring, in seconds
aV1, aV2, idel hrtfreverb delay(gaRoom*.35, ${f3(V.pre+.001)}), ${f3(.3+(V.size-.5)*9)}, ${f3((.3+(V.size-.5)*9)*Math.min(.95,V.tone/14000))}, ${files}
aL     = aL+aV1*gkRoom*5
aR     = aR+aV2*gkRoom*5`:''}
       outs tanh(aL*gkVol*.9), tanh(aR*gkVol*.9)
${real.map((_,i)=>`gaS[${i}] = 0`).join('\n')}
gaRoom = 0
endin`}
 else{const lines=[],files=[];let r=0;sp.forEach((s,i)=>{const c=out[i];let x;if(s.length<3){const two=sp.filter(q=>q.length<3).length>1;x=`butterlp(butterlp(${two?(/L$/.test(s[0])?'gaLowL*1.4':'gaLowR*1.4'):'gaLowL+gaLowR'}, 100), 100)*gkVol*${f3(o.sub)}`}else{x=`(gaS[${r}]*gkDry${wetOf(r)})*gkVol`;r++}lines.push([c,`asp${i+1}   = tanh(${x})${' '.repeat(2)}; ${s[0]}`]);files.push([c,s[0],i+1])});
  R=`instr 90                             ; the room, and the loudspeakers
${rv.join('\n')}
${lines.map(l=>l[1]).join('\n')}
${[...files].sort((a,b)=>a[0]-b[0]).map(([c,n,i])=>`       outch ${c}, asp${i}                 ; ${n}`).join('\n')}${o.files?`\n; one file for each loudspeaker. 18 means: WAV with 24 bits\n${files.map(([c,n,i])=>`       fout "${nm}-${String(c).padStart(2,'0')}-${n.replace(' ','')}.wav", 18, asp${i}`).join('\n')}`:''}
${real.map((_,i)=>`gaS[${i}] = 0`).join('\n')}
gaRoom = 0
gaLowL = 0
gaLowR = 0
endin`}
 need(/^instr 90\b[\s\S]*?^endin/m,()=>R,'the room');
 /* 5. in the score: which stem is it? */
 if(F.stem){let h='';t=t.replace(/(<CsScore>)([\s\S]*?)(<\/CsScore>)/,(_,a,b,c)=>a+b.split('\n').map(l=>{if(/^\s*;/.test(l)){if(/^; \S/.test(l))h=l;return l}const m=l.match(/^i\s+(\d+)(\s.*)$/);if(!m||m[1]==='90'||m[1]==='91')return l;const k=o.stems.tag(l,h)+1;return`i ${m[1]}.${String(k).padStart(2,'0')}${m[2]}`}).join('\n')+c)}
 return t}
/* ---- files ---- */
export function readWav(u){const d=new DataView(u.buffer,u.byteOffset,u.byteLength),id=p=>String.fromCharCode(u[p],u[p+1],u[p+2],u[p+3]);let p=12,ch=2,sr=44100,bits=16,o=0,n=0;while(p+8<=u.length){const k=id(p),l=d.getUint32(p+4,true);if(k==='fmt '){ch=d.getUint16(p+10,true);sr=d.getUint32(p+12,true);bits=d.getUint16(p+22,true)}if(k==='data'){o=p+8;n=Math.min(l,u.length-o);break}p+=8+l+(l&1)}const B=bits/8,fr=Math.floor(n/B/ch),c=[...Array(ch)].map(()=>new Float32Array(fr));for(let i=0,q=o;i<fr;i++)for(let j=0;j<ch;j++,q+=B)c[j][i]=B===3?((u[q]|u[q+1]<<8|u[q+2]<<16)<<8>>8)/8388608:B===2?d.getInt16(q,true)/32768:d.getFloat32(q,true);return{ch:c,sr}}
export function writeWav(ch,sr){const n=ch[0].length,C=ch.length,u=new Uint8Array(44+n*C*3),d=new DataView(u.buffer),s=(p,t)=>[...t].forEach((c,i)=>u[p+i]=c.charCodeAt(0));s(0,'RIFF');d.setUint32(4,36+n*C*3,true);s(8,'WAVEfmt ');d.setUint32(16,16,true);d.setUint16(20,1,true);d.setUint16(22,C,true);d.setUint32(24,sr,true);d.setUint32(28,sr*C*3,true);d.setUint16(32,C*3,true);d.setUint16(34,24,true);s(36,'data');d.setUint32(40,n*C*3,true);let p=44;for(let i=0;i<n;i++)for(let j=0;j<C;j++){const x=Math.max(-8388608,Math.min(8388607,Math.round(ch[j][i]*8388608)));u[p++]=x;u[p++]=x>>8;u[p++]=x>>16}return u}
export function zip(files){const T=[...Array(256)].map((_,n)=>{for(let k=0;k<8;k++)n=n&1?0xedb88320^n>>>1:n>>>1;return n>>>0}),crc=u=>{let c=~0;for(let i=0;i<u.length;i++)c=T[(c^u[i])&255]^c>>>8;return~c>>>0},E=new TextEncoder,P=[],D=[];let o=0;for(const[n,u]of files){const b=E.encode(n),c=crc(u),h=(sig,x)=>{const a=new Uint8Array(x+b.length),d=new DataView(a.buffer),z=x===46?2:0;d.setUint32(0,sig,true);if(z)d.setUint16(4,20,true);d.setUint16(4+z,20,true);d.setUint16(6+z,0x800,true);d.setUint16(12+z,0x5d9d,true);d.setUint32(14+z,c,true);d.setUint32(18+z,u.length,true);d.setUint32(22+z,u.length,true);d.setUint16(26+z,b.length,true);if(z)d.setUint32(42,o,true);a.set(b,x);return a},l=h(0x04034b50,30);D.push(h(0x02014b50,46));P.push(l,u);o+=l.length+u.length}const s=D.reduce((a,b)=>a+b.length,0),e=new DataView(new ArrayBuffer(22));e.setUint32(0,0x06054b50,true);e.setUint16(8,files.length,true);e.setUint16(10,files.length,true);e.setUint32(12,s,true);e.setUint32(16,o,true);return new Blob([...P,...D,e],{type:'application/zip'})}
/* ---- Csound writes a file, and does not play ---- */
const ENG=['https://cdn.jsdelivr.net/npm/@csound/browser@7.0.0/dist/csound.js','https://unpkg.com/@csound/browser@7.0.0/dist/csound.js'],engine=()=>import(ENG[0]).catch(()=>import(ENG[1])).catch(()=>{throw Error('Csound could not be loaded. Check your internet connection.')});
const ears=()=>Promise.all(['left','right'].map(async x=>{const n=`hrtf-44100-${x}.dat`,r=await fetch(new URL('../samples/'+n,import.meta.url));if(!r.ok)throw Error('The measurements of the ears could not be loaded.');return[n,new Uint8Array(await r.arrayBuffer())]}));
/* a system that plays sound files says here where they are: give(async()=>[[name, bytes], ...]) */
let FILES=null;export const give=f=>FILES=f;
export async function render(csd,names,fmt='--format=24bit'){let ac,cs;const ws=[],Wk=self.Worker;try{ac=new AudioContext({sampleRate:44100});const{Csound}=await engine();self.Worker=class extends Wk{constructor(...a){super(...a);ws.push(this)}};try{cs=await Csound({audioContext:ac,useWorker:true,useSAB:false,autoConnect:false})}finally{self.Worker=Wk}await cs.setOption('--sample-rate=0');if(/hrtf-44100/.test(csd))for(const[n,u]of await ears())await cs.fs.writeFile(n,u);if(FILES)for(const[n,u]of await FILES())await cs.fs.writeFile(n,u);if(await cs.compileCSD(csd.replace(/<CsOptions>[\s\S]*?<\/CsOptions>/,'<CsOptions>\n-o out.wav -W '+fmt+' -m0 -d\n</CsOptions>'),1)!==0)throw Error('Csound could not read the score.');const d=new Promise(ok=>{cs.on('renderEnded',ok);cs.on('realtimePerformanceEnded',ok)});const t0=performance.now();if(await cs.start()!==0)throw Error('Csound could not start.');await d;render.ms=performance.now()-t0;await cs.reset();const o=[];for(const n of names||['out.wav']){const u=await cs.fs.readFile(n);if(!u||u.length<100)throw Error('There is no sound in the file.');o.push([n,new Uint8Array(u)])}return o}finally{ws.forEach(w=>{try{w.terminate()}catch{}});try{await ac?.close()}catch{}}}
/* loudspeakers for your headphones: every channel is heard from its direction */
export async function phones(ch,sr,sp){const n=ch[0].length,oc=new OfflineAudioContext(2,n+sr/2,sr),l=oc.listener;if(l.forwardZ){l.forwardX.value=0;l.forwardY.value=0;l.forwardZ.value=-1;l.upX.value=0;l.upY.value=1;l.upZ.value=0}sp.forEach((s,i)=>{const b=oc.createBuffer(1,n,sr);b.copyToChannel(ch[i],0);const q=oc.createBufferSource();q.buffer=b;if(s.length<3){const g=oc.createGain();g.gain.value=.7;q.connect(g);g.connect(oc.destination)}else{const a=s[1]*Math.PI/180,e=s[2]*Math.PI/180,p=new PannerNode(oc,{panningModel:'HRTF',distanceModel:'linear',rolloffFactor:0,positionX:Math.sin(a)*Math.cos(e),positionY:Math.sin(e),positionZ:-Math.cos(a)*Math.cos(e)});q.connect(p);p.connect(oc.destination)}q.start()});const b=await oc.startRendering(),o=[b.getChannelData(0),b.getChannelData(1)];let m=0;for(const c of o)for(let i=0;i<c.length;i++)m=Math.max(m,Math.abs(c[i]));if(m>.98)for(const c of o)for(let i=0;i<c.length;i++)c[i]*=.98/m;return{ch:o,buf:b}}
/* stems in another way, for every system: the whole piece is calculated once for each voice, with only the lines of this voice in the score */
export function voices(csd,base){/* base: the lines of the first group stay in every voice, because the others live from it */const m=csd.match(/<CsScore>([\s\S]*?)<\/CsScore>/);if(!m)return[];const L=m[1].split('\n'),H=new Map;let h='',hs=0;const all=[];L.forEach((l,i)=>{const c=l.match(/^;\s*(?:-+\s*)?(.*\S)/);if(c){h=c[1].replace(/\s*-+$/,'');return}const q=l.match(/^\s*i\s*"?([\w.]+)"?\s/);if(!q)return;const n=parseFloat(q[1]);if(n>=80)return;all.push([i,h,n]);if(h)hs++});const by=hs>all.length*.6&&new Set(all.map(a=>a[1])).size>1?1:2;for(const a of all){const k=by===1?a[1]||'others':'instrument '+Math.floor(a[2]);if(!H.has(k))H.set(k,new Set);H.get(k).add(a[0])}const g=[...H],b0=base&&g.length>1?g.shift()[1]:0;if(b0)for(const[,x]of g)for(const i of b0)x.add(i);return g.slice(0,24).map(([n,set],j)=>{const drop=new Set(all.map(a=>a[0]).filter(i=>!set.has(i)&&!(j===23&&g.length>24&&!g.slice(0,23).some(([,s])=>s.has(i)))));return[j===23&&g.length>24?'the others':(n.replace(/^\d+\.\s*/,'').replace(/,\s*\d+:\d+.*$/,'').split(/[:(]/)[0].trim()||n).slice(0,40),csd.replace(m[1],()=>L.filter((_,i)=>!drop.has(i)).join('\n'))]})}
/* ---- the panel. api: {csd(), name(), ok(), halt(), stems()} ---- */
/* the way into the workshop: golden, at the top, under Play, and next to the buttons that save */
async function toWork(api){if(!api.ok())throw Error('There is nothing in this piece yet. Press one of the pieces, or make one. Then come back to this button.');const q=k=>document.querySelector(k)?.value||'',files=FILES?(await FILES()).map(([n,u])=>[n,u.slice()]):[],csd=api.csd();api.halt?.();await new Promise((ok,no)=>{const r=indexedDB.open('drb-work',1);r.onupgradeneeded=()=>r.result.createObjectStore('k');r.onerror=()=>no(r.error);r.onsuccess=()=>{const t=r.result.transaction('k','readwrite');t.objectStore('k').put({csd,files,from:(document.querySelector('h1')?.textContent||'a lab').trim(),title:q('#title'),by:q('#by'),href:location.href.split('?')[0],at:Date.now()},'in');t.oncomplete=()=>{r.result.close();ok()};t.onerror=t.onabort=()=>no(Error('There is not enough room in this browser for the sounds of this piece.'))}});location.href=new URL(import.meta.url.replace(/\/catalog\/.*$/,'/catalog/workshop/?in=1')).href}
export function workbar(api){if(/\/workshop\//.test(location.pathname)||document.querySelector('.towork'))return;self.DRBAPI||={api,files:()=>FILES?FILES():[]};
 const st=document.createElement('style');st.textContent='button.towork{display:inline-flex;align-items:center;gap:10px;min-height:48px;padding:0 18px;border:2px solid #14162a;border-radius:10px;background:#ffd21f;color:#14162a;font:800 17px Archivo,Arial,sans-serif;cursor:pointer}button.towork:hover{background:#ffe066}button.towork:focus-visible{outline:3px solid #1f3bd6;outline-offset:2px}button.towork svg{width:24px;height:24px;flex:none}.workbar{display:flex;flex-wrap:wrap;align-items:center;gap:8px 16px;margin:12px 0}.workbar span{font:600 16px/1.4 Archivo,Arial,sans-serif;flex:1 1 260px}';document.head.append(st);
 const say=(t,e)=>document.querySelectorAll('.workbar span').forEach(x=>{x.textContent=t}),B=id=>{const b=document.createElement('button');b.type='button';b.id=id;b.className='towork';b.title='Every phrase of this piece becomes a thing that you can move, stretch and clone. And you can bring several labs together';b.innerHTML='<svg viewBox="0 0 24 24" aria-hidden="true"><path fill="currentColor" d="M2 3h9v5H2zM13 3h9v5h-9zM2 10h14v5H2zM6 17h7v5H6zM15 17h7v5h-7z"/></svg>Open it in the Workshop';b.onclick=async()=>{b.disabled=true;say('Your piece goes to the workshop.');try{await toWork(api)}catch(e){const t=e.message||String(e);say(t);const o=document.querySelector('#say');if(o)o.textContent=t;if(id==='towork1')document.querySelector('.workbar')?.scrollIntoView({block:'center'})}finally{b.disabled=false}};return b};
 const play=document.querySelector('#play'),pb=play?.closest('.bar'),lead=document.querySelector('#lead')?.closest('.bar'),strip=document.createElement('div');strip.className='workbar';const sp=document.createElement('span');sp.setAttribute('role','status');sp.textContent='Take this piece apart, move its phrases, and make a piece of your own.';strip.append(B('towork2'),sp);if(pb)pb.after(strip);if(play?.offsetParent&&strip.getBoundingClientRect().top+scrollY<720);else if(lead&&lead!==pb)lead.append(B('towork1'));else{const h=document.querySelector('main .hero')||document.querySelector('main h1');if(h){const d=document.createElement('div'),x=document.createElement('span');d.className='workbar';x.textContent=sp.textContent;d.append(B('towork1'),x);h.after(d)}}const c=document.querySelector('#csd');if(c&&c.closest('.bar')!==pb)c.after(B('towork'));if(!pb&&!lead)c?.closest('.bar')?.after(strip)}
export function mount(box,api){workbar(api);self.DRBAPI={api,files:()=>FILES?FILES():[]};box.innerHTML=`<style>.spc{display:grid;grid-template-columns:minmax(0,1fr) 260px;gap:14px 48px;align-items:start}.spc svg{width:100%;height:auto;display:block}.spg{display:grid;grid-template-columns:repeat(auto-fit,minmax(210px,1fr));gap:10px 22px;align-items:end;margin:12px 0}.spg label{font:600 15px Archivo,Arial}.spg select,.spg input[type=text]{width:100%;min-height:46px}.spg input[type=range]{width:100%;min-height:40px;display:block;padding:0}.spg .ck2{display:flex;gap:10px;align-items:center;min-height:46px}.spg .ck2 input{width:22px;height:22px;flex:none}.spg [hidden],.spc [hidden]{display:none}.spb{display:flex;flex-wrap:wrap;gap:8px;margin:12px 0}#sp-say{font:600 16px/1.45 Archivo,Arial;min-height:1.5em;max-width:none}#sp-say.er{color:light-dark(#b3261e,#ffb4ab)}@media(max-width:760px){.spc{grid-template-columns:minmax(0,1fr)}.spc svg{max-width:260px}}</style>
<h2>Save it for a room</h2><p>Your piece knows more than left and right. Here it is sent to a room with many loudspeakers, and Csound works it out again for each of them. You hear the result with headphones first.</p>
<div class="spc"><div><div class="spg"><label>For which room<select id="sp-f">${Object.entries(FMT).map(([k,f])=>`<option value="${k}">${f.t}</option>`).join('')}</select></label><label data-s>What the sounds do there<select id="sp-m">${Object.entries(MOVE).map(([k,m])=>`<option value="${k}">${m}</option>`).join('')}</select></label></div><p id="sp-d"></p>
<div class="spg" data-s><label>How far around you <output id="sp-ao"></output><input type="range" id="sp-a" min="60" max="360" step="10" value="300"></label><label id="sp-vl">Turns in a minute <output id="sp-vo"></output><input type="range" id="sp-v" min=".25" max="30" step=".25" value="2"></label><label id="sp-hl">How high the high tones climb <output id="sp-ho"></output><input type="range" id="sp-h" min="0" max="80" step="5" value="45"></label><label id="sp-cl">A cloud, or a point<input type="range" id="sp-c" min="1" max="24" step=".5" value="10"></label><label id="sp-ul">Low tones in the subwoofer<input type="range" id="sp-u" min="0" max="1" step=".05" value=".3"></label><label id="sp-ol">Order of the outputs<input type="text" id="sp-o" autocomplete="off" inputmode="numeric" maxlength="60"></label><label class="ck2" id="sp-kl"><input type="checkbox" id="sp-k"> One file for each loudspeaker</label></div><h3 style="margin:16px 0 4px">The reverb</h3><div class="spg"><label>Which rooms<select id="sp-r"></select></label><label class="rv">Size <output id="sp-r1o"></output><input type="range" id="sp-r1" min=".5" max=".98" step=".01" value=".86"></label><label class="rv">Dark or bright<input type="range" id="sp-r2" min="1000" max="16000" step="250" value="9000"></label><label class="rv">The walls are far away <output id="sp-r3o"></output><input type="range" id="sp-r3" min="0" max=".25" step=".005" value="0"></label><label class="rv">Wet: the room<input type="range" id="sp-r4" min="0" max="1" step=".01" value=".25"></label><label>Dry: the sound itself<input type="range" id="sp-r5" min="0" max="1" step=".01" value="1"></label><label class="rv2">Size of the room behind you <output id="sp-r6o"></output><input type="range" id="sp-r6" min=".5" max=".98" step=".01" value=".93"></label><label class="rv2">How loud it is behind you<input type="range" id="sp-r7" min="0" max="2" step=".05" value="1"></label></div></div><div id="sp-pic"></div></div>
<div class="spb"><button type="button" class="main" id="sp-hear">Hear it with headphones</button><button type="button" id="sp-wav">Save the sound</button><button type="button" id="sp-csd">Save the CSD</button><button type="button" id="sp-bin">Save the headphone version</button><button type="button" id="sp-look">Look at the CSD</button></div><p id="sp-say" role="status"></p><pre id="sp-code" hidden tabindex="0" style="max-height:420px;overflow:auto;background:var(--code);padding:16px 18px;border-radius:8px;font:13.5px/1.6 ui-monospace,Menlo,Consolas,monospace"></pre>`;
 const $=q=>box.querySelector(q),v=q=>+$(q).value,say=(t,er)=>{$('#sp-say').textContent=t;$('#sp-say').classList.toggle('er',!!er)};let ac=null,src=null,busy=false,touched=false;
 const dl=(n,z)=>{const a=document.createElement('a');a.href=URL.createObjectURL(z instanceof Blob?z:new Blob([z]));a.download=n;a.click();setTimeout(()=>URL.revokeObjectURL(a.href),20000)},F=()=>FMT[$('#sp-f').value];
 const opts=x=>{const f=F(),o={fmt:$('#sp-f').value,move:$('#sp-m').value,spread:v('#sp-a'),speed:v('#sp-v'),high:v('#sp-h'),focus:v('#sp-c'),sub:v('#sp-u'),rv:{type:$('#sp-r').value,size:v('#sp-r1'),tone:v('#sp-r2'),pre:v('#sp-r3'),wet:touched?v('#sp-r4'):null,dry:v('#sp-r5'),size2:v('#sp-r6'),wet2:v('#sp-r7')},files:$('#sp-k').checked,name:api.name(),...x};if(f.sp){o.order=order(f,$('#sp-o').value);if(!o.order)throw Error(`The order needs the numbers 1 to ${f.sp.length}, each of them once.`)}if(FMT[o.fmt].stem){o.stems=api.stems();if(o.stems.names.length>60)throw Error('There are more than 60 kinds of sounds in this piece.')}return o};
 function pic(){const f=F(),R=112,C=130,xy=(a,e)=>[C+Math.sin(a*Math.PI/180)*R*(e?.52:1),C-Math.cos(a*Math.PI/180)*R*(e?.52:1)],o=f.sp&&order(f,$('#sp-o').value);let s=`<circle cx="${C}" cy="${C}" r="${R}" fill="none" stroke="currentColor" stroke-opacity=".25" stroke-width="1.5"/>`;if(f.sp){if(f.sp.some(q=>q[2]))s+=`<circle cx="${C}" cy="${C}" r="${R*.52}" fill="none" stroke="currentColor" stroke-opacity=".25" stroke-dasharray="4 5"/>`;f.sp.forEach((q,i)=>{const sub=q.length<3,[x,y]=sub?[C+(f.sp.filter(z=>z.length<3).length>1?(/L$/.test(q[0])?-30:30):0),C+(f.sp.filter(z=>z.length<3).length>1?30:34)]:xy(q[1],q[2]);s+=`<g opacity="${f.phones?.45:1}">${sub?`<rect x="${x-15}" y="${y-12}" width="30" height="24" rx="4" fill="#14162a"/>`:`<circle cx="${x}" cy="${y}" r="15" fill="${q[2]?'#1f3bd6':'#ffd21f'}"/>`}<text x="${x}" y="${y+4.5}" text-anchor="middle" font="600" style="font:700 12px Archivo,Arial" fill="${sub||q[2]?'#fff':'#14162a'}">${f.phones?'':o?o[i]:'?'}</text></g>`})}else if(f.amb)s+=`<ellipse cx="${C}" cy="${C}" rx="${R}" ry="${R*.34}" fill="none" stroke="currentColor" stroke-opacity=".35"/><ellipse cx="${C}" cy="${C}" rx="${R*.34}" ry="${R}" fill="none" stroke="currentColor" stroke-opacity=".35"/>`;if(!f.stem)s+=`<path d="M${C-9} ${C+8} a9 9 0 1 1 18 0 z M${C} ${C-12} l-4 6 h8 z" fill="#d63b2f"/>`;$('#sp-pic').hidden=!!f.stem;$('#sp-pic').innerHTML=`<svg viewBox="0 0 260 260" role="img" aria-label="${f.sp?'The room from above: '+f.sp.map((q,i)=>q[0]+' output '+(o?o[i]:'?')).join(', '):'A sphere around the listener'}">${s}</svg>${f.sp?`<p style="font:600 14.5px/1.45 Archivo,Arial;margin:4px 0">${f.phones?'Twelve loudspeakers that do not exist.':'From above. You look upwards on the page.'}${f.sp.some(q=>q[2])?' Blue is high above you.':''}${f.phones?'':' The number is the output.'}</p>`:''}`}
 /* how long the room rings, about: the feedback of reverbsc, and a mean way of 70 milliseconds */
 const rt=x=>{const s=.07*3/-Math.log10(x);return s<10?s.toFixed(1)+' s':Math.round(s)+' s'};
 function rooms(){const f=F(),k=$('#sp-r').value,l=f.stem?['one','none']:f.phones?['hrtf','ring','one','two','none']:['ring','one','two','none'];$('#sp-r').innerHTML=l.map(q=>`<option value="${q}">${f.stem&&q==='one'?'One stereo reverb, as a stem of its own':f.amb&&q==='ring'?'A reverb from six directions':ROOMS[q]}</option>`).join('');$('#sp-r').value=l.includes(k)?k:l[0]}
 function rlab(){const k=$('#sp-r').value;box.querySelectorAll('.rv').forEach(e=>e.hidden=k==='none');box.querySelectorAll('.rv2').forEach(e=>e.hidden=k!=='two');$('#sp-r1o').textContent=rt(v('#sp-r1'));$('#sp-r6o').textContent=rt(v('#sp-r6'));$('#sp-r3o').textContent=Math.round(v('#sp-r3')*1000)+' ms';if(!touched){const m=api.csd().match(/gkRoom\s+init\s+([\d.]+)/);if(m)$('#sp-r4').value=m[1]}}
 function upd(x){const f=F(),m=$('#sp-m').value;if(x!=='o')rooms();rlab();if(x!=='o'&&f.sp)$('#sp-o').value=f.sp.map((_,i)=>i+1).join(' ');box.querySelectorAll('[data-s]').forEach(e=>e.hidden=!!f.stem);$('#sp-d').innerHTML=f.d;$('#sp-vl').hidden=m!=='turn'&&m!=='walk';$('#sp-hl').hidden=!(f.amb||f.sp?.some(q=>q[2]));$('#sp-cl').hidden=false;$('#sp-ol').hidden=$('#sp-kl').hidden=!f.sp||!!f.phones;$('#sp-cl').hidden=!f.sp;$('#sp-ul').hidden=!f.sp?.some(q=>q.length<3);$('#sp-hear').hidden=!!f.stem;$('#sp-bin').hidden=!!f.stem||!!f.phones;lab();pic();code()}
 const lab=()=>{$('#sp-ao').textContent=v('#sp-a')+'°';$('#sp-vo').textContent=v('#sp-v');$('#sp-ho').textContent=v('#sp-h')+'°'},code=()=>{if($('#sp-code').hidden)return;try{$('#sp-code').textContent=space(api.csd(),opts()).replace(/<CsFileB[\s\S]*?<\/CsFileB>/g,'<CsFileB> ... </CsFileB>')}catch(e){$('#sp-code').textContent=e.message}};
 $('#sp-f').onchange=()=>upd();$('#sp-m').onchange=()=>upd('o');$('#sp-r').onchange=()=>{rlab();code()};for(const k of[1,2,3,4,5,6,7]){$('#sp-r'+k).oninput=()=>{if(k===4)touched=true;rlab()};$('#sp-r'+k).addEventListener('change',code)}$('#sp-o').oninput=()=>pic();for(const k of['a','v','h','c','u'])$('#sp-'+k).oninput=()=>{lab()};for(const k of['a','v','h','c','u','k','o'])$('#sp-'+k).addEventListener('change',code);
 const stop=()=>{if(src){src.onended=null;try{src.stop()}catch{}src=null}$('#sp-hear').textContent='Hear it with headphones'},run=async f=>{if(busy)return;if(!api.ok())return say('There is nothing in your score yet.',1);stop();api.halt();busy=true;box.querySelectorAll('.spb button').forEach(b=>b.disabled=true);say('Csound works it out for every loudspeaker. This takes a moment.');try{await f()}catch(e){say(e.message||String(e),1)}finally{busy=false;box.querySelectorAll('.spb button').forEach(b=>b.disabled=false)}};
 /* on headphones, Ambisonics is heard through the twelve loudspeakers of 7.1.4 */
 const bin=async()=>{const f=F();if(f.phones){const[[,u]]=await render(space(api.csd(),opts())),w=readWav(u),b=ac.createBuffer(2,w.ch[0].length,w.sr);w.ch.forEach((c,i)=>b.copyToChannel(c,i));return{ch:w.ch,buf:b}}const k=f.amb?'a714':$('#sp-f').value,q=FMT[k],[[,u]]=await render(space(api.csd(),opts({fmt:k,order:q.sp.map((_,i)=>i+1),files:false}))),w=readWav(u);return phones(w.ch,w.sr,q.sp)};
 $('#sp-hear').onclick=()=>{if(src){stop();return say('')}ac||=new AudioContext;ac.resume();return run(async()=>{const b=await bin();src=ac.createBufferSource();src.buffer=b.buf;src.connect(ac.destination);src.onended=()=>{stop();say('')};src.start();$('#sp-hear').textContent='Stop';say('This is your room, as your ears would hear it. It needs headphones.')})};
 $('#sp-bin').onclick=()=>run(async()=>{ac||=new AudioContext;const b=await bin(),n=`${api.name()}-${F().n}-headphones.wav`;dl(n,writeWav(b.ch,44100));say(`Saved: ${n}`)});
 $('#sp-csd').onclick=()=>{try{if(!api.ok())return say('There is nothing in your score yet.',1);const o=opts(),n=`${api.name()}-${F().n}.csd`;if(FILES){FILES().then(l=>{dl(n.replace(/csd$/,'zip'),zip([[n,new TextEncoder().encode(space(api.csd(),o))],...l]));say(`Saved: ${n.replace(/csd$/,'zip')}, with the CSD and all its sounds.`)});return}dl(n,space(api.csd(),o));say(`Saved: ${n}. Open it in Csound, and it writes the ${F().stem||o.files?'files':'file'}.${F().phones?' Put hrtf-44100-left.dat and hrtf-44100-right.dat next to it. They come with Csound.':''}`)}catch(e){say(e.message,1)}};
 $('#sp-wav').onclick=()=>run(async()=>{const f=F(),o=opts({files:false}),n=`${api.name()}-${f.n}`,c=space(api.csd(),o);if(f.stem){dl(n+'.zip',zip(await render(c,o.fileList)));return say(`Saved: ${n}.zip, with ${o.fileList.length} files.`)}const[[,u]]=await render(c);if($('#sp-k').checked&&f.sp){const w=readWav(u),l=w.ch.map((x,i)=>{const s=f.sp[o.order.indexOf(i+1)];return[`${n}-${String(i+1).padStart(2,'0')}-${s[0].replace(' ','')}.wav`,writeWav([x],w.sr)]});dl(n+'.zip',zip(l));return say(`Saved: ${n}.zip, with one file for each of the ${l.length} loudspeakers.`)}dl(n+'.wav',u);say(`Saved: ${n}.wav, ${chans(f)} channels, 24 bits, ${(u.length/1e6).toFixed(1)} MB.`)});
 $('#sp-look').onclick=()=>{const p=$('#sp-code');p.hidden=!p.hidden;$('#sp-look').textContent=p.hidden?'Look at the CSD':'Close the CSD';code()};upd();
 /* two buttons next to the others that save: every voice as a file, or every voice as a track on the mixing desk */
 const w=document.querySelector('#wav');if(w&&!document.querySelector('#stems')&&FMT.stems){const sl=x=>x.toLowerCase().normalize('NFKD').replace(/[\u0300-\u036f]/g,'').replace(/[^a-z0-9]+/g,'-').replace(/^-|-$/g,'').slice(0,28),m=document.querySelector('#say'),tell=(t,er)=>{say(t,er);if(m)m.textContent=t},
  each=async base=>{const V=voices(api.csd(),base),out=[];if(!V.length)throw Error('This piece has no single voices.');for(const[k,[n,c]]of V.entries()){tell(`Stem ${k+1} of ${V.length}: ${n}`);const[[,u]]=await render(c);if(!readWav(u).ch.some(a=>{for(let i=0;i<a.length;i+=3)if(Math.abs(a[i])>.0004)return true;return false}))continue;out.push([n,u])}return out.length||base||V.length<2?out:each(1)},
  btn=(id,t,title,after,f)=>{const b=document.createElement('button');b.type='button';b.id=id;b.textContent=t;b.title=title;after.after(b);b.onclick=()=>{if(!api.ok())return tell('There is nothing in your piece yet.',1);run(async()=>{b.disabled=true;try{await f()}catch(e){tell(e.message||String(e),1);throw e}finally{setTimeout(()=>b.disabled=false,50)}})};return b},
  b1=btn('stems','Save the stems','Every voice as its own WAV, all of them begin at zero: for the Mix Room, or for your DAW',w,async()=>{const o=await each();dl(api.name()+'-stems.zip',zip(o.map(([n,u],k)=>[`${api.name()}-${String(k+1).padStart(2,'0')}-${sl(n)||'voice'}.wav`,u])));tell(`Saved: ${api.name()}-stems.zip, with ${o.length} ${o.length===1?'file':'files'}. All of them begin at zero and are equally long.`)});
  btn('tomaster','Mix & Master','Every voice becomes a track on the desk: with effects, lines of automation, a room, and a master',b1,async()=>{const o=await each();if(!o.length)throw Error('There is no sound in this piece yet.');const q=k=>document.querySelector(k)?.value||'';for(const[k,[n,u]]of o.entries())await shelf('put','in','x'+k,[n.replace(/^./,c=>c.toUpperCase()),u]);await shelf('put','in','x',{from:(document.querySelector('h1')?.textContent||'a lab').trim(),title:q('#title'),by:q('#by'),at:Date.now(),n:o.length});tell('Your tracks are on their way to the desk.');location.href=import.meta.url.replace(/\/catalog\/.*$/,'/catalog/master/?in=1')});
  /* the whole piece goes to the next lab, as a sound */
  const L=document.createElement('select');L.id='passon';L.title='The whole piece becomes a sound, and you go on with it in another place';L.setAttribute('aria-label','Take this piece to another lab');L.style.cssText='width:auto;max-width:100%;min-height:44px;font:600 16px Archivo,Arial,sans-serif;border-radius:8px;padding:0 10px';L.innerHTML='<option value="">Take it to another lab</option>';document.querySelector('#tomaster').after(L);
  import(import.meta.url.replace(/\/catalog\/.*$/,'/catalog/pass.js')).then(P=>{const here=location.pathname;for(const[u,n]of P.TO)if(!here.includes(`/${u}/`))L.add(new Option(n,u));L.onchange=()=>{const to=L.value;L.value='';if(!to)return;if(!api.ok())return tell('There is nothing in your piece yet.',1);run(async()=>{L.disabled=true;try{tell('Your piece is being packed.');const c=api.csd(),[[,u]]=await render(c),w=readWav(u),t=document.querySelector('#title')?.value||'';if(!w.ch.some(a=>{for(let i=0;i<a.length;i+=7)if(Math.abs(a[i])>.0004)return true;return false}))throw Error('There is no sound in this piece yet.');await P.send({ch:w.ch,sr:w.sr,name:t||api.name(),from:(document.querySelector('h1')?.textContent||'a lab').trim(),to,csd:c})}catch(e){tell(e.message||String(e),1);throw e}finally{L.disabled=false}})}}).catch(()=>L.remove())}}
/* a place in this browser for large things: shelf('get' | 'put' | 'del', shelf, name, thing) */
export const shelf=(op,st,k,v)=>new Promise((ok,no)=>{const r=indexedDB.open('drb-master',1);r.onupgradeneeded=()=>{for(const s of['a','in'])if(!r.result.objectStoreNames.contains(s))r.result.createObjectStore(s)};r.onerror=()=>no(r.error);r.onsuccess=()=>{const d=r.result,t=d.transaction(st,op==='get'||op==='keys'?'readonly':'readwrite'),o=t.objectStore(st),q=op==='keys'?o.getAllKeys():op==='get'?o.get(k):op==='put'?o.put(v,k):o.delete(k);t.oncomplete=()=>{d.close();ok(q.result)};t.onerror=t.onabort=()=>{d.close();no(t.error)}}});
