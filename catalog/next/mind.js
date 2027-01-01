/* A small model of a listening mind. It knows nothing at the beginning. It counts what follows what, and so it begins to expect.
   After the idea of prediction by partial matching, as in the models of Marcus Pearce. Own code. Dr.B & Dr.C, January 2027 */
export function mind(E,mem=40){
 const H={},see=(key,x,i)=>{(H[key]||=[]).push([x,i])},half=mem;
 const P=(keys,base,i)=>{let p=()=>base;for(const k of keys){const l=H[k];if(!l)break;const w=new Map;let n=0;for(const[x,j]of l){const q=.5**((i-j)/half);w.set(x,(w.get(x)||0)+q);n+=q}const e=w.size*.6,o=p;p=x=>((w.get(x)||0)+e*o(x))/(n+e);p.all=[...new Set([...(o.all||[]),...w.keys()])]}return p},best=p=>{let b=null,v=0;for(const x of p.all||[]){const q=p(x);if(q>v){v=q;b=x}}return[b,v]};
 const out=[],L=[];for(let i=0;i<E.length;i++){const e=E[i],c=k=>L.slice(-k).join(''),d=i?Math.round((e.k-E[i-1].k)*2)/2:0,la=['a0','a1'+c(1),'a2'+c(2),'a3'+c(3)].slice(0,Math.min(4,L.length+1)),ti=['t0','t1'+c(1),'t2'+c(2),'t3'+c(3)].slice(0,Math.min(4,L.length+1)),pl=P(la,1/6,i),pt=P(ti,1/12,i),pm=P(['m0'],1/50,i);let[b,v]=best(pl),[dt,vt]=best(pt);let s=-Math.log2(pl(e.w))-(i?Math.log2(pt(d)):0)-Math.log2(pm(e.m||''));
  if(i&&dt&&d>dt+.9&&vt>.4)out.push({t:E[i-1].t+(e.t-E[i-1].t)*dt/d,s:-Math.log2(1-.97*vt*Math.min(1,v+.2))-Math.log2(pm('none')),sure:v*vt,none:1,exp:b,sec:e.sec}),see('m0','none',i);
  /* the mind fills the hole: it goes on as if the missing one had been there */
  if(out.length&&out[out.length-1].none){const Q=[...L,b],q=k=>Q.slice(-k).join(''),p2=P(['a0','a1'+q(1),'a2'+q(2)],1/6,i);s=Math.min(s,-Math.log2(Math.max(pl(e.w),p2(e.w)))+2-Math.log2(pm(e.m||'')))}
  out.push({t:e.t,s,sure:i?v*vt:0,exp:b,w:e.w,i,sec:e.sec});for(const k of la)see(k,e.w,i);if(i)for(const k of ti)see(k,d,i);see('m0',e.m||'',i);L.push(e.w)}
 const pl=P(['a0','a1'+L.slice(-1).join(''),'a2'+L.slice(-2).join(''),'a3'+L.slice(-3).join('')].slice(0,Math.min(4,L.length+1)),1/6,E.length);out.next=best(pl);/* a shock needs both: something unlikely, and somebody who was sure */for(const q of out)q.h=q.s*(.12+.88*q.sure);return out}
