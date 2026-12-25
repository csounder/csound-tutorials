/* My list: the instruments that a visitor wants to keep. It lives in this browser, and in a file that the visitor saves. Nothing is sent anywhere. */
export function mylist({$,$$,es,by,mem,pv,app,load,file,moved,style,mark}){
const KEY='lib-mine',HEART='<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 20.5C5 15.5 2.8 12 2.8 8.600A4.900 4.900 0 0 1 12 6.400a4.900 4.900 0 0 1 9.200 2.200c0 3.400-2.200 6.900-9.200 11.900z"/></svg>';
const clean=x=>{const seen=new Set(),l=[];for(const e of Array.isArray(x)?x:[]){let id=typeof e==='string'?e:e?.id;if(typeof id!=='string')continue;id=moved[id]||id;if(!Object.hasOwn(by,id)||seen.has(id))continue;seen.add(id);l.push({id,note:typeof e?.note==='string'?e.note.slice(0,500):''})}return l};
let my=clean(mem.get(KEY,[])),last=null;
const has=id=>my.some(e=>e.id===id),fresh=()=>{const s=mem.get(KEY,null);if(s)my=clean(s)},keep=()=>{mem.set(KEY,my);paint()};
const heart=id=>`<button type="button" class="ht" data-h="${id}" aria-pressed="${has(id)}" aria-label="${es('Keep '+by[id].t+' in my list')}" title="Keep it in my list">${HEART}</button>`;
function paint(){$$('.ht').forEach(b=>b.setAttribute('aria-pressed',has(b.dataset.h)));$$('[data-hb]').forEach(b=>{const on=has(b.dataset.hb);b.setAttribute('aria-pressed',on);b.lastChild.textContent=on?'In my list':'Add to my list'});const n=$('nav [data-v=mine]');if(n)n.textContent=my.length?`My list (${my.length})`:'My list'}
document.addEventListener('click',e=>{const b=e.target.closest('[data-h],[data-hb]');if(!b)return;const id=b.dataset.h||b.dataset.hb;fresh();my=has(id)?my.filter(x=>x.id!==id):[...my,{id,note:''}];keep()});
addEventListener('storage',e=>{if(e.key!==KEY)return;my=clean(mem.get(KEY,[]));paint();if(location.hash==='#/mine'&&!app.contains(document.activeElement))page()});
/* ---- a ZIP file without compression ---- */
const T=Uint32Array.from({length:256},(_,n)=>{for(let k=0;k<8;k++)n=n&1?0xEDB88320^n>>>1:n>>>1;return n>>>0}),crc=u=>{let c=~0;for(const b of u)c=T[(c^b)&255]^c>>>8;return~c>>>0};
function zip(files){const out=[],dir=[],d=new Date(),dt=(d.getFullYear()-1980)<<9|(d.getMonth()+1)<<5|d.getDate(),tm=d.getHours()<<11|d.getMinutes()<<5|d.getSeconds()>>1;let at=0,ds=0;
 const rec=f=>{const h=new DataView(new ArrayBuffer(f.reduce((a,[n])=>a+n,0)));let p=0;for(const[n,v]of f){n===2?h.setUint16(p,v,true):h.setUint32(p,v,true);p+=n}return new Uint8Array(h.buffer)};
 for(const[name,u]of files){const nm=new TextEncoder().encode(name),c=crc(u),m=[[2,20],[2,0x800],[2,0],[2,tm],[2,dt],[4,c],[4,u.length],[4,u.length],[2,nm.length],[2,0]],h=rec([[4,0x04034b50],...m]);out.push(h,nm,u);
  const q=rec([[4,0x02014b50],[2,20],...m,[2,0],[2,0],[2,0],[4,0],[4,at]]);dir.push(q,nm);ds+=q.length+nm.length;at+=h.length+nm.length+u.length}
 return new Blob([...out,...dir,rec([[4,0x06054b50],[2,0],[2,0],[2,files.length],[2,files.length],[4,ds],[4,at],[2,0]])],{type:'application/zip'})}
const link=id=>`${location.origin}${location.pathname}#/i/${id}`;
const asFile=()=>JSON.stringify({what:"A list from Dr.B's Csound Instrument Library. Open it on the page My list.",version:1,saved:new Date().toISOString().slice(0,10),items:my.map(e=>({id:e.id,title:by[e.id].t,author:by[e.id].by,note:e.note,link:link(e.id)}))},null,1);
const asText=()=>`My list from Dr.B's Csound Instrument Library\r\n${new Date().toISOString().slice(0,10)}\r\n\r\n`+my.map((e,i)=>`${i+1}. ${by[e.id].t}, by ${by[e.id].by}\r\n   ${link(e.id)}${e.note?'\r\n   '+e.note.replace(/\s+/g,' '):''}`).join('\r\n\r\n')+'\r\n';
/* ---- the page ---- */
function page(){const q=new URLSearchParams(location.hash.split('?')[1]||'').get('l');if(q)return shared(clean(q.split(',')));
 const n=my.length;
 app.innerHTML=`<div class="w"><div class="hero"><h1>My list</h1><p>${n?'The instruments that you want to keep. Write a note next to each one, and put them in your own order.':'Nothing here yet. Press the heart next to any instrument and it will be waiting for you on this page.'}</p></div>
 <div class="mb">${n?`<button type="button" class="main" id="mz">Download all the CSDs</button><button type="button" id="ms">Save my list</button><button type="button" id="ml">Copy a link to share</button>`:'<a class="btn" href="#/">Browse the library</a>'}<button type="button" id="mo">Open a saved list</button>${n?'<button type="button" id="mc">Empty the list</button>':''}<button type="button" id="mu"${last?'':' hidden'}>Undo</button><input type="file" id="mf" accept=".json,application/json" hidden></div>
 <p class="msg ui" id="mm" role="status"></p><ul class="li my">${my.map((e,i)=>`<li data-i="${e.id}">${pv(e.id)}<div><h3><a href="#/i/${e.id}">${es(by[e.id].t)}</a></h3><div class="by">${es(by[e.id].by)}</div><p>${es(by[e.id].s)}</p><input type="text" maxlength="500" value="${es(e.note)}" placeholder="My note" aria-label="${es('My note about '+by[e.id].t)}"></div><div class="mv"><button type="button" data-m="-1" aria-label="Move up"${i?'':' disabled'}>&uarr;</button><button type="button" data-m="1" aria-label="Move down"${i<n-1?'':' disabled'}>&darr;</button><button type="button" data-m="0">Remove</button></div></li>`).join('')}</ul>
 <p style="color:var(--soft)">Your list stays in this browser on this computer. Nobody else can see it. To use it somewhere else, or to be safe if you clear your browser, save it as a file and open that file here.</p></div>`;
 const say=(t,er)=>{const m=$('#mm');if(m){m.textContent=t;m.classList.toggle('er',!!er)}},old=()=>last=my.map(e=>({...e})),again=(t,f)=>{keep();page();mark();say(t);f&&$(f)?.focus()};
 const on=(s,f)=>{const b=$(s);if(b)b.onclick=f};
 on('#mo',()=>$('#mf').click());$('#mf').onchange=async e=>{const f=e.target.files[0];if(!f)return;let j;try{if(f.size>2e6)throw 0;j=JSON.parse(await f.text());if(!Array.isArray(j)&&!Array.isArray(j?.items))throw 0}catch{return say('This is not a list from the library. Choose the file that you saved with "Save my list".',1)}
  const raw=Array.isArray(j)?j:j.items,l=clean(raw);fresh();old();let add=0;for(const x of l){const m=my.find(y=>y.id===x.id);if(!m){my.push(x);add++}else if(!m.note)m.note=x.note}const gone=raw.length-l.length;
  again(`${add} added${l.length-add?`, ${l.length-add} ${l.length-add===1?'was':'were'} here already`:''}${gone>0?`, ${gone} could not be found in the library`:''}.`,'#mo')};
 on('#ms',()=>{file('My Csound list.json',new Blob([asFile()],{type:'application/json'}));say('Saved. Open this file on this page whenever you want your list back.')});
 on('#ml',async()=>{const u=`${location.origin}${location.pathname}#/mine?l=${my.map(e=>e.id).join(',')}`;try{await navigator.clipboard.writeText(u);say('Copied. Whoever opens the link sees these instruments, without your notes.')}catch{prompt('Copy this link:',u)}});
 on('#mc',()=>{fresh();old();my=[];again('The list is empty. Press Undo to get it back.','#mu')});
 on('#mu',()=>{if(!last)return;my=last;last=null;again('It is back.','#mo')});
 on('#mz',async()=>{const b=$('#mz'),S=style(),l=my.map(e=>e.id),fs=[],need=new Set(),bad=[],te=new TextEncoder();b.disabled=true;
  for(const[i,id]of l.entries()){say(`Collecting ${i+1} of ${l.length}.`);try{const j=await load(id);fs.push([id+(S==='modern'?'-modern':'')+'.csd',te.encode(j[S])]);j.need.forEach(s=>need.add(s))}catch{bad.push(by[id].t)}}
  for(const s of need){say(`Collecting the sound ${s}.`);try{const r=await fetch('samples/'+encodeURIComponent(s));if(!r.ok)throw 0;fs.push([s,new Uint8Array(await r.arrayBuffer())])}catch{bad.push(s)}}
  if(fs.length){fs.push(['My list.txt',te.encode(asText())],['My Csound list.json',te.encode(asFile())]);file('My Csound instruments.zip',zip(fs))}b.disabled=false;
  say(bad.length?`These could not be loaded: ${bad.join(', ')}.`:`Done: ${l.length} CSD ${l.length===1?'file':'files'} in ${S} style${need.size?`, with ${need.size} sound ${need.size===1?'file':'files'}`:''}.`,bad.length)});
 $('.my').oninput=e=>{const id=e.target.closest('li')?.dataset.i,v=e.target.value;fresh();const m=my.find(x=>x.id===id);if(m){m.note=v;mem.set(KEY,my)}};
 $('.my').onclick=e=>{const b=e.target.closest('[data-m]');if(!b)return;const id=b.closest('li').dataset.i,d=+b.dataset.m;fresh();const i=my.findIndex(x=>x.id===id);if(i<0)return page();
  if(!d){old();my.splice(i,1);return again(`${by[id].t} is no longer in your list.`,'#mu')}const k=i+d;if(k<0||k>=my.length)return;[my[i],my[k]]=[my[k],my[i]];again('');const li=$(`.my li[data-i="${id}"]`);(li.querySelector(`[data-m="${d}"]:not(:disabled)`)||li.querySelector(`[data-m="${-d}"]`)).focus()};
 return{}}
function shared(l){app.innerHTML=`<div class="w"><div class="hero"><h1>A list for you</h1><p>${l.length?`Somebody chose ${l.length===1?'this instrument':`these ${l.length} instruments`} from the library.`:'There is nothing in this list.'}</p></div><div class="mb">${l.length?'<button type="button" class="main" id="ma">Add them to my list</button>':''}<a class="btn" href="#/mine">Go to my list</a></div><ul class="li my">${l.map(({id})=>`<li>${pv(id)}<div><h3><a href="#/i/${id}">${es(by[id].t)}</a></h3><div class="by">${es(by[id].by)}</div><p>${es(by[id].s)}</p></div><div class="mv">${heart(id)}</div></li>`).join('')}</ul></div>`;
 const b=$('#ma');if(b)b.onclick=()=>{fresh();last=my.map(e=>({...e}));for(const x of l)if(!has(x.id))my.push(x);keep();location.hash='#/mine'};return{}}
return{heart,paint,page,button:id=>`<button type="button" data-hb="${id}" class="hb" aria-pressed="${has(id)}">${HEART}<span>${has(id)?'In my list':'Add to my list'}</span></button>`}}
