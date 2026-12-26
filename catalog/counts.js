/* How often an instrument was played or kept. The library sends only the name of the instrument, and only once a day from one browser. */
export function counts({mem,by,online}){
const API='https://csound-tutorials.netlify.app/api/library-counts',C={},N=n=>n.toLocaleString('en-US');let chain=Promise.resolve();
const ready=fetch(API,{signal:AbortSignal.timeout(6000)}).then(r=>r.ok?r.json():{}).catch(()=>({})).then(j=>{for(const[i,v]of Object.entries(j))if(Object.hasOwn(by,i)&&Array.isArray(v))C[i]=[(C[i]?.[0]||0)+(+v[0]||0),(C[i]?.[1]||0)+(+v[1]||0)]});
const quiet=()=>!online||navigator.doNotTrack==='1'||navigator.globalPrivacyControl;
const send=(id,k)=>{if(/^own-/.test(id))return;const c=C[id]||=[0,0];if(k==='p')c[0]++;else c[1]=Math.max(0,c[1]+(k==='h'?1:-1));chain=chain.then(()=>fetch(API,{method:'POST',keepalive:true,body:JSON.stringify({id,k})})).catch(()=>{})};
const day=()=>new Date().toISOString().slice(0,10);
return{ready,of:id=>C[id]||[0,0],
 played(id){if(quiet()||!by[id])return;const d=day(),m=mem.get('lib-played',{}),l=m?.d===d&&Array.isArray(m.l)?m.l:[];if(l.includes(id))return;mem.set('lib-played',{d,l:[...l,id]});send(id,'p')},
 heart(id,on){if(quiet())return;const l=mem.get('lib-hearts',[]),s=Array.isArray(l)?l:[];if(on===s.includes(id))return;mem.set('lib-hearts',on?[...s,id]:s.filter(x=>x!==id));send(id,on?'h':'u')},
 line(id){const[p,h]=C[id]||[0,0];return[p?`Played ${p===1?'once':N(p)+' times'}`:'',h?`${h===1?'1 person keeps':N(h)+' people keep'} it`:''].filter(Boolean).join('. ')}}}
