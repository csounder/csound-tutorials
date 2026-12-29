/* The method of Studie II (Karlheinz Stockhausen, 1954), as Heinz Silberhorn analysed it (1980) and Joachim Heintz programmed it in Csound (2009).
   Written again for the browser, so that it works with any series of five numbers. Nothing here is copied from the printed score:
   the few tables that no rule explains (envelopes, corrections) are read at run time out of the CSD of Joachim Heintz. Dr.B & Dr.C */
export const CM=76.2,RAT=5**(1/25);
const mod=(a,n)=>((a%n)+n)%n;
/* a series, begun on another number: the same steps, round the circle of 1 to 5 */
const transp=(s,v)=>{const o=[];for(let i=0;i<5;i++){o.push(v);const d=s[(i+1)%5]-s[i];v=v+d>5?v+d-5:v+d<1?v+d+5:v+d}return o};
/* ten squares of 25 numbers: R1 to R5, and their mirrors U1 to U5 */
export function squares(s){const R1=s.map(v=>transp(s,v)),dist=R1.slice(1).map(r=>[0,1,2,3].map(i=>mod(R1[0].indexOf(r[i+1])-R1[0].indexOf(r[i]),5))),R=[R1];
 for(let k=1;k<5;k++){const top=R1[k],q=[top];for(let i=1;i<5;i++){let p=top.indexOf(top[i*(k+1)%5]);const row=[top[p]];for(const d of dist[i-1]){p=(p+d)%5;row.push(top[p])}q.push(row)}R.push(q)}
 return{R:R.map(q=>q.flat()),U:R.map(q=>q.flat().map(v=>6-v))}}
export const DUR=[...Array(61)].map((_,k)=>2.5*RAT**(60-k)),dB=k=>k<=30?-k:k-60,at=(g,t,c,p)=>(g+t-2)*5+c*(p-1);
/* the tables that no rule explains: out of the file of Joachim Heintz */
export function tables(txt){const t=txt.replace(/\\\s*(;.*)?\n/g,' '),f=n=>{const m=t.match(new RegExp(n+'\\s+ftgen\\s+0,\\s*0,\\s*-\\d+,\\s*-2,([-\\d,\\s]+?)(?:;|\\n)'));if(!m)throw Error('This is not the Studie II of Joachim Heintz.');return m[1].split(',').map(x=>+x)},k=f('iftkorrdbs_5'),fix={};for(let i=0;i<k.length;i+=2)fix[k[i]]=k[i+1];return{ser:f('iReihe'),e1:f('iftenv_1'),e2:f('iftenv_2'),e4:f('iftenv_4'),typ:f('ifteventtyps_5'),t1:f('iftenv_5_typ1'),t2:f('iftenv_5_typ2'),r1:f('irpl5a'),r2:f('irpl5b'),fix}}
/* the same tables for a new piece: thrown by chance, but with the habits of the old ones */
export function invent(ser,seed){let s=(seed*7919)%2147483646+1;const r=()=>(s=(s*16807)%2147483647)/2147483647;r();r();const mix=a=>{a=[...a];for(let i=a.length-1;i>0;i--){const j=Math.floor(r()*(i+1));[a[i],a[j]]=[a[j],a[i]]}return a},rows=()=>[...Array(5)].flatMap(()=>mix([1,2,3,4,5])),up=n=>{const o=[];for(let i=0;i<n;i++)o.push(o[i-1]===1?(r()<.12?1:2):r()<.5?1:2);return o};
 return{ser,e1:up(75),e2:rows(),e4:rows(),typ:[...Array(5)].flatMap(()=>mix([1,1,2,2,3])),t1:up(60),t2:mix([1,2,3,4,5,6]).concat(mix([1,2,3,4,5,6])).slice(0,10),r1:null,r2:null,fix:{}}}
/* a chord: its lengths are added up, and its loudness falls towards one point, or rises from it.
   1 begin together, fall to one point / 2 begin together, rise / 3 end together, fall / 4 end together, rise from one point / 5 begin together, fall / 6 end together, rise */
export const CH={1:[1,0,1],2:[1,1,0],3:[0,0,0],4:[0,1,1],5:[1,0,0],6:[0,1,0]};
export function chord(d,db,k,s){const[beg,up,pt]=CH[k],n=d.length,D=[];let a=0;for(let j=0;j<n;j++){const i=beg?j:n-1-j;a+=d[i];D[i]=a}const m=Math.max(...D);return D.map((x,i)=>{let q=-40;if(pt){q=db[i]-x/m*(db[i]+35);if(q<=-35)q=-40}return{s:beg?s:s+m-x,d:x,a:up?q:db[i],b:up?db[i]:q}})}
/* linked tones: a fall goes on where the next one begins, if that is possible */
export const linked=(d,db,e,s)=>d.map((x,i)=>{const o={s,d:x};s+=x;const last=i===d.length-1;if(e[i]===1){o.a=-40;o.b=db[i]}else{o.a=db[i];o.b=last||e[i+1]===1||db[i+1]>db[i]?-40:db[i+1]}return o});
export function compose(T,parts=[1,2,3,4,5],coda=true){const{R,U}=squares(T.ser),S=T.ser,r=(...k)=>k.flatMap(i=>R[i-1]),out=[];let start=0;
 const m1=(g,t,c,p)=>(q,n)=>at(g[q],t,c[q],p[n]),m2=(t,c,p,f)=>(q,n)=>at(f&&f(q)||p[n],t[q],f&&q===24?3:c[q],p[n]);
 const P={1:{n:5,f:m1(R[0],S[0],R[1],r(1,2,3)),w:R[1],d:m1(R[2],S[2],R[3],r(3,4,5)),l:m1(R[1],S[1],R[2],r(2,3,4)),t:m1(R[3],S[2],U[4],r(4,5,1))},
  2:{n:1,f:m1(R[1],S[1],R[2],r(4,5,1)),w:R[2],d:m1(R[3],S[0],R[4],r(1,2,3)),l:m1(R[2],S[4],R[3],r(5,1,2)),t:m1(R[4],S[0],U[0],r(2,3,4))},
  3:{n:2,f:m2(R[2],R[3],r(2,3,4)),w:R[3],d:m1(R[4],S[3],R[0],r(4,5,1)),l:m2(R[3],R[4],r(4,5,1)),t:m1(R[0],S[3],U[1],r(5,1,2))},
  4:{n:3,f:m2(R[3],R[4],r(5,1,2)),w:R[4],d:m1(R[0],S[4],R[1],r(2,3,4)),l:null,t:m1(R[1],S[4],U[2],r(3,4,5))},
  5:{n:4,f:m2(R[4],R[0],r(3,4,5),q=>T.r1&&(T.r1[Math.floor(q/5)]===q%5+1||T.r2[Math.floor(q/5)]===q%5+1)?2:0),w:R[0],d:m2(R[1],R[2],r(5,1,2)),l:m2(R[0],R[1],r(4,5,1)),t:m2(R[2],U[3],r(1,2,3))}};
 for(const k of parts){const p=P[k],cnt=R[p.n-1];let n=0,e1=0,e2=0;for(let q=0;q<25;q++){const c=cnt[q],N=[...Array(c)].map((_,j)=>n+j),wd=k===5&&T.r1&&q===24?3:p.w[q],f=N.map(i=>p.f(q,i)),d=N.map(i=>DUR[p.d(q,i)]),t=N.map(i=>DUR[p.t(q,i)]),sum=t.reduce((a,b)=>a+b);let l,o;
   if(k===4){const g=T.e4[q],beg=CH[g][0],ps=r(1,2,3);l=[];let ref=0;for(let j=0;j<c;j++){const i=beg?j:c-1-j,pos=ps[n+i];ref=j?ref-pos:dB(at(R[4][q],S[2],R[0][q],pos));l[i]=ref}}else l=N.map(i=>k===5&&T.fix[i]!=null?T.fix[i]:dB(p.l(q,i)));
   if(k===1)o=linked(d,l,T.e1.slice(n,n+c),start);
   if(k===2)o=chord(d,l,T.e2[q]===5?6:T.e2[q],start);
   if(k===4)o=chord(d,l,T.e4[q],start);
   if(k===3){let s=start;o=d.map((x,i)=>{const z={s,d:x,a:l[i],b:-40};s+=t[i];return z})}
   if(k===5){const ty=T.typ[q];if(ty===2)o=chord(d,l,T.t2[e2++%T.t2.length],start);
    else if(ty===3){let s=start;o=d.map((x,i)=>{const z={s,d:x,a:l[i],b:-40};s+=t[i];return z})}
    else{let s=start,li=0,pb=-40;o=d.map((x,i)=>{const z={s,d:x},e=T.t1[(e1+i)%T.t1.length],nx=i<c-1?T.t1[(e1+i+1)%T.t1.length]:2,nl=i<c-1?l[i+1]:0;s+=x;if(e===1){z.a=li?pb:-40;z.b=l[i];li=0}else{z.a=l[i];if(i===c-1||nx===2&&nl>l[i]||nx===1&&(nl<l[i]||l[i]<-21))z.b=-40;else{z.b=nx===1?-25:nl;li=1}}pb=z.b;return z});e1+=c}}
   o.forEach((z,i)=>out.push({...z,i:f[i],w:wd,p:k,g:k*100+q,q}));start+=sum;n+=c}}
 if(coda)for(const v of S){const l=dB(at(1,2,1,v)),d=DUR[at(1,1,5,v)];out.push({s:start,d,i:v-1,w:1,p:6,g:600,q:0,...(v>3?{a:l<-8?-30:-40,b:l}:{a:l,b:l<-6?-30:-40})});start+=d}
 return out}
