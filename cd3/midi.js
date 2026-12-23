/* The MIDI instruments of a Csound Book chapter: keyboard, controllers, displays, recorder. Needs window.MIDI (midi-data.js). */
(()=>{
const box=document.getElementById('midilab');if(!box||!self.MIDI)return;
const D=self.MIDI,$=(q,r=box)=>r.querySelector(q),$$=(q,r=box)=>[...r.querySelectorAll(q)];
const C=D.ctl.map(([ch,name,cc,v])=>({ch,name,cc,v,d:v,dcc:cc})),by=Object.fromEntries(C.map(c=>[c.ch,c]));
const mem={get(k){try{return JSON.parse(localStorage.getItem(k))}catch{return null}},set(k,v){try{localStorage.setItem(k,JSON.stringify(v))}catch{}}};
const ccs=mem.get('csound-midi-cc');if(ccs)C.forEach(c=>{if(ccs[c.ch]>=0)c.cc=ccs[c.ch]});
const pct=v=>Math.round(v*100)+'%',show={cutoff:v=>{const f=40*2**(v*8.9);return f<1000?Math.round(f)+' Hz':(f/1000).toFixed(1)+' kHz'},pan:v=>Math.abs(v-.5)<.01?'center':(v<.5?'L ':'R ')+Math.round(Math.abs(v-.5)*200),delaytime:v=>Math.round((.02+v*1.2)*1000)+' ms'};
const G=[[['Moog filter',['cutoff','feedback']],['Output',['volume','pan']]],[['Chorus',['chorussend']],['Reverb',['reverbsend','reverbtime']]],[['Delay',['delaysend','delaytime','delayfb']]]];
const SH={cutoff:'Cutoff',feedback:'Feedback',volume:'Volume',pan:'Pan',chorussend:'Send',reverbsend:'Send',reverbtime:'Time',delaysend:'Send',delaytime:'Time',delayfb:'Feedback'};
box.innerHTML=`<div class="top"><button class="pw">Start</button><label class="f">Instrument<select class="ins">${D.list.map(v=>`<option value="${v.file}">${v.id} ${v.title}</option>`).join('')}</select></label><label class="f">MIDI keyboard<select class="inp"><option value="">Computer keys and mouse</option></select></label><button class="rec" disabled>Record audio</button><button class="sv">Save CSD</button><button class="cb">Save for Cabbage</button></div>
<div class="scr"><div><span>Waveform</span><canvas class="wf"></canvas></div><div><span>Spectrum, 40 Hz to 16 kHz</span><canvas class="sp"></canvas></div></div>
<div class="ct">${G.map(G=>'<div>'+G.map(([g,l])=>`<fieldset><legend>${g}</legend>${l.map(c=>`<div class="k" data-c="${c}"><span>${SH[c]}</span><input type="range" min="0" max="1" step=".001" aria-label="${g} ${SH[c]}"><output></output><button title="MIDI learn: click, then move a knob or slider on your keyboard"></button></div>`).join('')}</fieldset>`).join('')+'</div>').join('')}</div>
<div class="ps"><label class="f">Presets<select class="pr"></select></label><label class="f">Name<input class="nm2" type="text" maxlength="40" placeholder="My keyboard" autocomplete="off"></label><button class="psv">Save preset</button><button class="pdl" disabled>Delete</button><button class="pex">Export all</button><button class="pim">Import</button><input class="pfi" type="file" accept=".json,application/json" hidden></div>
<div class="kb" role="application" aria-label="Piano keyboard. Play with the mouse, or with the letters of the computer keyboard."></div>
<div class="ks"><button class="od" aria-label="One octave down">Octave −</button><button class="ou" aria-label="One octave up">Octave +</button><button class="pn">All notes off</button><button class="rc">Reset the CCs</button><p>Play the lower octave with Z S X D C V G B H N J M and the upper one with Q 2 W 3 E R 5 T 6 Y 7 U. The [ and ] keys change the octave. Play near the front of a key for a louder note.</p></div>
<p class="msg" role="status">Press Start, then play.</p><div class="sq"></div><details class="cd"><summary>The complete code (you can change it)</summary><textarea spellcheck="false" autocapitalize="off" autocorrect="off" wrap="off" aria-label="Code of the MIDI instrument"></textarea><div class="ks" style="margin-top:8px"><button class="ap">Run my changes</button><button class="rv">Back to the original</button></div></details><details><summary>Csound console</summary><pre class="lg"></pre></details>`;
const say=(t,e)=>{const m=$('.msg');m.textContent=t;m.classList.toggle('er',!!e)};
/* ---- the code, with your settings written into it ---- */
let cur=D.list[0],text=null,run=null,learn=null,oct=0;
const style=()=>document.body.classList.contains('mdrn')?'modern':'classic',src=()=>text??D.csd[cur.file][style()];
const bake=s=>{for(const c of C){s=s.replace(new RegExp(`(chnset[ (]+)[\\d.]+(, *"${c.ch}")`),`$1${+c.v.toFixed(3)}$2`).replace(new RegExp(`(chnset[ (]+)[\\d.]+(, *"cc_${c.ch}")`),`$1${c.cc}$2`)}return s};
const fill=()=>{$('textarea').value=bake(src())};
const file=(name,data,type)=>{const a=document.createElement('a');a.href=URL.createObjectURL(new Blob([data],{type}));a.download=name;a.click();setTimeout(()=>URL.revokeObjectURL(a.href),9000)};
/* ---- controllers ---- */
const put=(ch,v)=>run?.cs?.setControlChannel(ch,v).catch(()=>{});
function draw1(c){const k=$(`.k[data-c=${c.ch}]`),i=$('input',k);if(+i.value!==c.v)i.value=c.v;$('output',k).textContent=(show[c.ch]||pct)(c.v);const b=$('button',k);b.textContent=learn===c?'Move it…':'CC '+c.cc;b.classList.toggle('w',learn===c)}
C.forEach(c=>{const k=$(`.k[data-c=${c.ch}]`);$('input',k).oninput=e=>{c.v=+e.target.value;recCC(c.cc,Math.round(c.v*127));put(c.ch,c.v);draw1(c)};$('input',k).ondblclick=()=>{c.v=c.d;put(c.ch,c.v);draw1(c)};
 $('button',k).onclick=()=>{const o=learn;learn=o===c?null:c;if(o)draw1(o);draw1(c);put('learn',learn?C.indexOf(c)+2:1);say(learn?`Move a knob or slider on your MIDI keyboard to control ${c.name.toLowerCase()}. Click again to cancel.`:'')};draw1(c)});
$('.rc').onclick=()=>{C.forEach(c=>{c.cc=c.dcc;put('cc_'+c.ch,c.cc);draw1(c)});mem.set('csound-midi-cc',null);mem.set('csound-midi-last','');say('The CC numbers are the defaults again: 1, 10 and 21 to 28.')};
function ccIn(n,v){if(learn){const c=learn;learn=null;C.forEach(x=>{if(x!==c&&x.cc===n){x.cc=c.cc;put('cc_'+x.ch,x.cc);draw1(x)}});c.cc=n;put('cc_'+c.ch,n);put('learn',1);mem.set('csound-midi-cc',Object.fromEntries(C.map(x=>[x.ch,x.cc])));mem.set('csound-midi-last','');say(`${c.name} is now on CC ${n}. Save a preset to keep this setup.`)}
 C.forEach(c=>{if(c.cc===n){c.v=v/127;draw1(c)}})}
/* ---- presets: the CC numbers and the positions of all ten controls, for every chapter of this site ---- */
const PK='csound-midi-presets',P=()=>mem.get(PK)||{},pr=$('.pr'),nm=$('.nm2');let asked=0;
function plist(sel=''){const p=P();pr.innerHTML='<option value="">Default (CC 1, 10, 21 to 28)</option>';Object.keys(p).sort((a,b)=>a.localeCompare(b)).forEach(k=>{const o=document.createElement('option');o.value=o.textContent=k;pr.append(o)});pr.value=k0(p,sel);nm.value=pr.value;$('.pdl').disabled=!pr.value;$('.pdl').textContent='Delete';asked=0}
const k0=(p,k)=>k&&p[k]?k:'';
function pset(x){C.forEach(c=>{const q=x?.[c.ch]||[c.dcc,c.d];if(q[0]>=0&&q[0]<128)c.cc=q[0]|0;if(q[1]>=0&&q[1]<=1)c.v=+q[1];put(c.ch,c.v);put('cc_'+c.ch,c.cc);draw1(c)});mem.set('csound-midi-cc',Object.fromEntries(C.map(c=>[c.ch,c.cc])))}
pr.onchange=()=>{const k=pr.value;pset(P()[k]);plist(k);mem.set('csound-midi-last',k);say(k?`Preset ${k}: its CC numbers and settings are on.`:'The default CC numbers and settings are on.')};
$('.psv').onclick=()=>{const k=nm.value.trim();if(!k){nm.focus();return say('Type a name for the preset first, such as the name of your keyboard.',1)}const p=P(),old=!!p[k];p[k]=Object.fromEntries(C.map(c=>[c.ch,[c.cc,+c.v.toFixed(3)]]));mem.set(PK,p);if(!P()[k])return say('This browser does not let the page save presets. Try a normal window, not a private one.',1);plist(k);mem.set('csound-midi-last',k);say(`${old?'Updated':'Saved'} the preset ${k}. You can use it in every chapter.`)};
nm.onkeydown=e=>{if(e.key==='Enter')$('.psv').click()};
$('.pdl').onclick=()=>{const k=pr.value,b=$('.pdl');if(!k)return;if(!asked){asked=1;b.textContent='Really delete?';setTimeout(()=>{if(asked){asked=0;b.textContent='Delete'}},4000);return}const p=P();delete p[k];mem.set(PK,p);plist();say(`Deleted the preset ${k}. The controls stay as they are.`)};
$('.pex').onclick=()=>{const n=Object.keys(P()).length;if(!n)return say('There are no presets to export yet.',1);file('csound-midi-presets.json',JSON.stringify(P(),null,1),'application/json');say(`Exported ${n} preset${n>1?'s':''}. Import the file on another computer or in another browser.`)};
$('.pim').onclick=()=>$('.pfi').click();
$('.pfi').onchange=async e=>{const f=e.target.files[0];e.target.value='';if(!f)return;try{const x=JSON.parse(await f.text()),p=P();let n=0;for(const k in x){const q={};for(const c of C){const v=x[k]?.[c.ch];if(Array.isArray(v)&&v[0]>=0&&v[0]<128&&v[1]>=0&&v[1]<=1)q[c.ch]=[v[0]|0,+v[1]]}if(Object.keys(q).length){p[k.slice(0,40)]=q;n++}}if(!n)throw 0;mem.set(PK,p);plist();say(`Imported ${n} preset${n>1?'s':''}.`)}catch{say('That file has no presets in it.',1)}};
plist(mem.get('csound-midi-last')||'');if(pr.value)pset(P()[pr.value]);
/* ---- notes ---- */
const held=new Map();
const midi=(a,b,c)=>run?.on&&run.cs.midiMessage(a,b,c).catch(()=>{});
const key=n=>$(`.kb i[data-n="${n}"]`);
function on(n,v,who){if(n<0||n>127)return;if(!run){power().then(()=>held.has(who)&&midi(144,n,v))}held.set(who,n);key(n)?.classList.add('dn');midi(144,n,v);recOn(who,n,v)}
function off(who){const n=held.get(who);if(n==null)return;held.delete(who);recOff(who);if(![...held.values()].includes(n)){key(n)?.classList.remove('dn');midi(128,n,0)}}
const panic=()=>{halt();[...held.keys()].forEach(off);midi(176,123,0);for(let n=0;n<128;n++)midi(128,n,0)};$('.pn').onclick=panic;
const kb=$('.kb'),AS={KeyZ:0,KeyS:1,KeyX:2,KeyD:3,KeyC:4,KeyV:5,KeyG:6,KeyB:7,KeyH:8,KeyN:9,KeyJ:10,KeyM:11,Comma:12,KeyQ:12,Digit2:13,KeyW:14,Digit3:15,KeyE:16,KeyR:17,Digit5:18,KeyT:19,Digit6:20,KeyY:21,Digit7:22,KeyU:23,KeyI:24,Digit9:25,KeyO:26,Digit0:27,KeyP:28};
const LET=Object.fromEntries(Object.entries(AS).filter(([k])=>k!=='Comma').map(([k,n])=>[n,k.slice(-1)]));
function keys(){const small=box.clientWidth<560,lo=(small?48:36)+12*oct,hi=lo+(small?24:48),base=48+12*oct,wh=[];for(let n=lo;n<=hi;n++)if(![1,3,6,8,10].includes(n%12))wh.push(n);const w=100/wh.length;let h='',x=0;
 for(let n=lo;n<=hi;n++){const b=[1,3,6,8,10].includes(n%12),l=LET[n-base]||'',t=l||(n%12===0?'C'+(n/12-1):'');h+=b?`<i class="bk" data-n="${n}" style="left:${x*w-w*.31}%;width:${w*.62}%">${l}</i>`:`<i class="wh" data-n="${n}" style="left:${x++*w}%;width:${w}%">${t}</i>`}kb.innerHTML=h}
keys();new ResizeObserver(()=>{const s=box.clientWidth<560;if(s!==keys.s){keys.s=s;keys()}}).observe(box);
const shift=d=>{const o=Math.max(-3,Math.min(3,oct+d));if(o===oct)return;[...held.keys()].forEach(off);oct=o;keys()};$('.od').onclick=()=>shift(-1);$('.ou').onclick=()=>shift(1);
const at=e=>{const k=document.elementFromPoint(e.clientX,e.clientY);if(!k?.dataset?.n||!kb.contains(k))return null;const r=k.getBoundingClientRect();return[+k.dataset.n,Math.round(45+80*Math.min(1,Math.max(0,(e.clientY-r.top)/r.height)))]};
kb.onpointerdown=e=>{e.preventDefault();kb.setPointerCapture(e.pointerId);const k=at(e);if(k)on(k[0],k[1],'p'+e.pointerId)};
kb.onpointermove=e=>{const w='p'+e.pointerId;if(!e.buttons&&e.pointerType==='mouse'||!held.has(w))return;const k=at(e);if(k&&k[0]!==held.get(w)){off(w);on(k[0],k[1],w)}};
kb.onpointerup=kb.onpointercancel=kb.onlostpointercapture=e=>off('p'+e.pointerId);
const typing=e=>e.metaKey||e.ctrlKey||e.altKey||/^(TEXTAREA|SELECT)$/.test(e.target.tagName)||e.target.classList?.contains('q-rw')&&/^(Arrow|Back|Del| )/.test(e.key)||(e.target.tagName==='INPUT'&&!/^(range|checkbox)$/.test(e.target.type));
addEventListener('keydown',e=>{if(!run?.on||typing(e))return;if(e.code==='BracketLeft')return shift(-1);if(e.code==='BracketRight')return shift(1);if(!(e.code in AS))return;e.preventDefault();if(!e.repeat)on(48+12*oct+AS[e.code],e.shiftKey?120:92,e.code)});
addEventListener('keyup',e=>off(e.code));addEventListener('blur',()=>[...held.keys()].forEach(off));
/* ---- USB MIDI ---- */
const ask=navigator.requestMIDIAccess?.bind(navigator);let acc=null,dev=[];
const heard=e=>{const[s,a,b=0]=e.data,t=s&240;if(t===144&&b)on(a,b,'m'+a);else if(t===128||t===144)off('m'+a);else if(t===176){if(!learn)recCC(a,b);ccIn(a,b);midi(176,a,b)}else if(t===224){recCC(-1,a|b<<7);midi(224,a,b)}};
function wire(){dev.forEach(d=>d.removeEventListener('midimessage',heard));const v=$('.inp').value;dev=acc?[...acc.inputs.values()].filter(d=>v==='all'||d.id===v):[];dev.forEach(d=>d.addEventListener('midimessage',heard))}
function menu(){const s=$('.inp'),v=s.value,L=[...acc.inputs.values()];s.innerHTML='<option value="">Computer keys and mouse</option>'+(L.length?'<option value="all">All MIDI inputs</option>':'')+L.map(d=>`<option value="${d.id}"></option>`).join('');L.forEach((d,i)=>s.options[i+2].textContent=d.name||'MIDI input '+(i+1));s.value=L.length?(v&&[...s.options].some(o=>o.value===v)?v:'all'):'';wire();if(!L.length)say('No MIDI keyboard found yet. Connect one by USB and it will appear in the menu.')}
async function usb(){if(acc||!ask){if(!ask)say('This browser has no MIDI input. Chrome, Edge and Firefox do. The computer keys and the mouse work here.');return}try{acc=await ask({sysex:false});acc.onstatechange=menu;menu()}catch{say('The browser did not allow MIDI input. The computer keys and the mouse still work.')}}
$('.inp').onfocus=$('.inp').onpointerdown=()=>usb();$('.inp').onchange=wire;
/* ---- Csound ---- */
const ENG=['https://cdn.jsdelivr.net/npm/@csound/browser@7.0.0/dist/csound.js','https://unpkg.com/@csound/browser@7.0.0/dist/csound.js'];
const lg=$('.lg');let lq=[],lt=0;const log=m=>{lq.push(m);lt||=setTimeout(()=>{lt=0;lg.textContent=(lg.textContent+lq.join('\n')+'\n').slice(-20000);lq=[];lg.scrollTop=1e9},100)};
const REC=`registerProcessor('tap',class extends AudioWorkletProcessor{constructor(){super();this.a=[];this.n=0;this.on=0;this.port.onmessage=e=>{if(e.data)this.on=1;else{this.on=0;this.send();this.port.postMessage(0)}}}send(){if(this.n)this.port.postMessage(this.a);this.a=[];this.n=0}process(i){const x=i[0];if(this.on){const l=x[0]?new Float32Array(x[0]):new Float32Array(128),r=x[1]?new Float32Array(x[1]):l;this.a.push([l,r]);if(++this.n>=64)this.send()}return true}})`;
async function power(){if(run)return stop();$$('.pw').forEach(b=>b.textContent='Loading');const me=run={};document.querySelector('#stop')?.click();say('Csound is loading.');lg.textContent='';
 try{me.ac=new AudioContext({sampleRate:44100,latencyHint:'interactive'});const up=me.ac.resume();const{Csound}=await import(ENG[0]).catch(()=>import(ENG[1]));
  const cs=me.cs=await Csound({audioContext:me.ac,useWorker:false,autoConnect:false,inputChannelCount:0,outputChannelCount:2});await up;if(run!==me)return end(me);
  cs.on('message',log);const code=text??bake(src());
  if(self.SAMPLES)for(const n in SAMPLES)if(code.includes(n))await cs.fs.writeFile(n,Uint8Array.from(atob(SAMPLES[n]),c=>c.charCodeAt(0)));
  if(D.samples)for(const n in D.samples)if(code.includes(n))await cs.fs.writeFile(n,Uint8Array.from(atob(D.samples[n]),c=>c.charCodeAt(0)));
  if(await cs.compileCSD(code,1)!==0)throw Error('Csound could not run this code. The console below has the reason.');
  try{navigator.requestMIDIAccess=async()=>({})}catch{} // this page passes the MIDI messages on, so that you can choose the input
  let ok;try{ok=await cs.start()}finally{try{delete navigator.requestMIDIAccess}catch{}}
  if(ok!==0)throw Error('Csound could not start this code. The console below has the reason.');
  const n=await cs.getNode();me.out=me.ac.createGain();me.an=me.ac.createAnalyser();me.an.fftSize=4096;me.an.smoothingTimeConstant=.7;n.connect(me.out);me.out.connect(me.an);me.out.connect(me.ac.destination);
  const u=URL.createObjectURL(new Blob([REC],{type:'application/javascript'}));await me.ac.audioWorklet.addModule(u).catch(()=>me.ac.audioWorklet.addModule('data:application/javascript;base64,'+btoa(REC)));
  me.tap=new AudioWorkletNode(me.ac,'tap',{numberOfOutputs:0,channelCount:2,channelCountMode:'explicit'});me.out.connect(me.tap);
  if(run!==me)return end(me);me.on=1;$('.pw').textContent='Stop';$('.pw').classList.remove('pwx');$('.rec').disabled=false;box.dataset.on=1;say(`Playing ${cur.id}, ${cur.title}.`);C.forEach(c=>{put(c.ch,c.v);put('cc_'+c.ch,c.cc)});draw();usb()
 }catch(e){say(e.message||String(e),1);if(run===me)await stop(1);else end(me)}}
async function end(me){try{me.cs?.removeAllListeners?.();await Promise.race([me.cs?.terminateInstance(),new Promise(r=>setTimeout(r,1500))])}catch{}try{if(me.ac?.state!=='closed')await me.ac?.close()}catch{}}
async function stop(keep){const me=run;if(!me)return;halt();if(me.rec)await record();[...held.keys()].forEach(off);run=null;$('.pw').textContent='Start';$('.rec').disabled=true;delete box.dataset.on;if(!keep)say('Press Start, then play.');if(me.out)me.out.gain.setTargetAtTime(0,me.ac.currentTime,.02);await new Promise(r=>setTimeout(r,80));await end(me)}
$('.pw').onclick=async()=>{if(busy)return;power()};
let busy=0;const restart=async()=>{if(!run||busy)return;const g=T.on&&!T.rec,p=T.pos;let f;busy=new Promise(r=>f=r);try{let v;do{v=cur;await stop();await power()}while(v!==cur&&run)}finally{busy=0;f()}if(g&&run?.on&&!T.on)await go(p)};
async function choose(f,play){const v=D.list.find(x=>x.file===f);if(!v)return;cur=v;text=null;$('.ins').value=f;fill();if(run)await restart();else if(play)await power()}
$('.ins').onchange=e=>choose(e.target.value);
$('.ap').onclick=async()=>{text=$('textarea').value;if(run)await stop();power()};$('.rv').onclick=()=>{text=null;fill();restart()};
/* ---- live recording ---- */
let take=0;
async function record(){const me=run;if(!me?.on)return;const b=$('.rec');if(!me.rec){me.rec=[];me.tap.port.onmessage=e=>e.data?me.rec?.push(...e.data):me.done?.();me.tap.port.postMessage(1);b.classList.add('on');const t=Date.now(),f=()=>b.textContent='Stop '+Math.floor((Date.now()-t)/60000)+':'+String(Math.floor((Date.now()-t)/1000)%60).padStart(2,'0');f();me.clk=setInterval(f,500);say('Recording. Press again to stop and save the WAV file.');return}
 clearInterval(me.clk);await new Promise(r=>{me.done=r;me.tap.port.postMessage(0);setTimeout(r,800)});const R=me.rec;me.rec=null;b.classList.remove('on');b.textContent='Record audio';const n=R.length*128,o=new DataView(new ArrayBuffer(44+n*6)),w=(p,s)=>[...s].forEach((c,i)=>o.setUint8(p+i,c.charCodeAt(0))),sr=me.ac.sampleRate;
 w(0,'RIFF');o.setUint32(4,36+n*6,true);w(8,'WAVEfmt ');o.setUint32(16,16,true);o.setUint16(20,1,true);o.setUint16(22,2,true);o.setUint32(24,sr,true);o.setUint32(28,sr*6,true);o.setUint16(32,6,true);o.setUint16(34,24,true);w(36,'data');o.setUint32(40,n*6,true);
 let p=44;for(const[l,r]of R)for(let i=0;i<128;i++)for(const x of[l[i],r[i]]){const q=Math.max(-8388608,Math.min(8388607,Math.round(x*8388607)));o.setUint8(p,q&255);o.setUint8(p+1,q>>8&255);o.setUint8(p+2,q>>16&255);p+=3}
 const name=T.wavname!=null?`${(T.wavname||'sequence').replace(/[^\w .-]+/g,'').trim().replace(/ +/g,'-')}-${cur.file.replace('midi-','')}.wav`:`${cur.file}-take-${++take}.wav`;T.wavname=null;file(name,o.buffer,'audio/wav');say(`Saved ${name}, ${(n/sr).toFixed(1)} seconds.`)}
$('.rec').onclick=record;
$('.sv').onclick=()=>{file(cur.file+(style()==='modern'?'-modern':'')+'.csd',bake(text??src()),'text/plain');say('Saved with your settings and CC numbers. In CsoundQt or on the command line it plays from your MIDI keyboard.'+(D.need[cur.file]?` Put ${D.need[cur.file].join(', ')} in the same folder: it is with the CSD files of this chapter.`:''))};
$('.cb').onclick=()=>{let s=D.csd[cur.file].cabbage;C.forEach(c=>{s=s.replace(new RegExp(`(channel\\("${c.ch}"\\) range\\(0, 1, )[\\d.]+`),`$1${+c.v.toFixed(3)}`).replace(new RegExp(`(channel\\("cc_${c.ch}"\\) range\\(0, 127, )[\\d.]+`),`$1${c.cc}`)});file(cur.file+'-cabbage.csd',s,'text/plain');say('Saved for Cabbage. Open it there, and export it as a VST3 or an AU: see About VST3 and AU below.'+(D.need[cur.file]?` It needs ${D.need[cur.file].join(', ')} in the same folder.`:''))};
/* ---- displays ---- */
function draw(){const me=run,a=new Float32Array(2048),f=new Float32Array(2048);const step=()=>{const W=$('.wf'),S=$('.sp'),q=devicePixelRatio||1;for(const c of[W,S]){c.width=c.clientWidth*q;c.height=c.clientHeight*q}const g=W.getContext('2d'),h=S.getContext('2d');g.strokeStyle=h.fillStyle='#ffd21f';if(!me||run!==me){g.beginPath();g.moveTo(0,W.height/2);g.lineTo(W.width,W.height/2);g.stroke();return}
 me.an.getFloatTimeDomainData(a);const z=Math.min(5,.9/Math.max(1e-3,a.reduce((m,x)=>Math.max(m,Math.abs(x)),0)));let s=0;while(s<1000&&!(a[s]<=0&&a[s+1]>0))s++;if(s===1000)s=0;g.lineWidth=2*q;g.beginPath();for(let i=0;i<1000;i++)g.lineTo(i/999*W.width,W.height/2-a[s+i]*z*W.height*.48);g.stroke();
 me.an.getFloatFrequencyData(f);const N=2048,T=me.ac.sampleRate/2,F=u=>40*400**u;for(let x=0;x<S.width;x+=3*q){const p=Math.floor(F(x/S.width)/T*N),e=Math.max(p+1,Math.ceil(F((x+3*q)/S.width)/T*N));let m=-200;for(let k=p;k<e&&k<N;k++)m=Math.max(m,f[k]);const y=Math.max(0,(m+100)/85)*S.height;h.fillRect(x,S.height-y,2*q,y)}requestAnimationFrame(step)};step()}
draw();
/* ---- the sequencer: record MIDI, edit it as a piano roll or as a list, load and save MIDI files ---- */
const sq=$('.sq'),NN=['C','C#','D','D#','E','F','F#','G','G#','A','A#','B'],nname=n=>NN[n%12]+(Math.floor(n/12)-1);
sq.innerHTML=`<h4>Sequencer</h4><div class="q-sb"><button class="q-sr">Record MIDI</button><button class="q-sp1" disabled>Play</button><button class="q-s0" aria-label="Back to the beginning">Rewind</button><label class="q-ck"><input type="checkbox" class="q-sl">Loop</label><label class="q-ck"><input type="checkbox" class="q-sm">Click</label><label class="q-nf">Tempo<input class="q-st" type="number" min="20" max="400" step="1" value="100"></label><label class="q-nf">Beats in a bar<input class="q-sn" type="number" min="1" max="16" step="1" value="4"></label><span class="q-spos" aria-live="off">1 : 1.00</span></div>
<div class="q-sb"><button class="q-so">Load MIDI file</button><input class="q-sf" type="file" accept=".mid,.midi,.kar,audio/midi,audio/mid" hidden><button class="q-mb" data-m="files" aria-expanded="false">Files</button><button class="q-mb" data-m="exp" aria-expanded="false" disabled>Export</button><button class="q-se">Example</button><button class="q-su" disabled>Undo</button><button class="q-sc" disabled>Clear</button></div>
<div class="q-pan" data-p="files" hidden><form class="q-sb"><label class="q-nf">Name<input class="q-fn" type="text" maxlength="60" placeholder="My piece" autocomplete="off"></label><button class="q-fs" disabled>Save</button><button type="button" class="q-new">New</button></form><ul class="q-fl"></ul><p class="q-rhelp">Your pieces are kept in this browser, and you can open them in every chapter. Export a MIDI file to keep a copy or to give it to someone.</p></div>
<div class="q-pan" data-p="exp" hidden><ul class="q-ex"><li><button class="q-ss">MIDI file</button><span>For any sequencer, or for Csound with <code>-F</code>.</span></li><li><button class="q-xc">CSD with the notes in its score</button><span>Plays by itself, without MIDI. Your settings and knob moves are in it.</span></li><li><button class="q-xb">CSD and MIDI file</button><span>The MIDI instrument and your music, as two files. The CSD names the MIDI file in its options.</span></li><li><button class="q-xs">Csound score</button><span>Only the notes, as <code>i</code> statements.</span></li><li><button class="q-xn">Note list</button><span>A text table for a spreadsheet: start, length, key, name, velocity, part.</span></li><li><button class="q-sw">WAV file</button><span>Plays the whole piece once and records it.</span></li></ul></div>
<div class="q-sparts"></div>
<div class="q-rh"><label class="q-nf">Grid<select class="q-sg"><option value="1">1/4</option><option value=".5">1/8</option><option value=".3333333333">1/8 triplet</option><option value=".25" selected>1/16</option><option value=".1666666667">1/16 triplet</option><option value=".125">1/32</option></select></label><button class="q-sqz" disabled>Quantize</button><button class="q-sdn" disabled aria-label="Transpose down one octave">−12</button><button class="q-sup" disabled aria-label="Transpose up one octave">+12</button><span class="q-gap"></span><button class="q-zo" aria-label="Zoom out">−</button><button class="q-zi" aria-label="Zoom in">+</button></div>
<div class="q-rw" tabindex="0" role="application" aria-label="Piano roll. The list below has the same notes and can be edited with the keyboard."><div class="q-rs"><canvas class="q-rc2"></canvas></div></div>
<p class="q-rhelp">Double-click to add a note. Drag a note to move it, or its right end to change its length. Delete removes it. Click the numbers on top to move the playhead.</p>
<details class="q-nl"><summary>Note list (<span class="q-nc">0 notes</span>)</summary><div class="q-nlw"><table><thead><tr><th>Start</th><th>Length</th><th>Key</th><th>Name</th><th>Velocity</th><th></th></tr></thead><tbody></tbody></table></div><div class="q-sb"><button class="q-nadd">Add note</button><button class="q-nprev" hidden>Earlier</button><button class="q-nnext" hidden>Later</button><span class="q-npg"></span></div><p class="q-rhelp">Start and length are in beats, and the first beat is 0, as in a Csound score.</p></details>`;
const S={n:[],cc:[],parts:[],bpm:100,map:[{b:0,f:1}],bar:4,name:'',useCC:true},T={on:0,rec:0,pos:0,sel:null,open:new Map(),snd:new Map(),id:1,px:36,wait:0};
const grid=()=>+$('.q-sg').value,end1=()=>S.n.reduce((m,x)=>Math.max(m,x.t+x.d),0),lenB=()=>Math.max(S.bar,Math.ceil((end1()-1e-3)/S.bar)*S.bar);
/* beats and seconds, through the tempo map */
const spb=f=>60/(S.bpm*f);
function b2s(b){let s=0;for(let i=0;i<S.map.length;i++){const a=S.map[i],z=S.map[i+1]?.b??Infinity;if(b<=z)return s+(b-a.b)*spb(a.f);s+=(z-a.b)*spb(a.f)}return s}
function s2b(t){for(let i=0;i<S.map.length;i++){const a=S.map[i],z=S.map[i+1]?.b??Infinity,q=(z-a.b)*spb(a.f);if(t<=q||z===Infinity)return a.b+t/spb(a.f);t-=q}}
/* undo and memory */
const hist=[],SK='csound-midi-seq',snap=()=>JSON.stringify({n:S.n.map(({t,d,k,v,p})=>({t,d,k,v,p})),cc:S.cc.map(({t,c,v})=>({t,c,v})),parts:S.parts,bpm:S.bpm,map:S.map,bar:S.bar,name:S.name,useCC:S.useCC});
function keep(){hist.push(snap());if(hist.length>40)hist.shift()}
function setS(o){Object.assign(S,o);S.n.forEach(x=>x.id=T.id++);T.sel=null;$('.q-st').value=Math.round(S.bpm);$('.q-sn').value=S.bar;$('.q-fn').value=S.name}
function changed(q){S.n.sort((a,b)=>a.t-b.t||a.k-b.k);T.dirty=1;const h=S.n.length>0;for(const c of['.q-sp1','.q-mb[data-m=exp]','.q-fs','.q-sc','.q-sqz','.q-sdn','.q-sup'])$(c).disabled=!h&&!(c==='.q-sp1'&&T.on)&&!(c==='.q-sc'&&S.cc.length);$('.q-su').disabled=!hist.length;$('.q-nc').textContent=S.n.length+(S.n.length===1?' note':' notes');parts();size();roll();if(!q)list();clearTimeout(T.sv);T.sv=setTimeout(()=>{if(S.n.length<4000)mem.set(SK,JSON.parse(snap()))},400);if(T.on)seek(T.pos,1)}
$('.q-su').onclick=()=>{if(!hist.length)return;const o=JSON.parse(hist.pop());quiet();setS(o);changed()};
$('.q-sc').onclick=()=>{keep();halt();setS({n:[],cc:[],parts:[],map:[{b:0,f:1}],name:'',useCC:true});T.pos=0;changed();say('The sequencer is empty. Undo brings the notes back.')};
/* ---- playing: one timer in a worker, so that it stays steady; the time comes from the audio clock ---- */
let tick;const clock=()=>{if(tick)return;try{tick=new Worker(URL.createObjectURL(new Blob(['setInterval(()=>postMessage(0),4)'],{type:'application/javascript'})));tick.onmessage=step2}catch{tick=setInterval(step2,4)}};
const mute=x=>S.parts[x.p||0]?.off;
function seek(b,soft){T.pos=b;T.t0=run?run.ac.currentTime-b2s(b):0;T.i=S.n.findIndex(x=>x.t>=b-1e-6);if(T.i<0)T.i=S.n.length;T.j=S.cc.findIndex(x=>x.t>=b-1e-6);if(T.j<0)T.j=S.cc.length;T.ck=Math.ceil(b-1e-6);if(!soft)roll()}
const lit=(n,o)=>key(n)?.classList.toggle('dn',o);
function sOn(x,till){midi(144,x.k,x.v);lit(x.k,1);T.snd.set(x.id,[x.k,till])}
function sOff(id){const q=T.snd.get(id);if(!q)return;T.snd.delete(id);midi(128,q[0],0);if(![...T.snd.values()].some(z=>z[0]===q[0])&&![...held.values()].includes(q[0]))lit(q[0],0)}
const quiet=()=>[...T.snd.keys()].forEach(sOff);
function beep(at,hi){const a=run.ac,o=a.createOscillator(),g=a.createGain();o.frequency.value=hi?1760:1174;g.gain.setValueAtTime(.22,at);g.gain.exponentialRampToValueAtTime(.001,at+.05);o.connect(g).connect(a.destination);o.start(at);o.stop(at+.06)}
function step2(){if(!T.on||!run?.on)return;const now=run.ac.currentTime,E=lenB();if(T.pre){if($('.q-sm').checked)while(T.pre.k<S.bar&&T.pre.t0+T.pre.k*spb(1)<now+.05){beep(Math.max(now,T.pre.t0+T.pre.k*spb(1)),T.pre.k===0);T.pre.k++}if(now<T.t0+b2s(T.pos)-.0)return void where(-1);T.pre=0}
 let b=s2b(now-T.t0);
 for(const[id,q]of T.snd)if(b>=q[1])sOff(id);
 while(T.i<S.n.length&&S.n[T.i].t<=b){const x=S.n[T.i++];if(!mute(x)&&!(T.rec&&x.fresh===T.take))sOn(x,x.t+Math.max(.02,x.d))}
 while(T.j<S.cc.length&&S.cc[T.j].t<=b){const x=S.cc[T.j++];if(S.useCC&&!(T.rec&&x.fresh===T.take)){if(x.c===-1)midi(224,x.v&127,x.v>>7);else{if(!learn)ccIn(x.c,x.v);midi(176,x.c,x.v)}}}
 if($('.q-sm').checked){const nb=s2b(now+.04-T.t0);while(T.ck<=nb){beep(Math.max(now,T.t0+b2s(T.ck)),T.ck%S.bar===0);T.ck++}}
 T.pos=b;where(b);
 if(!T.rec&&b>=E||T.rec&&$('.q-sl').checked&&S.n.some(x=>x.fresh!==T.take)&&b>=T.rl){if($('.q-sl').checked){if(T.rec)closeOpen(b);quiet();const L=T.rec?T.rl:E;T.t0+=b2s(L);T.i=T.j=0;T.ck=0;T.pos=0;if(T.rec)T.take++}else if(!T.wav&&!T.rec){halt();T.pos=0;roll()}}}
let wl=0;function where(b){const n=performance.now();if(n-wl<33)return;wl=n;const s=$('.q-spos');if(b<0)s.textContent='Count-in';else s.textContent=`${Math.floor(b/S.bar)+1} : ${(b%S.bar+1).toFixed(2)}`;roll(1)}
async function ready(){if(busy)await busy;if(run&&!run.on){for(let i=0;i<300&&run&&!run.on;i++)await new Promise(r=>setTimeout(r,60))}else if(!run)await power();return!!run?.on}
async function go(from=T.pos){if(!await ready())return false;clock();if(from>=lenB()-1e-3&&!T.rec)from=0;seek(from);T.on=1;$('.q-sp1').textContent='Pause';$('.q-sp1').classList.add('on');return true}
function halt(){if(T.rec)stopRec();T.on=0;T.pre=0;quiet();$('.q-sp1').textContent='Play';$('.q-sp1').classList.remove('on')}
$('.q-sp1').onclick=()=>T.on?halt():go().then(o=>o&&say(`Playing ${S.name||'your notes'} with ${cur.id}. Choose another instrument at any time.`));
$('.q-s0').onclick=()=>{quiet();seek(0);where(0);wl=0;where(0)};
$('.q-st').onchange=e=>{const v=Math.min(400,Math.max(20,+e.target.value||100));S.bpm=v;e.target.value=v;if(T.on)seek(T.pos,1);changed(1)};
$('.q-sn').onchange=e=>{S.bar=Math.min(16,Math.max(1,Math.round(+e.target.value)||4));e.target.value=S.bar;changed(1)};
/* ---- recording: what you play on any keyboard, and the controls ---- */
const heardAt=()=>s2b(run.ac.currentTime-(run.ac.outputLatency||0)*.9-T.t0);
function closeOpen(b){for(const x of T.open.values())x.d=Math.max(.05,b-x.t);T.open.clear()}
function recOn(who,k,v){if(!T.rec||T.pre)return;if(T.wait){T.wait=0;seek(0);T.on=1;$('.q-sp1').textContent='Pause'}const x={t:Math.max(0,heardAt()),d:.1,k,v,p:T.part,id:T.id++,fresh:T.take};T.open.set(who,x);S.n.push(x);S.n.sort((a,b)=>a.t-b.t);T.i=S.n.findIndex(y=>y.t>T.pos);if(T.i<0)T.i=S.n.length;size()}
function recOff(who){const x=T.open.get(who);if(!x)return;T.open.delete(who);x.d=Math.max(.05,heardAt()-x.t)}
function recCC(c,v){if(!T.rec||T.pre||T.wait||c===123)return;S.cc.push({t:Math.max(0,heardAt()),c,v,fresh:T.take});S.cc.sort((a,b)=>a.t-b.t);T.j=S.cc.findIndex(y=>y.t>T.pos);if(T.j<0)T.j=S.cc.length;S.useCC=true}
async function startRec(){if(!await ready())return;clock();halt();keep();T.take=(T.take||0)+1;const had=S.n.length>0;T.rl=lenB();
 const nm='Recorded';let p=S.parts.findIndex(x=>x.name===nm);if(p<0){S.parts.push({name:nm});p=S.parts.length-1}T.part=p;
 T.rec=1;const b=$('.q-sr');b.textContent='Stop recording';b.classList.add('on');
 if($('.q-sm').checked){T.pos=0;seek(0);T.pre={t0:run.ac.currentTime+.1,k:0};T.t0=T.pre.t0+S.bar*spb(1);T.on=1;$('.q-sp1').textContent='Pause';say('One bar of clicks, then play.')}
 else if(had){await go(0);say('Recording on top of the notes you have. Play along.')}
 else{T.wait=1;say('Recording starts with your first note. Turn on Click for a count-in and a steady beat.')}$('.q-sp1').disabled=false}
function stopRec(){if(!T.rec)return;if(!T.wait&&run)closeOpen(Math.max(heardAt(),0));const f=S.n.filter(x=>x.fresh).length;T.rec=0;T.wait=0;const b=$('.q-sr');b.textContent='Record MIDI';b.classList.remove('on');[...S.n,...S.cc].forEach(x=>delete x.fresh);if(!f&&!S.cc.length&&hist.length)hist.pop();S.parts=S.parts.filter((p,i)=>i<T.part||S.n.some(x=>x.p===i));T.on=0;quiet();$('.q-sp1').textContent='Play';$('.q-sp1').classList.remove('on');T.pos=0;changed();say(f?`Recorded ${f} note${f>1?'s':''}. Press Play to hear them, Quantize to straighten them, or Undo to try again.`:'No notes were recorded.')}
$('.q-sr').onclick=()=>T.rec?stopRec():startRec();
/* ---- Save as WAV: plays the notes once from the beginning and records the sound ---- */
$('.q-sw').onclick=async()=>{if(T.wav){T.wav=0;halt();if(run?.rec)await record();$('.q-sw').textContent='WAV file';return}if(!await ready())return;halt();const l=$('.q-sl').checked;$('.q-sl').checked=false;T.wav=1;$('.q-sw').textContent='Stop recording';if(!run.rec)await record();await go(0);say('Recording the whole piece in real time. The WAV file is saved at the end.');const me=run;while(T.wav&&T.on&&run===me&&T.pos<lenB())await new Promise(r=>setTimeout(r,60));if(T.wav&&run===me){quiet();T.on=0;await new Promise(r=>setTimeout(r,3500));if(T.wav&&run===me&&run.rec){T.wavname=S.name;await record()}}T.wav=0;halt();T.pos=0;roll();$('.q-sl').checked=l;$('.q-sw').textContent='WAV file'};
/* ---- MIDI files ---- */
function readMid(buf){const d=new DataView(buf);let p=0;const str=(a,n)=>{let s='';for(let i=0;i<n;i++)s+=String.fromCharCode(d.getUint8(a+i));return s};
 if(str(0,4)==='RIFF')while(p<d.byteLength-4&&str(p,4)!=='MThd')p++;if(p+14>d.byteLength||str(p,4)!=='MThd')throw Error('This is not a MIDI file.');
 const hl=d.getUint32(p+4),nt=d.getUint16(p+10);let dv=d.getUint16(p+12),smpte=0;if(dv&32768){smpte=(256-(dv>>8))*(dv&255);dv=smpte/2}p+=8+hl;const N=[],K=[],P=[],TM=[],ped={};let sig=null,own=false;
 for(let tr=0;tr<nt&&p+8<=d.byteLength;tr++){const id=str(p,4),L=d.getUint32(p+4);p+=8;const e=Math.min(p+L,d.byteLength);if(id!=='MTrk'){p=e;tr--;continue}let t=0,rs=0,name='';const op={},ch=new Set(),vl=()=>{let v=0,c;do{c=d.getUint8(p++);v=v<<7|c&127}while(c&128&&p<e);return v};const mine=[];
  try{while(p<e){t+=vl();let s=d.getUint8(p);if(s&128)p++;else s=rs;if(s===255){const ty=d.getUint8(p++),n=vl();if(ty===81&&n===3)TM.push([t/dv,6e7/((d.getUint8(p)<<16)|d.getUint16(p+1))]);if(ty===88&&!sig)sig=d.getUint8(p)*4/2**d.getUint8(p+1);if(ty===3)name=str(p,Math.min(n,60)).replace(/[^\x20-\x7e]/g,'').trim();if(ty===1&&str(p,Math.min(n,16))==='Csound sequencer')own=true;p+=n;if(ty===47)break;continue}if(s===240||s===247){p+=vl();continue}rs=s;const c=s&15,k=s&240,a=d.getUint8(p++),b=k===192||k===208?0:d.getUint8(p++),q=tr+':'+c;
   const shut=u=>{const x=op[c+':'+u]?.shift();if(x)x.d=Math.max(.02,t/dv-x.t)};
   if(k===144&&b){const x={t:t/dv,d:.25,k:a,v:b,c,q};(op[c+':'+a]||=[]).push(x);mine.push(x);ch.add(c)}else if(k===128||k===144)shut(a);else if(k===176){K.push({t:t/dv,c:a,v:b,ch:c});if(a===64)(ped[c]||=[]).push([t/dv,b>=64])}else if(k===224)K.push({t:t/dv,c:-1,v:a|b<<7,ch:c})}}catch{}
  for(const c of ch){const i=P.length;P.push({name:(name||`Track ${tr+1}`)+(ch.size>1?`, channel ${c+1}`:''),...(c===9?{off:true,drum:true}:{})});mine.filter(x=>x.c===c).forEach(x=>{x.p=i;N.push(x)})}p=e}
 if(!own)for(const x of N){const L=ped[x.c];if(!L)continue;const z=x.t+x.d;let dn=false,up=null;for(const[t,o]of L){if(t<=z)dn=o;else if(dn&&!o){up=t;break}else if(!dn)break}if(dn&&up!=null)x.d=Math.min(up-x.t,x.d+16)}
 TM.sort((a,b)=>a[0]-b[0]);const bpm=smpte?120:TM[0]?.[1]||120,map=[{b:0,f:1}];if(!smpte)TM.forEach(([b,v],i)=>{if(i&&Math.abs(v/bpm-map.at(-1).f)>1e-4){if(b===map.at(-1).b)map.at(-1).f=v/bpm;else map.push({b,f:v/bpm})}});
 N.sort((a,b)=>a.t-b.t);const f=N.length?Math.floor(N[0].t/(sig||4))*(sig||4):0; // leave out empty bars at the start
 if(f>0){N.forEach(x=>x.t-=f);K.forEach(x=>x.t=Math.max(0,x.t-f));let g=1;const m=[];for(const x of map){if(x.b<=f)g=x.f;else m.push({b:x.b-f,f:x.f})}map.splice(0,map.length,{b:0,f:g},...m)}
 return{n:N.map(({t,d,k,v,p})=>({t,d,k,v,p})),cc:K.map(({t,c,v})=>({t,c,v})).sort((a,b)=>a.t-b.t),parts:P,bpm:+bpm.toFixed(3),map,bar:Math.max(1,Math.min(16,Math.round(sig||4))),useCC:own}}
function writeMid(){const Q=480,vl=v=>{const o=[v&127];while(v>>=7)o.unshift(v&127|128);return o},s=t=>[...t].map(c=>c.charCodeAt(0)&127),u4=v=>[v>>>24&255,v>>16&255,v>>8&255,v&255],trk=E=>{E.sort((a,b)=>a[0]-b[0]||a[1]-b[1]);let l=0,o=[];for(const[t,,m]of E){const k=Math.max(0,Math.round(t*Q));o.push(...vl(k-l),...m);l=k}o.push(0,255,47,0);return[...s('MTrk'),...u4(o.length),...o]};
 const mt=(t,b)=>[255,t,...vl(b.length),...b],H=[[0,0,mt(3,s(S.name||'Csound sequence'))],[0,0,mt(1,s('Csound sequencer'))],[0,0,mt(88,[S.bar,2,24,8])]];for(const x of S.map){const u=Math.round(6e7/(S.bpm*x.f));H.push([x.b,0,mt(81,[u>>16&255,u>>8&255,u&255])])}
 const K=[];if(S.useCC)for(const x of S.cc)K.push([x.t,1,x.c===-1?[224,x.v&127,x.v>>7]:[176,x.c,x.v]]);const TR=[trk(H)],I=[...new Set(S.n.map(x=>x.p||0))].sort((a,b)=>a-b);I.forEach((p,j)=>{const E=[[0,-1,mt(3,s(S.parts[p]?.name||'Notes'))],...(j?[]:K)];for(const x of S.n)if((x.p||0)===p){E.push([x.t,2,[144,x.k,x.v]]);E.push([x.t+x.d,0,[128,x.k,0]])}TR.push(trk(E))});
 return new Uint8Array([...s('MThd'),0,0,0,6,0,1,0,TR.length,Q>>8,Q&255,...TR.flat()])}
async function loadMid(f){try{const o=readMid(await f.arrayBuffer());if(!o.n.length)throw Error('This MIDI file has no notes.');keep();const was=T.on;halt();o.name=f.name.replace(/\.(midi?|kar)$/i,'').slice(0,60);setS(o);T.pos=0;changed();$('.q-rw').scrollLeft=0;const dr=o.parts.some(p=>p.drum);say(`Loaded ${o.name}: ${o.n.length} notes in ${o.parts.length} part${o.parts.length>1?'s':''}. Every part plays the instrument you choose.${dr?' The drum part is off.':''}`);if(was)go(0)}catch(e){say(e.message||'This file could not be read.',1)}}
$('.q-so').onclick=()=>$('.q-sf').click();$('.q-sf').onchange=e=>{const f=e.target.files[0];e.target.value='';if(f)loadMid(f)};
sq.addEventListener('dragover',e=>{if([...e.dataTransfer.types].includes('Files')){e.preventDefault();sq.classList.add('drop')}});sq.addEventListener('dragleave',()=>sq.classList.remove('drop'));sq.addEventListener('drop',e=>{e.preventDefault();sq.classList.remove('drop');const f=e.dataTransfer.files[0];if(f)loadMid(f)});
const fname=()=>(S.name||'sequence').replace(/[^\w .-]+/g,'').trim().replace(/ +/g,'-')||'sequence';
$('.q-ss').onclick=()=>{const n=fname();file(n+'.mid',writeMid(),'audio/midi');say(`Saved ${n}.mid. Csound can play it too: csound -odac -F ${n}.mid ${cur.file}.csd`)};
/* ---- menus: Files and Export ---- */
const pans=[...sq.querySelectorAll('.q-mb')];pans.forEach(b=>b.onclick=()=>{const o=b.getAttribute('aria-expanded')!=='true';pans.forEach(x=>{x.setAttribute('aria-expanded',o&&x===b);$(`.q-pan[data-p=${x.dataset.m}]`).hidden=!(o&&x===b)});if(o&&b.dataset.m==='files')songs()});
const FK='csound-midi-songs',F=()=>mem.get(FK)||{};
function songs(){const f=F(),u=$('.q-fl'),L=Object.keys(f).sort((a,b)=>a.localeCompare(b));u.innerHTML=L.length?'':'<li class="q-none">Nothing saved yet.</li>';for(const k of L){const l=document.createElement('li'),o=document.createElement('button'),i=document.createElement('span'),d=document.createElement('button');o.textContent=k;o.onclick=()=>{keep();const was=T.on;halt();setS(JSON.parse(JSON.stringify({...f[k],name:k})));T.pos=0;changed();rw.scrollLeft=0;say(`Opened ${k}.`);if(was)go(0)};i.textContent=f[k].n.length+' notes';d.textContent='Delete';d.setAttribute('aria-label','Delete '+k);d.onclick=()=>{if(d.textContent!=='Really delete?'){d.textContent='Really delete?';setTimeout(()=>d.textContent='Delete',4000);return}const g=F();delete g[k];mem.set(FK,g);songs();say(`Deleted ${k}. The notes in the sequencer stay.`)};l.append(o,i,d);u.append(l)}}
$('.q-pan form').onsubmit=e=>{e.preventDefault();const k=$('.q-fn').value.trim();if(!k){$('.q-fn').focus();return say('Type a name for your piece first.',1)}const f=F(),old=!!f[k];S.name=k;f[k]=JSON.parse(snap());mem.set(FK,f);if(F()[k]?.n.length!==S.n.length)return say('There is no room for it in this browser. Export it as a MIDI file instead.',1);songs();changed(1);say(`${old?'Saved again':'Saved'}: ${k}.`)};
$('.q-fn').onchange=e=>{S.name=e.target.value.trim()};
$('.q-new').onclick=()=>{if(S.n.length)keep();halt();setS({n:[],cc:[],parts:[],map:[{b:0,f:1}],name:'',useCC:true});T.pos=0;changed();$('.q-fn').focus();say('A new, empty sequence. Undo brings the old one back.')};
/* the notes as a Csound score: p4 is the key, p5 the velocity */
const r4=v=>+(+v).toFixed(4),pd=(v,n)=>String(v).padEnd(n);
function sco(cc,cm='; '){const N=S.n.filter(x=>!mute(x)),t=S.map.length>1?S.map.map((x,i)=>(i?`${r4(x.b)} ${r4(S.bpm*S.map[i-1].f)} `:'')+`${r4(x.b)} ${r4(S.bpm*x.f)}`).join(' '):'0 '+r4(S.bpm);let o=`${cm}${(S.name||'Sequence')}\nt ${t}\n`;
 if(cc&&S.useCC){const K=S.cc.flatMap(x=>C.filter(c=>c.cc===x.c).map(c=>`i 89 ${pd(r4(x.t),9)} .01 "${c.ch}" ${r4(x.v/127)}`));if(K.length)o+=`${cm}the moves of the knobs\n${K.join('\n')}\n`}
 return o+`${cm}ins start   length    key velocity\n`+N.map(x=>`i 1 ${pd(r4(x.t),9)} ${pd(r4(x.d),9)} ${pd(x.k,3)} ${pd(x.v,3)}${cm}${nname(x.k)}`).join('\n')+'\n'}
function scoreCsd(){const m=style()==='modern',cm=m?'// ':'; ',end=Math.ceil(end1()+6*S.bpm*S.map.at(-1).f/60);let s=bake(src());
 const R=m?[[/icps:i = cpsmidi\(\)/,'icps:i = cpsmidinn(p4)'],[/(\w+):i = ampmidi\(([\d.]+)\)/,'$1:i = $2 * p5 / 127'],[/(\w+):k = pchbend:k\(\)( *\/\/.*)?/,'$1:k = 0'],[/^instr 1\b.*$/m,'instr 1                              // one note of the score: p4 is the key, p5 the velocity\n  givel = p5'],[/^massign 0, 1.*$/m,'massign 0, 0                         // the score plays, not a MIDI keyboard\ngivel@global:i init 0']]:[[/icps( +)cpsmidi\b/,'icps$1=         cpsmidinn(p4)'],[/iamp( +)ampmidi +([\d.]+)/,'iamp$1=         $2*p5/127'],[/kbend( +)pchbend.*/,'kbend$1=         0'],[/^ +instr +1 .*$/m,'          instr     1                 ; ONE NOTE OF THE SCORE: P4 IS THE KEY, P5 THE VELOCITY\ngivel     =         p5'],[/^ +massign +0, 1.*$/m,'          massign   0, 0              ; THE SCORE PLAYS, NOT A MIDI KEYBOARD\ngivel     init      0']];
 for(const[a,b]of R){if(!a.test(s))return null;s=s.replace(a,b)}
 s=m?s.replace(/\bveloc\(\)/g,'givel').replace(/\bnotnum\(\)/g,'round(69+12*log2(icps/440))'):s.replace(/^(\w+) +veloc\b.*$/gm,'$1      =         givel').replace(/^(\w+) +notnum\b.*$/gm,'$1      =         round(69+12*log(icps/440)/log(2))');
 const i89=m?'instr 89                             // one move of a knob\n  name:S = strget(p4)\n  chnset p5, name\nendin\n\n':'          instr     89                ; ONE MOVE OF A KNOB\nSname     strget    p4\n          chnset    p5, Sname\n          endin\n\n';
 if(S.useCC&&S.cc.length)s=s.replace(m?/^instr 90\b/m:/^ +instr +90\b/m,x=>i89+x);
 return s.replace(/-odac -Ma/,'-odac').replace(/(<CsScore>\n)([\s\S]*?)(<\/CsScore>)/,(_,a,b,c)=>a+b.replace(/^(i \d+ 0) z/gm,`$1 ${end}`)+'\n'+sco(1,cm)+c)}
const smp=()=>D.need[cur.file]?` Put ${D.need[cur.file].join(', ')} in the same folder.`:'';
$('.q-xc').onclick=()=>{const s=scoreCsd();if(!s)return say('The code of this instrument has changed too much for this. Press Back to the original below, then try again.',1);const n=`${fname()}-${cur.file.replace('midi-','')}.csd`;file(n,s,'text/plain');say(`Saved ${n}. It plays without MIDI: your ${S.n.length} notes are in its score.${smp()}`)};
$('.q-xb').onclick=()=>{const n=fname();file(n+'.mid',writeMid(),'audio/midi');setTimeout(()=>file(`${n}-${cur.file}.csd`,bake(src()).replace(/-odac -Ma/,`-odac -Ma -F ${n}.mid`),'text/plain'),350);say(`Saved ${n}.mid and ${n}-${cur.file}.csd. Keep them in one folder. The CSD plays the MIDI file, and you can play along on your keyboard.${smp()}`)};
$('.q-xs').onclick=()=>{file(fname()+'.sco',sco(),'text/plain');say(`Saved ${fname()}.sco. p4 is the key and p5 is the velocity.`)};
$('.q-xn').onclick=()=>{const q=t=>String(t).replace(/[\t\n]/g,' ');file(fname()+'-notes.txt','start\tlength\tkey\tname\tvelocity\tpart\n'+S.n.map(x=>[r4(x.t),r4(x.d),x.k,nname(x.k),x.v,q(S.parts[x.p||0]?.name||'')].join('\t')).join('\n')+'\n','text/plain');say(`Saved ${fname()}-notes.txt with ${S.n.length} notes. Start and length are in beats.`)};
$('.q-se').onclick=()=>{const C5=[[60,64,67,72,76],[60,62,69,74,77],[59,62,67,74,77],[60,64,67,72,76],[60,64,69,76,81],[60,62,66,69,74],[59,62,67,74,79],[59,60,64,67,72],[57,60,64,67,72],[50,57,62,66,72],[55,59,62,67,71]],n=[];C5.forEach((c,i)=>{for(const h of[0,2]){const t=i*4+h;n.push({t,d:2,k:c[0],v:84,p:0},{t:t+.25,d:1.75,k:c[1],v:76,p:0});[2,3,4,2,3,4].forEach((j,q)=>n.push({t:t+.5+q*.25,d:.25,k:c[j],v:72+(j===4?10:0),p:0}))}});keep();halt();setS({n,cc:[],parts:[{name:'Prelude'}],bpm:69,map:[{b:0,f:1}],bar:4,name:'Bach Prelude in C',useCC:true});T.pos=0;changed();$('.q-rw').scrollLeft=0;go(0);say('J. S. Bach, Prelude in C major, BWV 846, the first eleven bars. Turn on Loop, and try it with other instruments.')};
/* ---- parts ---- */
function parts(){const w=$('.q-sparts'),P=S.parts,h=P.length>1||S.cc.length;w.hidden=!h;w.innerHTML='';if(P.length>1)P.forEach((p,i)=>{const l=document.createElement('label'),c=document.createElement('input');l.className='q-ck';c.type='checkbox';c.checked=!p.off;c.onchange=()=>{p.off=!c.checked;quiet();changed(1)};l.append(c,p.name);w.append(l)});if(S.cc.length){const l=document.createElement('label'),c=document.createElement('input');l.className='q-ck';c.type='checkbox';c.checked=S.useCC;c.onchange=()=>{S.useCC=c.checked;if(T.on)seek(T.pos,1)};l.append(c,`Controllers (${S.cc.length})`);l.title='Recorded knobs, pitch bend and pedal';w.append(l)}}
/* ---- edits of all notes ---- */
$('.q-sqz').onclick=()=>{keep();const g=grid();S.n.forEach(x=>{x.t=Math.round(x.t/g)*g;x.d=Math.max(g/2,Math.round(x.d/g)*g||g)});changed();say('Every note now starts on the grid.')};
const trans=d=>{if(S.n.some(x=>x.k+d<0||x.k+d>127))return;keep();quiet();S.n.forEach(x=>x.k+=d);changed()};$('.q-sdn').onclick=()=>trans(-12);$('.q-sup').onclick=()=>trans(12);
/* ---- piano roll ---- */
const rw=$('.q-rw'),cv=$('.q-rc2'),RH=230,TOP=20;let lo=48,hi=84;const zoom=f=>{const m=rw.scrollLeft/T.px;T.px=Math.min(240,Math.max(4,T.px*f));size();rw.scrollLeft=m*T.px;roll()};$('.q-zi').onclick=()=>zoom(1.5);$('.q-zo').onclick=()=>zoom(1/1.5);
function size(){let a=127,z=0;for(const x of S.n){a=Math.min(a,x.k);z=Math.max(z,x.k)}if(!S.n.length){a=54;z=78}while(z-a<23){z++;if(z-a<23)a--}lo=Math.max(0,a-2);hi=Math.min(127,z+2);$('.q-rs').style.width=Math.max(rw.clientWidth,(Math.max(16,lenB()+S.bar)*T.px))+'px'}
const YH=()=>(RH-TOP)/(hi-lo+1),yOf=k=>TOP+(hi-k)*YH();
let rq=0;function roll(f){if(f&&T.on){const x=T.pos*T.px,v=rw.scrollLeft,w=rw.clientWidth;if(x<v||x>v+w*.9)rw.scrollLeft=x-w*.1}if(rq)return;rq=requestAnimationFrame(()=>{rq=0;paint()})}
function paint(){const q=devicePixelRatio||1,w=rw.clientWidth,L=rw.scrollLeft;if(!w)return;if(cv.width!==Math.round(w*q)){cv.width=Math.round(w*q);cv.height=RH*q;cv.style.width=w+'px'}const g=cv.getContext('2d');g.setTransform(q,0,0,q,0,0);g.fillStyle='#0b0d1c';g.fillRect(0,0,w,RH);const h=YH();
 for(let k=lo;k<=hi;k++){if([1,3,6,8,10].includes(k%12)){g.fillStyle='#14182f';g.fillRect(0,yOf(k),w,h)}if(k%12===0){g.fillStyle='#2b3160';g.fillRect(0,yOf(k)+h-1,w,1)}}
 const b0=Math.floor(L/T.px),b1=(L+w)/T.px;g.font='12px Archivo,Arial,sans-serif';for(let b=b0;b<=b1;b++){const x=b*T.px-L,B=b%S.bar===0;if(B||T.px>=12){g.fillStyle=B?'#4a5288':'#232849';g.fillRect(x,B?0:TOP,1,RH)}const ev=T.px*S.bar<40?Math.ceil(40/(T.px*S.bar)):1;if(B&&(b/S.bar)%ev===0){g.fillStyle='#a9afd0';g.fillText(b/S.bar+1,x+4,14)}}
 for(const x of S.n){const X=x.t*T.px-L,W=Math.max(3,x.d*T.px-1);if(X>w||X+W<0)continue;const off=mute(x),s=T.sel===x;g.globalAlpha=off?.25:.45+x.v/127*.55;g.fillStyle=s?'#fff':x.fresh?'#ff8f8f':'#ffd21f';g.fillRect(X,yOf(x.k)+.5,W,Math.max(2,h-1));g.globalAlpha=1}
 g.fillStyle='#a9afd0';for(let k=lo;k<=hi;k++)if(k%12===0)g.fillText('C'+(k/12-1),3,yOf(k)+h-2);const p=T.pos*T.px-L;g.fillStyle='#ff6b6b';g.fillRect(p,0,2,RH)}
rw.onscroll=()=>roll();new ResizeObserver(()=>{size();roll()}).observe(rw);
const pt=e=>{const r=cv.getBoundingClientRect(),x=e.clientX-r.left+rw.scrollLeft,y=e.clientY-r.top;return{b:x/T.px,k:hi-Math.floor((y-TOP)/YH()),y,x}},hitN=p=>[...S.n].reverse().find(x=>p.k===x.k&&p.b>=x.t-2/T.px&&p.b<=x.t+Math.max(x.d,8/T.px)),sn=(b,e)=>e.shiftKey?b:Math.round(b/grid())*grid();
const hear=x=>{if(run?.on&&!T.on){midi(144,x.k,x.v);setTimeout(()=>midi(128,x.k,0),180)}};let dg=null;
cv.onpointerdown=e=>{const p=pt(e);rw.focus({preventScroll:true});if(p.y<TOP){quiet();seek(Math.max(0,sn(p.b,e)));wl=0;where(T.pos);return}const x=hitN(p);T.sel=x||null;if(x){cv.setPointerCapture(e.pointerId);dg={x,p,t:x.t,d:x.d,k:x.k,z:p.b>x.t+x.d-Math.min(8/T.px,x.d*.35),mv:0,was:snap()};hear(x)}roll();mark()};
cv.onpointermove=e=>{const p=pt(e);if(!dg){const x=p.y>TOP&&hitN(p);cv.style.cursor=p.y<TOP?'pointer':x?(p.b>x.t+x.d-Math.min(8/T.px,x.d*.35)?'ew-resize':'grab'):'default';return}if(!dg.mv&&Math.abs(p.x-dg.p.x)<3&&p.k===dg.p.k)return;dg.mv=1;const x=dg.x;if(dg.z)x.d=Math.max(.03,sn(dg.t+dg.d+p.b-dg.p.b,e)-dg.t||grid());else{x.t=Math.max(0,sn(dg.t+p.b-dg.p.b,e));const k=Math.max(0,Math.min(127,dg.k+p.k-dg.p.k));if(k!==x.k){x.k=k;hear(x)}}roll()};
cv.onpointerup=cv.onpointercancel=()=>{if(dg?.mv){hist.push(dg.was);changed()}dg=null};
function addN(t,k,d=grid()){keep();if(!S.parts.length)S.parts.push({name:'Notes'});const x={t,d,k,v:90,p:0,id:T.id++};S.n.push(x);T.sel=x;changed();hear(x);return x}
cv.ondblclick=e=>{const p=pt(e);if(p.y<TOP)return;const x=hitN(p);if(!x)addN(Math.max(0,Math.floor(p.b/grid()+1e-6)*grid()),Math.max(0,Math.min(127,p.k)),Math.max(grid(),.25))};
const del=x=>{keep();S.n=S.n.filter(y=>y!==x);if(T.sel===x)T.sel=null;changed()};
rw.onkeydown=e=>{const x=T.sel;if((e.key==='z'||e.key==='Z')&&(e.metaKey||e.ctrlKey)){e.preventDefault();return $('.q-su').click()}if(e.key===' '){e.preventDefault();return $('.q-sp1').click()}if(!x)return;if(e.key==='Delete'||e.key==='Backspace'){e.preventDefault();return del(x)}const g=grid(),m={ArrowLeft:['t',-g],ArrowRight:['t',g],ArrowUp:['k',1],ArrowDown:['k',-1]}[e.key];if(m){e.preventDefault();e.stopPropagation();keep();x[m[0]]=Math.max(0,Math.min(m[0]==='k'?127:1e9,x[m[0]]+m[1]));changed();hear(x)}};
/* ---- note list: a page of 100 notes at a time ---- */
let pg=0;const PG=100,tb=$('.q-nl tbody'),r3=v=>+(+v).toFixed(3);
function list(){if(!$('.q-nl').open)return;const N=Math.max(0,Math.ceil(S.n.length/PG)-1);pg=Math.min(pg,N);tb.innerHTML='';S.n.slice(pg*PG,pg*PG+PG).forEach((x,i)=>{const r=document.createElement('tr');r._n=x;r.innerHTML=[['t',r3(x.t),0,1e6,.25,'Start'],['d',r3(x.d),.01,1e4,.25,'Length'],['k',x.k,0,127,1,'Key']].map(([f,v,a,b,s,l])=>`<td><input type="number" data-f="${f}" value="${v}" min="${a}" max="${b}" step="${f==='k'?1:'any'}" aria-label="${l} of note ${pg*PG+i+1}"></td>`).join('')+`<td class="q-nn">${nname(x.k)}</td><td><input type="number" data-f="v" value="${x.v}" min="1" max="127" step="1" aria-label="Velocity of note ${pg*PG+i+1}"></td><td><button aria-label="Delete note ${pg*PG+i+1}">×</button></td>`;tb.append(r)});$('.q-nprev').hidden=$('.q-nnext').hidden=!N;$('.q-nprev').disabled=!pg;$('.q-nnext').disabled=pg===N;$('.q-npg').textContent=N?`${pg*PG+1} to ${Math.min(S.n.length,pg*PG+PG)} of ${S.n.length}`:'';mark()}
function mark(){for(const r of tb.children)r.classList.toggle('sel',r._n===T.sel)}
$('.q-nl').ontoggle=()=>list();$('.q-nprev').onclick=()=>{pg--;list()};$('.q-nnext').onclick=()=>{pg++;list()};
tb.onchange=e=>{const x=e.target.closest('tr')._n,f=e.target.dataset.f;let v=+e.target.value;if(e.target.value===''||!isFinite(v)){e.target.value=r3(x[f]);return}v=Math.min(+e.target.max,Math.max(+e.target.min,v));keep();x[f]=f==='k'||f==='v'?Math.round(v):v;T.sel=x;const foc=f;changed(1);if(f==='t')list();else{e.target.value=r3(x[f]);e.target.closest('tr').querySelector('.q-nn').textContent=nname(x.k);mark()}hear(x)};
tb.onfocusin=e=>{const r=e.target.closest('tr');if(r&&r._n!==T.sel){T.sel=r._n;mark();roll()}};
tb.onclick=e=>{if(e.target.tagName==='BUTTON')del(e.target.closest('tr')._n)};
$('.q-nadd').onclick=()=>{const l=T.sel||S.n.at(-1);const x=addN(l?l.t+l.d:0,l?l.k:60,l?l.d:1);pg=Math.floor(S.n.indexOf(x)/PG);list();[...tb.children].find(r=>r._n===x)?.querySelector('input').focus()};
{const o=mem.get(SK);if(o?.n?.length&&Array.isArray(o.map))try{setS(o)}catch{}changed()}

/* ---- the page ---- */
const sty=()=>{const b=document.querySelector('nav [data-style=modern],[data-style=modern]');document.body.classList.toggle('mdrn',b?.getAttribute('aria-pressed')==='true')};sty();fill();
document.addEventListener('click',e=>{const p=e.target.closest('[data-mi]');if(p){box.scrollIntoView({behavior:'smooth',block:'start'});choose(p.dataset.mi,1);return}
 if(e.target.closest('[data-style]'))setTimeout(()=>{const o=style();sty();if(o!==style()&&text==null){fill()}},0);
 if(run&&e.target.closest('.run .pl,#hero-play'))stop()});
const RE=/(;.*|\/\/.*)|("[^"\n]*")|\b(instr|endin|opcode|endop|if|then|else|endif|goto|xin|xout)\b|((?<![\w.])-?(?:\d+\.?\d*|\.\d+))/g,es=s=>s.replace(/&/g,'&amp;').replace(/</g,'&lt;');
document.querySelectorAll('pre.mc').forEach(p=>{const s=p.textContent;let o='',i=0;for(const m of s.matchAll(RE)){o+=es(s.slice(i,m.index));i=m.index+m[0].length;o+=`<span class="${m[1]?'c':m[2]?'s':m[3]?'k':'n'}">${es(m[0])}</span>`}p.innerHTML=o+es(s.slice(i))});
self.midiLab={get run(){return run},S,T,readMid,writeMid,go,halt,scoreCsd,sco,on,off,choose,power,ccIn,C};
})();
