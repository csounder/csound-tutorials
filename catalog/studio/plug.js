/* The instrument for the AU, VST3 and app shell: instrument.txt (names, values, CC numbers), instrument.csd, panel.html and the sound files */
const PLUG=(()=>{
const es=s=>String(s).replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'})[c]),js=o=>JSON.stringify(o).replace(/</g,'\\u003c').replace(/\u2028|\u2029/g,' '),flat=s=>String(s??'').replace(/&amp;/g,'&').replace(/&lt;/g,'<').replace(/&gt;/g,'>').replace(/&quot;/g,'"').replace(/[\t\r\n]+/g,' ').trim();
const get=async(u,k='text')=>{const r=await fetch(u);if(!r.ok)throw Error(u.split('/').pop()+' could not be loaded.');return r[k]()};
/* what midi.js needs from Csound, answered by the plugin */
const HOST=`self.HOSTVU=[0,0];self.HOST=(()=>{const N={};MIDI.ctl.forEach(c=>{});const S=(...a)=>{try{webkit.messageHandlers.host.postMessage(a)}catch(e){(self.SENT||=[]).push(a)}},held=new Map(),ix=ch=>HOSTP.indexOf(ch);let quiet=0;
const up=()=>{for(const i of held.keys())S('e',i);held.clear()};addEventListener('pointerup',up,true);addEventListener('pointercancel',up,true);let down=0;addEventListener('pointerdown',()=>down=1,true);addEventListener('pointerup',()=>down=0,true);
return{S,chan(ch,v){if(quiet||ch==='learn')return;if(ch.startsWith('cc_')){const i=ix(ch.slice(3));if(i>=0)S('cc',i,v);return}const i=ix(ch);if(i<0)return;if(!held.has(i)){held.set(i,1);S('b',i)}S('p',i,v);if(!down)up()},midi(a,b,c){S('m',a,b,c||0)},silent(f){quiet=1;try{f()}finally{quiet=0}}}})();
self.hostTick=o=>{HOSTVU[0]=o.vu[0];HOSTVU[1]=o.vu[1];const L=self.midiLab;if(!L)return;for(let i=0;i<o.p.length;i+=2){const c=L.C.find(c=>c.ch===HOSTP[o.p[i]]);if(c){c.v=o.p[i+1];L.draw1(c)}}for(let i=0;i<o.k.length;i+=2)document.querySelector('.kb i[data-n="'+o.k[i]+'"]')?.classList.toggle('dn',!!o.k[i+1]);if(o.cc)o.cc.forEach((n,i)=>{const c=L.C.find(c=>c.ch===HOSTP[i]);if(c){c.cc=n;L.draw1(c)}});if(L.learning())for(let i=0;i<o.c.length;i+=2){if(!L.learning())break;L.ccIn(o.c[i],o.c[i+1])}};`;
const POWER=`async function power(){if(run)return;const cs={async setControlChannel(ch,v){HOST.chan(ch,v)},async midiMessage(a,b,c){HOST.midi(a,b,c)}};run={on:1,cs,out:null,an:{frequencyBinCount:1,fftSize:32,getFloatTimeDomainData(b){b.fill(0)},getByteTimeDomainData(b){b.fill(128)},getFloatFrequencyData(b){b.fill(-120)},getByteFrequencyData(b){b.fill(0)}},ac:{get currentTime(){return performance.now()/1000},outputLatency:0,sampleRate:44100,state:'running'}};$('.pw').textContent='Stop';box.dataset.on=1;say('Playing '+cur.title+'.')}\n`;
/* o: {id,title,by,note,data,C,style,look,presets} -> {name: Blob or text} */
async function files(o){const D=JSON.parse(JSON.stringify(o.data)),V=Object.fromEntries(o.C.map(c=>[c.ch,c])),F=D.csd[D.list[0].file],raw=F[o.style]||F.classic,out={};
 for(const c of D.ctl){const x=V[c[0]];if(x){c[2]=x.cc;c[3]=+x.v.toFixed(6)}}
 if(o.presets&&Object.keys(o.presets).length)D.factory={'My presets':Object.fromEntries(Object.entries(o.presets).map(([n,p])=>[n.replace(/\*/g,' '),Object.fromEntries(Object.entries(p).map(([k,v])=>[k,v[1]]))])),...D.factory};
 const has=o.C.filter(c=>raw.includes(`"${c.ch}"`)),rk=c=>/^(x_|s_|t_|e\d_)/.test(c.ch)?1:0;has.sort((a,b)=>rk(a)-rk(b));let csd=raw;for(const c of has)csd=csd.replace(new RegExp(`(chnset[ (]+)[\\d.]+(, *"${c.ch}")`),`$1${+c.v.toFixed(6)}$2`).replace(new RegExp(`(chnset[ (]+)[\\d.]+(, *"cc_${c.ch}")`),`$1${c.cc}$2`);
 csd=csd.replace(/<CsOptions>[\s\S]*?<\/CsOptions>/,'<CsOptions>\n-n -d -m0 -M0\n</CsOptions>').replace(/<CsScore>[\s\S]*<\/CsScore>/,s=>s.replace(/\b36000\b/g,'36000000'));
 out['instrument.csd']=csd;
 const urls=D.urls||{},need=D.need[D.list[0].file]||[];for(const n in urls)if(raw.includes(n))try{out[n]=await(await fetch(urls[n])).blob()}catch(e){if(need.includes(n))throw Error(`The soundfile ${n} could not be loaded.`)}
 const sec={};for(const col of D.groups)for(const[t,l]of col)for(const c of l)sec[c]=flat(t);
 /* the text of a value, from the panel itself */
 const T=c=>{if(c.opts)return c.opts.map(x=>flat(x).replace(/\|/g,'/'));const r=[];for(let i=0;i<=128;i++)r.push(flat(midiLab.text(c,i/128)).replace(/\|/g,'/'));return r};
 out['instrument.txt']=[`id\tcom.richardboulanger.library.${o.id}`,`name\t${flat(o.title)}`,`vendor\t${flat("Dr.B's Csound Instrument Library")}`,'version\t1.0.0',`about\t${flat(`${o.title}, by ${o.by||'an unknown author'}. ${o.note||''}`)}`,'url\thttps://csound-tutorials.netlify.app/library/',...has.map(c=>['p',c.ch,sec[c.ch]||'',flat(c.name),+c.v.toFixed(6),c.opts?.length||0,T(c).join('|'),c.cc].join('\t'))].join('\n')+'\n';
 D.csd={[D.list[0].file]:{classic:raw,modern:raw}};D.urls={};D.mem='-plug-'+o.id;delete D.score;
 let m=await get('midi.js');const css=await get('../app.css'),SJ=await get('synth.js'),SC=await get('synth.css'),st=[...document.querySelectorAll('style')].map(s=>s.textContent).join('\n');
 const a=m.indexOf('async function power('),b=m.indexOf('async function end(');if(a<0||b<a)throw Error('The panel has changed: power() was not found.');
 const sa=m.indexOf('async function stop(',a);m=m.slice(0,a)+POWER+'async function stop(){}\n'+m.slice(b);if(!m.includes('go,halt,'))throw Error('The panel has changed.');
 m=m.replace('go,halt,','go,halt,draw1,learning:()=>!!learn,');
 out['panel.html']=`<!DOCTYPE html><html lang="en"><head><meta charset="utf-8"><title>${es(flat(o.title))}</title><style>${(css+'\n'+st+'\n'+SC).replace(/<\/style/g,'')}
html,body{margin:0;padding:0;background:#101116;overscroll-behavior:none}main{padding:7px 0}.syn{margin:0 6px;box-shadow:none!important}.rock,.pwr>span,.rec,.mi,.midin,.sv,.cb,.sa,.xp,.pw,[data-p=scope],.q-xb,.q-sw,.pex,.pim{display:none!important}.ml.stu:not(.syn-on){margin:0 10px;padding:14px}</style></head>
<body><main><div class="ml stu" id="midilab"></div></main><script>try{localStorage.setItem('csound-style','"classic"')}catch(e){}
self.MIDI=${js(D)};self.HOSTP=${js(has.map(c=>c.ch))};${HOST}<\/script>
<script>${m.replace(/<\/script/g,'<\\/script')}<\/script><script>${SJ.replace(/<\/script/g,'<\\/script')}
(()=>{const K='drb-look-plug-'+${js(o.id)},o={title:${js(flat(o.title))},by:${js(flat(o.by))},key:K,changed:v=>q.value=v};const l=document.createElement('label');l.className='f lk0';l.innerHTML='Panel<select><option value="">Studio</option>'+Object.entries(SYNTH.LOOKS).map(([k,n])=>'<option value="'+k+'">'+n+'</option>').join('')+'</select>';document.querySelector('.ml .top').append(l);const q=l.querySelector('select');q.onchange=()=>{try{localStorage.setItem(K,q.value)}catch(e){}if(q.value)SYNTH.mount(q.value,o);else SYNTH.unmount()};let k=null;try{k=localStorage.getItem(K)}catch(e){}if(k==null)k=${js(o.look||'')};if(k)SYNTH.mount(k,o);q.value=k;midiLab.power();HOST.S('ready')})()<\/script></body></html>`;
 return out}
/* ---- zip: the shell is read entry by entry, so its packed parts, rights and links stay as GitHub made them ---- */
const CT=(()=>{const t=new Uint32Array(256);for(let n=0;n<256;n++){let c=n;for(let k=0;k<8;k++)c=c&1?0xedb88320^(c>>>1):c>>>1;t[n]=c>>>0}return t})(),crc=u=>{let c=~0;for(const b of u)c=CT[(c^b)&255]^(c>>>8);return~c>>>0},E=new TextEncoder,TD=new TextDecoder;
const pass=async(u,S)=>new Uint8Array(await new Response(new Blob([u]).stream().pipeThrough(S)).arrayBuffer());
function read(u){const v=new DataView(u.buffer,u.byteOffset,u.byteLength);let e=u.length-22;while(e>=0&&v.getUint32(e,true)!==0x06054b50)e--;if(e<0)throw Error('The shell of the plugin is damaged.');const n=v.getUint16(e+10,true),L=[];let p=v.getUint32(e+16,true);for(let i=0;i<n;i++){const nl=v.getUint16(p+28,true),xl=v.getUint16(p+30,true),cl=v.getUint16(p+32,true),o=v.getUint32(p+42,true),cs=v.getUint32(p+20,true),d=o+30+v.getUint16(o+26,true)+v.getUint16(o+28,true);L.push({n:TD.decode(u.subarray(p+46,p+46+nl)),m:v.getUint16(p+10,true),crc:v.getUint32(p+16,true),us:v.getUint32(p+24,true),x:v.getUint32(p+38,true),d:u.subarray(d,d+cs)});p+=46+nl+xl+cl}return L}
const text=async e=>TD.decode(e.m?await pass(e.d,new DecompressionStream('deflate-raw')):e.d),file=async(n,b,mode=0o644)=>{const u=typeof b==='string'?E.encode(b):new Uint8Array(await new Blob([b]).arrayBuffer()),z=await pass(u,new CompressionStream('deflate-raw')),k=z.length<u.length;return{n,m:k?8:0,crc:crc(u),us:u.length,x:((0o100000|mode)<<16)>>>0,d:k?z:u}};
function write(L){const P=[],C=[];let o=0;const now=new Date,dt=((now.getFullYear()-1980)<<9|(now.getMonth()+1)<<5|now.getDate())&65535,tm=now.getHours()<<11|now.getMinutes()<<5;for(const e of L){const n=E.encode(e.n),h=new Uint8Array(30+n.length),v=new DataView(h.buffer);v.setUint32(0,0x04034b50,true);v.setUint16(4,20,true);v.setUint16(6,2048,true);v.setUint16(8,e.m,true);v.setUint16(10,tm,true);v.setUint16(12,dt,true);v.setUint32(14,e.crc,true);v.setUint32(18,e.d.length,true);v.setUint32(22,e.us,true);v.setUint16(26,n.length,true);h.set(n,30);const c=new Uint8Array(46+n.length),w=new DataView(c.buffer);w.setUint32(0,0x02014b50,true);w.setUint16(4,0x031e,true);c.set(h.subarray(4,30),6);w.setUint32(38,e.x,true);w.setUint32(42,o,true);c.set(n,46);P.push(h,e.d);C.push(c);o+=h.length+e.d.length}const s=C.reduce((a,c)=>a+c.length,0),z=new Uint8Array(22),y=new DataView(z.buffer);y.setUint32(0,0x06054b50,true);y.setUint16(8,L.length,true);y.setUint16(10,L.length,true);y.setUint32(12,s,true);y.setUint32(16,o,true);return new Blob([...P,...C,z],{type:'application/zip'})}
/* ---- one instrument in the shell ---- */
const code=s=>{let h=2166136261;for(const c of E.encode(s))h=Math.imul(h^c,16777619)>>>0;const A='ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';let r='';for(let i=0;i<4;i++){r+=A[h%62];h=Math.floor(h/62)}return r},clean=t=>flat(t).replace(/[^\p{L}\p{N} ._-]+/gu,' ').replace(/\s+/g,' ').trim().replace(/^\.+/,'')||'Instrument';
const setk=(x,k,v)=>x.replace(new RegExp(`(<key>${k}</key>\\s*<string>)[^<]*(</string>)`,'g'),(_,a,b)=>a+es(v)+b);
const KIND={component:'Audio Unit',vst3:'VST3',app:'app'};
async function pack(o,kinds,say=()=>{}){say('The instrument is being prepared.');const F=await files(o),T=clean(o.title);say('The plugin shell is loading.');const S=read(new Uint8Array(await get('../plugin/shell.zip','arrayBuffer'))),bid='com.richardboulanger.library.'+o.id.replace(/[^\w-]/g,'-').replace(/_/g,'-'),dir=T+' for Mac/',L=[];
 for(const k of kinds){const b=S.filter(e=>e.n.split('/')[0].endsWith('.'+k)&&!e.n.includes('_CodeSignature/'));if(!b.length)throw Error(`The shell has no ${KIND[k]}.`);const top=b[0].n.split('/')[0];
  for(const e of b){const n=dir+T+'.'+k+e.n.slice(top.length);if(e.n===top+'/Contents/Info.plist'){let x=await text(e);x=setk(x,'CFBundleIdentifier',bid+'.'+k);x=setk(x,'CFBundleName',T);x=setk(x,'name',"DrB Csound: "+T);x=setk(x,'description',`${flat(o.title)}, by ${flat(o.by)||'an unknown author'}`);x=setk(x,'subtype',code(o.id));L.push(await file(n,x))}else L.push({...e,n})}
  const r=dir+T+'.'+k+'/Contents/Resources/';for(const f in F)L.push(await file(r+'Instrument/'+f,F[f]))}
 L.push(await file(dir+'Install.command',INSTALL,0o755),await file(dir+'READ ME FIRST.txt',README(T,flat(o.by),kinds)));return write(L)}
const INSTALL=`#!/bin/bash
# Signs the plugins in this folder on your own Mac (an "ad hoc" signature) and puts them where music programs look for them.
cd "$(dirname "$0")" || exit 1
C="$HOME/Library/Audio/Plug-Ins/Components"; V="$HOME/Library/Audio/Plug-Ins/VST3"; A="$HOME/Applications"; ok=1
put(){ # file, folder
  [ -e "$1" ] || return
  mkdir -p "$2"; rm -rf "$2/$(basename "$1")"; cp -R "$1" "$2/" || { ok=0; return; }
  xattr -cr "$2/$(basename "$1")"
  if codesign --force --deep --sign - "$2/$(basename "$1")" 2>/tmp/drb-sign.txt; then echo "Installed and signed: $2/$(basename "$1")"; else cat /tmp/drb-sign.txt; ok=0; fi
}
echo; for f in *.component; do put "$f" "$C"; done; for f in *.vst3; do put "$f" "$V"; done; for f in *.app; do put "$f" "$A"; done
killall -9 AudioComponentRegistrar 2>/dev/null
echo; if [ $ok = 1 ]; then echo "Done. Start your music program again. If it does not show the plugin, let it scan its plugins again."; else echo "Something went wrong. The lines above say what."; fi; echo
`;
const README=(t,by,k)=>`${t}${by?', by '+by:''}
Made with Dr.B's Csound Instrument Library, csound-tutorials.netlify.app

INSTALL IT (one minute)

1. Open the program Terminal (press Command and Space, type Terminal, press Return).
2. Type the word bash and a space. Do not press Return yet.
3. Drag the file Install.command from this folder into the Terminal window.
4. Press Return.

${k.includes('component')?'The Audio Unit goes to your Library folder, Audio/Plug-Ins/Components (Logic, GarageBand, Live, MainStage).\n':''}${k.includes('vst3')?'The VST3 goes to your Library folder, Audio/Plug-Ins/VST3 (Live, Cubase, Reaper, Bitwig, Studio One).\n':''}${k.includes('app')?'The app goes to the folder Applications in your home folder. It has its audio and MIDI settings in the first menu.\n':''}Then start your music program again. In Live, turn on Audio Units and VST3 in Settings, Plug-Ins, and press Rescan.

WHAT THE INSTALLER DOES

A Mac runs only programs that are signed. This plugin was put together in your browser, so nobody has signed it yet. The installer signs it on your own Mac with an ad hoc signature. That costs nothing and needs no Apple account.

THE SAME BY HAND

Copy the files into the folders above. Then type these lines in Terminal, with your own path in place of the example:

xattr -cr ~/Library/Audio/Plug-Ins/Components/"${t}.component"
codesign --force --deep --sign - ~/Library/Audio/Plug-Ins/Components/"${t}.component"

GIVE IT TO A FRIEND

Send the whole folder as you downloaded it. Your friend runs Install.command too, because a Mac blocks a downloaded plugin that has no signature from Apple's program. To sell a plugin or to give it to many people without these steps, you need an Apple Developer ID and Apple's notarization.

THE LICENSES

The plugin has Csound and libsndfile inside. Both are free software under the LGPL 2.1. The source of the plugin and the steps to build it again are at github.com/csounder/csound-tutorials, in the folder plugin-shell. The instrument belongs to its author.
VST is a trademark of Steinberg Media Technologies GmbH.
`;
return{files,pack,clean}})();
