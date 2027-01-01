/* A small neural network, written out by hand: no library, nothing hidden. Dr.B & Dr.C, January 1, 2027
   It sees a few steps of a melody, and says what should stand at one place. 17 answers are possible: 15 tones, "hold", "silence". */
export const V=17,HOLD=15,REST=16,EMB=6,H=32;
export function Net(seed,ctx,extra){let s=seed*7919+13;const r=()=>{s=Math.imul(s^s>>>15,0x2c1b3c6d);s=Math.imul(s^s>>>12,0x297a2d39);s^=s>>>15;return((s>>>0)%1e6)/1e6},g=()=>Math.sqrt(-2*Math.log(r()+1e-9))*Math.cos(6.2832*r());
 const I=ctx*EMB+extra,f=(n,a)=>Float64Array.from({length:n},()=>g()*a);
 return{ctx,extra,I,E:f((V+1)*EMB,.5),A:f(I*H,.16),a:new Float64Array(H),B:f(H*V,.1),b:new Float64Array(V),n:0,m:{}}}
export const copy=N=>({...N,E:N.E.slice(),A:N.A.slice(),a:N.a.slice(),B:N.B.slice(),b:N.b.slice(),m:{}});
/* forward: what it sees becomes 32 numbers between -1 and 1, and these become 17 chances */
export function look(N,x,f,temp=1){const u=new Float64Array(N.I),h=new Float64Array(H),p=new Float64Array(V);for(let i=0;i<N.ctx;i++)for(let j=0;j<EMB;j++)u[i*EMB+j]=N.E[x[i]*EMB+j];for(const k of f)u[N.ctx*EMB+k]=1;
 for(let j=0;j<H;j++){let s=N.a[j];for(let i=0;i<N.I;i++)s+=u[i]*N.A[i*H+j];h[j]=Math.tanh(s)}
 let m=-1e9;for(let k=0;k<V;k++){let s=N.b[k];for(let j=0;j<H;j++)s+=h[j]*N.B[j*V+k];p[k]=s/temp;m=Math.max(m,p[k])}let z=0;for(let k=0;k<V;k++)z+=p[k]=Math.exp(p[k]-m);for(let k=0;k<V;k++)p[k]/=z;return{u,h,p}}
/* one step of learning: how wrong was it, and who is to blame? The blame goes backward through the net, and every number moves a little */
export function learn(N,D,lr=.012){const G={E:new Float64Array(N.E.length),A:new Float64Array(N.A.length),a:new Float64Array(H),B:new Float64Array(N.B.length),b:new Float64Array(V)};let L=0;
 for(const[x,f,y]of D){const{u,h,p}=look(N,x,f);L-=Math.log(p[y]+1e-12);const dh=new Float64Array(H);for(let k=0;k<V;k++){const e=p[k]-(k===y?1:0);G.b[k]+=e;for(let j=0;j<H;j++){G.B[j*V+k]+=e*h[j];dh[j]+=e*N.B[j*V+k]}}
  const du=new Float64Array(N.I);for(let j=0;j<H;j++){const e=dh[j]*(1-h[j]*h[j]);G.a[j]+=e;for(let i=0;i<N.I;i++){G.A[i*H+j]+=e*u[i];du[i]+=e*N.A[i*H+j]}}for(let i=0;i<N.ctx;i++)for(let j=0;j<EMB;j++)G.E[x[i]*EMB+j]+=du[i*EMB+j]}
 N.n++;const c1=1-.9**N.n,c2=1-.99**N.n;for(const k in G){const g=G[k],w=N[k],m=N.m[k]||=[new Float64Array(w.length),new Float64Array(w.length)];for(let i=0;i<w.length;i++){const q=g[i]/D.length;m[0][i]=.9*m[0][i]+.1*q;m[1][i]=.99*m[1][i]+.01*q*q;w[i]-=lr*m[0][i]/c1/(Math.sqrt(m[1][i]/c2)+1e-7)}}return L/D.length}
export const pick=(p,r)=>{let u=r();for(let k=0;k<p.length;k++)if((u-=p[k])<0)return k;return p.length-1};
/* the two ways to ask */
export const CTX=10,before=(s,i)=>Array.from({length:CTX},(_,k)=>s[i-CTX+k]??V),place=i=>[i%8];
export const tasks=s=>s.map((y,i)=>[before(s,i),place(i),y]);
export const WIN=7,around=(s,i)=>Array.from({length:WIN},(_,k)=>s[i-3+k]??V),place2=i=>[i%8,8+Math.floor(i/8)%8];
