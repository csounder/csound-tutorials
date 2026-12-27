/* Save as standalone: one file with the instrument, its faders and presets, the keyboard, the sound files and the Csound engine. It opens with a double-click and needs no internet. */
const ALONE=(()=>{
const b64=async b=>{const u=new Uint8Array(b);let s='';for(let i=0;i<u.length;i+=32768)s+=String.fromCharCode(...u.subarray(i,i+32768));return btoa(s)},zip=async t=>new Response(new Blob([t]).stream().pipeThrough(new CompressionStream('gzip'))).arrayBuffer(),es=s=>String(s).replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'})[c]),js=o=>JSON.stringify(o).replace(/</g,'\\u003c').replace(/\u2028|\u2029/g,' ');
const get=async(u,k='text')=>{const r=await fetch(u);if(!r.ok)throw Error(u.split('/').pop()+' could not be loaded.');return r[k]()};
const engine=async()=>{const m=(await get('midi.js')).match(/const ENG=\[(.*?)\]/)[1].split(',').map(s=>s.trim().replace(/^['"]|['"]$/g,''));for(const u of m)try{return await get(u)}catch{}throw Error('The Csound engine could not be loaded.')};
async function make(o){const SC=o.data.score,D=JSON.parse(JSON.stringify(o.data)),C=Object.fromEntries(o.C.map(c=>[c.ch,c]));
 for(const c of D.ctl){const x=C[c[0]];if(x){c[2]=x.cc;c[3]=+x.v.toFixed(5)}}
 if(o.presets&&Object.keys(o.presets).length)D.factory={'My presets':Object.fromEntries(Object.entries(o.presets).map(([n,p])=>[n.replace(/\*/g,' '),Object.fromEntries(Object.entries(p).map(([k,v])=>[k,v[1]]))])),...D.factory};
 const code=Object.values(D.csd).map(c=>c.classic+c.modern).join('\n');for(const n in D.urls){if(!code.includes(n)){delete D.urls[n];continue}try{D.urls[n]='data:application/octet-stream;base64,'+await b64(await get(D.urls[n],'arrayBuffer'))}catch(e){if((D.need[D.list[0].file]||[]).includes(n))throw e;delete D.urls[n]}}
 D.mem='-app-'+o.id;const[ENG,mj,css]=await Promise.all([engine(),get('midi.js'),get('../app.css')]),[SJ,SC2]=await Promise.all([get('synth.js'),get('synth.css')]),gz=await b64(await zip(ENG)),st=[...document.querySelectorAll('style')].map(s=>s.textContent).join('\n');
 const m=mj.replace(/const ENG=\[.*?\];/,()=>'const ENG=[await self.CSOUND_FILE(),""];').replace(/<\/script/g,'<\\/script'),am=/const ENG=\[await/.test(m)?m.replace('const ENG=[await self.CSOUND_FILE(),""];','').replace('await import(ENG[0]).catch(()=>import(ENG[1]))','await import(await self.CSOUND_FILE())'):m;
 return new Blob([`<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>${es(o.title)}</title><meta name="author" content="${es(o.by)}"><meta name="generator" content="Dr.B's Csound Instrument Library">
<link rel="icon" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 32 32'%3E%3Crect width='32' height='32' rx='7' fill='%231f3bd6'/%3E%3Cpath d='M4 16c3-12 6-12 8 0s5 12 8 0 5-12 8 0' fill='none' stroke='%23ffd21f' stroke-width='3'/%3E%3C/svg%3E">
<style>${(css+'\n'+st).replace(/<\/style/g,'')}
body{margin:0}.apph{display:flex;flex-wrap:wrap;gap:4px 18px;align-items:baseline;padding:18px 0 0}.apph h1{margin:0;font-size:clamp(1.6rem,4vw,2.4rem)}.apph p{margin:0;color:var(--soft)}.cb,.sa,.xp,.xa{display:none}footer p{font-size:14px;color:var(--soft)}.ml{margin-top:14px}
${SC2}
.apph.no{display:none}.w{max-width:1240px}</style></head>
<body><main><div class="w"><div class="apph"><h1>${es(o.title)}</h1><p>${es(o.by)}</p></div><div id="st"><div class="ml stu" id="midilab"></div></div></div></main>
<footer><div class="w"><p>${o.note?es(o.note)+' ':''}Made with Dr.B's Csound Instrument Library, csound-tutorials.netlify.app. The sound is made by Csound 7 in this file. It opens in Chrome, Edge, Firefox and Safari. A MIDI keyboard works in Chrome, Edge and Firefox.</p></div></footer>
<script type="application/octet-stream" id="engine">${gz}<\/script>
<script>try{localStorage.setItem('csound-style',${js(JSON.stringify(o.style))})}catch(e){}
self.CSOUND_FILE=(()=>{let u;return()=>u||(u=(async()=>{const s=atob(document.getElementById('engine').textContent),b=new Uint8Array(s.length);for(let i=0;i<s.length;i++)b[i]=s.charCodeAt(i);const t=await new Response(new Blob([b]).stream().pipeThrough(new DecompressionStream('gzip'))).blob();return URL.createObjectURL(new Blob([t],{type:'text/javascript'}))})())})();
self.MIDI=${js(D)};${SC?`self.MIDI.score=${String(SC).replace(/<\/script/g,'<\\/script')};`:''}<\/script>
<script>${am}<\/script><script>${SJ.replace(/<\/script/g,'<\\/script')}
(()=>{const K='drb-look'+${js(D.mem)},H=document.querySelector('.apph'),o={title:${js(o.title)},by:${js(o.by)},key:K,changed:v=>{H.classList.toggle('no',!!v);q.value=v}};const l=document.createElement('label');l.className='f lk0';l.innerHTML='Panel<select><option value="">Studio</option>'+Object.entries(SYNTH.LOOKS).map(([k,n])=>'<option value="'+k+'">'+n+'</option>').join('')+'</select>';document.querySelector('.ml .top').append(l);const q=l.querySelector('select');q.onchange=()=>{try{localStorage.setItem(K,q.value)}catch(e){}if(q.value)SYNTH.mount(q.value,o);else SYNTH.unmount();o.changed(q.value)};let k=null;try{k=localStorage.getItem(K)}catch(e){}if(k==null)k=${js(o.look||'')};if(k){SYNTH.mount(k,o)}o.changed(k)})()<\/script></body></html>`],{type:'text/html'})}
return{make,name:t=>t.replace(/[^\p{L}\p{N} ._-]+/gu,' ').replace(/\s+/g,' ').trim()+'.html'}})();
