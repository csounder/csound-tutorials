/* A Music V score becomes a Csound CSD. After the program and the manual of Max Mathews, 1969: statements end with a semicolon, fields are separated by blanks or commas.
   Frequencies are steps through a table of 511 at 20,000 samples in a second. Amplitudes go up to 2047. Dr.B & Dr.C, December 31, 2026 */
export const SR0=20000,LEN=511,FULL=2048,hzOf=(x,sr=SR0)=>x*sr/LEN,incOf=(hz,sr=SR0)=>hz*LEN/sr;
const NEED={OUT:2,OSC:5,IOS:5,FLT:6,AD2:3,RAN:6,ENV:7,STR:3,AD3:4,AD4:5,MLT:3,RAH:5,SET:1},WORD={OUT:'the way out',OSC:'an oscillator',IOS:'an oscillator that also calculates the values in between',FLT:'a filter',AD2:'adds two signals',AD3:'adds three signals',AD4:'adds four signals',MLT:'multiplies two signals',RAN:'random values, joined by lines',RAH:'random values, each one held',ENV:'an envelope with attack, middle and decay',STR:'the way out, left and right',SET:'chooses another function'};
const f4=x=>String(+(+x).toFixed(5));
/* the score as statements: {op, a: the fields, line} */
export function read(text){const S=[],E=[];let buf='',ln=1,start=1,pos=0,from=0;const push=()=>{const t=buf.trim();buf='';if(!t)return;const w=t.split(/[\s,]+/).filter(Boolean),op=w[0].toUpperCase();S.push({op:/^COM/.test(op)?'COM':op.length>3&&!/\d/.test(op)?op.slice(0,3):op,a:w.slice(1),line:start,from,to:pos,text:t.replace(/\s+/g,' ')})};
 for(const c of text){if(!buf.trim()&&/\S/.test(c)&&c!==';'){start=ln;from=pos}if(c===';')push();else buf+=c;if(c==='\n')ln++;pos++}if(buf.trim()){E.push([start,'A semicolon is missing at the end.']);push()}return{S,E}}
export function translate(text,o={}){const{S,E}=read(text),I=new Map,N=[],F=[],V=[],err=(s,m)=>E.push([s.line,m]);let sr=SR0,cur=null,base=0,last=0,G={},stereo=0,done=0,prev=[];
 const num=(s,x,i)=>{if(x==='*')return prev[i]??0;const n=+x;if(!isFinite(n)||x===''){err(s,x==null?'A number is missing.':`“${x}” is not a number.`);return 0}return n};
 /* the metronome: pairs of time and tempo that SV2 has stored. Every time is stretched by the tempo that is valid there */
 let TL=0,BL=0;const con=t=>{const i=G[2];if(!i)return 60;for(let j=i;G[j]!=null&&G[j+1]!=null;j+=2){if(G[j]===t)return G[j+1];if(G[j]>t)return j===i?G[j+1]:G[j-1]+(t-G[j-2])/(G[j]-G[j-2])*(G[j+1]-G[j-1])}let j=i;while(G[j+2]!=null&&G[j+3]!=null)j+=2;return G[j+1]};
 const sec=[];let part=[];const flush=()=>{part.sort((a,b)=>a.t-b.t);TL=0;BL=0;for(const e of part){let t=e.t;if(e.k==='g'){for(const[i,v]of e.v)G[i]=v;continue}if(G[2]){const c=60/con(e.t);t=TL+(e.t-BL)*c;TL=t;BL=e.t;if(e.k==='n')e.d*=c}if(e.k==='n'&&!G[3]&&G[10*e.n]){e.raw=e.p;e.p=[...e.p];e.cv={};for(let j=1;j<=G[10*e.n];j++){const m=G[10*e.n+j],k=Math.abs(m);if(m>100||!m)continue;e.cv[k]=m<0?-1:1;if(k>4&&e.p[k-5]!=null)e.p[k-5]=m>0?e.p[k-5]*511/sr:511/sr/e.p[k-5]}}e.s=base+t;if(e.k==='n'){N.push(e);last=Math.max(last,e.s+e.d)}else if(e.k==='f')F.push(e);else if(e.k==='v')V.push(e);else if(e.k==='end'){base=e.s;last=Math.max(last,base)}}part=[]};
 for(const s of S){if(done)break;const a=s.a;
  if(cur&&s.op!=='END'){if(s.op==='COM')continue;const n=NEED[s.op];if(!n){err(s,['NOT','GEN','TER','INS'].includes(s.op)?`The instrument ${cur.n} is not finished. Write END ; first.`:`Nobody knows a box with the name ${s.op}.`);if(['NOT','GEN','TER','INS'].includes(s.op))cur=null;else continue}else{if(a.length!==n)err(s,`${s.op} needs ${n} fields, and there are ${a.length}.`);const f=a.map(x=>{const m=/^([PFBV])(\d+)$/i.exec(x);if(!m){err(s,`“${x}” must be a letter and a number: P for a field of the note, B for a wire, F for a function, V for a variable.`);return['P',1]}return[m[1].toUpperCase(),+m[2]]});while(f.length<n)f.push(['P',30]);cur.u.push({op:s.op,f,line:s.line,s});continue}}
  if(s.op==='COM')continue;
  if(s.op==='INS'){if(!(+a[1]>=1&&+a[1]<=40))err(s,'Give the instrument a number between 1 and 40.');cur={t:num(s,a[0],0),n:num(s,a[1],1),u:[],line:s.line,s};continue}
  if(s.op==='END'){if(!cur){err(s,'END without INS.');continue}if(!cur.u.some(u=>u.op==='OUT'||u.op==='STR'))err(s,`Instrument ${cur.n} has no OUT. Nobody will hear it.`);if(cur.u.some(u=>u.op==='STR'))stereo=1;I.set(cur.n,cur);cur=null;continue}
  const v=a.map((x,i)=>num(s,x,i));
  if(s.op==='NOT'){prev=v;if(v.length<3){err(s,'A note needs at least a time, an instrument and a length.');continue}part.push({k:'n',t:v[0],n:v[1],d:v[2],p:v.slice(3),line:s.line,text:s.text,st:s});continue}prev=v;
  if(s.op==='GEN'){const[t,g,f,...p]=v;if(![1,2,3,7,8].includes(g))err(s,`There is no GEN ${g} here. Use 1, 2, 3, 7 or 8.`);else part.push({k:'f',t,g,f,p,line:s.line,text:s.text,st:s});continue}
  if(s.op==='SV3'){part.push({k:'v',t:v[0],v:v.slice(2).map((x,i)=>[v[1]+i,x]),line:s.line,st:s});continue}if(s.op==='SV2'){part.push({k:'g',t:v[0]-1e-9,v:v.slice(2).map((x,i)=>[v[1]+i,x])});continue}
  if(s.op==='SIA'||s.op==='SI3'){if(v[1]===4)sr=v[2]||SR0;continue}
  if(s.op==='SEC'||s.op==='TER'){part.push({k:'end',t:v[0]||0});flush();if(s.op==='TER')done=1;continue}
  if(['PLF','PLS','SV1'].includes(s.op)){err(s,`${s.op} calls a part of the program that every composer had to write in Fortran. It is left out here.`);continue}
  err(s,`Music V does not know “${s.op}”.`)}
 if(cur)err({line:cur.line},`The instrument ${cur.n} is not finished. END ; is missing.`);if(!done){if(S.length)E.push([S.at(-1).line,'TER is missing. It says when the piece is over.']);flush()}
 for(const n of N)if(!I.has(n.n))err(n,`There is no instrument ${n.n}.`);const fs=new Set(F.map(f=>f.f));for(const i of I.values())for(const u of i.u)for(const[k,n]of u.f)if(k==='F'&&!fs.has(n))err(u,`Nobody has made the function F${n}. A GEN is missing.`);
 const seen=new Set,EE=E.filter(e=>{const k=e.join();return!seen.has(k)&&seen.add(k)}).sort((a,b)=>a[0]-b[0]);
 return{G,I:[...I.values()].sort((a,b)=>a.n-b.n),N:N.sort((a,b)=>a.s-b.s),F,V,E:EE,sr,end:Math.max(last,.1),stereo,S}}
/* a stored function: GEN 1 straight lines, GEN 2 sines and cosines, GEN 3 points at equal distances */
export function table(f,t=0){const p=f.p,h=`f ${f.f} ${f4(t)} 512`;if(f.g===1){const q=[];for(let i=0;i+1<p.length;i+=2)q.push([Math.round(p[i+1])>=511?512:Math.round(p[i+1]),p[i]]);if(q[0]?.[0]!==0)q.unshift([0,q[0]?.[1]??0]);if(q.at(-1)[0]!==512)q.push([512,q.at(-1)[1]]);return`${h} -27 ${q.filter((x,i)=>!i||x[0]>q[i-1][0]).map(x=>x.map(f4).join(' ')).join(' ')}`}
 if(f.g===2){const m=p.at(-1)||0,n=Math.abs(Math.round(m)),q=[];p.slice(0,-1).forEach((x,i)=>{if(x)q.push(i<n?`${i+1} ${f4(x)} 0`:`${i-n} ${f4(x)} 90`)});return`${h} ${m>0?'':'-'}9 ${q.join(' ')||'1 0 0'}`}
 if(f.g>6){if(f.g===7&&p[0])return`${h} -5 ${f4(p[0]<0?1:2**-p[0])} 512 ${f4(p[0]<0?2**p[0]:1)}`;const c=curve(f,65);return`${h} -27 ${[...c].map((x,i)=>`${i*8} ${f4(x)}`).join(' ')}`}
 const m=Math.max(...p.map(Math.abs))||1,n=p.length-1||1;return`${h} -27 ${p.map((x,i)=>`${Math.round(512*i/n)} ${f4(x/m)}`).join(' ')}`}
/* an instrument. old: every value of the table as it stands, as in 1969. Otherwise the values in between are calculated */
export function instr(i,sr,old,no=i.n,rows){const B=new Set,L=[],used=new Set;let set=null;const num=([k,n])=>k==='P'?(used.add(n),n===3?'p1':`p${n}`):k==='V'?`gkV[${n}]`:k==='F'?n:`aB${n}`,a=([k,n])=>k==='B'?`aB${n}`:num([k,n]),isA=x=>x[0]==='B',tab=f=>{const t=f[0]==='F'?String(f[1]):num(f);if(!set)return t;const s=set;set=null;L.push([`iF${L.length}`,'=',`(${s} > 0 ? ${s} : ${t})`]);return L.at(-1)[0]};
 const hz=x=>`${num(x)}*${sr}/511`,w=n=>{B.add(n);return`aB${n}`};
 for(const u of i.u){const f=u.f,l0=L.length;U:{switch(u.op){
  case'OSC':case'IOS':{const t=tab(f[3]),h=hz(f[1]),m=f[4],q=m[0]==='V'?`, i(gkPh, ${m[1]})`:m[0]==='P'&&m[1]<16?`, p${m[1]}/511`:'';if(m[0]==='P'&&m[1]<16)used.add(m[1]);const amp=a(f[0]);if(m[0]==='V')L.push([`aP${m[1]}`,'phasor',`${h}, i(gkPh, ${m[1]})`]);L.push([w(f[2][1]),old?u.op==='IOS'?'oscili':'oscil':'poscil3',`${amp}, ${h}, ${t}${q}`]);if(m[0]==='V')L.push([`gkPh[${m[1]}]`,'=',`k(aP${m[1]})`]);break}
  case'AD2':case'AD3':case'AD4':L.push([w(f.at(-1)[1]),'=',f.slice(0,-1).map(a).join(' + ')]);break;
  case'MLT':L.push([w(f[2][1]),'=',`${a(f[0])} * ${a(f[1])}`]);break;
  case'RAN':case'RAH':L.push([w(f[2][1]),u.op==='RAN'?'randi':'randh',`${a(f[0])}, ${isA(f[1])?`k(${hz(f[1])})`:hz(f[1])}, 2`]);break;
  case'FLT':{const o=w(f[1][1]),k=x=>isA(x)?`k(${a(x)})`:num(x);L.push([o==='aB'+f[0][1]?o:o,'biquad',`${a(f[0])}, 1, 0, 0, 1, -(${k(f[2])}), ${k(f[3])}`]);break}
  case'ENV':{const k=L.length,t=tab(f[1]);L.push([`kq${k}`,'init','0'],[`aq${k}`,'phasor',`(kq${k} < .25 ? ${num(f[3])} : (kq${k} < .5 ? ${num(f[4])} : ${num(f[5])}))*${sr}/511`],[`kq${k}`,'=',`k(aq${k})`],[w(f[2][1]),'table3',`aq${k}, ${t}, 1`],[`aB${f[2][1]}`,'=',`aB${f[2][1]} * ${a(f[0])}`]);break}
  case'SET':set=num(f[0]);break;
  case'OUT':L.push(['asig','=',`${a(f[0])}/2048*sqrt(2)`],['aL, aR','pan2','asig, .5'],['gaL','=','gaL+aL'],['gaR','=','gaR+aR']);break;
  case'STR':L.push(['asig','=',`${a(f[0])}/2048`],['aL, aR','pan2','asig, 0'],['gaL','=','gaL+aL'],['gaR','=','gaR+aR'],['asig','=',`${a(f[1])}/2048`],['aL, aR','pan2','asig, 1'],['gaL','=','gaL+aL'],['gaR','=','gaR+aR'])}}for(let k=l0;k<L.length;k++)L[k].u=u}
 const W=Math.max(7,...L.map(x=>x[0].length+1)),wires=new Set(i.u.flatMap(u=>u.f.filter(x=>x[0]==='B'&&!B.has(x[1])).map(x=>x[1])).filter(n=>n>1));
 if(rows)for(const l of L)rows.push([l.u,`${l[0].padEnd(W)} ${l[1].padEnd(8)} ${l[2]}`]);
 return`instr ${no}\n${[...wires].map(n=>`${`aB${n}`.padEnd(W)} init     0\n`).join('')}${L.map(([x,o,y])=>x==='aL, aR'?`${x} ${o} ${y}`:`${x.padEnd(W)} ${o.padEnd(8)} ${y}`).join('\n')}\nendin`}
const MEM={OSC:[4],IOS:[4],FLT:[4,5],RAN:[3,4,5],RAH:[3,4],ENV:[6]};/* back to the numbers that stand on the card */
export const card=(e,p,sr)=>e.cv?p.map((x,i)=>{const c=e.cv[i+5];return c?c>0?x*sr/511:511/sr/x:x}):p;
export const pmax=T=>Math.max(4,...T.I.flatMap(i=>i.u.flatMap(u=>u.f.filter((x,k)=>x[0]==='P'&&(x[1]<16||!MEM[u.op]?.includes(k))).map(x=>x[1]))));
export const nrow=(e,s,d,no,pm)=>{const p=e.p.slice(0,Math.max(e.p.length,0));while(p.length+4<pm)p.push(0);return`i ${no} ${f4(s)} ${f4(d)} ${f4(e.d)}${p.length?' '+p.map(f4).join(' '):''}`};
export{WORD,NEED,f4};

/* the same function as numbers, for the picture */
export function curve(f,n=512){const p=f.p,o=new Float64Array(n);if(f.g===2){const m=p.at(-1)||0,k=Math.abs(Math.round(m));for(let i=0;i<n;i++){const w=2*Math.PI*i/(n-1);p.slice(0,-1).forEach((x,j)=>o[i]+=x*(j<k?Math.sin(w*(j+1)):Math.cos(w*(j-k))))}const M=m>0?Math.max(...o.map(Math.abs))||1:1;return o.map(x=>x/M)}if(f.g>6){const a=p[0]||0,L=Math.log(.008),T=2*Math.PI;for(let i=0;i<n;i++){const x=i*511/(n-1);o[i]=f.g===7?a?2**(a<0?a*x/511:a*(x-511)/511):Math.exp(L*(1-Math.cos(T*(x+1-256.5)/511))):a?Math.exp(L*(1-Math.sin(T*(x+1-(a<0?44:65))/(a<0?170:256)))*.5*Math.abs(a)):Math.exp(L*(1-Math.cos(T*(x+1-256.5)/511))*.5*(p[1]||1))}return o}const q=[];if(f.g===1)for(let i=0;i+1<p.length;i+=2)q.push([p[i+1],p[i]]);else{const M=Math.max(...p.map(Math.abs))||1;p.forEach((x,i)=>q.push([511*i/(p.length-1||1),x/M]))}for(let i=0;i<n;i++){const x=i*511/(n-1);let j=q.findIndex(z=>z[0]>=x);if(j<0)o[i]=q.at(-1)?.[1]??0;else if(!j)o[i]=q[0][1];else{const[a,b]=[q[j-1],q[j]];o[i]=a[1]+(b[1]-a[1])*(x-a[0])/((b[0]-a[0])||1)}}return o}
/* what Pass I made out of the words: only numbers */
const OPC={NOT:1,INS:2,GEN:3,SV3:4,SEC:5,TER:6,SV1:7,SV2:8,PLF:9,PLS:10,SI3:11,SIA:12},UC={OUT:101,OSC:102,AD2:103,RAN:104,ENV:105,STR:106,AD3:107,AD4:108,MLT:109,SET:110,RAH:111,FLT:112,IOS:113};
export function numbers(S){const o=[];let t=0,q=0;for(const s of S){if(s.op==='COM')continue;if(s.op==='INS'){t=+s.a[0]||0;q=1;o.push({s,t,n:[2,t,+s.a[1]||0]});continue}if(s.op==='END'){o.push({s,t,n:[2,t]});q=0;continue}if(q&&UC[s.op]){o.push({s,t,n:[2,t,UC[s.op],...s.a.map(x=>{const n=+x.slice(1)||0;return{P:n,B:-n,F:-100-n,V:100+n}[x[0]?.toUpperCase()]??0})]});continue}if(OPC[s.op])o.push({s,t:+s.a[0]||0,n:[OPC[s.op],...s.a.map(Number)]})}return o}
/* the holes in a card: rows 12, 11, 0 to 9 */
const H={};'ABCDEFGHI'.split('').forEach((c,i)=>H[c]=[0,i+3]);'JKLMNOPQR'.split('').forEach((c,i)=>H[c]=[1,i+3]);'STUVWXYZ'.split('').forEach((c,i)=>H[c]=[2,i+4]);for(let i=0;i<10;i++)H[i]=[i+2];Object.assign(H,{'.':[0,5,10],',':[2,5,10],';':[1,8,10],'-':[1],'+':[0,8,10],'*':[1,6,10],'/':[2,3],'(':[0,7,10],')':[1,7,10],':':[4,10],'?':[2,9,10],'=':[8,10],"'":[7,10]});
export const holes=c=>H[c.toUpperCase()]||[];
