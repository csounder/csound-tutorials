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
box.innerHTML=`<div class="top"><button class="pw">Start</button><label class="f">Instrument<select class="ins">${D.list.map(v=>`<option value="${v.file}">${v.id} ${v.title}</option>`).join('')}</select></label><label class="f">MIDI keyboard<select class="inp"><option value="">Computer keys and mouse</option></select></label><button class="rec" disabled>Record</button><button class="sv">Save CSD</button><button class="cb">Save for Cabbage</button></div>
<div class="scr"><div><span>Waveform</span><canvas class="wf"></canvas></div><div><span>Spectrum, 40 Hz to 16 kHz</span><canvas class="sp"></canvas></div></div>
<div class="ct">${G.map(G=>'<div>'+G.map(([g,l])=>`<fieldset><legend>${g}</legend>${l.map(c=>`<div class="k" data-c="${c}"><span>${SH[c]}</span><input type="range" min="0" max="1" step=".001" aria-label="${g} ${SH[c]}"><output></output><button title="MIDI learn: click, then move a knob or slider on your keyboard"></button></div>`).join('')}</fieldset>`).join('')+'</div>').join('')}</div>
<div class="ps"><label class="f">Presets<select class="pr"></select></label><label class="f">Name<input class="nm2" type="text" maxlength="40" placeholder="My keyboard" autocomplete="off"></label><button class="psv">Save preset</button><button class="pdl" disabled>Delete</button><button class="pex">Export all</button><button class="pim">Import</button><input class="pfi" type="file" accept=".json,application/json" hidden></div>
<div class="kb" role="application" aria-label="Piano keyboard. Play with the mouse, or with the letters of the computer keyboard."></div>
<div class="ks"><button class="od" aria-label="One octave down">Octave −</button><button class="ou" aria-label="One octave up">Octave +</button><button class="pn">All notes off</button><button class="rc">Reset the CCs</button><p>Play the lower octave with Z S X D C V G B H N J M and the upper one with Q 2 W 3 E R 5 T 6 Y 7 U. The [ and ] keys change the octave. Play near the front of a key for a louder note.</p></div>
<p class="msg" role="status">Press Start, then play.</p><details class="cd"><summary>The complete code (you can change it)</summary><textarea spellcheck="false" autocapitalize="off" autocorrect="off" wrap="off" aria-label="Code of the MIDI instrument"></textarea><div class="ks" style="margin-top:8px"><button class="ap">Run my changes</button><button class="rv">Back to the original</button></div></details><details><summary>Csound console</summary><pre class="lg"></pre></details>`;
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
C.forEach(c=>{const k=$(`.k[data-c=${c.ch}]`);$('input',k).oninput=e=>{c.v=+e.target.value;put(c.ch,c.v);draw1(c)};$('input',k).ondblclick=()=>{c.v=c.d;put(c.ch,c.v);draw1(c)};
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
function on(n,v,who){if(n<0||n>127)return;if(!run){power().then(()=>held.has(who)&&midi(144,n,v))}held.set(who,n);key(n)?.classList.add('dn');midi(144,n,v)}
function off(who){const n=held.get(who);if(n==null)return;held.delete(who);if(![...held.values()].includes(n)){key(n)?.classList.remove('dn');midi(128,n,0)}}
const panic=()=>{[...held.keys()].forEach(off);midi(176,123,0);for(let n=0;n<128;n++)midi(128,n,0)};$('.pn').onclick=panic;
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
const typing=e=>e.metaKey||e.ctrlKey||e.altKey||/^(TEXTAREA|SELECT)$/.test(e.target.tagName)||(e.target.tagName==='INPUT'&&e.target.type!=='range');
addEventListener('keydown',e=>{if(!run?.on||typing(e))return;if(e.code==='BracketLeft')return shift(-1);if(e.code==='BracketRight')return shift(1);if(!(e.code in AS))return;e.preventDefault();if(!e.repeat)on(48+12*oct+AS[e.code],e.shiftKey?120:92,e.code)});
addEventListener('keyup',e=>off(e.code));addEventListener('blur',()=>[...held.keys()].forEach(off));
/* ---- USB MIDI ---- */
const ask=navigator.requestMIDIAccess?.bind(navigator);let acc=null,dev=[];
const heard=e=>{const[s,a,b=0]=e.data,t=s&240;if(t===144&&b)on(a,b,'m'+a);else if(t===128||t===144)off('m'+a);else if(t===176){ccIn(a,b);midi(176,a,b)}else if(t===224)midi(224,a,b)};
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
async function stop(keep){const me=run;if(!me)return;if(me.rec)await record();[...held.keys()].forEach(off);run=null;$('.pw').textContent='Start';$('.rec').disabled=true;delete box.dataset.on;if(!keep)say('Press Start, then play.');if(me.out)me.out.gain.setTargetAtTime(0,me.ac.currentTime,.02);await new Promise(r=>setTimeout(r,80));await end(me)}
$('.pw').onclick=power;
const restart=async()=>{if(run){await stop();await power()}};
async function choose(f,play){const v=D.list.find(x=>x.file===f);if(!v)return;cur=v;text=null;$('.ins').value=f;fill();if(run)await restart();else if(play)await power()}
$('.ins').onchange=e=>choose(e.target.value);
$('.ap').onclick=async()=>{text=$('textarea').value;if(run)await stop();power()};$('.rv').onclick=()=>{text=null;fill();restart()};
/* ---- live recording ---- */
let take=0;
async function record(){const me=run;if(!me?.on)return;const b=$('.rec');if(!me.rec){me.rec=[];me.tap.port.onmessage=e=>e.data?me.rec?.push(...e.data):me.done?.();me.tap.port.postMessage(1);b.classList.add('on');const t=Date.now(),f=()=>b.textContent='Stop '+Math.floor((Date.now()-t)/60000)+':'+String(Math.floor((Date.now()-t)/1000)%60).padStart(2,'0');f();me.clk=setInterval(f,500);say('Recording. Press again to stop and save the WAV file.');return}
 clearInterval(me.clk);await new Promise(r=>{me.done=r;me.tap.port.postMessage(0);setTimeout(r,800)});const R=me.rec;me.rec=null;b.classList.remove('on');b.textContent='Record';const n=R.length*128,o=new DataView(new ArrayBuffer(44+n*6)),w=(p,s)=>[...s].forEach((c,i)=>o.setUint8(p+i,c.charCodeAt(0))),sr=me.ac.sampleRate;
 w(0,'RIFF');o.setUint32(4,36+n*6,true);w(8,'WAVEfmt ');o.setUint32(16,16,true);o.setUint16(20,1,true);o.setUint16(22,2,true);o.setUint32(24,sr,true);o.setUint32(28,sr*6,true);o.setUint16(32,6,true);o.setUint16(34,24,true);w(36,'data');o.setUint32(40,n*6,true);
 let p=44;for(const[l,r]of R)for(let i=0;i<128;i++)for(const x of[l[i],r[i]]){const q=Math.max(-8388608,Math.min(8388607,Math.round(x*8388607)));o.setUint8(p,q&255);o.setUint8(p+1,q>>8&255);o.setUint8(p+2,q>>16&255);p+=3}
 const name=`${cur.file}-take-${++take}.wav`;file(name,o.buffer,'audio/wav');say(`Saved ${name}, ${(n/sr).toFixed(1)} seconds.`)}
$('.rec').onclick=record;
$('.sv').onclick=()=>{file(cur.file+(style()==='modern'?'-modern':'')+'.csd',bake(text??src()),'text/plain');say('Saved with your settings and CC numbers. In CsoundQt or on the command line it plays from your MIDI keyboard.'+(D.need[cur.file]?` Put ${D.need[cur.file].join(', ')} in the same folder: it is with the CSD files of this chapter.`:''))};
$('.cb').onclick=()=>{let s=D.csd[cur.file].cabbage;C.forEach(c=>{s=s.replace(new RegExp(`(channel\\("${c.ch}"\\) range\\(0, 1, )[\\d.]+`),`$1${+c.v.toFixed(3)}`).replace(new RegExp(`(channel\\("cc_${c.ch}"\\) range\\(0, 127, )[\\d.]+`),`$1${c.cc}`)});file(cur.file+'-cabbage.csd',s,'text/plain');say('Saved for Cabbage. Open it there, and export it as a VST3 or an AU: see About VST3 and AU below.'+(D.need[cur.file]?` It needs ${D.need[cur.file].join(', ')} in the same folder.`:''))};
/* ---- displays ---- */
function draw(){const me=run,a=new Float32Array(2048),f=new Float32Array(2048);const step=()=>{const W=$('.wf'),S=$('.sp'),q=devicePixelRatio||1;for(const c of[W,S]){c.width=c.clientWidth*q;c.height=c.clientHeight*q}const g=W.getContext('2d'),h=S.getContext('2d');g.strokeStyle=h.fillStyle='#ffd21f';if(!me||run!==me){g.beginPath();g.moveTo(0,W.height/2);g.lineTo(W.width,W.height/2);g.stroke();return}
 me.an.getFloatTimeDomainData(a);const z=Math.min(5,.9/Math.max(1e-3,a.reduce((m,x)=>Math.max(m,Math.abs(x)),0)));let s=0;while(s<1000&&!(a[s]<=0&&a[s+1]>0))s++;if(s===1000)s=0;g.lineWidth=2*q;g.beginPath();for(let i=0;i<1000;i++)g.lineTo(i/999*W.width,W.height/2-a[s+i]*z*W.height*.48);g.stroke();
 me.an.getFloatFrequencyData(f);const N=2048,T=me.ac.sampleRate/2,F=u=>40*400**u;for(let x=0;x<S.width;x+=3*q){const p=Math.floor(F(x/S.width)/T*N),e=Math.max(p+1,Math.ceil(F((x+3*q)/S.width)/T*N));let m=-200;for(let k=p;k<e&&k<N;k++)m=Math.max(m,f[k]);const y=Math.max(0,(m+100)/85)*S.height;h.fillRect(x,S.height-y,2*q,y)}requestAnimationFrame(step)};step()}
draw();
/* ---- the page ---- */
const sty=()=>{const b=document.querySelector('nav [data-style=modern],[data-style=modern]');document.body.classList.toggle('mdrn',b?.getAttribute('aria-pressed')==='true')};sty();fill();
document.addEventListener('click',e=>{const p=e.target.closest('[data-mi]');if(p){box.scrollIntoView({behavior:'smooth',block:'start'});choose(p.dataset.mi,1);return}
 if(e.target.closest('[data-style]'))setTimeout(()=>{const o=style();sty();if(o!==style()&&text==null){fill()}},0);
 if(run&&e.target.closest('.run .pl,#hero-play'))stop()});
const RE=/(;.*|\/\/.*)|("[^"\n]*")|\b(instr|endin|opcode|endop|if|then|else|endif|goto|xin|xout)\b|((?<![\w.])-?(?:\d+\.?\d*|\.\d+))/g,es=s=>s.replace(/&/g,'&amp;').replace(/</g,'&lt;');
document.querySelectorAll('pre.mc').forEach(p=>{const s=p.textContent;let o='',i=0;for(const m of s.matchAll(RE)){o+=es(s.slice(i,m.index));i=m.index+m[0].length;o+=`<span class="${m[1]?'c':m[2]?'s':m[3]?'k':'n'}">${es(m[0])}</span>`}p.innerHTML=o+es(s.slice(i))});
self.midiLab={get run(){return run},on,off,choose,power,ccIn,C};
})();
