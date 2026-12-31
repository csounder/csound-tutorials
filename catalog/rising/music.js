/* Csound Rising: something that rises for ever, one single swell, a space made of pure ratios, a canon in which every partial has a voice, and the place where two tones begin to rub. After ideas of James Tenney, all notes and numbers are our own. Dr.B & Dr.C, December 31, 2026 */
import{clamp,r3,rnd}from'./core.js';import{F,MI}from'./shop.js';
export const D=(d,c)=>r3(Math.max(.03,d-c)),r5=x=>+(+x).toFixed(5);
const evt=(s,i,hz,d,z,pan,x='',tab)=>({s:r3(s),d:r3(d),hz,i,tab,row:(a,c)=>`i ${i} ${r3(a)} ${D(d,c)} ${r3(c)} ${r3(z)} ${r3(clamp(pan,.03,.97))} ${r3(hz)} ${r3(d)}${x?' '+x:''}`});
const hash=s=>{let h=7;for(const c of s)h=(h*31+c.charCodeAt(0))%89989;return 1000+h};
const riseParts=o=>[evt(0,1,F(60),o.d,o.z,o.pan,`${o.iv} ${o.v0} ${o.v1}`)];
export const SW={arch:['an even arch',u=>Math.sin(Math.PI*u)],late:['it comes late',u=>u<.75?(u/.75)**2.4:(1-(u-.75)/.25)**1.3],early:['it comes early',u=>u<.2?(u/.2)**1.3:(1-(u-.2)/.8)**1.8],two:['two waves',u=>Math.abs(Math.sin(2*Math.PI*u))*(u<.5?.6:1)]};
export const swOf=k=>Array.from({length:33},(_,i)=>r3(clamp(SW[k][1](i/32),0,1)));
const swellParts=o=>{const l=o.cu==='my'?o.no:swOf(o.cu),n=hash('w'+l.join());return[evt(0,2,o.hz,o.d,o.z*o.to,o.pan,`${n}`,`f ${n} 0 -34 -2 ${[...l,l[32]].map(r3).join(' ')}`)]};
/* harmonic space: threes to the right, fives up, sevens in front. [x, y, w] is the ratio 3^x 5^y 7^w, brought into one octave */
export const ratio=([x,y,w=0])=>{let a=1,b=1;const m=(p,n)=>{if(n>0)a*=p**n;else b*=p**-n};m(3,x);m(5,y);m(7,w);while(a/b>=2)b*=2;while(a/b<1)a*=2;return[a,b]};
export const dist=(p,q)=>{const[a,b]=ratio([p[0]-q[0],p[1]-q[1],(p[2]||0)-(q[2]||0)]);return Math.log2(a*b)};
export const cents=([a,b])=>1200*Math.log2(a/b);export const temp=r=>{const c=cents(r);return Math.round(c/100)*100-c};
export const CHS={open:['a fifth, and another one',[[0,0],[1,0],[2,0]]],major:['a major chord',[[0,0],[1,0],[0,1]]],minor:['a minor chord',[[0,0],[1,0],[1,-1]]],seven:['with a seventh partial',[[0,0],[1,0],[0,1],[0,0,1]]],far:['far apart',[[0,0],[1,1],[2,1],[1,0]]],cross:['a cross',[[0,0],[1,0],[-1,0],[0,1],[0,-1]]]};
export const place=(l,f0,sp=1)=>l.map((p,i)=>{const r=ratio(p);return f0*r[0]/r[1]*(sp&&i&&i%2===0?2:1)});
const spaceParts=o=>{const l=o.no||CHS[o.ch][1],n=l.length,out=[];place(l,o.hz).forEach((hz,i)=>{const s=o.d*.5*o.ar*i/n,c=temp(ratio(l[i]))*o.te;out.push(evt(s,3,hz*2**(c/1200),o.d-s,o.z/Math.sqrt(n)*.95,.2+.6*(n>1?i/(n-1):.5),`${r3(Math.min(o.at,o.d*.4))} 1`))});return out};
/* the canon. Every voice repeats one partial, faster and faster: each rest is as long as the step from one partial to the next. When it has reached the end, it goes back */
export const beat=(k,T)=>T*Math.log2((k+8)/(k+7));/* k from 1 */
export const voice=(T,N)=>{const f=[];for(let k=1;k<=N;k++)f.push(beat(k,T));return[...f,...[...f].reverse()]};
export const canon=o=>{const V=Math.round(o.nv),N=o.st,ds=voice(o.un,N),tot=ds.slice(0,N).reduce((a,b)=>a+b,0),gap=tot/Math.max(1,V-1),out=[];for(let v=0;v<V;v++){if(o.mu?.includes(v))continue;let t=v*gap;for(const d of ds){if(t>=o.d)break;const hz=o.hz*(v+1);out.push(evt(t,4,hz,Math.min(2.6,Math.max(.25,d*1.6)),o.z*(.38-.007*v)*clamp((d/.3)**.45,.4,1)*(t+2>o.d?Math.max(.1,(o.d-t)/2):1),v%2?.5+.4*v/V:.5-.4*v/V,''));out.at(-1).v=v;t+=d}}return out.sort((a,b)=>a.s-b.s)};
const bandParts=o=>{const n=Math.round(o.nv),out=[];for(let i=0;i<n;i++){const u=n>1?-1+2*i/(n-1):0,a=o.hz+u*o.w0/2,b=o.hz+u*o.w1/2;out.push(evt(0,3,a,o.d,o.z/Math.sqrt(n)*.9,.5+.35*u,`${r3(Math.min(2,o.d*.2))} ${r5(b/a)}`))}return out};
export const K={
 rise:{t:'It rises',c:'#ffb35c',f:()=>({hz:F(60),d:30,z:.6,iv:8,v0:2.9,v1:2.9}),s:[['d','Length',4,240,1,'s'],['iv','Half-tones from one voice to the next',4,14,.01],['v0','Half-tones in a second, at first (minus: it falls)',-12,12,.1],['v1','Half-tones in a second, at the end',-12,12,.1]],m:[]},
 swell:{t:'One swell',c:'#ffd21f',f:()=>({hz:62,d:24,z:.6,cu:'arch',to:1}),s:[['d','Length',4,300,1,'s'],['to','How strong at most',.2,1.3,.01,'times']],m:[['cu','The line',[...Object.entries(SW).map(([k,v])=>[k,v[0]]),['my','the one that I have played']]]]},
 space:{t:'A chord in the space',c:'#7fe0d0',f:()=>({hz:F(50),d:14,z:.6,ch:'seven',te:0,ar:.6,at:2}),s:[['d','Length',2,120,.5,'s'],['ar','One after the other',0,1,.01],['at','How slowly each one comes',.05,8,.05,'s'],['te','From pure to tempered',0,1,.01]],m:[['ch','The places',[...Object.entries(CHS).map(([k,v])=>[k,v[0]]),['my','those that I have chosen']]]]},
 canon:{t:'Every partial a voice',c:'#ff9fd0',f:()=>({hz:49,d:40,z:.6,nv:12,st:36,un:9}),s:[['d','Length',4,240,1,'s'],['nv','How many voices',1,24,1],['un','How slowly it begins',3,24,.1],['st','Strokes until it turns round',8,80,1]],m:[]},
 band:{t:'One tone opens',c:'#b9a5ff',f:()=>({hz:F(57),d:24,z:.6,w0:0,w1:90,nv:3}),s:[['d','Length',2,180,.5,'s'],['w0','Width at the beginning, in Hz',0,400,.5],['w1','Width at the end, in Hz',0,400,.5],['nv','How many voices',2,9,1]],m:[]}};
export const mk=(k,o={})=>({k,s:0,pan:.5,...K[k].f(),...o});
const PF={rise:riseParts,swell:swellParts,space:spaceParts,canon:canon,band:bandParts},cache=new Map;export const parts=o=>{const q=JSON.stringify({...o,s:0});if(!cache.has(q)){if(cache.size>50)cache.clear();cache.set(q,PF[o.k](o))}return cache.get(q)};
export function ink(g,o,x,y,t){const X=x(o.s),px=x(1)-x(0),on=t!=null&&t>=o.s&&t<o.s+o.d,u0=on?(t-o.s)/o.d:-1;g.strokeStyle=on?'#fff':K[o.k].c;if(o.k==='rise'){g.lineWidth=2;const N=60;for(let v=0;v<24;v++){let pr=null;for(let i=0;i<=N;i++){const s=o.d*i/N,ri=o.v0*s+(o.v1-o.v0)*s*s/(2*o.d),w=24*o.iv,p=(((v*o.iv+ri)%w)+w)%w,a=clamp(Math.min(p/26,(100-p)/26),0,1),xx=X+s*px,yy=y(27.5*2**(p/12));if(pr&&a>.03&&Math.abs(pr[2]-p)<20){g.globalAlpha=a*.85;g.beginPath();g.moveTo(pr[0],pr[1]);g.lineTo(xx,yy);g.stroke()}pr=[xx,yy,p]}}}else if(o.k==='swell'){const l=o.cu==='my'?o.no:swOf(o.cu),yy=y(o.hz*3);g.fillStyle=on?'#ffffff90':'#ffd21f70';g.beginPath();l.forEach((v,i)=>g.lineTo(X+o.d*px*i/32,yy-4-v*70));[...l].reverse().forEach((v,i)=>g.lineTo(X+o.d*px*(1-i/32),yy+4+v*26));g.fill()}else for(const e of parts(o)){const now=on&&t-o.s>=e.s&&t-o.s<e.s+Math.min(e.d,.3),a=X+e.s*px,w=Math.max(2,e.d*px);g.fillStyle=now?'#fff':K[o.k].c;if(o.k==='canon'){g.globalAlpha=.9;g.fillRect(a,y(e.hz)-2,Math.max(2,Math.min(w*.4,5)),4)}else{const q=+e.row(0,0).split(' ')[10]||1;g.globalAlpha=.75;g.lineWidth=3;g.strokeStyle=on?'#fff':K[o.k].c;g.beginPath();g.moveTo(a,y(e.hz));g.lineTo(a+w,y(e.hz*q));g.stroke()}}g.globalAlpha=1}
const N=(k,s,o)=>mk(k,{s,...o});
export const PIECES={
 suite:['A Large Open Space',()=>[N('space',0,{d:20,ch:'open',ar:.8,z:.5}),N('band',12,{d:24,hz:F(62),w0:0,w1:70,z:.38}),N('space',32,{d:22,ch:'seven',ar:.7,at:4,z:.55}),N('rise',46,{d:34,v0:.3,v1:5,z:.42}),N('canon',74,{d:36,nv:16,un:8,z:.5}),N('swell',84,{d:34,cu:'late',z:.62}),N('space',112,{d:20,ch:'cross',hz:F(48),at:3,z:.5})]],
 rise:['It Never Arrives',()=>[N('rise',0,{d:32}),N('rise',30,{d:24,iv:12,v0:3,v1:3}),N('rise',52,{d:24,iv:8.33,v0:3,v1:-3})]],
 swell:['One Note',()=>[N('swell',0,{d:70,cu:'arch'})]],
 space:['Six Places',()=>['open','major','minor','seven','far','cross'].map((k,i)=>N('space',i*8,{d:10.5,ch:k,ar:.55,at:1.4}))],
 canon:['Everybody Gets Faster',()=>[N('canon',0,{d:66,nv:16,un:14,st:48})]],
 band:['From One to Many',()=>[N('band',0,{d:30,w0:0,w1:120}),N('band',30,{d:20,w0:220,w1:220,nv:5,z:.5}),N('band',50,{d:20,w0:160,w1:0,nv:7,z:.5})]]};
