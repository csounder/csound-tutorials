/* The ears of the Csound Analyzer. It runs in a worker: sound comes in, in pieces of any size, and only measurements go out.
   Dr.B & Dr.C, December 2026. Everything here is ordinary signal processing. No network, no model, no server. */
const NB=128,F0=32.7,TAU=Math.PI*2;                       /* 128 bands, 14 in an octave, from C1 upward */
class Ears{
 constructor(sr,hop){this.sr=sr;this.N=4096;this.hop=hop||1024;this.S=2048;const N=this.N;this.w=Float32Array.from({length:N},(_,i)=>.5-.5*Math.cos(TAU*i/N));
  this.buf=[new Float32Array(N),new Float32Array(N)];this.fill=N>>1;this.F={lo:[],hi:[],rms:[],lk:[],cen:[],flat:[],flux:[],irr:[],wid:[],bal:[],lay:[],pk:[]};this.B=[];this.prev=null;this.n=0;
  this.edge=Array.from({length:NB+1},(_,b)=>F0*2**((b-.5)/14)/sr*N);this.K=[kw(sr),kw(sr)];
  this.cos=Float32Array.from({length:N/2},(_,k)=>Math.cos(TAU*k/N));this.sin=Float32Array.from({length:N/2},(_,k)=>-Math.sin(TAU*k/N));this.rev=new Uint32Array(N);for(let i=1;i<N;i++)this.rev[i]=(this.rev[i>>1]>>1)|(i&1?N>>1:0)}
 fft(re,im){const N=this.N,r=this.rev;for(let i=0;i<N;i++){const j=r[i];if(i<j){let t=re[i];re[i]=re[j];re[j]=t;t=im[i];im[i]=im[j];im[j]=t}}for(let l=2;l<=N;l<<=1){const h=l>>1,s=N/l;for(let i=0;i<N;i+=l)for(let k=0;k<h;k++){const c=this.cos[k*s],d=this.sin[k*s],p=i+k,q=p+h,x=re[q]*c-im[q]*d,y=re[q]*d+im[q]*c;re[q]=re[p]-x;im[q]=im[p]-y;re[p]+=x;im[p]+=y}}}
 push(L,R){let i=0;while(i<L.length){const m=Math.min(this.N-this.fill,L.length-i);this.buf[0].set(L.subarray(i,i+m),this.fill);this.buf[1].set(R.subarray(i,i+m),this.fill);this.fill+=m;i+=m;if(this.fill===this.N){this.frame();for(const b of this.buf)b.copyWithin(0,this.hop);this.fill=this.N-this.hop}}}
 frame(){const N=this.N,F=this.F,[L,R]=this.buf,H=this.hop,o=(N-H)>>1;let lo=0,hi=0,ll=0,rr=0,lr=0,k2=0;
  for(let i=o;i<o+H;i++){const a=L[i],b=R[i],m=(a+b)/2;if(m<lo)lo=m;if(m>hi)hi=m;ll+=a*a;rr+=b*b;lr+=a*b;const x=this.K[0](a),y=this.K[1](b);k2+=x*x+y*y}
  F.lo.push(lo);F.hi.push(hi);F.rms.push(db((ll+rr)/2/H));F.lk.push(-.691+db(k2/H));const e=ll+rr;F.wid.push(e<1e-9?0:clamp(1-2*lr/e,0,1));F.bal.push(e<1e-9?0:clamp((rr-ll)/e,-1,1));
  const re=new Float32Array(N),im=new Float32Array(N);for(let i=0;i<N;i++){re[i]=L[i]*this.w[i];im[i]=R[i]*this.w[i]}this.fft(re,im);
  /* two real signals in one transform: the power of both, bin by bin */
  const P=this.P||=new Float32Array(N/2);for(let k=1;k<N/2;k++){const a=re[k],b=im[k],c=re[N-k],d=im[N-k];P[k]=((a+c)**2+(b-d)**2+(b+d)**2+(c-a)**2)/4*(16/3)/(N*N)}
  const B=new Float32Array(NB);let s=0,sl=0,lg=0,cnt=0;for(let b=0;b<NB;b++){const x=this.edge[b],y=this.edge[b+1];if(x>=N/2-1)break;let v=0;const i0=Math.floor(x+.5),i1=Math.floor(y+.5);if(i1<=i0){const f=(x+y)/2,i=Math.floor(f),r=f-i;v=(P[i]*(1-r)+P[i+1]*r)*(y-x)}else for(let i=i0;i<i1&&i<N/2;i++)v+=P[i];B[b]=v;const u=Math.sqrt(v);s+=v;lg+=u;sl+=u*b}
  F.cen.push(s>1e-11?F0*2**(sl/lg/14):0);
  /* noise or tone: the flatness of the spectrum in the middle range, a third of an octave at a time */
  let fl=0,fw=0;const e0=Math.round(300/this.sr*N);for(let g=40;g<NB-5;g+=5){const i0=g===40?3:Math.max(e0,Math.floor(this.edge[g])),i1=g===40?e0:Math.min(N/2-1,Math.floor(this.edge[g+5]));if(i1-i0<7)continue;let a=0,l=0;for(let i=i0;i<i1;i++){a+=P[i];l+=Math.log(P[i]+1e-14)}const n=i1-i0,w=Math.sqrt(a);if(a>1e-11){fl+=w*Math.min(1,Math.exp(l/n)/(a/n)/.56);fw+=w}}F.flat.push(fw?fl/fw:0);
  const D=B.map(v=>Math.max(-90,db(v)));let fx=0;if(this.prev)for(let b=0;b<NB;b++){const q=Math.max(D[b],-75)-Math.max(this.prev[b],-75);if(q>0)fx+=q}F.flux.push(fx/NB);
  /* irregularity after Jensen: how unlike each other neighbors are */
  let a2=0,d2=0;for(let b=0;b<NB-1;b++){const x=Math.sqrt(B[b]),y=Math.sqrt(B[b+1]);d2+=(x-y)**2;a2+=x*x}F.irr.push(a2>1e-10?Math.min(1,d2/a2/2):0);
  F.lay.push(layers(D));let bi=0;for(let i=2;i<N/2-1;i++)if(P[i]>P[bi]&&P[i]>=P[i-1]&&P[i]>=P[i+1])bi=i;F.pk.push(bi&&P[bi]>1e-9?bi*this.sr/N:0);
  this.prev=D;this.B.push(Uint8Array.from(D,v=>clamp((v+90)*2.8,0,255)));this.n++}
 /* what is still in the room at the end */
 end(){const z=new Float32Array(this.N>>1);this.push(z,z)}
}
const db=x=>10*Math.log10(x+1e-12),clamp=(x,a,b)=>x<a?a:x>b?b:x;
/* the K curve of ITU-R BS.1770, for any sampling rate */
function kw(sr){const bq=(b0,b1,b2,a1,a2)=>{let x1=0,x2=0,y1=0,y2=0;return x=>{const y=b0*x+b1*x1+b2*x2-a1*y1-a2*y2;x2=x1;x1=x;y2=y1;y1=y;return y}};
 let f=1681.974450955533,G=3.999843853973347,Q=.7071752369554196,K=Math.tan(Math.PI*f/sr),V=10**(G/20),W=V**.4996667741545416,a=1+K/Q+K*K;const s=bq((V+W*K/Q+K*K)/a,2*(K*K-V)/a,(V-W*K/Q+K*K)/a,2*(K*K-1)/a,(1-K/Q+K*K)/a);
 f=38.13547087602444;Q=.5003270373238773;K=Math.tan(Math.PI*f/sr);a=1+K/Q+K*K;const h=bq(1,-2,1,2*(K*K-1)/a,(1-K/Q+K*K)/a);return x=>h(s(x))}
/* how many layers: islands in the spectrum, after harmonics of the same tone have been taken together. An estimate, not a count */
function layers(D){let mx=-90;for(const v of D)if(v>mx)mx=v;if(mx<-65)return 0;const S=new Float32Array(NB);for(let b=0;b<NB;b++)S[b]=(D[Math.max(0,b-1)]+2*D[b]+D[Math.min(NB-1,b+1)])/4;const pk=[];
 for(let b=1;b<NB-1;b++)if(S[b]>mx-30&&S[b]>=S[b-1]&&S[b]>S[b+1]){let l=S[b],r=S[b];for(let i=b;i>=Math.max(0,b-9);i--)l=Math.min(l,S[i]);for(let i=b;i<=Math.min(NB-1,b+9);i++)r=Math.min(r,S[i]);if(S[b]-Math.max(l,r)>5)pk.push(b)}
 const used=new Set;let n=0;for(const b of pk){if(used.has(b))continue;n++;for(let h=2;h<17;h++){const q=b+14*Math.log2(h);for(const c of pk)if(Math.abs(c-q)<=.8)used.add(c)}}return n||(mx>-60?1:0)}
/* ---- from frames to a form ---- */
const mean=(A,a,b)=>{let s=0,n=0;for(let i=a;i<b;i++){s+=A[i];n++}return n?s/n:0};
/* silence: softer than the loudest places by so many decibels, for so long */
function silences(lk,dt,th,min){const s=[...lk].sort((a,b)=>a-b),top=s[Math.floor(s.length*.95)],T=top-th,R=[];let a=-1;for(let i=0;i<=lk.length;i++){const q=i<lk.length&&lk[i]<T;if(q&&a<0)a=i;if(!q&&a>=0){if((i-a)*dt>=min)R.push([a*dt,i*dt]);a=-1}}return R}
/* onsets: peaks of the flux above what is usual around them */
function onsets(fl,lk,dt,sens){const n=fl.length,R=[],w=Math.round(.35/dt),q=Math.max(1,Math.round(.05/dt)),s=[...lk].sort((a,b)=>a-b),top=s[Math.floor(s.length*.95)];let last=-9;for(let i=1;i<n-1;i++){let m=0,c=0;for(let k=Math.max(0,i-w);k<Math.min(n,i+w);k++){m+=fl[k];c++}m/=c;let pk=1;for(let k=Math.max(0,i-q);k<=Math.min(n-1,i+q);k++)if(fl[k]>fl[i])pk=0;if(pk&&fl[i]>m*(1+.9*sens)+.35+.5*sens&&Math.max(lk[i],lk[Math.min(n-1,i+2)])>top-45&&i-last>q){R.push(i*dt);last=i}}return R}
/* the coarse picture: one column for about half a second, 24 bands, loudness, brightness, noise, movement */
function coarse(E,dt,st){const n=E.B.length,m=Math.max(1,Math.round(st/dt)),C=[];for(let i=0;i<n;i+=m){const v=new Float32Array(29),e=Math.min(n,i+m);for(let k=i;k<e;k++){const b=E.B[k];for(let q=0;q<24;q++)for(let z=0;z<5;z++)v[q]+=b[4+q*5+z]/5}for(let q=0;q<24;q++)v[q]/=e-i;const F=E.F;let u=0;for(let q=0;q<24;q++)u+=v[q];u/=24;for(let q=0;q<24;q++)v[q]=(v[q]-u)/60;
  v[24]=clamp(mean(F.lk,i,e),-60,0)/9;v[25]=Math.log2(Math.max(60,mean(F.cen,i,e))/500)*.9;v[26]=mean(F.flat,i,e)*3;v[27]=mean(F.flux,i,e)*.7;v[28]=mean(F.lay,i,e)*.25;C.push(v)}
 return{C,st:m*dt}}
const dist=(a,b)=>{let s=0;for(let i=0;i<a.length;i++)s+=(a[i]-b[i])**2;return Math.sqrt(s)};
/* Jonathan Foote's idea of 2000: compare every moment with every other one, and look for the corners of the squares */
function novelty({C,st},half){const n=C.length,h=Math.max(3,Math.round(half/st)),N=new Float32Array(n);let sc=0,c=0;for(let i=0;i<n;i+=3)for(let k=1;k<=h;k+=2)if(i+k<n){sc+=dist(C[i],C[i+k]);c++}sc=sc/c||1;const S=new Map,sim=(i,j)=>{if(i>j)[i,j]=[j,i];const k=i*n+j;let v=S.get(k);if(v===undefined){v=Math.exp(-dist(C[i],C[j])/sc);S.set(k,v)}return v},g=Array.from({length:h},(_,i)=>Math.exp(-(((i+.5)/h)**2)*2.2));
 for(let i=2;i<n-1;i++){let v=0,w=0;for(let a=0;a<h;a++)for(let b=0;b<h;b++){const p=i-1-a,q=i-1-b,r=i+a,s=i+b,k=g[a]*g[b];if(p>=0&&q>=0&&r<n&&s<n){v+=k*(sim(p,q)+sim(r,s)-sim(p,s)-sim(r,q));w+=k}}const cov=Math.min(1,Math.min(i,n-i)/h*1.6);N[i]=w?Math.max(0,v/w)*cov:0}return N}
function borders(E,dt,dur,sil){const st=clamp(dur/600,.25,1),K=coarse(E,dt,st),half=clamp(dur/28,3,22),A=novelty(K,half),Z=novelty(K,half/3),n=A.length,V=Array.from(A,(v,i)=>v+.45*Z[i]),R=[],g=Math.max(2,Math.round(clamp(dur/70,1.5,8)/K.st));
 for(const[a,b]of sil){const i=Math.round(b/K.st);if(b>dur*.985||i<2)continue;for(let k=Math.max(0,i-1);k<=Math.min(n-1,i+1);k++)V[k]+=k===i?Math.min(.5,.12+(b-a)*.12):0}
 for(let i=2;i<n-2;i++){let pk=1;for(let k=Math.max(0,i-g);k<=Math.min(n-1,i+g);k++)if(V[k]>V[i]||V[k]===V[i]&&k<i)pk=0;if(pk&&V[i]>.02)R.push([snap(E,dt,i*K.st,K.st),V[i]])}
 R.sort((a,b)=>b[1]-a[1]);return{B:R.filter(r=>r[0]>1&&r[0]<dur-1.5),nov:A,st:K.st,K}}
/* the exact place: the largest change close by, or the end of a silence */
function snap(E,dt,t,r){const F=E.F,a=Math.max(1,Math.round((t-r*1.3)/dt)),b=Math.min(F.lk.length-3,Math.round((t+r*1.3)/dt));let m=-1,at=t;for(let i=a;i<=b;i++){const v=F.flux[i]+.25*Math.abs(F.lk[Math.min(F.lk.length-1,i+3)]-F.lk[Math.max(0,i-3)]);if(v>m){m=v;at=i*dt}}return at}
/* the picture of everything against everything, small enough for a screen */
function selfsim(K,px){const n=K.C.length,m=Math.min(px,n),V=[];for(let i=0;i<m;i++){const a=Math.floor(i*n/m),b=Math.max(a+1,Math.floor((i+1)*n/m)),v=new Float32Array(29);for(let k=a;k<b;k++)for(let q=0;q<29;q++)v[q]+=K.C[k][q]/(b-a);V.push(v)}const D=new Float32Array(m*m);let s=0;for(let i=0;i<m;i++)for(let j=0;j<=i;j++){const d=dist(V[i],V[j]);D[i*m+j]=D[j*m+i]=d;s+=d}s=s/(m*(m+1)/2)||1;return{m,P:Uint8Array.from(D,d=>255*Math.exp(-d/s*1.2))}}
/* kinds of sound: each event becomes a handful of numbers, and similar ones get the same sign */
function events(E,dt,dur,on,sil){const F=E.F,n=F.lk.length,quiet=t=>sil.some(([a,b])=>t>=a-.02&&t<b-.02),O=[...on].filter(t=>t<dur-.05);if(!O.length||O[0]>.4)O.unshift(sil[0]&&sil[0][0]<.1?sil[0][1]:0);const V=[];
 /* no event is shorter than .12 s; close ones that sound alike are one */
 for(let i=0;i<O.length;i++){const t=O[i];if(quiet(t+.03))continue;let e=Math.min(dur,O[i+1]??dur);for(const[a]of sil)if(a>t&&a<e)e=a;const a=Math.round(t/dt),b=Math.max(a+2,Math.min(n,Math.round(e/dt)));if(e-t<.1)continue;let pk=-99,pi=a;for(let k=a;k<b;k++)if(F.lk[k]>pk){pk=F.lk[k];pi=k}let z=pi;while(z<b-1&&F.lk[z]>pk-24)z++;const len=Math.max(.12,Math.min(e-t,(z-a+1)*dt));const c=Math.max(a+2,a+Math.round(len/dt));let lo=NB,hi=0,ac=new Float32Array(NB),mx=0;for(let k=a;k<Math.min(n,c);k++)for(let q=0;q<NB;q++)ac[q]+=E.B[k]?.[q]||0;for(const v of ac)mx=Math.max(mx,v);const ct=Math.min(n,c)-a;for(let q=0;q<NB;q++)if(ac[q]>mx-ct*56){lo=Math.min(lo,q);hi=Math.max(hi,q)}
  V.push({t,d:len,l:pk,c:mean(F.cen,a,Math.min(n,c)),f:mean(F.flat,a,Math.min(n,c)),w:mean(F.wid,a,Math.min(n,c)),lo:F0*2**(lo/14),hi:F0*2**(hi/14),x:mean(F.flux,a+1,Math.min(n,c)),
   v:[Math.log2(len/.5)*.55,Math.log2(Math.max(60,mean(F.cen,a,Math.min(n,c)))/600)*1.1,mean(F.flat,a,Math.min(n,c))*4,(hi-lo)/40,mean(F.flux,a+1,Math.min(n,c))*.35]})}return V}
function kinds(V,k){if(!V.length)return[];k=Math.min(k,V.length);let s=7;const rnd=()=>(s=(s*16807)%2147483647)/2147483647,C=[V[Math.floor(rnd()*V.length)].v.slice()];while(C.length<k){const D=V.map(e=>Math.min(...C.map(c=>dist(c,e.v)))**2),S=D.reduce((a,b)=>a+b,0);if(S<1e-9)break;let r=rnd()*S,i=0;while(i<D.length-1&&(r-=D[i])>0)i++;C.push(V[i].v.slice())}
 for(let z=0;z<40;z++){for(const e of V){let m=1e9;C.forEach((c,i)=>{const d=dist(c,e.v);if(d<m){m=d;e.k=i;e.dd=d}})}C.forEach((c,i)=>{const M=V.filter(e=>e.k===i);if(M.length)for(let q=0;q<c.length;q++)c[q]=M.reduce((a,e)=>a+e.v[q],0)/M.length})}
 return C.map((_,i)=>{const M=V.filter(e=>e.k===i);if(!M.length)return null;const q=f=>{const a=M.map(f).sort((x,y)=>x-y);return a[a.length>>1]};return{i,n:M.length,d:q(e=>e.d),c:q(e=>e.c),f:q(e=>e.f),l:q(e=>e.l),x:q(e=>e.x),lo:q(e=>e.lo),hi:q(e=>e.hi),ex:M.reduce((a,e)=>e.dd<a.dd?e:a).t}}).filter(Boolean)}
/* letters: a section that sounds like an earlier one gets its letter again */
function letters(K,cuts,dur,loose){const V=[],E=[0,...cuts,dur];for(let i=0;i<E.length-1;i++){const a=Math.floor(E[i]/K.st),b=Math.max(a+1,Math.min(K.C.length,Math.floor(E[i+1]/K.st))),v=new Float32Array(29);for(let k=a;k<b;k++)for(let q=0;q<29;q++)v[q]+=(K.C[k]?.[q]||0)/(b-a);V.push(v)}let s=0,c=0;for(let i=0;i<V.length;i++)for(let j=0;j<i;j++){s+=dist(V[i],V[j]);c++}s=s/c||1;const L=[];let nx=0;V.forEach((v,i)=>{let m=1e9,g=-1;for(let j=0;j<i;j++){const d=dist(v,V[j]);if(d<m){m=d;g=j}}L.push(g>=0&&m<s*loose?L[g]:nx++)});return L}
const API={Ears,silences,onsets,borders,selfsim,events,kinds,letters,coarse,NB,F0};
/* ---- the worker ---- */
if(typeof self!=='undefined'&&typeof importScripts==='function'){let E=null,T=0,q=0;self.onmessage=({data:m})=>{try{
 if(m.do==='open'){E=new Ears(m.sr,m.hop);T=0}
 else if(m.do==='push'){E.push(m.L,m.R||m.L);T+=m.L.length;postMessage({at:T/E.sr,live:m.live?{lk:E.F.lk.at(-1),n:E.n,B:E.B.at(-1),lay:E.F.lay.at(-1),cen:E.F.cen.at(-1)}:0})}
 else if(m.do==='end'){E.end();const dt=E.hop/E.sr,F={};for(const k in E.F)F[k]=Float32Array.from(E.F[k]);const n=E.n,B=new Uint8Array(n*NB);E.B.forEach((b,i)=>B.set(b,i*NB));postMessage({done:1,F,B,n,dt,dur:T/E.sr})}
 else if(m.do==='think'){const n=m.n,Bz=Array.from({length:n},(_,i)=>m.B.subarray(i*NB,(i+1)*NB)),X={F:m.F,B:Bz},sil=silences(m.F.lk,m.dt,m.th,m.min),on=onsets(m.F.flux,m.F.lk,m.dt,m.sens),b=borders(X,m.dt,m.dur,sil),V=events(X,m.dt,m.dur,on,sil),k=kinds(V,m.kinds);postMessage({thought:1,sil,on,B:b.B,nov:Float32Array.from(b.nov),nst:b.st,sim:selfsim(b.K,420),K:{C:b.K.C,st:b.K.st},V,kinds:k})}
 else if(m.do==='letters')postMessage({letters:letters(m.K,m.cuts,m.dur,m.loose)})
}catch(e){postMessage({err:String(e.message||e)})}}}
if(typeof module!=='undefined')module.exports=API;
