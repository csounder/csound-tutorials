/*ICON*/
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
async function files(o){const D=JSON.parse(JSON.stringify(o.data)),V=Object.fromEntries(o.C.map(c=>[c.ch,c])),F=D.csd[D.list[0].file],fx=D.fx,raw=(self.midiLab?.bigCsd||(x=>x))((fx?STU.fxLive:x=>x)(F[o.style]||F.classic)),out={};if(fx){D.ctl=D.ctl.filter(c=>c[0]!=='x_sr');D.groups=D.groups.map(G=>G.map(([t,l])=>[t,l.filter(c=>c!=='x_sr')]));}
 if(D.big)D.big=Object.fromEntries(o.C.filter(c=>c.m).map(c=>[c.ch,c.m]));for(const c of D.ctl){const x=V[c[0]];if(x){c[2]=x.cc;c[3]=+x.v.toFixed(6)}}
 if(o.presets&&Object.keys(o.presets).length)D.factory={'My presets':Object.fromEntries(Object.entries(o.presets).map(([n,p])=>[n.replace(/\*/g,' '),Object.fromEntries(Object.entries(p).map(([k,v])=>[k,v[1]]))])),...D.factory};
 const has=o.C.filter(c=>!(fx&&c.ch==='x_sr')&&raw.includes(`"${c.ch}"`)),rk=c=>/^(x_|s_|t_|e\d_)/.test(c.ch)?1:0;
 /* Live lists the parameters of a plugin by itself when there are 64 or fewer, so the host gets the first 64 (an instrument: 61, because sustain, aftertouch and pitch bend are parameters in a VST3): the faders of the instrument, then the rack in this order. The panel has all of them */
 const RP=(fx?'x_mx x_on x_in x_vo x_lc x_hc x_wi x_pa':'s_mc x_vo x_fc x_fq x_rm x_dm x_cm x_dr x_pa s_at s_de s_su s_re s_gl s_mo t_tu t_vi t_vr x_dt x_df x_rs x_ft x_lo x_mi x_hi x_cr x_cd x_dc x_rc').split(' '),rp=c=>{const i=RP.indexOf(c.ch);return i<0?99:i},sw=c=>fx&&/^(u\d+p0|[ow]_\d+)$/.test(c.ch)?0:1,own=has.filter(c=>!rk(c)).sort((a,b)=>sw(a)-sw(b)),rack=has.filter(rk).sort((a,b)=>rp(a)-rp(b)),LIM=fx?64:61,room=has.length>LIM?Math.min(own.length,LIM-8):own.length;has.splice(0,has.length,...own.slice(0,room),...rack.slice(0,Math.max(0,LIM-room)),...own.slice(room),...rack.slice(Math.max(0,LIM-room)));has.sort((a,b)=>(b.ch==='s_mc')-(a.ch==='s_mc'));let csd=raw;for(const c of has)csd=csd.replace(new RegExp(`(chnset[ (]+)[\\d.]+(, *"${c.ch}")`),`$1${+c.v.toFixed(6)}$2`).replace(new RegExp(`(chnset[ (]+)[\\d.]+(, *"cc_${c.ch}")`),`$1${c.cc}$2`);
 csd=csd.replace(/<CsOptions>[\s\S]*?<\/CsOptions>/,'<CsOptions>\n-n -d -m0 -M0\n</CsOptions>').replace(/<CsScore>[\s\S]*<\/CsScore>/,s=>s.replace(/\b36000\b/g,'36000000')).replace(/^(kp3 +init +)36000\b/gm,'$136000000').replace('iheld == 1 ? 36000 :','iheld == 1 ? 36000000 :');
 out['instrument.csd']=csd;
 const urls=D.urls||{},need=D.need[D.list[0].file]||[];for(const n in urls)if(raw.includes(n))try{out[n]=await(await fetch(urls[n])).blob()}catch(e){if(need.includes(n))throw Error(`The soundfile ${n} could not be loaded.`)}
 const sec={};for(const col of D.groups)for(const[t,l]of col)for(const c of l)sec[c]=flat(t);
 /* the text of a value, from the panel itself */
 const T=c=>{if(c.opts)return c.opts.map(x=>flat(x).replace(/\|/g,'/'));const r=[];for(let i=0;i<=128;i++)r.push(flat(midiLab.text(c,i/128)).replace(/\|/g,'/'));return r};
 out['instrument.txt']=[`id\tcom.richardboulanger.library.${o.id}${fx&&!o.lib?'-fx':''}`,`name\t${named(flat(o.title),fx)}`,...(fx?['kind\tfx']:[]),'vendor\tCsound','version\t1.0.0',`about\t${flat(`${o.title}, by ${o.by||'an unknown author'}. ${o.note||''}`)}`,'url\thttps://csound-tutorials.netlify.app/library/',...has.map(c=>['p',c.ch,sec[c.ch]||'',flat(c.name),+c.v.toFixed(6),c.opts?.length||0,T(c).join('|'),c.cc].join('\t'))].join('\n')+'\n';
 /* the shell takes sound files only by their endings: a font travels under a second ending. sfload does not look at it */
 for(const n of Object.keys(out))if(/\.sf2$/i.test(n)){out[n+'.wav']=out[n];delete out[n];out['instrument.csd']=out['instrument.csd'].split('"'+n+'"').join('"'+n+'.wav"')}
 D.csd={[D.list[0].file]:{classic:raw,modern:raw}};D.urls={};D.mem='-plug-'+o.id;delete D.score;
 let m=await get('midi.js');const css=await get('../app.css'),SJ=await get('synth.js'),SC=await get('synth.css'),st=[...document.querySelectorAll('style')].map(s=>s.textContent).join('\n');
 const a=m.indexOf('async function power('),b=m.indexOf('async function end(');if(a<0||b<a)throw Error('The panel has changed: power() was not found.');
 const sa=m.indexOf('async function stop(',a);m=m.slice(0,a)+POWER+'async function stop(){}\n'+m.slice(b);if(!m.includes('go,halt,'))throw Error('The panel has changed.');
 m=m.replace('go,halt,','go,halt,draw1,learning:()=>!!learn,');
 out['panel.html']=`<!DOCTYPE html><html lang="en"><head><meta charset="utf-8"><title>${es(flat(o.title))}</title><style>${(css+'\n'+st+'\n'+SC).replace(/<\/style/g,'')}
html,body{margin:0;padding:0;background:#101116;overscroll-behavior:none}main{padding:7px 0}.syn{margin:0 6px;box-shadow:none!important}.rock,.pwr>span,.rec,.mi,.midin,.sv,.cb,.sa,.xp,.xa,.pw,[data-p=scope],.q-xb,.q-sw,.pex,.pim{display:none!important}.ml.stu:not(.syn-on){margin:0 10px;padding:14px}</style></head>
<body><main><div class="ml stu${fx?" fxm":""}" id="midilab"></div></main><script>try{localStorage.setItem('csound-style','"classic"')}catch(e){}
self.MIDI=${js(D)};self.HOSTP=${js(has.map(c=>c.ch))};${HOST}<\/script>
<script>${m.replace(/<\/script/g,'<\\/script')}<\/script><script>${SJ.replace(/<\/script/g,'<\\/script')}
(()=>{const K='drb-look-plug-'+${js(o.id)},o={title:${js(flat(o.title))},by:${js(flat(o.by))},key:K,changed:v=>q.value=v};const l=document.createElement('label');l.className='f lk0';l.innerHTML='Panel<select><option value="">Studio</option>'+Object.entries(SYNTH.LOOKS).map(([k,n])=>'<option value="'+k+'">'+n+'</option>').join('')+'</select>';document.querySelector('.ml .top').append(l);const q=l.querySelector('select');q.onchange=()=>{try{localStorage.setItem(K,q.value)}catch(e){}if(q.value)SYNTH.mount(q.value,o);else SYNTH.unmount()};let k=null;try{k=localStorage.getItem(K)}catch(e){}if(k==null)k=${js(o.look||'')};if(k)SYNTH.mount(k,o);q.value=k;midiLab.power();HOST.S('ready')})()<\/script></body></html>`;
 return out}
/* ---- the download: only the instrument, no program. Chrome holds back a ZIP file with unsigned programs in it. install.sh gets the shell, puts the instrument into it, signs it and installs it ---- */
const CT=(()=>{const t=new Uint32Array(256);for(let n=0;n<256;n++){let c=n;for(let k=0;k<8;k++)c=c&1?0xedb88320^(c>>>1):c>>>1;t[n]=c>>>0}return t})(),crc=u=>{let c=~0;for(const b of u)c=CT[(c^b)&255]^(c>>>8);return~c>>>0},E=new TextEncoder;
const file=async(n,b)=>{const u=typeof b==='string'?E.encode(b):new Uint8Array(await new Blob([b]).arrayBuffer()),z=new Uint8Array(await new Response(new Blob([u]).stream().pipeThrough(new CompressionStream('deflate-raw'))).arrayBuffer()),k=z.length<u.length;return{n,m:k?8:0,crc:crc(u),us:u.length,x:(0o100644<<16)>>>0,d:k?z:u}};
function write(L){const P=[],C=[];let o=0;const now=new Date,dt=((now.getFullYear()-1980)<<9|(now.getMonth()+1)<<5|now.getDate())&65535,tm=now.getHours()<<11|now.getMinutes()<<5|now.getSeconds()>>1;for(const e of L){const n=E.encode(e.n),h=new Uint8Array(30+n.length),v=new DataView(h.buffer);v.setUint32(0,0x04034b50,true);v.setUint16(4,20,true);v.setUint16(6,2048,true);v.setUint16(8,e.m,true);v.setUint16(10,tm,true);v.setUint16(12,dt,true);v.setUint32(14,e.crc,true);v.setUint32(18,e.d.length,true);v.setUint32(22,e.us,true);v.setUint16(26,n.length,true);h.set(n,30);const c=new Uint8Array(46+n.length),w=new DataView(c.buffer);w.setUint32(0,0x02014b50,true);w.setUint16(4,0x031e,true);c.set(h.subarray(4,30),6);w.setUint32(38,e.x,true);w.setUint32(42,o,true);c.set(n,46);P.push(h,e.d);C.push(c);o+=h.length+e.d.length}const s=C.reduce((a,c)=>a+c.length,0),z=new Uint8Array(22),y=new DataView(z.buffer);y.setUint32(0,0x06054b50,true);y.setUint16(8,L.length,true);y.setUint16(10,L.length,true);y.setUint32(12,s,true);y.setUint32(16,o,true);return new Blob([...P,...C,z],{type:'application/zip'})}
/* all of them stand together in every list, and everybody sees what they are (Dr. B, December 31, 2026) */
const named=(t,fx)=>(fx?'Csound FX - ':'Csound - ')+String(t).replace(/^Csound( FX)? - /,'');
const code=s=>{let h=2166136261;for(const c of E.encode(s))h=Math.imul(h^c,16777619)>>>0;const A='ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';let r='';for(let i=0;i<4;i++){r+=A[h%62];h=Math.floor(h/62)}return r},clean=t=>flat(t).replace(/[^\p{L}\p{N} ._-]+/gu,' ').replace(/\s+/g,' ').trim().replace(/^\.+/,'')||'Instrument';
const base=()=>new URL('../plugin',location.href).href,line=()=>`curl -fsSL ${base()}/install.sh | bash -s ${base()}`,fname=(t,app)=>`${clean(t)} DrB ${app?'app':'plugin'}`;
/* the icon for the Finder and the Dock. Without it, the instrument still works */
const badge=async o=>{try{return typeof ICON==='undefined'?null:await ICON.icns(await ICON.draw(o))}catch(e){console.warn(e);return null}};
async function pack(o,kinds,say=()=>{}){say('The instrument is being prepared.');const F=await files(o),fx=o.data.fx,T=named(clean(o.title),fx),app=kinds.includes('app'),dir=fname(T,app)+'/',L=[];
 const IC=await badge({id:o.id,title:o.title,csd:F['instrument.csd'],url:o.mp3});if(IC)L.push(await file(dir+'icon.icns',IC));L.push(await file(dir+'drb.txt',[`name\t${T}`,`id\tcom.richardboulanger.library.${o.id.replace(/[^\w-]|_/g,'-')}${fx?'-fx':''}`,`subtype\t${code(o.id+(fx?'-fx':''))}`,...(fx?['kind\tfx']:[]),`about\t${flat(o.title)}, by ${flat(o.by)||'an unknown author'}`,...kinds.map(k=>'make\t'+k)].join('\n')+'\n'),await file(dir+'READ ME FIRST.txt',README(T,flat(o.by),app,fx)));for(const f in F)L.push(await file(dir+'Instrument/'+f,F[f]));return write(L)}
/* an instrument that brings its own panel: F has instrument.csd, instrument.txt, panel.html and its sound files */
async function pack2(o,F,kinds){const T=named(clean(o.title)),app=kinds.includes('app'),dir=fname(T,app)+'/',L=[],IC=await badge({id:o.id,title:o.title,csd:F['instrument.csd'],...o.skin});if(IC)L.push(await file(dir+'icon.icns',IC));L.push(await file(dir+'drb.txt',[`name\t${T}`,`id\tcom.richardboulanger.library.${o.id}`,`subtype\t${code(o.id)}`,`about\t${flat(o.about)}`,...kinds.map(k=>'make\t'+k)].join('\n')+'\n'),await file(dir+'READ ME FIRST.txt',README(T,flat(o.by),app)));for(const f in F)L.push(await file(dir+'Instrument/'+f,F[f]));return write(L)}
const line2=b=>`curl -fsSL ${new URL(b,location.href).href}/install.sh | bash -s ${new URL(b,location.href).href}`;
const README=(t,by,app,fx)=>`${t}${by?', by '+by:''}
Made with Dr.B's Csound Instrument Library, csound-tutorials.netlify.app

INSTALL IT ON YOUR MAC (one minute)

1. Leave this download in your Downloads folder.
2. Open the program Terminal (press Command and Space, type Terminal, press Return).
3. Copy the next line, paste it into Terminal, and press Return:

${line()}

If your Mac asks whether Terminal may open your Downloads folder, choose Allow.

${app?'The app goes to your Applications folder and opens at once. It has its audio and MIDI settings in the first menu.':'The Audio Unit goes to your Library folder, Audio/Plug-Ins/Components (Logic, GarageBand, MainStage, Live, Reaper).\nThe VST3 goes to your Library folder, Audio/Plug-Ins/VST3/Csound (Live, Reaper, Cubase, Bitwig, Studio One).\nThen start your music program again. In Live, turn on Audio Units and VST3 in Settings, Plug-Ins, and press Rescan.\n\nWHERE IS IT?\nIt is called: '+t+'\nAll plugins from this Library begin with the word Csound, so they stand together in every list.\nLive: Plug-Ins, then Audio Units or VST3, then Csound. Logic: Csound in the list of the makers.'+(fx?'\n\nThis is an effect. Put it on an audio track, on a return track or behind an instrument.\nReaper: press FX on the track. Logic: Audio FX, Audio Units, Csound. Audacity: open Plugin Manager in the menu Effect or Tools, turn it on, and choose it for the track.':'')}

WHAT THE LINE DOES

It takes the newest instrument from your Downloads folder, gets the plugin shell with Csound inside from the site of the Library, puts the instrument into it, and signs it on your own Mac with an ad hoc signature. That costs nothing and needs no Apple account.

THE SIGNATURE BY HAND

If your Mac ever refuses the ${app?'app':'plugin'}, type these two lines, with the path of the file:

xattr -cr ${app?`/Applications/"${t}.app"`:`~/Library/Audio/Plug-Ins/Components/"${t}.component"`}
codesign --force --deep --sign - ${app?`/Applications/"${t}.app"`:`~/Library/Audio/Plug-Ins/Components/"${t}.component"`}

GIVE IT TO A FRIEND

Send this download, not the finished ${app?'app':'plugin'}. Your friend puts it into the Downloads folder and does the same three steps.

THE LICENSES

The ${app?'app':'plugin'} has Csound and libsndfile inside. Both are free software under the LGPL 2.1. The source and the steps to build it again are at github.com/csounder/csound-tutorials, in the folder plugin-shell. The instrument belongs to its author.
VST is a trademark of Steinberg Media Technologies GmbH.
`;
return{files,pack,pack2,clean,named,line,line2,fname}})();
