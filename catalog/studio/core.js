/* Your own effect: a user-defined opcode in the rack. The first comment names its three faders. */
const FX=(()=>{
const H='opcode    MyEffect, aa, aakkk\naL, aR, k1, k2, k3 xin                ; THE SOUND, AND THREE FADERS FROM 0 TO 1\n',T='          xout      aL, aR\n          endop',I=(...l)=>l.map(x=>{const m=x.match(/^(\S+(?:, \S+)*) (\S+) (.*)$/);return m&&!/^(if|endif|else)/.test(x)?m[1].padEnd(9)+' '+m[2].padEnd(9)+' '+m[3]:'          '+x}).join('\n')+'\n',mk=(f,...l)=>`; FADERS: ${f}\n          ${H}${I(...l)}${T}`;
const EX={
'Tremolo and auto-pan':mk('Speed, Depth, Pan','kspd = .1*150^k1 ; FROM .1 TO 15 Hz','klfo poscil .5, kspd','klf2 poscil .5, kspd, -1, .25*i(k3)','aL = aL*(1-k2*(.5+klfo))','aR = aR*(1-k2*(.5+(k3 > .5 ? -klfo : klfo)))'),
'Ring modulator':mk('Frequency, Mix, Stereo','kfrq = 20*200^k1','aml poscil 1, kfrq','amr poscil 1, kfrq*(1+k3*.1)','aL = aL*(1-k2)+aL*aml*k2','aR = aR*(1-k2)+aR*amr*k2'),
'Bit crusher':mk('Bits, Sample rate, Mix','kst = 2^(1+k1*11) ; FEWER STEPS, MORE NOISE','ahl fold aL, 1+(1-k2)*40','ahr fold aR, 1+(1-k2)*40','acL = int(ahl*kst)/kst','acR = int(ahr*kst)/kst','aL = aL*(1-k3)+acL*k3','aR = aR*(1-k3)+acR*k3'),
'Auto-wah':mk('Sensitivity, Peak, Mix','aen follow2 abs(aL)+abs(aR), .01, .15','ken downsamp aen','kfc = 250+ken*k1*9000','kfc limit kfc, 200, 7000','awl zdf_2pole aL, kfc, 1+k2*9, 2','awr zdf_2pole aR, kfc, 1+k2*9, 2','aL = aL*(1-k3)+awl*k3','aR = aR*(1-k3)+awr*k3'),
'Phaser':mk('Speed, Feedback, Mix','klf poscil .5, .05*80^k1','kfq = 300*8^(klf+.5)','apl phaser1 aL, kfq, 8, k2*.9','apr phaser1 aR, kfq*1.2, 8, k2*.9','aL = aL*(1-k3*.5)+apl*k3*.5','aR = aR*(1-k3*.5)+apr*k3*.5'),
'Flanger':mk('Speed, Feedback, Mix','alf poscil .002, .05*60^k1','al2 poscil .002, .05*60^k1, -1, .25','afl flanger aL, alf+.0026, k2*.92, .02','afr flanger aR, al2+.0026, k2*.92, .02','aL = (aL+afl*k3)*.75','aR = (aR+afr*k3)*.75'),
'Rotary speaker':mk('Speed, Depth, Horn','kspd = .7+k1*6.3','kspd portk kspd, .8 ; IT NEEDS TIME TO SPEED UP','asn poscil 1, kspd','acs poscil 1, kspd, -1, .25','amo = (aL+aR)*.5','ahi butterhp amo, 800','alo = amo-ahi','adl vdelay3 ahi, 2+asn*k2*.9, 10','adr vdelay3 ahi, 2-asn*k2*.9, 10','aL = alo+adl*(1+acs*k2*.5)*(.6+k3)','aR = alo+adr*(1-acs*k2*.5)*(.6+k3)'),
'Tuned resonator':mk('Pitch, Ring, Mix','kcp = cpsmidinn(24+int(k1*48))','arl streson aL*.2, kcp, .8+k2*.19','arr streson aR*.2, kcp*1.003, .8+k2*.19','aL = aL*(1-k3)+arl*k3','aR = aR*(1-k3)+arr*k3'),
'Vowel filter':mk('Vowel, Width, Mix','kv = k1*3','kf1 = (kv < 1 ? 700-kv*300 : (kv < 2 ? 400-(kv-1)*100 : 300+(kv-2)*150)) ; A, E, I, O','kf2 = (kv < 1 ? 1100+kv*900 : (kv < 2 ? 2000+(kv-1)*300 : 2300-(kv-2)*1500))','kbw = 60+k2*240','amo = aL+aR','af1 reson amo, kf1, kbw, 1','af2 reson amo, kf2, kbw*1.3, 1','avo = (af1+af2*.7)*.75','aL = aL*(1-k3)+avo*k3','aR = aR*(1-k3)+avo*k3'),
'Tape echo with wobble':mk('Time, Repeats, Wobble','kwb randi k3*4, 1.3','ktm = 80+k1*700','ktm portk ktm, .15','atm interp ktm+kwb','abl delayr 1.2','atl deltap3 atm/1000','atl tone atl, 2800','atl = tanh(atl*1.2)','delayw aL+atl*k2*.85','abr delayr 1.2','atr deltap3 (atm*1.02)/1000','atr tone atr, 2600','atr = tanh(atr*1.2)','delayw aR+atr*k2*.85','aL = aL+atl*.6','aR = aR+atr*.6'),
'Octave down':mk('Level, Tone, Dry','aph phasor .5/.08 ; TWO DELAYS THAT MOVE AWAY MAKE A LOWER PITCH','ap2 = frac(aph+.5)','awn = 1-abs(2*aph-1)','amo = (aL+aR)*.5','ad1 vdelay3 amo, aph*80+.1, 100','ad2 vdelay3 amo, ap2*80+.1, 100','aoc = ad1*awn+ad2*(1-awn)','aoc butterlp aoc, 300*30^k2','aL = aL*(1-k3)+aoc*k1*1.5','aR = aR*(1-k3)+aoc*k1*1.5'),
'Chopper':mk('Speed, Length, Depth','kfr = int(1+k1*15)','kph phasor kfr','kgt = (kph < .05+k2*.9 ? 1 : 1-k3)','kgt portk kgt, .002','aL = aL*a(kgt)','aR = aR*a(kgt)'),
'Cutter':mk('Speed, Repeats, Gate','klen = 1/(1.5*12^k1) ; THE LENGTH OF ONE SLICE IN SECONDS','knum = 1+int(k2*7+.5) ; HOW OFTEN IT IS HEARD','aph phasor 1/(klen*knum)','asl = aph*knum','aps = frac(asl) ; THE PLACE IN THE SLICE','abk = (asl-aps)*klen ; HOW FAR BACK THE TAPE HAS TO GO','abl delayr 6','aol deltap3 abk+.0001','delayw aL','abr delayr 6','aor deltap3 abk+.0001','delayw aR','kgt = 1-k3*.85 ; THE PART OF THE SLICE THAT YOU HEAR','awn = limit(aps*klen*400, 0, 1)*limit((kgt-aps)*klen*400, 0, 1)','aL = aol*awn','aR = aor*awn'),
'Nothing yet (write your own)':mk('One, Two, Three','aL = aL','aR = aR')};
const DEF='Cutter',names=c=>(c.match(/^\s*;\s*FADERS:\s*(.+)$/mi)?.[1]||'One, Two, Three').split(',').map(s=>s.trim().slice(0,24)).concat(['','','']).slice(0,3);
return{EX,DEF,names,A:'; YOUR EFFECT BEGINS HERE',Z:'; YOUR EFFECT ENDS HERE'}})();
/* The Studio: any instrument of the Library as a MIDI instrument. Score notes become presets, p-fields become faders, and all sound goes through one effects rack. */
const KNOB=/^([ \t]*)([A-Za-z_]\w*)(@global)?(:[ki])?(@global)?([ \t]+init[ \t]+|[ \t]*=[ \t]*(?:init\()?|[ \t]+init\()(-?(?:\d+\.?\d*|\.\d+)(?:e-?\d+)?)\)?[ \t]*(?:;|\/\/)[ \t]*([^\n]*?)[ \t]*$/,RANGE=/^(.*?),\s*(-?[\d.]+(?:e-?\d+)?) to (-?[\d.]+(?:e-?\d+)?)(?::\s*([^\n]*\|[^\n]*))?$/;
function knobs(csd){const L=csd.split('\n'),K=[],head=[];let TYN={},ins=null,on=false,H=-1,udo=false,bend=0;const ph=phrase(csd);
 const O=L.map((l,i)=>{if(/<CsInstruments>/.test(l)){on=true;return l}if(/<\/CsInstruments>/.test(l)){on=false;return'instr 9990\n'+head.join('\n')+'\nendin\n'+(ph?.all?.length>1?`instr 9989\n${ph.all.slice(1).filter(m=>/^\d+$/.test(m)).map(m=>`event_i "i", ${m}+p4/1000, 0, -1, p4, p5`).join('\n')}\nendin\n`:'')+(ph?`instr 9991\nevent_i "i", ${ph.n}+p4/1000, 0, -1, p4, p5\nendin\ninstr 9992\nevent_i "i", -(${ph.n}+p4/1000), 0, 0, p4, 0\nendin\n`:'')+l}if(!on)return l;
  if(/^\s*0dbfs/.test(l))H=i;if(/^\s*opcode\b/.test(l))udo=true;if(/^\s*endop\b/.test(l)){udo=false;return l}if(/^\s*instr\b/.test(l)){ins=1;TYN={};return l}if(/^\s*endin\b/.test(l)){ins=null;return l}if(udo)return l;
  const bd=ins&&l.match(/^([ \t]*)(k?\w*bend\w*)(:k)?([ \t]+)init[ \t]+0[ \t]*((?:;|\/\/).*)?$/i);if(bd){bend=/\boct\b/i.test(bd[5]||'')?1/6:1;return bd[3]?`${bd[1]}${bd[2]}:k = chnget:k("knbend")`:`${bd[1]}${bd[2]} chnget "knbend"`}
  const TY=TYN;TYN={...TYN};if(ins)for(const q of l.matchAll(/(?:^|,)\s*([A-Za-z]\w*):([ikaSf])\b/g))TYN[q[1]]=q[2];const m=l.match(KNOB);if(!m)return l;const mod=/\/\//.test(l)&&!!(m[3]||m[4]||m[5]||!/^[ \t]+init[ \t]+$/.test(m[6])),v=+m[7],r=m[8].match(RANGE);let t=(r?r[1]:m[8]).replace(/[_\s]+/g,' ').trim(),lo=r?+r[2]:0,hi=r?+r[3]:1;if(hi>1e6)hi=v?Math.max(1,+(Math.abs(v)*4).toPrecision(1)):1;if(lo<-1e6)lo=-hi;if(r&&!t)t=m[2].replace(/^g?k/,'');if(!/[a-z]/i.test(t)||t.length>(/^[^:,.]{1,44}: [^.:]{1,44}$/.test(t)?64:38)||/on ?\/ ?off|exit|live input|initiali|\bcc?#?\d|=|midi/i.test(t.replace(/\(.*?\)/,''))||(!r&&(v!==0&&v!==1||t.length>(/^[^:,.]{1,44}: [^,.:]{1,30}$/.test(t)?64:24)||t===t.toUpperCase()&&t.length>8))||lo===hi)return l;
  const ty=!m[4]&&mod&&(TY[m[2]]||/^g[ik]/.test(m[2])&&m[2][1]);if(ty==='a'||ty==='S'||ty==='f')return l;const rate=m[4]===':i'||ty==='i'||!m[4]&&!ty&&/^i/.test(m[2])?'i':'k';if(rate==='i'&&!r||!r&&!mod&&!/^g?k/.test(m[2]))return l;const nm=r&&r[4]?r[4].split('|').map(x=>x.trim()):null,same=K.find(k=>k.nm===m[2]&&k.t0===t&&k.v===v&&!!k.hi===!!hi&&(k.sw||k.a===lo&&k.b===hi)),id=same?same.id:'kn'+(K.length+1);if(same)same.more.push(i);else{
  const t0=t;if(/^controller \d+$/i.test(t))t+=': '+m[2].replace(/^g?k/,'');K.push({id,line:i,more:[],nm:m[2],t0,a:lo,b:hi,o:nm&&nm.length===hi-lo+1&&v>=lo&&v<=hi&&v%1===0?nm:null,t:t[0].toUpperCase()+t.slice(1),v,lo:Math.min(lo,hi,v),hi:Math.max(lo,hi,v),sw:!r,next:rate==='i',log:r&&v>0&&Math.min(lo,hi)>0&&Math.max(lo,hi)/Math.min(lo,hi)>=50&&!nm})}
  if(!ins){if(rate==='i')return same||K.pop(),l;head.push(mod?`${m[2]} = chnget:k("${id}")`:`${m[2]} chnget "${id}"`);return l}
  const T=mod?`${m[1]}${m[2]}${m[3]||''}${m[4]||(ty?'':rate==='k'?':k':':i')}${m[5]||''}`:m[1]+m[2],at0=rate==='k'; /* i(kx) must find the value too */
  return mod?(at0?`${T} init chnget:i("${id}")\n${m[1]}${m[2]} = chnget:k("${id}")`:`${T} = chnget:${rate}("${id}")`):(at0?`${T} init chnget:i("${id}")\n`:'')+`${T} chnget "${id}"`});
 /* Filter: Cutoff = the control Cutoff in the section Filter, when the section has at least two */{const N={};K.forEach(k=>{const m=k.t.match(/^(?!Controller \d)([^:]{1,44}): (.+)$/);if(m){(N[m[1].toLowerCase()]||=[]).push(k);k.g=m[1];k.sn=m[2][0].toUpperCase()+m[2].slice(1)}});for(const n in N)if(N[n].length<2)N[n].forEach(k=>{k.g='';k.sn=k.t});if(Object.values(N).filter(x=>x.length>1).length<2&&K.length<8)K.forEach(k=>{k.g='';k.sn=k.t});K.forEach(k=>{k.g||='';k.sn||=k.t})}
 if(K.length&&H>=0)O[H]+='\n'+K.map(k=>`chnset ${k.v}, "${k.id}"`).join('\n');
 return{K,ph,bend,code:(ph?.all?.slice(1)||[]).reduce((c,m)=>held3(c,{n:m}),held3(O.join('\n'),ph)).replace(/(<CsScore>)([\s\S]*)(<\/CsScore>)/,(_,a,s,c)=>a+'\ni 9990 0 36000\n'+(ph?ph.rest(s)+'\nf 0 36000':hold(s))+'\n'+c)}}
/* an instrument that shapes the sound with the length of the note (p3) needs one: a held key gets a long note, and a fade when the key goes up */
function held3(code,ph){if(!ph||!/^\d+$/.test(ph.n))return code;const re=new RegExp('(^[ \\t]*instr[ \\t]+'+ph.n+'\\b[^\\n]*\\n)([\\s\\S]*?)(^[ \\t]*endin)','m'),m=code.match(re);if(!m)return code;let t=m[2].replace(/(;|\/\/).*/g,'');for(const o of code.matchAll(/^[ \t]*opcode[ \t]+(\w+)([\s\S]*?)^[ \t]*endop/gm))if(new RegExp('\\b'+o[1]+'\\b').test(m[2])&&/\bp3\b/.test(o[2]))t+=o[2].replace(/(;|\/\/).*/g,'');
 if(!/\bp3\b|\bdeclick\b/.test(t)||/linsegr|expsegr|transegr|cossegr|madsr|mxadsr|linenr|envlpxr|xtratim|release|^\s*p3\s*(:i)?\s*=/m.test(t))return code;
 const falls=t.split('\n').some(l=>/\bp3\b/.test(l)&&/expon|expseg|transeg|cosseg/.test(l)&&!/([\w.* ]+),\s*p3[^,]*,\s*\1\s*[,)]/.test(l))||/linseg:a\([^)]*p3[^,]*, ?0\)/.test(t),len=falls?6:3600;
 const body=m[2].replace(/^([ \t]*)(outs|outall|out)([ \t]+|\()([^\n;]*?)(\)?)([ \t]*(?:;|\/\/)[^\n]*)?$/gm,(q,i,o,b,x,z,c)=>{if(b!=='(')x+=z;const A=[];let d=0,w='';for(const h of x){if(h===','&&!d){A.push(w);w='';continue}if('(['.includes(h))d++;if(')]'.includes(h))d--;w+=h}A.push(w);const y=A.map(v=>`(${v.trim()})*aknrel`).join(', ');return`${i}${o}${b==='('?`(${y})`:' '+y}`});if(body===m[2])return code;
 return code.replace(re,(q,h,b,e)=>h+'aknrel linsegr 1, 1, 1, .12, 0\n'+body+e).replace(`event_i "i", ${ph.n}+p4/1000, 0, -1, p4, p5`,`event_i "i", ${ph.n}+p4/1000, 0, ${len}, p4, p5`).replace(`event_i "i", -(${ph.n}+p4/1000), 0, 0, p4, 0`,`turnoff2 ${ph.n}+p4/1000, 4, 1`)}
/* instruments that were made for a MIDI keyboard carry a phrase in the score: p4 = key, p5 = velocity */
function phrase(csd){const sc=(csd.match(/<CsScore>([\s\S]*)<\/CsScore>/)||[])[1]||'',i=sc.search(/(?:;|\/\/) *a phrase for the keyboard/);if(i<0){const d=sc.match(/a MIDI keyboard can play instrument (\d+):[^\n]*\n\s*(i[ \t]*(\d+)[ \t]+0[ \t]+\d+[ \t]+0[ \t]+0[^\n]*)/);if(!d)return null;const N=[[0,.6,48,100],[.6,.6,55,80],[1.2,.6,60,90],[1.8,.6,63,85],[2.4,.6,67,95],[3,.6,72,110],[3.6,.6,70,90],[4.2,1.2,67,80],[5.4,2.6,48,85],[5.4,2.6,60,85],[5.4,2.6,63,85],[5.4,2.6,67,85]];return{n:d[1],N,len:8.2,drone:d[3],rest:s=>hold(s.replace(d[2],''),1)}}const L=sc.slice(i).split('\n'),N=[];let n=null;
 for(const l of L.slice(1)){const m=l.match(/^[ \t]*i[ \t]*("?[\w]+"?)[ \t]+([\d.]+)[ \t]+([\d.]+)[ \t]+(\d+)[ \t]+(\d+)[ \t]*$/);if(!m||n&&m[1]!==n)continue;n=m[1];N.push([+m[2],+m[3],+m[4],+m[5]])}
 if(!n)return null;const t0=Math.min(...N.map(x=>x[0]));N.forEach(x=>x[0]-=t0);const q=new RegExp('^[ \\t]*i[ \\t]*'+n.replace(/"/g,'"')+'[ \\t].*$','gm');
 /* a file with several instruments has a phrase for each of them. They are demonstrations: none of them stays in the score when somebody plays */
 const all=[n],F=new Set();{let inn=0;for(const l of sc.split('\n')){if(/(?:;|\/\/) *a phrase for the keyboard/.test(l)){inn=1;continue}const m=l.match(/^[ \t]*i[ \t]*("?\w+"?)[ \t]+[\d.]+[ \t]+[\d.]+[ \t]+\d+[ \t]+\d+[ \t]*$/);if(!l.trim())inn=0;if(inn&&m){F.add(l);if(!all.includes(m[1]))all.push(m[1])}}}const demo=s=>s.split('\n').filter(l=>!F.has(l)).join('\n');
 return{n:/^"/.test(n)?`nstrnum(${n})`:n,N,len:Math.max(...N.map(x=>x[0]+x[1])),all,rest:s=>hold(demo(s).replace(q,''),1).replace(/^([ \t]*i[ \t]*"?[\w.]+"?[ \t]+[\d.]+[ \t]+)(\d{1,3}(?:\.\d+)?)(?=[ \t]|$)/gm,(_,a,d)=>+d>=5?a+36000:a+d)}}
/* the score goes on while you turn the knobs: long notes stay, a short phrase starts again */
function hold(s,once){const X=[...s.matchAll(/^[ \t]*i[ \t]*("?[\w.]+"?)[ \t]+([\d.]+)[ \t]+(-?[\d.]+)/gm)].filter(m=>m[1]!=='1999'),end=Math.max(0,...X.map(m=>+m[2]+Math.abs(+m[3]))),phrase=X.filter(m=>+m[3]>0&&+m[2]+ +m[3]<end*.98-.01||+m[3]<6&&+m[3]>0).length;
 s=s.replace(/^[ \t]*(i[ \t]*1999\b|e\b).*$/gm,'').replace(/^[ \t]*f[ \t]*0[ \t].*$/gm,'');
 if(!once&&phrase>1&&end>0&&!/^[ \t]*[tsrvm]\b/m.test(s)){const P=X.map(m=>m[0]);let out=s,all='';for(let n=1;n<=Math.min(200,Math.ceil(900/end));n++)all+=s.split('\n').filter(l=>/^[ \t]*i/.test(l)&&!/^[ \t]*i[ \t]*"?[\w.]+"?[ \t]+0*\.?0*[ \t]+(\d{3,}|-)/.test(l)).filter(l=>{const m=l.match(/^[ \t]*i[ \t]*"?[\w.]+"?[ \t]+([\d.]+)[ \t]+(-?[\d.]+)/);return m&&!(+m[1]<.2&&+m[2]>=end*.95)}).map(l=>l.replace(/^([ \t]*i[ \t]*"?[\w.]+"?[ \t]+)([\d.]+)/,(_,a,b)=>a+(+b+n*end).toFixed(4))).join('\n')+'\n';
  out=out.replace(/^([ \t]*i[ \t]*"?[\w.]+"?[ \t]+)([\d.]+)([ \t]+)([\d.]+)/gm,(q,a,b,c,d)=>+b<.2&&+d>=end*.95?a+b+c+36000:q);return out+'\n'+all}
 return s.replace(/^([ \t]*i[ \t]*"?[\w.]+"?[ \t]+)([\d.]+)([ \t]+)([\d.]+)/gm,(q,a,b,c,d)=>+d>=end*.6&&+d>=3?a+b+c+36000:q)}

const STU=(()=>{
/* a line that ends the performance after some time has no place in an instrument for the keyboard */
// repairs for a long key, by id
const FIXST={'lsu-study':c=>c.replace(/delayr([ \t]+)0?\.1 ?\* ?p3/,'delayr$11.1'),
 'net-jspluck':c=>c.replace(/^([ \t]*instr[ \t]+1\b[^\n]*\n)/m,'$1irefill   ftgen     1, 0, 513, -21, 1, 32000 ; A NEW STRING FOR EACH NOTE\n'),
 'comajuncosas-cvocoder':c=>c.replace(/soundin   "hamlet.aif"/,'diskin2   "hamlet.aif", 1, 0, 1').replace('soundin("hamlet.aif")','diskin2:a("hamlet.aif", 1, 0, 1)'),
 'ezn-oscillator-sync':c=>c.replace(/\(aout ?\+ ?1\)\^/g,'limit(aout+1, 0, 4)^'),
 'cps-alves-hiway-4':c=>c.replace(/(butterlp[ \t]+\w+, )([^;\n]+?)([ \t]*(?:;.*)?)$/gm,'$1limit($2, 20, 20000)$3').replace(/(butterlp\(\w+, )(.+)\)$/gm,'$1limit($2, 20, 20000))')};
const noEnd=j=>{const f0=c=>hold(c).replace(/^[ \t]*(?:event(?:_i)?[ \t]*\(?[ \t]*"e"[^\n]*|exitnow\b[^\n]*|scoreline(?:_i)?[ \t]*\(?[ \t]*"e[ \d.]*"[^\n]*)$/gm,'')
// line and expon go on behind their end: with a long key a fall below 0 comes back louder, a glide never stops. linseg holds the last value
const hold=c0=>{/* waveset takes memory for p3 seconds: 20 are enough */const c=c0.replace(/^([ \t]*a\w*[ \t]+waveset[ \t]+[^,;\n]+,[^,;\n]*[^,;\s])(?=[ \t]*(?:;.*)?$)/gm,'$1, sr*20').replace(/\bwaveset\(([^,()]+),([^,()]+)\)/g,'waveset($1,$2, sr*20)');return/^[ \t]*opcode[ \t]+(line|expon)\b/m.test(c)?c:c.replace(/^([ \t]*(?:\w+:[ \t]*)?[gka]\w*[ \t]+)line([ \t]+[\w(.\-+])/gm,'$1linseg$2').replace(/\bline(:[ka])?\(/g,(m,t)=>'linseg'+(t||'')+'(').replace(/^([ \t]*(?:\w+:[ \t]*)?[gka]\w*[ \t]+)expon([ \t]+)([\d.]+)([ \t]*,[^,\n;]+,[ \t]*)([\d.]+)(?=[ \t]*(?:;.*)?$)/gm,(m,a,b,x,d,y)=>+x<+y?a+'expseg'+b+x+d+y+', 1, '+y:m)},f=c=>c&&f0(c);const F=FIXST[j.id]||(c=>c);return{...j,classic:F(f(j.classic)),modern:j.modern&&F(f(j.modern))}};
const N=x=>+(+x).toPrecision(6),q=s=>String(s).replace(/"/g,"'");
/* ---- the rack: the same for every instrument. [channel, name, short, CC, first value 0 to 1, format] ---- */
/* The CC numbers that Dr. B chose, the same for every instrument: 1 volume, 10 pan, 64 sustain pedal, 21 attack, 22 release, 23 cutoff, 24 resonance, 25 delay send, 26 delay time, 27 chorus send, 28 reverb send.
   The first values are a warm, full sound: some chorus, delay and reverb. The preset Original sound takes everything away. */
const OPT=(...a)=>['opt',a],RACK=[
 ['Filter and EQ',[['x_fc','Filter cutoff','Cutoff',23,1,['exp',40,18000,'Hz']],['x_fq','Filter resonance','Resonance',24,.02,['lin',.5,12,'']],['x_ft','Filter type','Type',3,0,OPT('low-pass','high-pass','band-pass')],['x_lo','EQ low','Low',18,.56,['lin',-15,15,'dB']],['x_mi','EQ middle','Middle',19,.5,['lin',-15,15,'dB']],['x_hi','EQ high','High',20,.48,['lin',-15,15,'dB']]]],
 ['Stereo delay',[['x_dm','Delay send','Send',25,.2,['lin',0,100,'%']],['x_dt','Delay time','Time',26,.32,['lin',20,1200,'ms']],['x_df','Delay feedback','Feedback',12,.4,['lin',0,90,'%']],['x_dc','Delay tone','Tone',13,.6,['exp',400,14000,'Hz']]]],
 ['Chorus',[['x_cm','Chorus send','Send',27,.35,['lin',0,100,'%']],['x_cr','Chorus rate','Rate',14,.4,['exp',.05,6,'Hz']],['x_cd','Chorus depth','Depth',15,.35,['lin',.2,9,'ms']]]],
 ['Stereo reverb',[['x_rm','Reverb send','Send',28,.34,['lin',0,100,'%']],['x_rs','Reverb size','Size',16,.8,['lin',.5,.97,'']],['x_rc','Reverb tone','Tone',17,.62,['exp',800,16000,'Hz']]]],
 ['Space',[['x_sp','Space','Field',85,.5,OPT('stereo','wide stereo','ambisonic, for headphones')],['x_wd','Width','Width',86,.35,['lin',0,100,'%']],['x_tu','Turn','Turn',87,0,['lin',0,30,'rpm']]]],
 ['Warmth and limiter',[['x_dr','Warmth (tanh distortion)','Warmth',9,.1,['lin',0,100,'%']],['x_li','Limiter push','Push',88,.17,['lin',0,18,'dB']],['x_lr','Limiter release','Release',89,.45,['exp',.02,1,'s']]]],
 ['Output',[['x_vo','Output volume','Volume',1,.8,['lin',-40,10,'dB']],['x_pa','Output pan','Pan',10,.5,['lin',-100,100,'']]]]];
/* the places in the rack where an effect of your own can go. fx: [{n: name, c: code, at: place, cc: [amount, fader 1, 2, 3]}] */
const PLACES={'=eq':['the EQ',['x_lo','x_mi','x_hi']],'=dr':['the warmth',['x_dr']],'=ch':['the chorus',['x_cm','x_cr','x_cd']],'=dl':['the stereo delay',['x_dm','x_dt','x_df','x_dc']],'=rv':['the stereo reverb',['x_rm','x_rs','x_rc']],'+0':['at the beginning, before the EQ'],'+1':['before the chorus'],'+2':['after the delay, before the reverb'],'+3':['at the end, after the reverb']};
const gone=fx=>new Set(fx.flatMap(f=>PLACES[f.at]?.[1]||[]));
/* two effects can have opcodes with the same names, and the instrument, too: each effect gets its own */
const mine=(c,k)=>{const n=new Set([...c.matchAll(/^[ \t]*opcode[ \t]+(\w+)/gm)].map(m=>m[1]));return c.split('\n').map(l=>{const i=l.search(/;|\/\//),a=i<0?l:l.slice(0,i);return a.replace(/"[^"]*"|\b[A-Za-z_]\w*\b/g,w=>n.has(w)?(w==='MyEffect'?w+k:w+'_'+k):w)+(i<0?'':l.slice(i))}).join('\n')};
const CC_AT=21,CC_RE=22,FREE=[31,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,91,95,2,4,5,8,11,7];
/* a set-up of the rack for one click; what is not named here is neutral */
const ZERO={x_fc:1,x_fq:.02,x_ft:0,x_lo:.5,x_mi:.5,x_hi:.5,x_dr:0,x_li:0,x_lr:.45,x_dm:0,x_dt:.32,x_df:.4,x_dc:.6,x_cm:0,x_cr:.4,x_cd:.35,x_rm:0,x_rs:.72,x_rc:.62,x_sp:0,x_wd:.35,x_tu:0,x_pa:.5,s_kt:0,s_vf:0,s_va:0},WARM=Object.fromEntries(RACK.flatMap(r=>r[1]).map(c=>[c[0],c[4]]));
const SPACES={'Warm and full (the default)':WARM,'Original sound, no effects':{},'Concert hall':{x_cm:.15,x_rm:.45,x_rs:.88,x_rc:.62,x_sp:.5,x_wd:.4},'Echoes':{x_cm:.2,x_dm:.42,x_dt:.31,x_df:.55,x_rm:.2},'Cathedral of echoes':{x_cm:.25,x_dm:.45,x_dt:.48,x_df:.62,x_dc:.5,x_rm:.48,x_rs:.93,x_rc:.5,x_sp:.5,x_wd:.6},'Thick chorus':{x_cm:.75,x_cr:.45,x_cd:.55,x_lo:.58,x_rm:.2,x_sp:.5,x_wd:.6},'Dark and close':{x_fc:.55,x_fq:.08,x_lo:.62,x_cm:.25,x_rm:.14,x_rs:.4},'Drive and slap':{x_dr:.35,x_dm:.3,x_dt:.08,x_df:.25,x_hi:.56,x_rm:.12},'Around your head (headphones)':{x_cm:.3,x_sp:1,x_wd:.6,x_tu:.2,x_rm:.22,x_rs:.7}};
/* the score calls the instrument with p3; what does a held key do with it? */
const strip=l=>l.replace(/(;|\/\/).*$/,'').replace(/\/\*.*?\*\//g,'');
function body(code,n){const re=new RegExp('(^[ \\t]*instr[ \\t]+(?:[\\w]+[ \\t]*,[ \\t]*)*\\+?'+String(n).replace(/"/g,'')+'\\b[^\\n]*\\n)([\\s\\S]*?)(^[ \\t]*endin)','m');return[re,code.match(re)]}
function length(code,n){const[,m]=body(code,n);if(!m)return{shape:0,uses:0,rel:1};let t=m[2].split('\n').map(strip).join('\n');for(const o of code.matchAll(/^[ \t]*opcode[ \t]+(\w+)([\s\S]*?)^[ \t]*endop/gm))if(new RegExp('\\b'+o[1]+'\\b').test(t))t+='\n'+o[2].split('\n').map(strip).join('\n');
 for(const a of t.matchAll(/^[ \t]*(\w+)(?::i)?[ \t]*(?:=|init)[ \t]*p3[ \t]*$/gm))t=t.replace(new RegExp('\\b'+a[1]+'\\b','g'),'p3');
 const rel=/linsegr|expsegr|transegr|cossegr|madsr|mxadsr|linenr|envlpxr|xtratim|\brelease\b/.test(t),uses=/\bp3\b/.test(t);let shape=0;
 for(let l of t.split('\n')){if(!/\bp3\b/.test(l)||/^[ \t]*p3[ \t]*(=|init)[ \t]*p3/.test(l))continue;l=l.replace(/\blinen(:[ak])?([ \t]+|\()[^,]+,[^,]+,\s*p3\s*,/g,'').replace(/([\w.]+)\s*,\s*p3\s*-[^,]+,\s*\1(?=\s*[,)]|\s*$)/g,'').replace(/([\w.]+)\s*,\s*p3\s*,\s*\1(?=\s*[,)]|\s*$)/g,'').replace(/^[ \t]*p3[ \t]+p3[ \t]*$/,'').replace(/\bp3[ \t]*-[ \t]*[\w.]+/,m=>/^\s*i\w*\s*(=|init)/.test(l)?m:'');if(/\bp3\b/.test(l))shape=1}
 return{shape,uses,rel}}
/* the envelope of the global section: every sound that leaves the instrument goes through aStRel. env: {own, div}, own = the instrument has a release of its own; div = 2 when a key starts an instrument that adds the key number to p1 once more */
function fade(code,n,env){const[re,m]=body(code,n);if(!m)return code;const split=x=>{const A=[];let d=0,w='';for(const h of x){if(h===','&&!d){A.push(w);w='';continue}if('(['.includes(h))d++;if(')]'.includes(h))d--;w+=h}A.push(w);return A},mul=v=>/\bigoto\b/.test(m[2])?`(${v.trim()})*aStRel`:`StudioOut(${env?.key===2?`StudioShift(${v.trim()}, iStKp)`:`(${v.trim()})`}*aStRel, kStCut)`,cm=c=>c?' '+c.trim():'';
 let b=m[2].replace(/^([ \t]*)(outs1|outs2|outs|outall|outc|outq|out)([ \t]+|\()([^\n;]*?)(\)?)([ \t]*(?:;|\/\/)[^\n]*)?$/gm,(_,i,o,b,x,z,c)=>{if(b!=='('){x+=z;z=''}const y=split(x).map(mul).join(', ');return`${i}${o}${b==='('?`(${y})`:' '+y}${cm(c)}`})
  .replace(/^([ \t]*)(g?a\w*)([ \t]*=[ \t]*)\2([ \t]*\+[ \t]*)([^\n;]*?)([ \t]*(?:;|\/\/)[^\n]*)?$/gm,(q,i,v,e,p,x,c)=>/^ga/.test(v)?`${i}${v}${e}${v}${p}${mul(x)}${cm(c)}`:q)
  .replace(/^([ \t]*)(ga\w*)([ \t]*\+=[ \t]*)([^\n;]*?)([ \t]*(?:;|\/\/)[^\n]*)?$/gm,(_,i,v,e,x,c)=>`${i}${v}${e}${mul(x)}${cm(c)}`)
  .replace(/^([ \t]*)vincr([ \t]+|\()(ga\w*)[ \t]*,([^\n;]*?)(\)?)([ \t]*(?:;|\/\/)[^\n]*)?$/gm,(_,i,b,v,x,z,c)=>{if(b!=='('){x+=z;z=''}return`${i}vincr${b}${v}, ${mul(x)}${z}${cm(c)}`})
  .replace(/^([ \t]*)(chnmix|zawm)([ \t]+|\()([^\n;]*?)(\)?)([ \t]*(?:;|\/\/)[^\n]*)?$/gm,(_,i,o,b,x,z,c)=>{if(b!=='('){x+=z;z=''}const A=split(x);A[0]=mul(A[0]);return`${i}${o}${b}${A.join(',')}${z}${cm(c)}`});
 if(b===m[2])b=b.replace(/^([ \t]*)(ga\w*)([ \t]*=[ \t]*)([^\n;]*?)([ \t]*(?:;|\/\/)[^\n]*)?$/gm,(q,i,v,e,x,c)=>/^[-\d.]+$/.test(x.trim())?q:`${i}${v}${e}${mul(x)}${cm(c)}`);
 if(b===m[2])return code;
 return code.replace(re,(_,h,x,z)=>h+`aStRel, kStCut StudioEnv p1, ${env?.div||1}, ${env?.own?1:0}, ${env?.vl?1:0}`.padEnd(46)+'; STUDIO: ENVELOPE, KEY AND VELOCITY\n'+(env?.key?`iStKp     StudioKey p1, ${env.div||1}`.padEnd(46)+'; EACH KEY PLAYS ITS OWN PITCH\n':'')+b.replace(/^aknrel linsegr.*$/m,'aknrel init 1')+z)}
/* pitch bend, vibrato and tuning: the frequency of every oscillator, string, pipe and sample player is multiplied with gkStPch */
const FARG={0:'phasor|phasorbnk|syncphasor|grain2|grain3|crossfm|crosspm|crosspmi|crossfmi|vco2ft',1:'oscil|oscili|oscil3|oscilikt|poscil|poscil3|buzz|gbuzz|vco|vco2|foscil|foscili|pluck|fof|fof2|grain|loscil|loscil3|lposcil|lposcil3|flooper2|lposcila|wgbow|wgflute|wgclar|wgbrass|wgbowedbar|mandol|marimba|vibes|gogobel|moog|voice|shaker|fmbell|fmrhode|fmwurlie|fmmetal|fmpercfl|fmb3|fmvoice|scans|xscans|vosim|adsynt|adsynt2|oscbnk|wterrain|squinewave|diskin|diskin2|sndloop|pvsadsyn_|gendy_',2:'fog|sndwarp|sndwarpst|syncgrain|mincer|temposcal|pvsadsyn'},FAT={};for(const k in FARG)for(const o of FARG[k].split('|'))FAT[o]=+k;FAT.syncphasor=0;
const NOB=/\bp3\b|\bi?dur\b|\bik?nd?ur\b|gkStPch/;
function bendIn(txt){const sp=x=>{const A=[];let d=0,w='',q=0;for(const h of x){if(h==='"')q=!q;if(h===','&&!d&&!q){A.push(w);w='';continue}if('(['.includes(h))d++;if(')]'.includes(h))d--;w+=h}A.push(w);return A},mul=(A,k)=>{const v=A[k];if(v==null||NOB.test(v)||/^\s*(-?[\d.]+)\s*$/.test(v)&&+v<20)return 0;A[k]=(v.match(/^\s*/)[0]||' ')+`(${v.trim()})*gkStPch`;return 1};
 return txt.split('\n').map(l=>{const c=l.search(/;|\/\//),t=c<0?l:l.slice(0,c),z=c<0?'':l.slice(c);
  let m=t.match(/^(\s*)((?:g?a\w*)(?:\s*,\s*g?a\w*)*)(\s+)(\w+)(\s+)([^=(].*|\([^=]*)$/);if(m&&m[4]in FAT&&!/^\s*=/.test(m[6])){const A=sp(m[6]);if(mul(A,FAT[m[4]]))return m[1]+m[2]+m[3]+m[4]+m[5]+A.join(',').trimEnd()+(z?' '+z:'')}
  /* functions: poscil(a, f, t), poscil:a(...) */
  if(/^\s*(g?[ki]\w*\s*(=|\+=)|\w+(@global)?:[kiS]\s*=|if\b|elseif\b)/.test(t))return l;let o='',i=0,ch=0;const re=/\b([a-z]\w*)(:a)?\(/g;let x;while(x=re.exec(t)){if(!(x[1]in FAT)||x.index<i)continue;let d=1,j=re.lastIndex;while(j<t.length&&d){if('(['.includes(t[j]))d++;if(')]'.includes(t[j]))d--;j++}const A=sp(t.slice(re.lastIndex,j-1));for(let q=0;q<A.length;q++)if(q!==FAT[x[1]]&&/\w\(/.test(A[q]))A[q]=bendIn(' ax = '+A[q]).slice(6);const h=mul(A,FAT[x[1]]);if(!h&&A.join(',')===t.slice(re.lastIndex,j-1))continue;o+=t.slice(i,re.lastIndex)+A.join(',')+')';i=j;ch=1;re.lastIndex=j}return ch?o+t.slice(i)+z:l}).join('\n')}
function bend(code,n){const[re,m]=body(code,n);if(!m)return code;let t=m[2],c=code.replace(re,(_,h,x,z)=>h+bendIn(x)+z);const seen=new Set();for(let go=1;go;){go=0;for(const u of c.matchAll(/^[ \t]*opcode[ \t]+(\w+)[^\n]*\n([\s\S]*?)^[ \t]*endop/gm))if(!seen.has(u[1])&&!/^StudioEnv|^StControl/.test(u[1])&&new RegExp('\\b'+u[1]+'\\b').test(t)){seen.add(u[1]);t+=u[2];const w=bendIn(u[2]);if(w!==u[2]){c=c.replace(u[2],()=>w)}go=1;break}}return c}
/* a sound with a fixed pitch follows the keys: what listens to the pitch bend listens to the key of its note, too */
function keyed(code,n){const[re,m]=body(code,n);if(!m)return code;const k='(gkStPch*iStKp)';let c=code.replace(re,(_,h,x,z)=>h+x.replace(/\bgkStPch\b/g,k)+z);return c.replace(/^([ \t]*opcode[ \t]+(\w+)[^\n]*\n)([\s\S]*?)(^[ \t]*endop)/gm,(q,h,w,x,z)=>/^St(udio|Control)/.test(w)||!/\bgkStPch\b/.test(x)?q:h+x.replace(/\bgkStPch\b/g,k).replace(/^((?:[^\n]*\bsetksmps\b[^\n]*\n)?)/,(a)=>a+'iStKp     StudioKey p1, 1\n')+z)}
/* a key can start one instrument that starts another one, which makes the sound */
function sounding(c,n0){const n=String(n0).replace(/^nstrnum\("?|"?\)$/g,''),[,m]=body(c,n);if(!m)return null;if(fade(c,n)!==c)return[n,1];if(!/^\d+$/.test(n))return null;for(const e of m[2].matchAll(/event_i[^\n]*?"i"\s*,\s*(p1\s*\+\s*1|\d+)/g)){const p=/^p1/.test(e[1]),t=p?String(+n+1):e[1];if(body(c,t)[1]&&fade(c,t)!==c)return[t,p?2:1]}return null}
/* ADSR, and the release that takes over from the instrument. A table counts the strokes of every key, so a note knows when its key went up. */
const ENVCODE=`giStKey   ftgen     29002, 0, -128, -2, 0
giStVel   ftgen     29003, 0, -128, -2, 0
giStDn    ftgen     29005, 0, -128, -2, 0
giStCut   ftgen     29006, 0, -128, -2, 0
giStCnt   init      0
gkStInst  init      0
gkStMK    init      0
gkStSt    init      0
gkStEnd   init      0
gkStBase  init      60
gkStTgt   init      60
gkStCur   init      60
gkStSnp   init      1
gkStKy    init      1
; ATTACK, DECAY, SUSTAIN AND RELEASE FOR ONE NOTE. AT THE TOP OF THE RELEASE FADER THE INSTRUMENT KEEPS ITS OWN RELEASE.
          opcode    StudioEnv, ak, iiii
inote, idiv, iown, iloud xin
ikey      =         int(int(frac(inote)*1000+.01)/idiv)
iv        chnget    "s_at"
iat       =         0.001*3000^iv
ivel      table     ikey, giStVel     ; 0 TO 1
iva       chnget    "s_va"
iat       =         iat+iva*(1-ivel)*.4 ; A SOFT NOTE STARTS MORE SLOWLY
iv        chnget    "s_de"
ide       =         0.01*800^iv
isu       chnget    "s_su"
istroke   table     ikey, giStKey
kstroke   table     ikey, giStKey
krel      init      1
kv        chnget    "s_re"
kre       =         0.02*400^kv
kcu       table     ikey, giStCut
kre       =         (istroke <= kcu ? .004 : kre) ; ONE VOICE: THE NEXT NOTE ENDS THIS ONE AT ONCE
          if        kstroke != istroke then
krel      =         max(0, krel-ksmps/(sr*kre))
          endif
kenv      linseg    (iat < .002 ? 1 : 0), iat, 1, ide, isu, 1, isu
ito       =         1
          if        iloud == 1 then
ito       chnget    "s_to"
ito       =         1+ito*(ivel*1.27-1)
          endif
aenv      interp    kenv*krel*krel*ito
kkt       chnget    "s_kt"
kvf       chnget    "s_vf"
kcut      =         gkx_fc*semitone((ikey-60)*kkt*1.5-kvf*60*(1-ivel)) ; THE FILTER OPENS WITH THE KEY AND THE VELOCITY
kcut      limit     kcut, 30, 20000
          if        iown == 0 then
aend      linsegr   1, 1, 1, .02, 0
aenv      =         aenv*aend
          endif
          xout      aenv, kcut
          endop
; EVERY KEY PLAYS ITS PITCH: 1 AT MIDDLE C, 2 AN OCTAVE HIGHER. p1 HOLDS THE NUMBER OF THE KEY
          opcode    StudioKey, i, ii
inote, idiv xin
ikey      =         int(int(frac(inote)*1000+.01)/idiv)
          xout      (ikey == 0 || i(gkStKy) == 0 ? 1 : semitone(ikey-60))
          endop
; THE SAME FOR A SOUND WITHOUT AN OSCILLATOR TO TUNE: TWO MOVING DELAYS
          opcode    StudioShift, a, ai
ain, irat xin
aout      =         ain
          if        irat != 1 then
aph       phasor    (1-irat)/.07
aph2      =         frac(aph+.5)
aS1       vdelay3   ain, aph*70+.1, 100
aS2       vdelay3   ain, aph2*70+.1, 100
awn       =         1-abs(2*aph-1)
aout      =         aS1*awn+aS2*(1-awn)
          endif
          xout      aout
          endop
; THE FILTER OF ONE NOTE
          opcode    StudioOut, a, ak
ain, kcut xin
aout      =         ain
          if        kcut < 17500 || gkx_ft > 0 then
aout      zdf_2pole ain, kcut, gkx_fq, gkx_ft
          endif
          xout      aout
          endop`;
const HEAD='(^[ \\t]*0dbfs[ \\t]*=[^\\n]*$)';
function rackCsd(nch,trim=1,filt=1,shift=0,fx=[]){const put=at=>{fx.forEach((f,i)=>{if(f.at!==at)return;const k=i+1,N3=FX.names(f.c);L(`if gke${k}_a > .1 then`,`EFFECT ${k}, ${q(f.n).toUpperCase()}${at[0]==='='?', IN PLACE OF '+PLACES[at][0].toUpperCase():''}`);L(`aWL, aWR  MyEffect${k} aL, aR, ${[1,2,3].map(j=>/^mix$/i.test(N3[j-1])?'1':N3[j-1]==='-'?'.5':`gke${k}_${j}`).join(', ')}`);L(`kmx       =         gke${k}_a*.01`);L(`aL        =         aL*(1-kmx)+aWL*kmx`);L(`aR        =         aR*(1-kmx)+aWR*kmx`);L('endif')})},no=at=>{const y=fx.some(f=>f.at===at);if(y)put(at);return y};const c=(k)=>`k_${k}`,S='kSt';let o=[];const L=(s,x)=>o.push(x?s.padEnd(46)+'; '+x:s);
 L('          instr     29999',"STUDIO: ALL SOUND PASSES THROUGH HERE. THE HIGH NUMBER PUTS IT AFTER ALL THE OTHERS");
 const ch=nch===1?['aInL']:Array.from({length:nch},(_,i)=>i===0?'aInL':i===1?'aInR':'aIn'+(i+1));
 L(ch.join(', ')+' monitor','WHAT THE INSTRUMENTS SENT TO THE OUTPUT');
 const tr=trim===1?'':`*${trim}`,su=x=>tr&&x.length>1?`(${x.join('+')})`:x.join('+');L(`aL        =         ${su(ch.filter((_,i)=>i%2===0))}${tr}`,tr&&'THE SAME LEVEL FOR EVERY INSTRUMENT');L(`aR        =         ${nch===1?'aInL':su(ch.filter((_,i)=>i%2))}${tr}`);
 if(shift){L('kon       =         (abs(gkStSem) > .004 ? 1 : 0)','PITCH BEND FOR A SOUND THAT CANNOT BEND BY ITSELF: TWO MOVING DELAYS');L('kon       portk     kon, .01');L('aph       phasor    (1-gkStPch)/.08');L('aph2      =         frac(aph+.5)');L('awn       =         1-abs(2*aph-1)');for(const s of'LR'){L(`aS1       vdelay3   a${s}, aph*80+.1, 100`);L(`aS2       vdelay3   a${s}, aph2*80+.1, 100`);L(`a${s}        =         a${s}*(1-kon)+(aS1*awn+aS2*(1-awn))*kon`)}}
 if(filt){L('if gkx_fc < 17500 || gkx_ft > 0 then','THE FILTER; A FULLY OPEN LOW-PASS IS NO FILTER');
 L('kmode     =         gkx_ft');
 for(const s of'LR')L(`aF${s}       svfilter_st a${s}, gkx_fc, gkx_fq, kmode`);
 L('aL        =         aFL');L('aR        =         aFR');L('endif')}
 put('+0');if(!no('=eq')){L('if abs(gkx_lo)+abs(gkx_mi)+abs(gkx_hi) > .1 then','THREE BANDS OF EQ');
 for(const s of'LR'){L(`aE${s}       pareq     a${s}, 160, ampdb(gkx_lo), .707, 1`);L(`aE${s}       pareq     aE${s}, 1000, ampdb(gkx_mi), .7, 0`);L(`aE${s}       pareq     aE${s}, 5000, ampdb(gkx_hi), .707, 2`)}
 L('aL        =         aEL');L('aR        =         aER');L('endif')}
 if(!no('=dr')){L('if gkx_dr > .5 then','DRIVE');L('kdrv      =         1+gkx_dr*.12');L('kmk       =         1/(1+gkx_dr*.06)');for(const s of'LR')L(`a${s}        =         tanh(a${s}*kdrv)*kmk`);L('endif')}
 put('+1');if(!no('=ch')){L('klfo1     poscil    gkx_cd, gkx_cr','CHORUS: THE COPIES CROSS THE SIDES');L('klfo2     poscil    gkx_cd, gkx_cr*1.17, -1, .33');L('alfo1     interp    klfo1');L('alfo2     interp    klfo2');
 L('aC1       vdelay3   aL, 13+alfo1, 40');L('aC2       vdelay3   aR, 17+alfo2, 40');L('kcm       =         gkx_cm*.008');L('aL        =         aL*(1-kcm*.25)+aC2*kcm');L('aR        =         aR*(1-kcm*.25)+aC1*kcm')}
 if(!no('=dl')){L('adt       interp    gkx_dt','STEREO DELAY: THE ECHOES CROSS FROM SIDE TO SIDE');L('aDL       init      0');L('aDR       init      0');L('abL       delayr    1.5');L('aTL       deltap3   adt/1000');L('          delayw    aL+aDR*gkx_df*.01');L('abR       delayr    1.5');L('aTR       deltap3   adt*.75/1000');L('          delayw    aR+aDL*gkx_df*.01');L('aDL       tone      aTL, gkx_dc');L('aDR       tone      aTR, gkx_dc');
 L('aL        =         aL+aDL*gkx_dm*.01');L('aR        =         aR+aDR*gkx_dm*.01')}
 put('+2');if(!no('=rv')){L('aVL, aVR  reverbsc  aL*.7, aR*.7, gkx_rs, gkx_rc','STEREO REVERB');L('krm       =         gkx_rm*.01');L('aL        =         aL*(1-krm*.4)+aVL*krm');L('aR        =         aR*(1-krm*.4)+aVR*krm')}
 put('+3');
 L('if gkx_sp == 1 then','WIDE STEREO: MORE SIDE, AND A NEW SIDE FOR A MONO SOUND');L('aMid      =         (aL+aR)*.5');L('aSid      =         (aL-aR)*.5');L('aNew      vdelay3   aMid, a(11.3), 20');L('aNew      butterhp  aNew, 250');L('kwd       =         gkx_wd*.01');L('aSid      =         aSid*(1+kwd*1.5)+aNew*kwd*.7');L('aL        =         aMid+aSid');L('aR        =         aMid-aSid');
 L('elseif gkx_sp == 2 then','AMBISONIC: TWO SOURCES ON A CIRCLE, SIX SPEAKERS, TWO EARS');
 L('kph       phasor    gkx_tu/60');L('ktn       =         kph*360');L('kaz       =         15+gkx_wd*.75');
 L('aW1, aX1, aY1, aZ1 bformenc1 aL, ktn+kaz, 0');L('aW2, aX2, aY2, aZ2 bformenc1 aR, ktn-kaz, 0');L('aW        =         aW1+aW2');L('aX        =         aX1+aX2');L('aY        =         aY1+aY2');
 L('aEarL     =         0');L('aEarR     =         0');
 [30,90,150,-150,-90,-30].forEach(d=>{const r=d*Math.PI/180,s=Math.abs(Math.sin(r)),x=Math.asin(s),itd=N(.0875/343*(x+s)),back=Math.abs(d)>100,near=d>0?'L':'R',far=d>0?'R':'L';
  L(`aSpk      =         (aW*.707+aX*${N(Math.cos(r).toFixed(3))}+aY*${N(Math.sin(r).toFixed(3))})*.27`,`SPEAKER AT ${d} DEGREES`);if(back)L('aSpk      tone      aSpk, 5500');L(`aFar      delay     aSpk, ${itd.toFixed(6)}`);L(`aFar      tone      aFar, ${Math.round(6500-4900*s)}`);L(`aEar${near}     =         aEar${near}+aSpk`);L(`aEar${far}     =         aEar${far}+aFar*${(1-.45*s).toFixed(2)}`)});
 L('aL        =         aEarL');L('aR        =         aEarR');L('endif');
 L('kpush     =         ampdb(gkx_li)','LIMITER: IT HEARS BOTH SIDES, AND LOOKS 2 MS AHEAD');L('aL        =         aL*kpush');L('aR        =         aR*kpush');L('apk       =         max(abs(aL), abs(aR))');L('apk       follow2   apk, .0007, gkx_lr');L('agn       =         .89/max(apk, a(.89))');L('aL        delay     aL, .002');L('aR        delay     aR, .002');L('aL        =         aL*agn');L('aR        =         aR*agn');
 L('kvo       =         ampdb(gkx_vo)','VOLUME, PAN AND A SOFT CEILING');L('kpa       =         gkx_pa*.01');L('aL        =         aL*kvo*(kpa > 0 ? 1-kpa : 1)');L('aR        =         aR*kvo*(kpa < 0 ? 1+kpa : 1)');L('aL        clip      aL, 0, 1, .85');L('aR        clip      aR, 0, 1, .85');
 L(`          outc      ${ch.map((x,i)=>(i===0?'aL':i===1?'aR':'0')+'-'+x).join(', ')}${nch===1?', aR':''}`,'THE NEW SOUND TAKES THE PLACE OF THE OLD ONE');L('          endin');
 return o.map(l=>l.startsWith('if')||l.startsWith('e')?'          '+l:l).join('\n').replace(/svfilter_st (a[LR]), gkx_fc, gkx_fq, kmode/g,'zdf_2pole $1, gkx_fc, gkx_fq, kmode')}
const AMPL=/^(i?k?(out ?)?(amp(litude)?|level|lev|vel(ocity)?|vol(ume)?|gain|pk ?amp|loudness|maxamp)( \(db\))?)$/i;
/* the notes of one instrument in the score, in seconds: [start, p3, p4 ...]. null when the score has something that is not written out in numbers */
function tune(csd,n0,np){const n=String(n0).replace(/"/g,''),sc=((csd.match(/<CsScore>([\s\S]*?)<\/CsScore>/)||[])[1]||'').replace(/\/\*[\s\S]*?\*\//g,''),out=[];let sec=[],off=0,T=[[0,60]],bad=0,last={},all=0;
 const time=b=>{let t=0;for(let i=0;i<T.length;i++){const[b0,x0]=T[i],nx=T[i+1];if(b<=b0)break;const e=nx?Math.min(b,nx[0]):b,x1=nx?x0+(nx[1]-x0)*(e-b0)/Math.max(nx[0]-b0,1e-9):x0;t+=(e-b0)*120/(x0+x1)}return t},flush=()=>{for(let c=0;c<np+1;c++)for(let i=0;i<sec.length;i++)if(/^[<>]$/.test(sec[i][c])){let a=i-1,b=i+1;while(b<sec.length&&/^[<>]$/.test(sec[b][c]))b++;if(a<0||b>=sec.length){bad=1;return}const A=+sec[a][c],B=+sec[b][c];for(let k=i;k<b;k++)sec[k][c]=A+(B-A)*(sec[k][0]-sec[a][0])/Math.max(sec[b][0]-sec[a][0],1e-9)}
  let end=0;for(const r of sec){const a=time(+r[0]),d=+r[1],e=d<0?d:time(+r[0]+d)-a;out.push([off+a,e,...r.slice(2).map(Number)]);end=Math.max(end,a+Math.abs(e))}off+=Math.max(end,time(all));sec=[];T=[[0,60]];last={};all=0};
 for(let l of sc.split('\n')){l=l.replace(/(;|\/\/).*$/,'').trim();if(!l)continue;const o=l[0];if(o==='s'){flush();continue}if(o==='e')break;if(o==='f')continue;if(o==='t'){const v=l.slice(1).trim().split(/\s+/).map(Number);if(v.some(isNaN)||v.length<2)return null;T=[];for(let i=0;i+1<v.length;i+=2)T.push([v[i],v[i+1]]);continue}if(o!=='i')return null;
  const m=l.match(/^i\s*("[^"]*"|-?[\w.]+)\s*(.*)$/);if(!m)return null;const w=m[1].replace(/"/g,''),p=m[2].trim().split(/\s+/).filter(Boolean),k=w.replace(/\.\d+$/,''),L=last[k]||[];if(/^-/.test(w)){if(k.slice(1)===n)return null;continue}
  for(let c=0;c<Math.max(p.length,L.length);c++){if(p[c]==='.'||p[c]===undefined)p[c]=L[c];else if(c===0&&/^\+/.test(p[c]))p[c]=L.length?String(+L[0]+Math.abs(+L[1])):'0';else if(c===0&&/^\^\+/.test(p[c]))p[c]=String(+(last.__?.[0]||0)+ +p[c].slice(2))}
  last[k]=p;last.__=p;if(!isNaN(+p[0])&&!isNaN(+p[1])&&+p[1]<600)all=Math.max(all,+p[0]+Math.abs(+p[1]));if(k!==n)continue;const r=p.slice(0,np+1);while(r.length<np+1)r.push('0');if(r.some(x=>!/^[<>]$/.test(x)&&isNaN(+x)))return null;sec.push(r)}
 flush();if(bad||out.length<2)return null;out.sort((a,b)=>a[0]-b[0]);const t0=out[0][0];out.forEach(r=>r[0]-=t0);const max=Math.floor(3000/(np+1)),R=out.slice(0,max),len=R.reduce((e,r)=>Math.max(e,r[0]+Math.abs(r[1])),0);return R.length<2||R.some(r=>r.some(x=>!isFinite(x)))||len>3600?null:{R,len}}
/* what can the keyboard do with this instrument? */
function plan(j){const g=typeof knobs==='function'?knobs(j.classic):{K:[]},v=j.live;if(g.ph)return{kind:'kb',g};if(!v||!v.rows.length)return null;
 const P=v.p.filter(p=>p.p-3<v.rows[0].length&&!p.nu).map((p,i)=>({...p,i,vary:new Set(v.rows.map(r=>r[p.p-3])).size>1})),m0=P.find(p=>['pch','cps','key'].includes(p.k));if(m0?.k==='cps')for(const p of P)if(!p.k&&/fre?q|cps|hz/i.test(p.label)&&/mod|car/i.test(p.label)&&Math.max(...v.rows.map(r=>r[p.p-3]))>20)p.k='cps'; /* the modulators of FM go with the key */
 const pit=P.filter(p=>['pch','cps','key'].includes(p.k)),main=pit[0],amp=P.find(p=>p!==main&&(p.k==='db'||AMPL.test(p.label)&&!(/^level$/i.test(p.label)&&Math.max(...v.rows.map(r=>Math.abs(r[p.p-3])))>4)));return{kind:main?'pitch':'notes',g,v,P,pit,main,amp}}
function benda(j,pl){if(pl.kind==='kb'){const g=pl.g;if(g.bend)return 1;const t=sounding(g.code,g.ph.n);return t&&bend(g.code,t[0])!==g.code}const n=String(pl.v.i).replace(/"/g,'');return bend(j.classic,n)!==j.classic}
function build(j,title,trim=1,km=0,kd='',fx=[]){j=noEnd(j);if(j.pc){j=pieceOf(j);if(!j)return null}const pl=plan(j);if(!pl)return null;const TU=pl.kind==='kb'?(pl.g.ph?.N?.length>1?{R:pl.g.ph.N.map(x=>[...x]),len:pl.g.ph.len+.4}:null):tune(j.classic,pl.v.i,pl.v.rows[0].length),MO=[['key',j.isPiece?'the piece, at the pitch of the key':'one note'],...(pl.kind==='notes'?[['same',j.isPiece?'the piece, always at its own pitch':'one note, fixed pitch']]:[]),...(pl.v?.rows.length>1&&pl.kind!=='kb'?[['row','a score note for each key']]:[]),...(TU?[['all',pl.kind==='kb'?'a little tune':'the whole score']]:[])],mi=k=>MO.findIndex(m=>m[0]===k);const OUT=gone(fx),RK=RACK.map(([n,l])=>[n,l.filter(c=>!OUT.has(c[0]))]).filter(x=>x[1].length),CF=new Set(fx.flatMap(f=>f.cc||[]).filter(c=>c>=0));const ctl=[],groups=[[],[],[]],short={},presets={},used=new Set([64,CC_AT,CC_RE,5,29,30,65,75,76,77,78,92,93,94,...CF,...RK.flatMap(r=>r[1].map(c=>c[3]))]);let fi=0;
 const cc=()=>{while(used.has(FREE[fi]))fi++;const c=FREE[fi]??-1;used.add(c);return c};
 const add=(list,ch,name,sh,c,v,f)=>{if(CF.has(c)&&!/^e\d/.test(ch))c=null;ctl.push([ch,name,c??cc(),Math.min(1,Math.max(0,+(+v).toFixed(6))),f]);short[ch]=sh;list.push(ch)};
 const fmt=(lo,hi,int,k)=>int&&hi-lo<=12&&hi>lo?['opt',Array.from({length:hi-lo+1},(_,i)=>String(lo+i))]:lo>0&&hi/lo>=50?['exp',lo,hi,k||'']:['lin',lo,hi,k||''],un=(f,x)=>f[0]==='opt'?(f[1].length<2?0:f[1].indexOf(String(Math.round(x)))/(f[1].length-1)):f[0]==='exp'?Math.log(Math.max(x,f[1])/f[1])/Math.log(f[2]/f[1]):f[2]===f[1]?0:(x-f[1])/(f[2]-f[1]);
 const real={},round=new Set(),K=pl.g.K||[],inst=[];let long1=x=>x,d00=1,v=pl.v,F={},env=0;const addEnv=()=>{if(!env)return;const l=[];add(l,'s_at','Envelope attack','Attack',CC_AT,0,['exp',.001,3,'s']);add(l,'s_de','Envelope decay','Decay',29,.5,['exp',.01,8,'s']);add(l,'s_su','Envelope sustain','Sustain',30,1,['lin',0,100,'%']);add(l,'s_re','Envelope release','Release',CC_RE,env.own?1:.38,['exp',.02,8,'s',env.own?'its own':'']);add(l,'s_va','Velocity to attack: soft notes start slowly','Vel. to attack',94,/^(drum|pluck|bell|keys|effect)$/.test(kd)?0:.12,['lin',0,100,'%']);groups[0].push(['Envelope, for the whole note',l])},addPit=()=>{const l=[];add(l,'t_tu','Tuning','Tuning',75,.5,['lin',-12,12,'st']);add(l,'t_be','Range of the pitch bend','Bend range',78,2/12,['lin',0,12,'st']);add(l,'t_vi','Vibrato depth (also aftertouch)','Vibrato',77,0,['lin',0,1,'st']);add(l,'t_vr','Vibrato rate','Rate',76,.45,['lin',1,10,'Hz']);PG=['Pitch',l]};let PG=null;
 if(pl.kind!=='kb'){const rows=v.rows,r0=rows[0],play=[];const hiD=Math.max(12,2*Math.max(...rows.map(r=>r[0]))),loD=Math.min(.05,...rows.map(r=>Math.max(r[0],.01)));
  for(const p of pl.P){if(!p.show&&!p.vary)continue;const xs=rows.map(r=>r[p.p-3]);let lo=Math.min(p.lo,...xs),hi=Math.max(p.hi,...xs);if(!(hi>lo))hi=lo+1;const all=p.int&&xs.every(Number.isInteger);if(all&&!/rate|fre?q|speed|depth|time|level|hz|dur|amp|pan|cutoff|index|cf\b|bw/i.test(p.label))round.add('p'+p.p);const int=p.int&&xs.every(Number.isInteger)&&Number.isInteger(lo)&&Number.isInteger(hi)&&/\bfn\b|fn$|table|type|wave|\bnum|\bop\b|algo|ftable|mode|switch/i.test(p.label);F[p.p]=p===pl.main&&p.k==='pch'?['lin',lo,hi,'']:fmt(lo,hi,int,p.k==='cps'?'Hz':p.k==='db'?'dB':'')}
  const names=pl.P.map(p=>p.label.toLowerCase()),odd=p=>/^level$/i.test(p.label)&&Math.max(...rows.map(r=>Math.abs(r[p.p-3])))>4,lb=l=>/^i[a-z]{2,8}\d*$/i.test(l)&&!/^(in|iter|imp|int|ind)/i.test(l)?l.slice(1):l,nm=p=>/^p\d+$|=/i.test(p.label.replace(/^p\d+ = /i,''))?'p'+p.p:(l=>q(l[0].toUpperCase()+l.slice(1)))(lb(p.label.replace(/^p\d+ = /i,''))).slice(0,34)+(names.filter(n=>n===p.label.toLowerCase()).length>1?' p'+p.p:'');
  if(MO.length>1)add(play,'s_km','What a key plays','Keys',null,0,['opt',MO.map(m=>m[1])]);
  add(play,'s_ln',j.isPiece?'How long it plays':'Length of a note','Length',null,0,['opt',['while you hold the key','the Duration fader']]);
  const Fd=['exp',+loD.toPrecision(3),+hiD.toPrecision(4),'s'];F[3]=Fd;/* a held key wants a long note, when the sound is not a struck or plucked one */
  /* a note needs time for its own envelopes: the usual length of a note becomes at least this many seconds, and all notes grow by the same factor */
  const ds=rows.map(r=>r[0]).sort((a,b)=>a-b),med=Math.max(ds[ds.length>>1],.001),want=/^drum$/.test(kd)?1:/^(pluck|keys)$/.test(kd)?3:/^(bell|effect)$/.test(kd)?4:5,grow=Math.max(1,want/med),_l=long1=x=>+Math.min(Math.max(x*grow,want*.3),Math.max(x,want*2)).toFixed(3),d0=d00=pl.main?Math.max(long1(r0[0]),want):long1(r0[0]);
  add(play,'p3','Duration','Duration',null,un(Fd,Math.max(d0,loD)),Fd);
  {const c=j.classic,n=String(v.i).replace(/"/g,'');if(fade(c,n)!==c)env={own:length(c,n).rel,div:1,vl:!pl.amp,key:j.sh===2?0:j.sh?2:pl.main?0:benda(j,pl)?1:2}}
  if(pl.amp||env)add(play,'s_to','Touch: how much the key velocity does','Touch',null,.6,['lin',0,100,'%']);
  groups[0].push(['Keys and notes',play]);addEnv();const list=[];
  for(const p of pl.P)if(F[p.p]&&!(p===pl.main&&pl.pit.length<2)){const s=p===pl.main?'Root of the chord':nm(p);add(list,'p'+p.p,s,s,null,un(F[p.p],r0[p.p-3]),F[p.p])}
  if(list.length){const h=list.length>9?Math.ceil(list.length/2):list.length;groups[0].push(['The instrument',list.slice(0,h)]);if(list.length>h)groups[1].push(['The instrument, more',list.slice(h)])}
  rows.slice(0,40).forEach((r,i)=>{const o={p3:un(Fd,pl.main?Math.max(long1(r[0]),want):long1(r[0]))};if(MO.length>1)o.s_km=0;for(const p of pl.P)if(F[p.p]&&ctl.some(c=>c[0]==='p'+p.p))o['p'+p.p]=un(F[p.p],r[p.p-3]);presets['Note '+(i+1)]=o});
 }
 if(pl.kind==='kb'){const c=pl.g.code,t=sounding(c,pl.g.ph.n);if(t)env={own:length(c,t[0]).rel&&!/aknrel/.test(c),div:t[1],key:j.sh===1?2:0};addEnv()}
 if(K.length&&!j.nk){const list=[];K.forEach(k=>{const f=k.sw?['opt',['off','on']]:k.o?['opt',k.o.map(q),k.lo]:k.log?['exp',k.lo,k.hi,'']:['lin',k.lo,k.hi,''];k.f=f;const s=q(k.t);add(list,'c_'+k.id,s.slice(0,64),q(k.sn),null,k.sw?k.v:k.o?(k.v-k.lo)/(k.o.length-1):un(f,k.v),f)});const SE=[...new Set(K.map(k=>k.g))];if(SE.length>1){/* the sections of the panel, in its order, over the three columns */const A=SE.map(g=>[q(g||'General'),list.filter((_,i)=>K[i].g===g)]).flatMap(([n,l])=>l.length>24?[[n,l.slice(0,Math.ceil(l.length/2))],[n+', more',l.slice(Math.ceil(l.length/2))]]:[[n,l]]),W=A.reduce((n,a)=>n+a[1].length+1.6,0),C=[[],[],[]];let at=0;for(const a of A){const w=a[1].length+1.6;C[Math.min(2,Math.floor((at+w/2)/W*3))].push(a);at+=w}C.forEach((c,i)=>groups[i].unshift(...c))}else if(list.length>14){/* a big panel fills all three columns */const occ=[groups[0].flat().reduce((n,x)=>n+(Array.isArray(x)?x.length+1:0),0)+(env?6:0),15,17],T=Math.ceil((list.length+occ[0]+occ[1]+occ[2])/3);let at=0;[0,1,2].forEach(k=>{const n=k===2?list.length-at:Math.max(0,Math.min(list.length-at,T-occ[k]));if(n)groups[k].push([at?'The instrument, more':'The instrument',list.slice(at,at+=n)])})}else{const h=list.length>9&&!groups[0].length?Math.ceil(list.length/2):list.length;groups[pl.kind!=='kb'&&groups[0].length>1?1:0].push([pl.kind==='kb'?'The instrument':'Knobs of the code',list.slice(0,h)]);if(list.length>h)groups[1].push(['The instrument, more',list.slice(h)])}}
 const mel=pl.kind!=='notes',MONO=/^bass$/.test(kd)||/\blead\b|mono ?synth/i.test(title)&&!/^(drum|texture)$/.test(kd);{const l=[];if(pl.kind==='kb'&&MO.length>1)add(l,'s_km','What a key plays','Keys',null,0,['opt',MO.map(m=>m[1])]);if(pl.g.ph?.all?.length>1&&pl.kind==='kb')add(l,'s_in','Which of its sounds the keys play','Sound',null,0,['opt',pl.g.ph.all.map((_,i)=>'sound '+(i+1))]);add(l,'s_mo','Voices','Voices',65,MONO&&!km?(mel?.5:1):0,['opt',mel?['many','one','one, legato']:['many','one']]);if(mel)add(l,'s_gl','Glide time','Glide',5,MONO?.32:.45,['exp',.004,2,'s']);groups[0].splice(groups[0].length?1:0,0,['One voice and glide',l])}
 const FC=pl.kind==='notes'||/^(drum|effect)$/.test(kd)?.98:.88;addPit();const GL=j.sh===2||pl.kind==='notes'&&!env;PG.nat=j.isPiece?j.pn:benda(j,pl)&&!GL?1:0; /* GL: the whole sound moves with the last key, in the rack */
 const size=G=>G.reduce((n,g)=>n+g[1].length+1,0);
 if(PG){const G=[...groups].sort((a,b)=>size(a)-size(b))[0];G.push(PG)}
 for(const[n,l]of RK){const L=[];l.forEach(([ch,name,s,c,x,f])=>add(L,ch,name,s,c,ch==='x_fc'?FC:x,f));if(n==='Filter and EQ'&&env)L.splice(3,0,...(()=>{const q=[];add(q,'s_kt','Key tracking of the filter','Key tracking',92,km||kd==='drum'?0:.4,['lin',0,150,'%']);add(q,'s_vf','Velocity to filter','Vel. to filter',93,.3,['lin',0,100,'%']);return q})());const G=[...groups].slice(size(groups[0])>14&&!(K.some(k=>k.g))?1:0).sort((a,b)=>size(a)-size(b))[0];G.push([n,L])}
 fx.forEach((f,i)=>{const k=i+1,L=[],c=f.cc||[],nm=q(f.n).slice(0,24);add(L,`e${k}_a`,`${nm}: how much of it`,'Amount',c[0],f.at[0]==='='?.6:.5,['lin',0,100,'%']);FX.names(f.c).forEach((x,m)=>{if(x&&!/^(mix|-)$/i.test(x))add(L,`e${k}_${m+1}`,`${nm}: ${q(x)}`,q(x),c[m+1]>=0?c[m+1]:null,/^dry$/i.test(x)?0:.5,['lin',0,1,''])});const G=[...groups].sort((a,b)=>size(a)-size(b))[0];G.push([nm,L])});
 const CH=ctl.map(([ch,,c,x,f])=>({ch,c,x,f})),conv=(f,x)=>f[0]==='opt'?(f[2]?`${N(f[2])}+`:'')+`int(${x}*${f[1].length-1}+.5)`:f[0]==='exp'?`${N(f[1])}*${N(f[2]/f[1])}^${x}`:f[1]===0?`${x}*${N(f[2])}`:`${N(f[1])}+${x}*${N(f[2]-f[1])}`;
 const make=(style)=>{const src=j[style],g=knobs(src);let code=g.code;if(style!=='classic'&&K.length){/* the knobs of the modern code answer to the faders by their names, also where it has one more or one less */const T={},M={};K.forEach(k=>(T[k.t.toLowerCase()]||=[]).push(k.id));g.K.forEach(k=>M[k.id]=(T[k.t.toLowerCase()]||[]).shift()||'kx'+k.id.slice(2));code=code.replace(/"(kn\d+)"/g,(q,a)=>M[a]?`"${M[a]}"`:q)}const n=pl.kind==='kb'?g.ph?.n:v.i;if(pl.kind==='kb'&&!g.ph)return null;if(pl.kind==='kb')for(const n1 of g.ph.all||[n]){const t=sounding(code,n1);if(t&&!g.bend&&!GL)code=bend(code,t[0]);if(t&&env)code=fade(code,t[0],{...env,div:t[1]})}const nch=+(code.match(/^[ \t]*nchnls[ \t]*=[ \t]*(\d+)/m)||[,1])[1],o=[],line=(a,b)=>o.push(b?a.padEnd(46)+(a.length>45?' ; ':'; ')+b:a);
  let sco,p9=[];const RELEASE=(st,key,inst)=>{if(env){line('kre       chnget    "s_re"');line(`if ${env.own?'kre < .995':'1 == 1'} then`,'THE GLOBAL ENVELOPE TAKES OVER THE RELEASE');line(`          tablew    ${st}, ${key}, giStKey`);line(`          event     "i", 9981, 0.02*400^kre+.03, .01, ${inst}, 0`);line('else');line(`          turnoff2  ${inst}, 4, 1`);line('endif')}else line(`          turnoff2  ${inst}, 4, 1`)};
  const KMV=MO.length>1?'i_s_km':'0',UP=(held)=>{line('kzero     init      0');line('krel      release');line('if krel == 1 then');if(TU)line('          event     "i", 9981, 0, .01, 9983+inum/1000, 1');line('          tablew    kzero, inum, giStDn');line('if imo >= 1 then','ONE VOICE: IS ANOTHER KEY STILL DOWN?');line('klast     =         -1');line('kbest     =         0');line('kk        =         0');line('while kk < 128 do');line('kdn       table     kk, giStDn');line('klast     =         (kdn > kbest ? kk : klast)');line('kbest     =         max(kdn, kbest)');line('kk        =         kk+1');line('od');line('if klast >= 0 then');if(mel){line('if ipk == inum then');line('gkStTgt   =         klast','THEN THE PITCH GOES BACK TO IT');line('endif')}else line('kbest     =         0');line('else');if(held)line('if iheld == 1 then');RELEASE('gkStSt+1','gkStMK','gkStInst');if(held)line('endif');line('endif');line('else');if(held)line('if iheld == 1 then');RELEASE('kstroke','inum','inst');if(held)line('endif');line('endif');line('          turnoff');line('endif');line('          endin');line('');line('          instr     9981','STUDIO: ENDS A NOTE AFTER ITS RELEASE');line('irls      =         (p5 == 1 ? 0 : 1)');line('          turnoff2  p4, 4, irls');line('          endin')},
  /* p: the p-fields after p2, dur: how long the note can sound */
  DOWN=(n,p,dur,row)=>{line('iv        chnget    "s_mo"','MANY VOICES, ONE VOICE, OR ONE VOICE THAT SLIDES');line(`imo       =         int(iv*${mel?2:1}+.5)`);line(`ipk       =         ${mel?(row?`(i_s_km == ${mi('row')} ? 60 : inum)`:'inum'):'60'}`);line('itm       times');line('iother    =         -1');line('ik        =         0');line('while ik < 128 do','IS ANOTHER KEY DOWN?');line('idn       table     ik, giStDn');line('iother    =         (idn > 0 && ik != inum ? ik : iother)');line('ik        =         ik+1');line('od');line('giStCnt   =         giStCnt+1');line('          tableiw   giStCnt, inum, giStDn');line('istroke   table     inum, giStKey','COUNTS THE STROKES OF THIS KEY');line('istroke   =         istroke+1');line('kstroke   init      istroke+1');line(`inst      =         ${n}+inum/1000+(istroke % 9)/100000`);
   line('if imo == 2 && iother >= 0 && ipk == inum && i(gkStEnd) > itm then','LEGATO: THE SAME NOTE SLIDES TO THE NEW KEY');line('gkStTgt   init      inum');line('else');
   line('if imo >= 1 && i(gkStInst) > 0 then','ONE VOICE: THE OLD NOTE MAKES ROOM');if(TU)line('          event_i   "i", 9981, 0, .01, 9983+i(gkStMK)/1000, 1');if(env){line('          tableiw   i(gkStSt), i(gkStMK), giStCut');line('          tableiw   i(gkStSt)+1, i(gkStMK), giStKey');line('istroke   table     inum, giStKey');line('istroke   =         istroke+1');line('kstroke   init      istroke+1');line(`inst      =         ${n}+inum/1000+(istroke % 9)/100000`);line('          event_i   "i", 9981, .015, .01, i(gkStInst), 1')}else line('          event_i   "i", 9981, 0, .01, i(gkStInst), 0');line('endif');
   line('          tableiw   istroke, inum, giStKey');line('          tableiw   ivel/127, inum, giStVel');if(TU){line(`if ${KMV} == ${mi('all')} then`,'THE WHOLE SCORE: ANOTHER INSTRUMENT PLAYS IT');line('          event_i   "i", 9983+inum/1000, 0, -1, inst, inum, ivel');line('else')}line(`          event_i   "i", inst, 0, ${p}`);if(TU)line('endif');line('gkStSnp   init      (imo == 1 && i(gkStInst) > 0 ? 0 : 1)');line('gkStInst  init      (imo >= 1 ? inst : 0)');line('gkStMK    init      inum');line('gkStSt    init      istroke');line('gkStEnd   init      itm+'+dur);line('gkStBase  init      (imo >= 1 ? ipk : 60)');line(`gkStTgt   init      ${GL?`(${KMV} == 0 || ${KMV} == ${mi('all')} ? inum : 60)`:'(imo >= 1 ? ipk : 60)'}`);line('endif')};
  
  if(pl.kind==='kb'){sco=(code.match(/<CsScore>([\s\S]*)<\/CsScore>/)||[])[1]||'';
   line('          instr     9980','STUDIO: ONE KEY OF THE KEYBOARD');line('inum      notnum');line('ivel      veloc');if(MO.length>1){line('iv        chnget    "s_km"');line(`i_s_km    =         int(iv*${MO.length-1}+.5)`)}const dur=(code.match(/^event_i "i", [^\n]*?\+p4\/1000, 0, (-?[\d.]+), p4, p5$/m)||[])[1]||'-1';const A=(g.ph.all||[]).map(m=>/^\d+$/.test(m)?m:`nstrnum(${m})`);if(A.length>1){const D=A.map((m,i)=>i?(code.match(new RegExp('^event_i "i", '+m.replace(/[()"]/g,'\\$&')+'\\+p4\\/1000, 0, (-?[\\d.]+), p4, p5$','m'))||[])[1]||'-1':dur),pick=l=>l.slice(1).reduceRight((r,x,i)=>`(isel == ${i+1} ? ${x} : ${r})`,l[0]);line('iv        chnget    "s_in"','THIS FILE HAS MORE THAN ONE SOUND');line(`isel      =         int(iv*${A.length-1}+.5)`);line('iins      =         '+pick(A));line('idur      =         '+pick(D));DOWN('iins','idur, inum, ivel','(idur < 0 ? 1e9 : idur)')}else DOWN(n,`${dur}, inum, ivel`,+dur<0?1e9:dur);UP()}
  else{const len=length(code,n),rows=v.rows,np=rows[0].length;if(env)code=fade(code,String(n).replace(/"/g,''),env);if(!GL)code=bend(code,String(n).replace(/"/g,''));if(env.key===1)code=keyed(code,String(n).replace(/"/g,''));sco='\n'+v.f.join('\n')+'\n'+v.on.join('\n').replace(/^([ \t]*i[ \t]*(?:"[^"]*"|\S+)[ \t]+\S+[ \t]+)3600(?=\s|$)/gm,'$136000')+'\ni 9990 0 36000\n';const hold=pl.main&&pl.P.length>=0;
   const I=(ch,c)=>`i_${ch}`,get=(ch)=>{const c=CH.find(c=>c.ch===ch);line(`iv        chnget    "${ch}"`);line(`i_${ch.padEnd(8)}=         ${conv(c.f,'iv')}`);if(round.has(ch))line(`i_${ch.padEnd(8)}=         round(i_${ch})`)};
   if(rows.length>1)p9.push(`giStRows  ftgen     29004, 0, -${rows.length*np}, -2, ${rows.map(r=>[long1(r[0]),...r.slice(1)]).flat().map(N).join(', ')}`.replace(/((?:[^,]+,){24})/g,'$1 \\\n          '));
   line('          instr     9980',pl.main?'STUDIO: ONE KEY PLAYS ONE NOTE':'STUDIO: ONE KEY STARTS ONE NOTE');line('inum      notnum');line('ivel      veloc');
   for(const c of CH)if(/^(p\d+|s_)/.test(c.ch))get(c.ch);
   const has=c=>CH.some(x=>x.ch===c),val={};val[3]='i_p3';for(const p of v.p)val[p.p]=N(rows[0][p.p-3]??0);for(const p of pl.P)val[p.p]=has('p'+p.p)?'i_p'+p.p:N(rows[0][p.p-3]);
   const set=(p,x)=>line(`ip${String(p).padEnd(8)}=         ${x}`);
   for(let p=3;p<np+3;p++)set(p,val[p]);
   if(pl.main){const m=pl.main,note=m.k==='pch'?'pchmidinn(inum)':m.k==='cps'?'cpsmidinn(inum)':'inum';if(pl.pit.length>1){line('iroot     =         '+(m.k==='pch'?`cpspch(ip${m.p})`:m.k==='cps'?`ip${m.p}`:`cpsmidinn(ip${m.p})`),'THE OTHER PITCHES MOVE WITH THE KEY');line('imove     =         cpsmidinn(inum)/max(iroot, .01)');for(const p of pl.pit.slice(1))set(p.p,p.k==='pch'?`pchoct(octcps(cpspch(ip${p.p})*imove))`:p.k==='cps'?`ip${p.p}*imove`:`ip${p.p}+12*log(imove)/log(2)`)}set(m.p,note)}
   if(rows.length>1){line(`if i_s_km == ${mi('row')} then`,'EACH KEY PLAYS ITS OWN NOTE OF THE SCORE; THE FADERS CHANGE ALL OF THEM');line(`irow      =         ((inum-48) % ${rows.length} + ${rows.length}) % ${rows.length}`);for(let p=3;p<np+3;p++){const c=CH.find(c=>c.ch==='p'+p);line(`ix        table     irow*${np}+${p-3}, giStRows`);const f=c?.f,r=rows[0][p-3];set(p,c&&p===3?`ix*ip3/${N(d00)}`:c&&f[0]!=='opt'&&!(pl.main&&pl.pit.some(z=>z.p===p))?`limit(ix+ip${p}-${N(r)}, ${N(f[1])}, ${N(f[2])})`:'ix')}line('endif')}
   if(pl.amp){const p=pl.amp.p;line('itouch    =         1+i_s_to*.01*(ivel/100-1)','VELOCITY');set(p,pl.amp.k==='db'?`ip${p}+dbamp(max(itouch, .01))`:`ip${p}*itouch`)}
   line(TU?`iheld     =         (i_s_ln == 0 || i_s_km == ${mi('all')} ? 1 : 0)`:'iheld     =         (i_s_ln == 0 ? 1 : 0)');if((pl.kind==='notes'||j.sh===1)&&MO.length>1)line(`gkStKy    init      (i_s_km == 0 || i_s_km == ${mi('all')} ? 1 : 0)`,'DOES THE PITCH FOLLOW THE KEY?');if(!len.shape)line('ip3       =         (iheld == 1 ? 36000 : ip3)');else line('ip3       =         max(ip3, .02)',"THIS SOUND IS SHAPED BY ITS LENGTH: THE DURATION FADER SETS IT");
   const nn=/^\d+$/.test(n)?n:`nstrnum(${n})`;DOWN(nn,Array.from({length:np},(_,i)=>'ip'+(i+3)).join(', '),'(ip3 < 0 ? 1e9 : ip3)',rows.length>1);UP(1)}
  if(TU){const W=TU.R[0].length,np=W-1,has=c=>CH.some(x=>x.ch===c);line('');line('          instr     9983',pl.kind==='kb'?'STUDIO: PLAYS A LITTLE TUNE, MOVED TO THE KEY, UNTIL THE KEY GOES UP':'STUDIO: PLAYS THE SCORE, MOVED TO THE KEY, UNTIL THE KEY GOES UP');line('ikey      =         p5');line('ivel      =         p6');const G=[];
   if(pl.kind!=='kb')for(const p of pl.P)if(p.p<np+3&&has('p'+p.p)&&!pl.pit.some(z=>z.p===p.p)&&CH.find(c=>c.ch==='p'+p.p).f[0]!=='opt'){const c=CH.find(c=>c.ch==='p'+p.p);line(`iv        chnget    "p${p.p}"`);line(`ib${String(p.p).padEnd(8)}=         ${conv(c.f,'iv')}-${N(v.rows[0][p.p-3])}`,G.length?'':'THE FADERS CHANGE ALL THE NOTES');G.push(p.p)}
   if(pl.kind!=='kb'&&pl.amp){line('iv        chnget    "s_to"');line('itouch    =         1+iv*(ivel/100-1)','VELOCITY')}
   line('kn        init      0');line('kt        init      0');line(`while kn < ${TU.R.length} && table:k(kn*${W}, giStSco) <= kt do`);
   for(let p=3;p<np+3;p++){const c=CH.find(c=>c.ch==='p'+p),t=`table:k(kn*${W}+${p-2}, giStSco)`,z=pl.kind==='kb'?null:pl.pit.find(z=>z.p===p);line(`kq${String(p).padEnd(8)}=         ${pl.kind==='kb'?(p===4?t+'+ikey-60':p===5?t+'*ivel/100':t):G.includes(p)?`limit(${t}+ib${p}, ${N(Math.min(c.f[1],...TU.R.map(r=>r[p-2])))}, ${N(Math.max(c.f[2],...TU.R.map(r=>r[p-2])))})`:t}`);if(z)line(`kq${String(p).padEnd(8)}=         ${z.k==='pch'?`pchoct(octpch(kq${p})+(ikey-60)/12)`:z.k==='cps'?`kq${p}*semitone(ikey-60)`:`kq${p}+ikey-60`}`);if(pl.kind!=='kb'&&pl.amp?.p===p)line(`kq${String(p).padEnd(8)}=         ${pl.amp.k==='db'?`kq${p}+dbamp(max(itouch, .01))`:`kq${p}*itouch`}`)}
   line(`          event     "i", p4, 0, ${Array.from({length:np},(_,i)=>'kq'+(i+3)).join(', ')}`);line('kn        =         kn+1');line('od');line('kt        =         kt+ksmps/sr');line(`if kt >= ${N(TU.len)} then`,'AND FROM THE BEGINNING AGAIN');line('kt        =         0');line('kn        =         0');line('endif');line('          endin')}
  line('');line('          instr     9982','STUDIO: READS THE MIDI CONTROLLERS');line('kstatus, kchan, kdata1, kdata2 midiin');line('gknewcc   =         (kstatus == 176 ? 1 : 0)');line('gkcc      =         kdata1');line('gkccval   =         kdata2');
  CH.forEach((c,i)=>{line(`kv        StControl "${c.ch}", ${i+2}`);if(/^(?:[xt]_|e\d_)/.test(c.ch))line(`gk${c.ch}    =         ${conv(c.f,'kv')}`);if(c.ch.startsWith('c_')){line(`kreal     =         ${conv(c.f,'kv')}`);line(`          chnset    kreal, "${c.ch.slice(2)}"`)}});
  if(PG){line('if kstatus == 224 then','PITCH BEND, FROM -1 TO 1');line('gkStBnd   =         (kdata2*128+kdata1-8192)/8192');line('elseif kstatus == 208 then','AFTERTOUCH IS VIBRATO');line('gkStAft   =         kdata1/127');line('endif');line('kbend     portk     gkStBnd, .01');line('kaft      portk     gkStAft, .05');line('kvib      lfo       1, gkt_vr');if(mel){const f=CH.find(c=>c.ch==='s_gl').f;line('kv        chnget    "s_gl"','GLIDE: THE PITCH GOES TO THE NEW KEY IN THIS TIME');line(`kgl       =         ${conv(f,'kv')}`);line('gkStCur   =         (gkStSnp == 1 ? gkStTgt : gkStCur+(gkStTgt-gkStCur)*(1-exp(-3*ksmps/(sr*kgl))))');line('gkStSnp   =         0')}line(`gkStSem   =         gkt_tu+kbend*gkt_be+kvib*(gkt_vi+kaft*.5)${GL?(mel?'+gkStCur-60':'+gkStTgt-60'):mel?'+gkStCur-gkStBase':''}`);line('gkStPch   =         semitone(gkStSem)');if(pl.kind==='kb'&&g.bend)line(`          chnset    gkStSem*${g.bend===1?1:'1/12'}, "knbend"`)}
  line('          endin');line('');const tail=o.map(l=>/^(if|elseif|else|endif|while|od$)/.test(l)?'          '+l:l).join('\n')+'\n'+(j.isPiece?rackCsd(nch,trim,!env,!PG.nat,fx).replace(/^(aL        =         )([^\n;]*?)([ \t]*;[^\n]*)?\n(aR        =         )([^\n;]*)$/m,(_,a,x,c,b,y)=>'aPcG      interp    gkPcG'.padEnd(46)+'; THE RELEASE OF THE PIECE\n'+a+'('+x.trim()+')*aPcG'+(c||'')+'\n'+b+'('+y.trim()+')*aPcG'):rackCsd(nch,trim,!env,!PG.nat,fx));
  const h=['','; STUDIO: THE FIRST VALUES OF THE FADERS (0 TO 1), AND THEIR CC NUMBERS'];CH.forEach(c=>{h.push(`          chnset    ${c.x}, "${c.ch}"`,`          chnset    ${Math.max(0,c.c)}, "cc_${c.ch}"`)});h.push('          chnset    1, "learn"        ; 1 = NOT LEARNING','          massign   0, 9980           ; ALL MIDI CHANNELS PLAY THE KEYS','          pgmassign 0, 0','gkcc      init      0','gkccval   init      0','gknewcc   init      0');
  h.push('gkStPch   init      1','gkStSem   init      0','gkStBnd   init      0','gkStAft   init      0');for(const c of CH)if(/^(?:[xt]_|e\d_)/.test(c.ch)){h.push(`iStV      chnget    "${c.ch}"`,`gk${c.ch}    init      ${conv(c.f,'iStV')}`)}if(TU){const V=TU.R.flat().map(x=>+(+x).toPrecision(5));h.push(`giStSco   ftgen     29007, 0, -${V.length}, -2, 0`.padEnd(46)+'; THE SCORE');for(let a=0;a<V.length;a+=800){const c=V.slice(a,a+800);h.push(`iStT      ftgen     29008, 0, -${c.length}, -2, ${c.join(', ')}`.replace(/((?:[^,]+,){24})/g,'$1 \\\n          '),'iStN      =         0',`          while     iStN < ${c.length} do`,'iStV      table     iStN, 29008',`          tableiw   iStV, iStN+${a}, 29007`,'iStN      =         iStN+1','          od')}}h.push(...p9,ENVCODE,...fx.flatMap((f,i)=>[`; EFFECT ${i+1}: ${q(f.n)}`,mine(f.c.trim(),i+1)]));
  h.push('; ONE FADER: THE SCREEN AND A MIDI CC SHARE ONE CHANNEL','          opcode    StControl, k, Si','Sname, inum xin','Scc       sprintf   "cc_%s", Sname','kcc       chnget    Scc','klearn    chnget    "learn"','          if        gknewcc == 1 then','          if        klearn == inum then ; MIDI LEARN: THIS FADER IS WAITING','kcc       =         gkcc','          chnset    kcc, Scc','          chnset    k(1), "learn"','          endif','          if        gkcc == kcc then','          chnset    gkccval/127, Sname','          endif','          endif','kval      chnget    Sname','isv       chnget    Sname','kval      portk     kval, .02, isv','          xout      kval','          endop','');
  code=code.replace(/^[ \t]*(massign|pgmassign)\b.*$/gm,'').replace(/^([ \t]*nchnls[ \t]*=[ \t]*)1\b/m,'$12');
  const at=[...code.matchAll(/^[ \t]*(?:sr|kr|ksmps|nchnls|0dbfs|A4|nchnls_i)[ \t]*=.*$/gm)].filter(m=>m.index>code.indexOf('<CsInstruments>')).pop();const p=at?at.index+at[0].length:code.indexOf('<CsInstruments>')+15;code=code.slice(0,p)+'\n'+h.join('\n')+code.slice(p);
  code=code.replace(/<CsOptions>[\s\S]*?<\/CsOptions>/,()=>'<CsOptions>\n-odac -Ma -m0\n</CsOptions>').replace('</CsInstruments>',()=>'\n'+tail+'\n</CsInstruments>').replace(/<CsScore>[\s\S]*<\/CsScore>/,()=>'<CsScore>'+sco.replace(/^[ \t]*e\b.*$/gm,'').trimEnd()+'\ni 9982 0 36000\ni 29999 0 36000\nf 0 36000\n</CsScore>');
  return code};
 const cl=make('classic'),mo=make('modern')||cl;if(!cl)return null;const file=j.id+'-midi',cab=cabbage(j,title,groups,ctl,short)+cl.replace(/<CsOptions>[\s\S]*?<\/CsOptions>/,()=>'<CsOptions>\n-n -d -+rtmidi=NULL -M0\n</CsOptions>').replace(/^[ \t]*chnset[ \t]+[\d.]+, "(?:cc_)?[xspcte]\w*".*\n/gm,'').replace(/^[ \t]*chnset[ \t]+1, "learn".*\n/m,'');
 return{kind:pl.kind,ins:v?.i,fx,data:{mem:'-st-'+j.id,score,groups:groups.filter(g=>g.length),short,ctl,list:[{file,id:'',title}],need:{[file]:j.need||[]},csd:{[file]:{classic:cl,modern:mo,cabbage:cab}},urls:Object.fromEntries((j.need||[]).map(n=>[n,'../samples/'+encodeURIComponent(n)])),factory:{...(j.pre&&K.length?{'Presets of the author':Object.fromEntries(j.pre.map(([n,p])=>[q(n),Object.fromEntries(K.filter(k=>k.t in p&&k.f).map(k=>{const v=p[k.t];return['c_'+k.id,Math.min(1,Math.max(0,k.sw?v:k.o?(v-k.lo)/(k.o.length-1):un(k.f,v)))]}))]))}:{}),...(Object.keys(presets).length>1?{'Notes of the score':presets}:{}),'Effects rack':Object.fromEntries(Object.entries(SPACES).map(([k,o])=>{const d=Object.fromEntries(ctl.map(c=>[c[0],c[3]])),R={};for(const c of RACK.flatMap(r=>r[1]).map(c=>c[0]))if(c!=='x_vo'&&c in d)R[c]=o[c]??ZERO[c];if(k.startsWith('Original'))fx.forEach((f,i)=>R[`e${i+1}_a`]=0);if(k.startsWith('Warm'))R.x_fc=FC;for(const c of['s_kt','s_vf','s_va'])if(c in d)R[c]=k.startsWith('Original')?0:d[c];return[k,R]}))}}}}
const loDof=rows=>Math.min(.05,...rows.map(r=>Math.max(r[0],.01)));
function cabbage(j,title,G,ctl,short){const by=Object.fromEntries(ctl.map(c=>[c[0],c])),L=[],W=940,col='colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)';let y=46;
 for(const[g,l]of G.flat()){L.push(`label bounds(14, ${y}, 500, 18) text("${g}") align("left") fontColour(255, 210, 31)`);y+=22;l.forEach((c,i)=>{const x=14+(i%10)*92,yy=y+Math.floor(i/10)*104,b=by[c];L.push(`rslider bounds(${x}, ${yy}, 76, 76) channel("${c}") range(0, 1, ${b[3]}, 1, 0.001) text("${q(short[c]).slice(0,12)}") ${col}`,`nslider bounds(${x+16}, ${yy+76}, 44, 20) channel("cc_${c}") range(0, 127, ${Math.max(0,b[2])}, 1, 1) fontColour(255, 210, 31)`)});y+=Math.ceil(l.length/10)*104+6}
 let h=0;for(const c of j.id)h=(h*31+c.charCodeAt(0))>>>0;const A='abcdefghijklmnopqrstuvwxyz',pid='S'+A[h%26]+A[(h/26|0)%26]+A[(h/676|0)%26];
 return`<Cabbage>\nform caption("${q(title)}") size(${W}, ${y+112}), colour(20, 22, 42), pluginId("${pid}")\nlabel bounds(14, 12, 640, 20) text("${q(title)}") align("left") fontColour(255, 210, 31)\ncombobox bounds(${W-214}, 10, 200, 24) channel("learn") value(1) text("MIDI learn off", ${ctl.map(c=>`"${q(c[1])}"`).join(', ')})\n${L.join('\n')}\nkeyboard bounds(14, ${y+4}, ${W-28}, 96)\n</Cabbage>\n`}
/* the notes of the sequencer in the score: no MIDI needed */
function score(s,sco,end){return s.replace('-odac -Ma','-odac').replace(/^inum +notnum.*$/m,'inum      =         p4                  ; THE SCORE PLAYS: P4 IS THE KEY, P5 THE VELOCITY\n          xtratim   .01').replace(/^ivel +veloc.*$/m,'ivel      =         p5').replace(/^ +massign +0, 9980.*$/m,'          massign   0, 0').replace(/^( +instr +9980\b)/m,'          instr     89                ; ONE MOVE OF A FADER\nSname     strget    p4\n          chnset    p5, Sname\n          endin\n\n$1').replace(/(<CsScore>)([\s\S]*?)(<\/CsScore>)/,(_,a,b,c)=>a+b.replace(/^f 0 36000$/gm,'').replace(/^(i\s*\S+ +0 +)36000/gm,`$1${end}`)+'\n'+sco+c)}
/* An effect of the Library as a real effect: what read a sound file reads the live input. The faders are the author's; around them are input, mix, tone and output.
   In the browser the input is a loop from a table; in a plugin it is the track (giDrbLive = 1). */
const SRCS=[['drb-drums.wav','drums'],['drb-voice.wav','a voice'],['drb-guitar.wav','a guitar'],['drb-chords.wav','synth chords'],['drb-own.wav','your own sound']];
const FXRACK=[['Input and mix',[['x_on','The whole effect: on or off','On',null,1,OPT('off','on')],['x_sr','What the effect hears','Sound',null,0,OPT(...SRCS.map(s=>s[1]))],['x_in','Input level','Input',null,.5,['lin',-24,24,'dB']],['x_mx','Mix','Mix',null,1,['lin',0,100,'%']]]],
 ['Tone of the effect',[['x_lc','Low cut','Low cut',null,0,['exp',20,2000,'Hz']],['x_hc','High cut','High cut',23,1,['exp',500,20000,'Hz']]]],
 ['Output',[['x_wi','Stereo width','Width',null,.5,['lin',0,200,'%']],['x_pa','Output pan','Pan',10,.5,['lin',-100,100,'']],['x_vo','Output volume','Volume',1,.8,['lin',-40,10,'dB']]]]];
const FXIN=`; THE SOUND THAT GOES INTO THE EFFECT: THE LIVE INPUT, OR A LOOP FROM A TABLE. ALL THAT LISTEN HEAR THE SAME MOMENT
          opcode    DrbIn2, aa, 0
aL        init      0
aR        init      0
          if        giDrbLive == 1 then
aL        inch      1
aR        inch      2
          else
istart    times
istart    =         istart*sr
aone      init      1
acnt      integ     aone
andx      =         acnt-1+istart
andx      wrap      andx, 0, gkDrbLen
aL        tableikt  andx, giDrbTab+gkx_sr
aR        =         aL
          endif
kgn       =         ampdb(gkx_in)*giDrbG
          xout      aL*kgn, aR*kgn
          endop
          opcode    DrbIn, a, 0
aL, aR    DrbIn2
          xout      (aL+aR)*.5
          endop
          opcode    StudioOut, a, ak
ain, kx   xin
aout      =         ain*1
          xout      aout
          endop
`;
const bal=(s,i)=>{let d=0;for(let k=i;k<s.length;k++){if(s[k]==='(')d++;else if(s[k]===')'&&!--d)return k}return-1};
const FXOP='delayr|delay|vdelay3?|vdelayx|comb|vcomb|alpass|valpass|reverb2?|nreverb|reverbsc|freeverb|babo|platerev|nestedap|flanger|phaser1|phaser2|tone|atone|tonex|atonex|reson|areson|resonx|resonr|resonz|butter\\w+|butlp|buthp|butbp|butbr|moogladder2?|moogvcf2?|lowpass2|lowres|lowresx|vlowres|lpf18|rezzy|tbvcf|bqrez|svfilter|statevar|rbjeq|eqfil|pareq|clfilt|zdf_\\w+|K35_\\w+|diode_ladder|biquada?|filter2|zfilter2|compress2?|dam|clip|distort1?|powershape|pdclip|hilbert2?|pvsanal|follow2?|balance2?|gain|streson|wguide[12]|mode|spat3d?|space|locsig|pan2?|hrtf\\w+|vbap\\w*|bformenc1|convolve|pconvolve|ftconv|delayw|doppler|harmon\\w*|pitchshift|exciter|fold|decimat\\w*|wrap|mirror|dcblock2?|fofilter|denorm|limit|tanh|vocoder|spectrum|pitch|pitchamdf|ptrack|rms|gate|skf|spf|svn|mvchpf|mvclpf\\d|bob|nlfilt2?|barmodel',SRCOP='rand|noise|pinkish|pinker|dust2?|mpulse|pluck|repluck|vco2?|buzz|gbuzz|oscil3?|oscili|poscil3?|foscili?|loscil3?|lposcil3?|fmb3|fmbell|marimba|vibes|gogobel|mandol|fof|oscils|hsboscil|soundin|diskin2?|mincer|flooper2?|sndloop';
/* where the sound comes in. Returns the new code, the instruments that listen, and what went away */
function feed(code){let hit=0;const inst=()=>{const R=[];for(const m of code.matchAll(/^[ \t]*instr[ \t]+([^\n;/]+)[^\n]*\n([\s\S]*?)^[ \t]*endin/gm))R.push({n:m[1].split(',')[0].trim().replace(/^\+/,''),b:m[2]});return R};
 let how='file';const calls=/\b(soundin|diskin2?|mp3in|in|ins|inch)(:a)?[ \t]*\(/g;
 code=code.split('\n').map(l=>{const c=l.search(/;|\/\//),t=c<0?l:l.slice(0,c),x=c<0?'':l.slice(c);let r=t;
  r=r.replace(/\b(filelen|filepeak|filesr|filenchnls|filebit)(:i)?[ \t]*\(([^()]*)\)/g,(_,o)=>({filelen:'4',filepeak:'1',filesr:'sr',filenchnls:'1',filebit:'16'})[o]).replace(/^([ \t]*[ik]\w+)[ \t]+(filelen|filepeak|filesr|filenchnls|filebit)[ \t]+.*$/,(_,v,o)=>`${v} = ${({filelen:'4',filepeak:'1',filesr:'sr',filenchnls:'1',filebit:'16'})[o]}`);
  let m=r.match(/^([ \t]*)(g?a\w+)[ \t]*(?:,[ \t]*(g?a\w+)[ \t]*)?(?:,[ \t]*g?a\w+[ \t]*)*[ \t](soundin|diskin2?|mp3in|ins?|inch)\b(?![ \t]*[=(:])(.*)$/);
  if(m){hit++;return`${m[1]}${m[2]}${m[3]?', '+m[3]+' DrbIn2':' DrbIn'}`.padEnd(46)+'; THE LIVE INPUT'}
  m=r.match(/^([ \t]*)(a\w+)(\[\])?[ \t]+(?:=[ \t]*)?(soundin|diskin2?|mp3in)\b(.*)$/);if(m&&m[3]){hit++;return`${m[1]}${m[2]}[] init 2\n${m[1]}aDrb1, aDrb2 DrbIn2\n${m[1]}${m[2]}[0] = aDrb1\n${m[1]}${m[2]}[1] = aDrb2`}
  for(let k;(calls.lastIndex=0,k=calls.exec(r));){const e=bal(r,k.index+k[0].length-1);if(e<0)break;const two=/^[ \t]*a\w+[ \t]*,[ \t]*a\w+[ \t]*=/.test(r);r=r.slice(0,k.index)+(two?'DrbIn2()':'DrbIn()')+r.slice(e+1);hit++}
  return r+x}).join('\n');
 /* a menu for the input: every choice is the live input */
 if(hit)code=code.replace(/^[ \t]*instr[\s\S]*?^[ \t]*endin/gm,b=>/\bDrbIn/.test(b)&&/\bif\b[^\n]*input/i.test(b)?b.replace(new RegExp('^([ \\t]*)(g?a\\w+)[ \\t]+(?:'+SRCOP+')\\b[^\\n]*$','gm'),(_,i,v)=>`${i}${v} DrbIn`):b);
 let L=inst().filter(i=>/\bDrbIn2?\b/.test(i.b)).map(i=>i.n);if(hit&&!L.length){/* the file is read in an opcode */const U=[...code.matchAll(/^[ \t]*opcode[ \t]+(\w+)([\s\S]*?)^[ \t]*endop/gm)].filter(m=>/\bDrbIn2?\b/.test(m[2])).map(m=>m[1]);L=inst().filter(i=>U.some(u=>new RegExp('\\b'+u+'\\b').test(i.b))).map(i=>i.n)}
 if(hit&&L.length)return{code,L,how};if(hit)return null;
 const S=inst(),st=b=>b.split('\n').map(strip).join('\n');
 /* one instrument makes a sound and sends it, another one is the effect */
 const FR=new RegExp('^[ \\t]*[\\w,\\[\\] \\t]*?\\b(?:'+FXOP+')(?::a)?[ \\t(]+[^\\n]*?\\b(ga\\w+)','gm');
 for(const e of S){const g=[...new Set([...st(e.b).matchAll(FR)].map(m=>m[1]).concat([...st(e.b).matchAll(/^[ \t]*a\w+[ \t]*=[ \t]*(ga\w+)/gm)].map(m=>m[1])))].filter(v=>S.some(s=>s.n!==e.n&&new RegExp('^[ \\t]*'+v+'[ \\t]*(?:=|\\+=)','m').test(st(s.b))&&new RegExp('\\b(?:'+SRCOP+')\\b').test(st(s.b))));if(!g.length||!new RegExp('\\b(?:'+FXOP+')\\b').test(st(e.b)))continue;
  const gone=S.filter(s=>s.n!==e.n&&g.some(v=>new RegExp('^[ \\t]*'+v+'[ \\t]*(?:=|\\+=)','m').test(st(s.b)))&&new RegExp('\\b(?:'+SRCOP+')\\b').test(st(s.b))).map(s=>s.n);let c=code;for(const n of gone){const[re]=body(c,n);c=c.replace(re,'')}
  const[re,m]=body(c,e.n);if(!m)continue;c=c.replace(re,(_,h,x,z)=>h+(g.length>1?`${g[0]}, ${g[1]} DrbIn2`:`${g[0]} DrbIn`).padEnd(46)+'; THE LIVE INPUT\n'+g.slice(2).map(v=>v+' = '+g[0]+'\n').join('')+x+z);return{code:c,L:[e.n],how:'bus',gone}}
 /* one instrument makes the sound and treats it */
 for(const e of S){const T=e.b.split('\n'),t=T.map(strip);for(let i=0;i<t.length;i++){const m=t[i].match(new RegExp('^([ \\t]*)(a\\w+)(?:[ \\t]*,[ \\t]*(a\\w+))?[ \\t]+(?:=[ \\t]*)?(?:'+SRCOP+')(?::a)?\\b'));if(!m)continue;const v=m[2],after=t.slice(i+1).join('\n'),names=[v];for(const q of after.matchAll(/^[ \t]*(a\w+)[ \t]*=[ \t]*([^\n]*)$/gm))if(names.some(n=>new RegExp('\\b'+n+'\\b').test(q[2])))names.push(q[1]);
   const fx=[...after.matchAll(new RegExp('^[ \\t]*[\\w,\\[\\] \\t]*?(?:\\b|=[ \\t]*)('+FXOP+')(?::a)?[ \\t(]+([^,\\n]*)','gm'))].some(q=>names.some(n=>new RegExp('\\b'+n+'\\b').test(q[2])));if(!fx)continue;
   T[i]=`${m[1]}${v}${m[3]?', '+m[3]+' DrbIn2':' DrbIn'}`.padEnd(46)+'; THE LIVE INPUT';const[re]=body(code,e.n);return{code:code.replace(re,(_,h,x,z)=>h+T.join('\n')+z),L:[e.n],how:'own'}}}
 return null}
/* every instrument in the score with its different settings */
/* a short envelope that ends at 0 was for one note; an effect stays open */
const stay=F=>{if(!F)return F;for(const n of F.L){const[re,m]=body(F.code,n);if(!m)continue;const b=m[2].replace(/^([ \t]*)([ak]\w+)[ \t]+(linseg|expseg)[ \t]+([^\n;]+?)([ \t]*;[^\n]*)?$/gm,(l,i,v,o,x,c)=>{const A=args(x).map(y=>y.trim()),z=+A[A.length-1];if(/\bp3\b/.test(x)||A.length<5||!(z>=0&&z<=.01)||A.length%2===0)return l;const V=A.filter((_,k)=>k%2===0).map(Number).filter(isFinite);return`${i}${v} = ${Math.max(...V)||1}`.padEnd(46)+'; WAS THE ENVELOPE OF ONE NOTE'});F.code=F.code.replace(re,(_,h,x,q)=>h+b+q)}return F};
function rowsOf(sc,st){const R={},last={};for(let l of sc.replace(/\/\*[\s\S]*?\*\//g,'').split('\n')){l=l.replace(/(;|\/\/).*$/,'').trim();const m=l.match(/^i[ \t]*("[^"]*"|-?[\w.]+)[ \t]*(.*)$/);if(!m||m[1][0]==='-')continue;const k=m[1].replace(/"/g,'').replace(/\.\d+$/,''),p=m[2].match(/"[^"]*"|\[[^\]]*\]|\S+/g)||[],L=last[k]||[];for(let c=0;c<Math.max(p.length,L.length);c++)if(p[c]===undefined||p[c]==='.'||/^[<>]$/.test(p[c]))p[c]=L[c]??'0';else if(c===0&&/^[+^]/.test(p[c]))p[c]=st&&L.length?String(p[c]==='+'?+L[0]+Math.abs(+L[1]):+L[0]+(+p[c].slice(2)||0)):'0';else if(/^\[.*\]$/.test(p[c])){let v=NaN;try{if(/^[\d\s.+*/()-]+$/.test(p[c].slice(1,-1)))v=Function('return '+p[c].slice(1,-1))()}catch{}p[c]=isFinite(v)?String(v):p[c]}last[k]=p;(R[k]||=[]).push(st?p.slice():p.slice(1))}return R}
/* the numbers that are written into the code become faders. k: Csound can move it while it sounds; i: the effect starts again */
const F_=['f',20,18000],Q_=['v',0,1],LIT={reverbsc:{2:['Feedback',0,.99],3:['Cutoff',...F_.slice(1),'x']},freeverb:{2:['Room size',0,1],3:['High damping',0,1]},nreverb:{1:['Reverb time',.1,12],2:['High diffusion',0,1]},reverb:{1:['Reverb time',.1,12]},reverb2:{1:['Reverb time',.1,12],2:['High diffusion',0,1]},comb:{1:['Ring time',.05,12],2:['Loop time',.001,.5,'i']},alpass:{1:['Ring time',.05,12],2:['Loop time',.001,.5,'i']},vcomb:{1:['Ring time',.05,12]},valpass:{1:['Ring time',.05,12]},
 butterlp:{1:['Cutoff',20,18000,'x']},butterhp:{1:['Low cut',20,18000,'x']},butlp:{1:['Cutoff',20,18000,'x']},buthp:{1:['Low cut',20,18000,'x']},butterbp:{1:['Center',20,16000,'x'],2:['Bandwidth',5,8000,'x']},butterbr:{1:['Center',20,16000,'x'],2:['Bandwidth',5,8000,'x']},butbp:{1:['Center',20,16000,'x'],2:['Bandwidth',5,8000,'x']},butbr:{1:['Center',20,16000,'x'],2:['Bandwidth',5,8000,'x']},tone:{1:['Cutoff',20,18000,'x']},atone:{1:['Low cut',20,18000,'x']},tonex:{1:['Cutoff',20,18000,'x']},atonex:{1:['Low cut',20,18000,'x']},reson:{1:['Center',20,16000,'x'],2:['Bandwidth',2,5000,'x']},areson:{1:['Center',20,16000,'x'],2:['Bandwidth',2,5000,'x']},resonx:{1:['Center',20,16000,'x'],2:['Bandwidth',2,5000,'x']},resonr:{1:['Center',20,16000,'x'],2:['Bandwidth',2,5000,'x']},resonz:{1:['Center',20,16000,'x'],2:['Bandwidth',2,5000,'x']},
 moogladder:{1:['Cutoff',20,18000,'x'],2:['Resonance',0,.95]},moogladder2:{1:['Cutoff',20,18000,'x'],2:['Resonance',0,.95]},moogvcf:{1:['Cutoff',20,18000,'x'],2:['Resonance',0,.95]},moogvcf2:{1:['Cutoff',20,18000,'x'],2:['Resonance',0,.95]},lpf18:{1:['Cutoff',20,18000,'x'],2:['Resonance',0,.95],3:['Distortion',0,3]},lowpass2:{1:['Cutoff',20,16000,'x'],2:['Resonance',1,60]},lowres:{1:['Cutoff',20,12000,'x'],2:['Resonance',1,30]},tbvcf:{1:['Cutoff',20,14000,'x'],2:['Distortion',0,3],3:['Resonance',0,1]},bqrez:{1:['Cutoff',20,16000,'x'],2:['Resonance',1,80]},rezzy:{1:['Cutoff',20,16000,'x'],2:['Resonance',1,80]},svfilter:{1:['Cutoff',20,12000,'x'],2:['Resonance',1,100]},statevar:{1:['Cutoff',20,12000,'x'],2:['Resonance',.5,50]},zdf_ladder:{1:['Cutoff',20,18000,'x'],2:['Resonance',.5,24]},diode_ladder:{1:['Cutoff',20,16000,'x'],2:['Resonance',0,16]},k35_lpf:{1:['Cutoff',20,18000,'x'],2:['Resonance',1,9.9]},k35_hpf:{1:['Low cut',20,18000,'x'],2:['Resonance',1,9.9]},pareq:{1:['EQ frequency',20,16000,'x'],2:['EQ gain',0,8],3:['EQ width',.1,10]},rbjeq:{1:['EQ frequency',20,16000,'x']},clfilt:{1:['Cutoff',20,18000,'x']},
 delay:{1:['Delay time',.001,2,'i']},flanger:{2:['Feedback',-.98,.98]},phaser1:{1:['Frequency',20,12000,'x'],3:['Feedback',-.98,.98]},phaser2:{1:['Frequency',20,12000,'x'],2:['Resonance',.1,10],6:['Feedback',-.98,.98]},distort1:{1:['Drive',.1,20],2:['Level after',.05,4]},distort:{1:['Distortion',0,1]},streson:{1:['Pitch',20,5000,'x'],2:['Feedback',0,.99,'i']},wguide1:{1:['Pitch',20,5000,'x'],2:['Cutoff',100,16000,'x'],3:['Feedback',-.99,.99]},wguide2:{1:['Pitch 1',20,5000,'x'],2:['Pitch 2',20,5000,'x'],3:['Cutoff 1',100,16000,'x'],4:['Cutoff 2',100,16000,'x']},pan2:{1:['Pan',0,1]},pvscale:{1:['Transpose',.25,4]},pvshift:{1:['Shift',-2000,2000]},pvsblur:{1:['Blur time',.01,1]},pvsmooth:{1:['Smooth level',0,1],2:['Smooth pitch',0,1]},deltapi:{0:['Delay time',.001,1]},deltap3:{0:['Delay time',.001,1]},deltap:{0:['Delay time',.001,1]},fold:{1:['Fold',1,60]},hilbert:{},line:{0:['Sweep from',0,0,'s'],2:['Sweep to',0,0,'s']},expon:{0:['Sweep from',0,0,'s'],2:['Sweep to',0,0,'s']},expseg:{0:['Sweep from',0,0,'s'],2:['Sweep to',0,0,'s']},exciter:{1:['From',500,8000,'x'],3:['Harmonics',.1,10]}};
const args=x=>{const A=[];let d=0,w='',q=0;for(const h of x){if(h==='"')q=!q;if(h===','&&!d&&!q){A.push(w);w='';continue}if('(['.includes(h))d++;if(')]'.includes(h))d--;w+=h}A.push(w);return A},NUMB=/^-?(?:\d+\.?\d*|\.\d+)$/,SKIPV=/fn$|^fn|tab|wave|wav$|skip|mode|chan|seed|norm|size|hop|win|overlap|count|cnt|index|ndx|flag|trig|init|prev|old|max(del)?|len|num|^n$|^i$|^j$|scale$|bufs?|file|on$|off$/i;
const WORDS={fdbk:'feedback',feedbk:'feedback',xfdbk:'cross feedback',fbk:'feedback',fback:'feedback',tim:'delay time',deltm:'delay time',deloff:'delay',fqc:'frequency',freq:'frequency',frq:'frequency',amp:'amplitude',rvtime:'reverb time',rvfqc:'high damping',pshift:'pitch shift',levl:'level',lvl:'level',dpth:'depth',dly:'delay',del:'delay',delt:'delay time',rvt:'reverb time',cf:'cutoff',cutoff:'cutoff',bw:'bandwidth',res:'resonance',rez:'resonance',fco:'cutoff',dist:'distortion',pregain:'pre gain',postgain:'post gain',wet:'wet',spd:'speed',trans:'transpose',dur:'duration',att:'attack',rel:'release',dec:'decay',lfofrq:'LFO rate',lfofreq:'LFO rate',lforate:'LFO rate',lfodepth:'LFO depth'};
const nice=s=>{s=String(s).trim().replace(/^[-;:/\s]+/,'').replace(/\s+/g,' ').replace(/[.,;:]+$/,'');if(/^[^a-z]{5,}$/.test(s)&&/[A-Z]{3}/.test(s))s=s.toLowerCase();{const m=s.match(/^([A-Za-z]+?)[ _]?(\d*)$/),w=m&&WORDS[m[1].toLowerCase()];if(w)s=w+(m[2]?' '+m[2]:'')}return s?s[0].toUpperCase()+s.slice(1):s},say2=c=>{c=nice(c.replace(/^(the|a|set|sets)\s+/i,'').split(/[;(]|, |\. |: /)[0]);return c.length>1&&c.length<=30&&!/[=*<>"]|^\d|\bp\d/.test(c)&&c.split(' ').length<6?c:''};
const rng=(n,x)=>/fe?e?d?ba?ck|^fb|feed/i.test(n)&&Math.abs(x)<=1?[x<0?-.99:0,.99]:/(cut|cf$|freq|fco|fqc|^cps|hz|center)/i.test(n)&&x>=20?[20,Math.max(16000,x),'x']:x===0?[0,1]:x>0&&x<=1?[0,1]:x<0&&x>=-1?[-1,1]:x<0?[2*x,-2*x]:x>=200?[x/50,x*8,'x']:[0,x*3];
function lits(code,ins,room){const O={},L=[];for(const m of code.matchAll(/^[ \t]*opcode[ \t]+(\w+)[^\n]*\n([\s\S]*?)^[ \t]*endop/gm)){const b=m[2].replace(/\\[ \t]*(;[^\n]*)?\n/g,' '),x=b.match(/^[ \t]*([\w, \t\[\]]+?)[ \t]+xin\b/m);if(x)O[m[1]]=x[1].split(',').map(v=>v.trim())}
 const add=(v,o)=>{const k=L.length+1;L.push({...o,x:+v,ch:'l_'+k,v:'gkL'+k});return o.i?`i(gkL${k})`:`gkL${k}`};
 for(const n of ins){const[re,m]=body(code,n);if(!m)continue;const t=m[2].replace(/\\[ \t]*(;[^\n]*)?\n[ \t]*/g,' ').split('\n'),all=t.map(strip).join('\n');
  const r=t.map(l=>{if(L.length>=room)return l;const c=l.search(/;|\/\//),a=c<0?l:l.slice(0,c),z=c<0?'':l.slice(c),cm=say2(z.replace(/^[;/]+/,''));
   let q=a.match(/^([ \t]*)([ik])(\w+)([ \t]*=[ \t]*|[ \t]+init[ \t]+)(-?(?:\d+\.?\d*|\.\d+))[ \t]*$/);
   if(q){const many=(all.match(new RegExp('^[ \\t]*[^\\n(]*?\\b'+q[2]+q[3]+'\\b[^\\n(]*?(?:=|[ \\t][a-z]\\w+[ \\t])','gm'))||[]).filter(x=>new RegExp('^[ \\t]*(?:[\\w]+[ \\t]*,[ \\t]*)*'+q[2]+q[3]+'\\b').test(x)).length;if(many>1||SKIPV.test(q[3])||/\bgoto\b/.test(all)&&q[2]==='k')return l;const g=rng(q[3],+q[5]);if(new RegExp('\\b(?:table|ftgen|oscil|poscil|tablei)\\w*[^\\n]*,[ \\t]*'+q[2]+q[3]+'\\b').test(all)&&+q[5]===Math.round(+q[5])&&+q[5]>0)return l;const u=add(q[5],{n:cm||nice(q[3].replace(/_/g,' ')),lo:g[0],hi:g[1],e:g[2],i:q[2]==='i',ins:n});return`${q[1]}${q[2]}${q[3]} = ${u}`.padEnd(46)+(z||'')}
   q=a.match(/^([ \t]*(?:[\w\[\]]+[ \t]*,[ \t]*)*[\w\[\]]+(?:[ \t]*=[ \t]*|[ \t]+))([A-Za-z_]\w*)((?::[ak])?(?:[ \t]+|[ \t]*\())(.*?)([ \t]*)$/);if(!q||!(O[q[2]]||LIT[q[2].toLowerCase()]))return l;let end='';if(q[3].endsWith('(')){if(bal('('+q[4],0)!==q[4].length)return l;end=')';q[4]=q[4].slice(0,-1)}
   const A=args(q[4]),un=O[q[2]],lt=LIT[q[2].toLowerCase()];A.forEach((v,i)=>{if(L.length>=room||!NUMB.test(v.trim()))return;const x=+v;let o=null;if(un){const w=un[i]||'';if(!/^[ik]/.test(w))return;const nm=w.slice(1);if(/\d\d?$/.test(nm)&&un.filter(y=>y.replace(/\d+$/,'')===w.replace(/\d+$/,'')).length>4)return;if(SKIPV.test(nm))return;const g=rng(nm,x);o={n:nice(nm.replace(/_/g,' ').replace(/([a-z])([A-Z])/g,'$1 $2')),lo:g[0],hi:g[1],e:g[2],i:w[0]==='i'}}else if(lt[i]){let g=lt[i];if(g[3]==='s'){if(!/\bp3\b/.test(A[1]||''))return;const w=x>=20?[20,Math.max(16000,x),'x']:x>0?[x/20,Math.max(1,x*3),'x']:[Math.min(-1,2*x),Math.max(1,-2*x)];if(x===0){if(q[2]!=='line')return;w[0]=0;w[1]=Math.max(1,2*Math.abs(+A[0]||+A[2]||1));w[2]=''}g=[g[0],w[0],w[1],w[2]==='x'?'xi':'i']}if(x<Math.min(0,g[1]))return;o={n:g[0],lo:Math.min(g[1],x),hi:Math.max(g[2],x),e:/^x/.test(g[3]||'')?'x':'',i:/i$/.test(g[3]||'')}}
    if(o)A[i]=v.match(/^\s*/)[0]+add(x,{...o,ins:n})});return q[1]+q[2]+q[3]+A.join(',')+end+(z?' '+z:'')});
  code=code.replace(re,(_,h,x,z)=>h+r.join('\n')+z)}
 /* the same name twice gets a number */const N={};L.forEach(l=>N[l.n]=(N[l.n]||0)+1);const S={};L.forEach(l=>{if(N[l.n]>1){S[l.n]=(S[l.n]||0)+1;l.n+=' '+S[l.n]}});
 return{code,L}}
/* what the authors say about some of the settings */
const HAND={'rst-mesh-reverb':{'FB':{n:'Feedback: the length of the reverb',s:'Feedback',lo:0,hi:.999},'Disp':{n:'Dispersion',lo:0,hi:.95},'DFact':{n:'Delay factor: the size of the room',s:'Size',lo:.05,hi:2},'Port':{n:'Glide of the size',s:'Glide',lo:.01,hi:10},'Lp':{n:'Cutoff',lo:200,hi:20000,e:'x'},'ERselect':{n:'Early reflections',s:'Reflections',o:['none','small','medium','large','huge','long random','short backwards','long backwards','strange 1','strange 2'],lo:1},'ERamp':{n:'Level of the early reflections',s:'Early level',lo:0,hi:2}}};
/* pedal boards: the effects of one CSD in a row on zak channels 1 and 2, each with a switch */
const BOARD={'mikelson-mltfxtxt':{g:32768,send:[3440,3445],pre:c=>c.replace(/^([ \t]*0dbfs[ \t]*=.*)$/m,'$1\ngifqc     init      60'),sw:{3410:0,3411:1,3412:0,3413:1,3414:0,3416:0,3417:0,3418:1,3419:0,3420:0,3421:0,3422:0,3430:0,3435:1,3437:0,3440:1,3445:1},cy:{3417:4},names:{3410:'Noise gate',3411:'Compressor',3412:'De-esser',3413:'Tube distortion',3414:'Feedback',3416:'Wah-wah',3417:'Talk box',3418:'Equalizer',3419:'Guitar body',3420:'Vibrato',3421:'Tremolo',3422:'Pitch shifter',3430:'Flanger',3435:'Chorus',3437:'Phaser',3440:'Stereo delay',3445:'Reverb'},
 ins:`          instr     9                          ; INPUT
ain       diskin2   "drb-voice.wav", 1, 0, 1
          zaw       ain, 1
          endin
          instr     3425                       ; FROM HERE ON THE CHAIN IS IN STEREO
asig      zar       1
          zaw       asig, 2
          endin
          instr     3498                       ; THE REVERB COMES IN BESIDE THE DRY SOUND
aL        zar       1
aR        zar       2
aDL       zar       3
aDR       zar       4
aRL       zar       5
aRR       zar       6
          outs      (aL+aDL+aRL)/32768, (aR+aDR+aRR)/32768
          zacl      0, 30
          endin
`,sco:`f 1 0 8192 10 1
f 2 0 8192 7 -1 4096 1 4096 -1
f 5 0 8192 7 -.8 934 -.79 934 -.77 934 -.64 1034 -.48 520 .47 2300 .48 1536 .48
f 8 0 4 -2 59 64 62 59
f 7 0 4 -2 100 200 400 1400
f 9 0 1024 7 1 1024 0
f 10 0 8 -2 1 0 0 2 1 1 2 2
f 11 0 16 -2 270 2290 3010 730 1090 2440 300 870 2240 570 840 2410 660 1720 2410 0
f 12 0 16 -2 -4 -24 -28 -1 -5 -28 -3 -19 -43 0 -7 -34 -1 -12 -22 0
f 60 0 1025 7 0 64 0 64 1 897 1
f 61 0 1025 7 1 128 1 128 .4 256 .2 256 .1 257 .01
f 62 0 1025 7 1 128 .5 128 .3 256 .2 256 .1 257 .01
f 63 0 1025 7 1 128 1 128 .8 256 .6 256 .1 257 .01
i 9 0 1
i 3410 0 1 .02 .01 60 1 1 1
i 3411 0 1 .02 .01 61 1.5 1 1
i 3412 0 1 .02 .01 62 5000 1 1 1
i 3413 0 1 1 1 1 1 1 1
i 3414 0 1 1 1 1 5 440 .02 1.4 63 1 1
i 3416 0 1 2.5 10000 250 1 1 1 1
i 3417 0 4 10 11 12 1 1
i 3418 0 1 1 1 1 500 5000 1 1
i 3419 0 1 7 8 1 1
i 3420 0 1 1 5 1 0 .5 .5 1 1
i 3421 0 1 .9 4 1 0 1 1
i 3422 0 1 1.5 9 1 1
i 3425 0 1
i 3430 0 1 .5 1 1 .8 1 1 0 1 1
i 3430 0 1 .5 1 1 .8 1 1 .25 2 2
i 3435 0 1 .5 2 1 1 25 0 1 1
i 3435 0 1 .5 2 1 1 20 .25 2 2
i 3437 0 1 .5 1 1 .8 1 2 0 1 1
i 3437 0 1 .5 1 1 .8 1 2 .25 2 2
i 3440 0 1 .3 .1 .4 .4 .1 .4 1 2 3 4
i 3445 0 1 3 .3 1 5
i 3445 0 1 2.8 .6 2 6
i 3498 0 1`}};
BOARD['fxm-multi-fx']={bus:['gaSigL','gaSigR'],hide:/^(Volume|File|Live)$/,sec:[[/^Reverse time/,'Reverse'],[/^(Equalizer|\dk\d$)/,'Equalizer'],[/^Pan tremolo$/,'Pan and tremolo']],val:{'Equalizer 100':.6,'Equalizer 200':.55,'Equalizer 400':.4,'Equalizer 800':.4,'Equalizer 1k6':.45,'3k2':.55,'6k4':.6,'Equalizer gain':.5},
 sw:{12:1,13:0,14:0,15:0,16:0,17:0,18:0,19:1,20:0,21:0,22:0,23:0,24:0,25:1,26:1,27:0},names:{12:'Compressor',13:'Envelope follower',14:'Distortion',15:'Reverse',16:'Pitch shifter',17:'Frequency shifter',18:'Ring modulator',19:'Phaser',20:'Low fi',21:'Filter',22:'Pan and tremolo',23:'Chorus',24:'Flanger',25:'Delay',26:'Reverb',27:'Equalizer'},
 pre:c=>c.replace(/^(giOnOffStatus[ \t]+ftgen)[^\n]*$/m,(_,a)=>a+'     0, 0, -32, -7, 1, 32, 1'.padEnd(26)+' ; THE SWITCHES OF THE PANEL START AND STOP THE EFFECTS'),ins:'',sco:['i 2 0 1',...Array.from({length:16},(_,i)=>`i ${12+i} 0 1`),'i 99 0 1'].join('\n')};
BOARD['fxm-multi-fx-3000']={sec:[[/^Vibrato/,'Vibrato'],[/^Tremolo and/,'Panner'],[/^Feedback/,'Feedback']],
 pre:c=>c.replace(/^[ \t]*gk_ctl\d+[ \t]+midictrl.*$\n?/gm,'').replace(/\(gk_ctl\d+ [<>] 63\)/g,'(1 == 1)').replace(/^(gk_ctl21 +init +)0.*$/m,'$180 ; Vibrato: Speed and depth, 0 to 127').replace(/^(gk_ctl22 +init +)0.*$/m,'$140 ; Tremolo and panner: Speed and width, 0 to 127').replace(/^(gk_ctl25 +init +)0.*$/m,'$1127 ; Feedback: Amount, 0 to 127').replace(/^([ \t]*)zawm([ \t]+al, ioutch)/m,'$1zaw $2').replace(/nlfilt    axn\//g,'nlfilt    axn/32768/').replace('aylp*6*ilpmix + ayrz*300*irzmix','32768*(aylp*6*ilpmix + ayrz*300*irzmix)')
  .replace(/^([ \t]*instr[ \t]+3023\b[^\n]*\n)[\s\S]*?(^[ \t]*endin)/m,'$1asig      zar       1                            ; FROM HERE ON THE CHAIN IS IN STEREO\n          zaw       asig, 2\n$2').replace('</CsScore>',()=>'i 3012 0 30 .02 .01 1 5000 1 1 1\ni 3016 0 30 2.5 10000 250 1 10 1 1\ni 3019 0 30 16 17 1 1\ni 3021 0 30 .9 20 0 1 1\ni 3022 0 30 2 21 1 1\ni 3023 0 30 1 2 1\n</CsScore>'),
 cy:{3017:4},sw:{3012:0,3016:0,3019:0,3021:0,3022:0,3011:1,3013:1,3014:0,3015:0,3017:0,3018:0,3020:0,3024:0,3030:0,3035:1,3037:0,3040:1,3045:1},names:{3012:'De-esser',3016:'Wah-wah',3019:'Guitar body',3021:'Tremolo',3022:'Pitch shifter',3011:'Compressor',3013:'Tube distortion',3014:'Feedback',3015:'Resonant low-pass',3017:'Talk box',3018:'Equalizer',3020:'Vibrato',3024:'Panner',3030:'Flanger',3035:'Chorus',3037:'Phaser',3040:'Stereo delay',3045:'Reverb'}};
/* patch bays: every effect gets a switch and a dry-to-wet fader, and stays in its place */
/* repairs for effects that must play for hours */
const noFade=c=>c.replace(/^[^\n]*\*=[^\n]*linseg[^\n]*\b1, 16,[^\n]*\n/m,'');
const FIXFX={'laz-grain-reverb':noFade,'laz-grains-feed-themselves':noFade,'laz-grain-pitch-feedback':noFade,
 'jou-dropouts':c=>c.replace(/^([ \t]*ktinstr[ \t]+timeinsts[^\n]*\n)/m,'$1ktinstr   =         ktinstr % 10\n').replace(/^([ \t]*tinstr:k *= *timeinsts\(\)[^\n]*\n)/m,'$1  tinstr = tinstr % 10\n'),
 'smd-spectral-delay-bands':c=>c.replace(/^([ \t]*(?:idur|dur)(?::i)?[ \t]*=[ \t]*)24\b/m,'$136000000'),
 'c4x-spectral-freeze-steps':c=>c.replace(/^[^\n]*metro[ \t(]+100\)?[^\n]*\n[^\n]*\bif\b[^\n]*\n/m,'').replace(/(gkfreezef[^\n]*\n)[ \t]*endif\n/,'$1').replace(/(changed[ \t(]+k?fftsize), *gkfreezef, *gkfreezea/,'$1'),
 'ezn-morphing':c=>c.replace(/(expseg[ \t(]+1, *idur, *)1\.3/g,'$11')};
const PATCH={/* in the code of these three, 1 was the dry sound; the panel says dry to wet */
 'cook-cookmultifx2':{pre:c=>c.replace(/^(aout\d) +=( +)(ga0\d)$/gm,'$1     dcblock2  $3\n$1     =         tanh($1) ; THE LOOP OF SENDS AND RETURNS CANNOT RUN AWAY').replace('ain*imix + ay6*(1 - imix)','ain*(1 - imix) + ay6*imix').replace('ain*imix + aflng*(1 - imix)','ain*(1 - imix) + aflng*imix').replace('ain*imix + afilt*(1 - imix)','ain*(1 - imix) + afilt*imix'),4:'Phaser',5:'Chorus and flanger',6:'Delay',7:'Four-tap delay',8:'Harmonizer'},'cook-cookmultifx1':{off:[9],pre:c=>c.replace(/^(i 99 [^\n]*?)5 +6[ \t]*$/m,'$17 8'),6:'Moog filter with LFO',8:'Flanger',9:'Filter bank'}};
/* dry and wet of one effect inside a chain: what comes in on the bus (zak channels, or two global signals) is kept, and mixed with what goes out */
function wetDry(code,n,of,bus,send){const[re,m]=body(code,n);if(!m)return code;let b=m[2];const pick=of.slice(1).reduce((x,u,i)=>`(iDW == ${i+1} ? ${u} : ${x})`,String(of[0])),head=[...(of.length>1?['iDW       =         int((frac(p1)*100-.99)/2)']:[]),`SDW       sprintf   "v_%d", ${pick}`,'kDW       chnget    SDW','iDW0      chnget    SDW','kDW       portk     kDW, .02, iDW0'].map((l,i)=>i?l:l.padEnd(46)+'; DRY AND WET OF THIS EFFECT').join('\n')+'\n';
 if(bus)return code.replace(re,(_,h,x,z)=>h+head+bus.map((g,i)=>`aDW${i}      =         ${g}\n`).join('')+x+bus.map((g,i)=>`${g}    =         aDW${i}*(1-kDW)+${g}*kDW\n`).join('')+z);
 let k=0,q=0;b=b.replace(/^([ \t]*)(a\w+)[ \t]+zar[ \t]+[^\n]*$/gm,(l,i,v)=>l+`\naDW${k++}      =         ${v}`);if(!k)return code;b=b.replace(/^([ \t]*)(zawm?)([ \t]+)([^\n;]+),([^\n;,]+?)([ \t]*;[^\n]*)?$/gm,(l,i,y,w,x,o,c)=>`${i}${y}${w}${send?'':`aDW${k>1?q++%k:0}*(1-kDW)+`}(${x.trim()})*kDW,${o}${c||''}`);
 return code.replace(re,(_,h,x,z)=>h+head+b+z)}
const board=(id,c)=>{const b=BOARD[id];if(b?.pre)c=b.pre(c);return b&&b.sco?c.replace('</CsInstruments>',()=>b.ins+'</CsInstruments>').replace(/<CsScore>[\s\S]*<\/CsScore>/,()=>'<CsScore>\n'+b.sco+'\n</CsScore>'):c};
/* for a plugin: the live input, no loops */
const fxLive=c=>c.replace(/^.*; LOOP$\n?/gm,'').replace(/giDrbLive init      0/,'giDrbLive init      1');
/* a line of the score can go on in the next lines */
const joinSco=c=>c.replace(/(<CsScore>)([\s\S]*?)(<\/CsScore>)/,(_,a,b,z)=>{const O=[];for(const l of b.split('\n')){const t=l.replace(/(;|\/\/).*$/,'').trim();if(/^[-+.\d"]/.test(t)&&O.length&&/^[ \t]*[if]/.test(O[O.length-1]))O[O.length-1]=O[O.length-1].replace(/[ \t]*(;|\/\/).*$/,'').replace(/[ \t]*\\[ \t]*$/,'')+' '+t;else O.push(l)}return a+O.join('\n')+z});
function effect(j,title,opt={}){j=noEnd(j);const FF=FIXFX[j.id];if(FF)j={...j,classic:FF(j.classic),modern:j.modern&&FF(j.modern)};j={...j,classic:joinSco(j.classic),modern:j.modern&&joinSco(j.modern)};const BD=BOARD[j.id],PB=PATCH[j.id];if(PB?.pre)j={...j,classic:PB.pre(j.classic),modern:j.modern&&PB.pre(j.modern)};if(BD){j={...j,classic:board(j.id,j.classic),modern:null,live:null,need:[]};opt={g:BD.g,ln:1,nl:1,cy:0,...opt};if(opt.one)j.classic=j.classic.replace(/(<CsScore>)([\s\S]*?)(<\/CsScore>)/,(_,a,b,z)=>a+b.replace(/^[ \t]*i[ \t]*(\d+)[ \t][^\n]*\n?/gm,(l,n)=>n in BD.sw&&n!==opt.one?'':l)+z)}const trim=opt.t||1,GN=opt.g||1,g=typeof knobs==='function'?knobs(j.classic):{K:[]},K=(g.K||[]).filter(k=>{if(k.next||BD?.hide?.test(k.t))return false;for(const[r,t]of BD?.sec||[])if(r.test(k.t))k.g=t;return!opt.one||!BD||k.g===BD.names[opt.one]}),nk=s=>String(s).replace(/"/g,'');
 const one=which=>{let code=which==='modern'&&!K.length?j.modern:K.length?g.code:j.classic;if(!code)return null;return stay(feed(code.replace(/^[ \t]*instr[ \t]+(?:999[01]|9989|9992)\b[\s\S]*?^[ \t]*endin[^\n]*\n/gm,'')))};
 const F0=one('classic');if(!F0)return null;
 const SC=(j.classic.match(/<CsScore>([\s\S]*?)<\/CsScore>/)||[])[1]||'',R=rowsOf(SC,1),UD=[...F0.code.matchAll(/^[ \t]*opcode[ \t]+(\w+)/gm)].map(m=>m[1]).filter(n=>!/^DrbIn/.test(n)),works=n=>new RegExp('\\b(?:'+FXOP+(UD.length?'|'+UD.join('|'):'')+')\\b').test((body(F0.code,n)[1]?.[2]||'').split('\n').map(strip).join('\n')),M=F0.L.find(n=>R[n]?.length&&works(n))||F0.L.find(n=>R[n]?.length)||F0.L[0],num=n=>/^\d+$/.test(n),TT=n=>num(n)?n:`nstrnum("${n}")`,fine=r=>r.every(x=>isFinite(+x)),t0=n=>+(R[n]?.[0]?.[0]??0);
 const txt=n=>(body(F0.code,n)[1]?.[2]||'').split('\n').map(strip).join('\n'),TE=Math.max(0,...Object.values(R).map(a=>a.reduce((x,r)=>x+Math.abs(+r[1]||0),0)));
 /* a source that only makes its own sound stays out */
 const listens=n=>F0.L.includes(n)&&!(works(M)&&!works(n)&&!/\bga\w+|\bzaw|chnmix|chnset|outleta?|\bzkw/.test(txt(n))),idle=n=>!listens(n)&&new RegExp('^[ \\t]*a\\w+[^\\n]*\\b(?:'+SRCOP+')\\b','m').test(txt(n))&&!/=[^\n]*\bga\w+|[ \t,(]ga\w+[^\n=]*$|\bzar\b|\binletk?\b|\bchnget\b[^\n]*\ba|\bMixer/m.test(txt(n))&&/\b(outs?|outch|outall|outc|zaw?m?|chnmix|chnset)\b|\bga\w+[ \t]*\+?=/.test(txt(n));
 /* a score can show one setting after the other: the moment with the most units of the effect is the one to take */
 const act=(r,t)=>Math.abs(+r[0]-t)<.05||+r[0]<=t&&+r[0]+Math.abs(+r[1]||0)>t+.05,cnt=t=>Object.keys(R).reduce((x,n)=>x+(body(F0.code,n)[1]&&!F0.gone?.includes(n)&&(n===M||!idle(n))?R[n].filter(r=>act(r,t)).length:0),0);let TS=null;{const c=[...new Set((R[M]||[]).map(r=>+r[0]))].slice(0,40).map(t=>[t,cnt(t)]),f=c[0];if(f){const b=c.reduce((x,y)=>y[1]>x[1]?y:x);if(b[1]>f[1])TS=b[0]}}
 const chain=Object.keys(R).filter(n=>n!==M&&!F0.gone?.includes(n)&&!/^99\d\d$|^29999$|^97\d\d$/.test(n)&&body(F0.code,n)[1]&&!idle(n)&&(TS!=null?R[n].some(r=>act(r,TS)):!(t0(n)>t0(M)+.01&&R[n].reduce((x,r)=>x+Math.abs(+r[1]||0),0)<TE*.6)));
 /* a line of the score that sounds is one unit of the effect, with its own faders */
 const at=(n,max)=>(R[n]||[]).filter(r=>TS!=null?act(r,TS):+r[0]<=t0(n)+.001).slice(0,max),U=[];for(const n of[M,...chain].sort((a,b)=>num(a)&&num(b)?a-b:0)){const rs=at(n,n===M?(F0.how==='file'&&at(n,9).length<5?4:1):8);if(!rs.length&&n===M)rs.push(['0','-1']);rs.forEach((r,q)=>{const row=r.slice(1);U.push({n,q,row,ok:fine(row),of:rs.length})})}
 const ctl=[],short={},groups=[[],[],[]],used=new Set([64,1,10,23]);let fi=0;
 const cc=()=>{while(used.has(FREE[fi]))fi++;const c=FREE[fi]??-1;used.add(c);return c},add=(l,ch,n,s,c,v,f)=>{ctl.push([ch,n,c??cc(),Math.min(1,Math.max(0,+(+v).toFixed(6))),f]);short[ch]=s;l.push(ch)},un=(f,x)=>f[0]==='opt'?(f[1].length<2?0:(x-(f[2]||0))/(f[1].length-1)):f[0]==='exp'?Math.log(Math.max(x,f[1])/f[1])/Math.log(f[2]/f[1]):f[2]===f[1]?0:(x-f[1])/(f[2]-f[1]);
 /* the faders of the author: the panel, or the p-fields of the score */
 const KL=[];K.forEach(k=>{if(BD?.val&&k.t in BD.val)k.v=k.lo+(k.hi-k.lo)*BD.val[k.t];const f=k.sw?['opt',['off','on']]:k.o?['opt',k.o.map(q),k.lo]:k.log?['exp',k.lo,k.hi,'']:['lin',k.lo,k.hi,''];k.f=f;add(KL,'c_'+k.id,q(k.t).slice(0,64),q(k.sn),null,k.sw?k.v:k.o?(k.v-k.lo)/(k.o.length-1):un(f,k.v),f)});
 const A=[];if(KL.length){const SE=[...new Set(K.map(k=>k.g))];A.push(...(SE.length>1?SE.map(s=>[q(s||'General'),KL.filter((_,i)=>K[i].g===s)]):[['The effect',KL]]))}
 const headOf=n=>{const m=F0.code.match(new RegExp('(?:^[ \\t]*;([^\\n]*)\\n)?^[ \\t]*instr[ \\t]+(?:\\w+[ \\t]*,[ \\t]*)*\\+?'+n+'\\b[^\\n;]*(?:;([^\\n]*))?','m'));return say2(m?.[2]||'')||say2(m?.[1]||'')||(num(n)?'':nice(n.replace(/_/g,' ').replace(/([a-z])([A-Z])/g,'$1 $2')))};
 const ROUTE=/^(in|out|ch|chan|input|output|zin|zout|inch|outch|ioutch|izin|izout|bus)( ?(l|r|channel|chan|ch|\d+))?$|channel|^z(in|out)|^(in|out)ch|^fn|\bfn\b|table|wave ?form|wave ?shape|^wave$|^i?tab\d*$|func/i;
 let own=ctl.length;for(const u of U){u.PF={};u.L=[];if(opt.one&&BD&&!(u.n in BD.sw)){u.run=0;continue}const len=length(F0.code,u.n);const sweep=[...txt(u.n).matchAll(/(?:^|[^\w.])(\d[\w.]*)\s*,\s*p3\s*,\s*(\d[\w.]*)/g)].some(m=>+m[1]!==+m[2]);u.sw=BD?.sw?.[u.n];u.cy=BD?+!!BD.cy?.[u.n]:u.ok&&(opt.cy&&u.n===M||opt.cy==null&&(len.shape||sweep))&&+u.row[0]>0?1:0;if(!u.ok)continue;const lv=j.live&&nk(j.live.i)===u.n?j.live.p:null,bd=txt(u.n),raw=body(F0.code,u.n)[1]?.[2]||'',all=(R[u.n]||[]).map(r=>r.slice(1)).filter(fine),pre=u.n===M&&u.q===0?'p':`u${U.indexOf(u)}p`,nm=u.L,mate=u.q&&BD?U.find(x=>x.n===u.n):null;if(u.sw!=null&&!opt.one){if(mate)u.on=mate.on;else{u.on=`u${U.indexOf(u)}p0`;add(nm,u.on,BD.names[u.n]+': on or off','On',null,u.sw,['opt',['off','on']]);own++}if(!mate){u.mx='w_'+U.indexOf(u);add(nm,u.mx,BD.names[u.n]+': dry to wet','Dry/wet',null,1,['lin',0,100,'%']);own++}else u.mx=mate.mx}
  if(opt.one&&PB?.[u.n]&&u.n!==opt.one){u.mx='w_'+U.indexOf(u);u.ok=true;continue}
  if(PB?.[u.n]){const t=PB[u.n]+(u.of>1?' '+(u.q+1):''),k=U.indexOf(u);u.nm=t;u.sx='o_'+k;u.mx='w_'+k;add(nm,u.sx,t+': on or off','On',null,PB.off?.includes(+u.n)&&!opt.one?0:1,['opt',['off','on']]);add(nm,u.mx,t+': dry to wet','Dry/wet',null,1,['lin',0,100,'%']);own+=2}
  for(let p=4;p<u.row.length+3&&own<(BD||PB?120:64);p++){if(mate&&mate.PF[p]&&mate.row[p-3]===u.row[p-3]){u.PF[p]=mate.PF[p];continue}if(mate)continue;if(!new RegExp('\\bp'+p+'\\b').test(bd))continue;const xs=all.map(r=>+(r[p-3]??0)),x0=+u.row[p-3],l=lv?.find(x=>x.p===p);const d=raw.match(new RegExp('^[ \\t]*[ikg]+(\\w+)[ \\t]*(?:=|init)[ \\t]*([^\\n;]*\\bp'+p+'\\b[^\\n;]*)(?:;([^\\n]*))?','m'));let n=l&&!/^p\d+$/.test(l.label)&&!/=/.test(l.label)?l.label:(d&&(d[2].match(/\bp\d+/g)||[]).length===1?say2(d[3]||''):'')||(d?d[1]:'p'+p);
   let lo=Math.min(...xs),hi=Math.max(...xs);if(ROUTE.test(n)||d&&ROUTE.test(d[1])||/\bfn\b|table|wave ?form/i.test(n)&&Number.isInteger(x0)&&hi===lo||new RegExp('\\bz(?:ar|aw|awm|kr|kw)\\b[^\\n]*\\bp'+p+'\\b').test(bd))continue;
   if(l&&l.hi>l.lo&&!l.nu){lo=Math.min(lo,l.lo);hi=Math.max(hi,l.hi)}else{if(/gain|drive/i.test(n)&&lo>=0)hi=Math.max(4,hi);else hi=hi>0?(hi<=1?1:hi*2):hi===0?1:hi/2;lo=lo<0?lo*2:0;if(/freq|cut ?-?off/i.test(n)&&x0>=40&&lo===0){lo=20;hi=Math.max(16000,hi)}}if(!(hi>lo))hi=lo+1;const f=lo>0&&hi/lo>=50?['exp',lo,hi,'']:lo===0&&hi>=200?['exp',hi/1000,hi,'']:['lin',lo,hi,''];f.forEach((x,i)=>{if(typeof x==='number')f[i]=N(x)});const ch=pre+p;u.PF[p]={ch,f};const t=q(nice(n)).slice(0,34);add(nm,ch,t,t,null,un(f,x0),f);own++}
  if(u.cy){const d=Math.max(.05,+u.row[0]),f=['exp',.1,Math.max(20,d*2),'s'];u.cyf={ch:u.n===M&&u.q===0?'p3':`u${U.indexOf(u)}p3`,f};add(nm,u.cyf.ch,'Length of one cycle','Cycle',null,un(f,Math.max(d,.1)),f);own++}
  if(nm.length){const h=BD?.names[u.n]||u.nm||headOf(u.n),old=BD&&A.find(a=>a[0]===h);if(old)old[1].unshift(...nm);else A.push([(h||(U.length>1&&u.n!==M?'Instrument '+u.n:'The effect'))+(u.of>1&&!BD&&!u.nm?' '+(u.q+1):''),nm])}}
 /* the numbers in the code */
 const RUN=[...new Set(U.map(u=>u.n))],room=opt.nl?0:Math.max(0,own<12?14-own:0);const X0=lits(F0.code,RUN,room),LL=[];X0.L.forEach(l=>{const h=HAND[j.id]?.[l.n];if(h)Object.assign(l,h);l.f=l.o?['opt',l.o,l.lo]:l.e==='x'&&l.lo>0?['exp',N(l.lo),N(l.hi),'']:['lin',N(l.lo),N(l.hi),''];add(LL,l.ch,q(l.n).slice(0,64),q(l.s||l.n).slice(0,30),null,un(l.f,l.x),l.f)});if(LL.length)A.push([A.length?'Inside the effect':'The effect',LL]);
 /* a name that is there twice says to which part it belongs */{const C={};ctl.forEach(c=>C[c[1]]=(C[c[1]]||0)+1);for(const[t,l]of A)for(const c of ctl)if(l.includes(c[0])&&C[c[1]]>1)c[1]=(t+': '+c[1]).slice(0,64)}
 for(const u of U){u.lit=X0.L.filter(l=>l.i&&l.ins===u.n);u.run=u.ok&&(u.on||u.mx||Object.keys(u.PF).length||u.cy||u.lit.length)?1:0}
 const B=A.flatMap(([n,l])=>l.length>16?[[n,l.slice(0,Math.ceil(l.length/2))],[n+', more',l.slice(Math.ceil(l.length/2))]]:[[n,l]]),size=G=>G.reduce((n,x)=>n+x[1].length+1.6,0);{const W=B.reduce((n,a)=>n+a[1].length+1.6,0);let at=0;for(const a of B){const w=a[1].length+1.6;groups[B.length<3?B.indexOf(a):Math.min(2,Math.floor((at+w/2)/W*3))].push(a);at+=w}}
 for(const[n,l]of FXRACK){const L=[];for(const[ch,nm,s,c,x,f]of l)add(L,ch,nm,s,c,x,f);[...groups].sort((a,b)=>size(a)-size(b))[0].push([n,L])}
 for(const c of ctl)if(opt.v&&c[1]in opt.v)c[3]=opt.v[c[1]];
 const conv=(f,v)=>f[0]==='opt'?`int(${v}*${f[1].length-1}+.5)${f[2]?'+'+f[2]:''}`:f[0]==='exp'?`${f[1]}*exp(${v}*${N(Math.log(f[2]/f[1]))})`:`${f[1]}+${v}*${N(f[2]-f[1])}`,CH=ctl.map(c=>({ch:c[0],c:c[2],x:c[3],f:c[4]})),glob=c=>/^x_/.test(c.ch)?'gk'+c.ch:/^l_/.test(c.ch)?'gkL'+c.ch.slice(2):'';
 const make=which=>{const f=which==='classic'?F0:one(which);if(!f||!f.L.includes(M))return null;const X=which==='classic'?X0:lits(f.code,RUN,room);if(X.L.map(l=>l.n+l.x).join()!==X0.L.map(l=>(X0===X?l.n:l.n)+l.x).join()&&X.L.map(l=>l.x+l.ins).join()!==X0.L.map(l=>l.x+l.ins).join())return null;let code=X.code,nch=+(code.match(/^[ \t]*nchnls[ \t]*=[ \t]*(\d+)/m)||[,2])[1];if(nch===1)nch=2;
  if(RUN.some(n=>/^[ \t]*setksmps\b/m.test(body(code,n)[1]?.[2]||'')))code=code.replace(/^([ \t]*ksmps[ \t]*=[ \t]*)\d+/m,'$11').replace(/^([ \t]*instr[ \t][\s\S]*?)(^[ \t]*endin)/gm,m=>m.replace(/^[ \t]*setksmps\b.*$/gm,''));
  for(const n of new Set(U.filter(u=>u.run).map(u=>u.n)))code=fade(code,n).replace(/^aStRel, kStCut StudioEnv.*$/m,'aStRel    linsegr   0, .02, 1, .05, 0'.padEnd(46)+'; NEW SETTINGS BEGIN WITH A SHORT CROSSFADE\nkStCut    =         20000');
  if(BD||PB)for(const n of new Set(U.filter(u=>u.mx).map(u=>u.n))){const l=U.filter(u=>u.n===n).sort((a,b)=>a.q-b.q);code=wetDry(code,n,l.map(u=>+u.mx.slice(2)),BD?.bus,BD?.send?.includes(+n))}
  if(nch===2)code=code.replace(/^([ \t]*)outall([ \t]+|(?=\())([^\n;]*?)([ \t]*;[^\n]*)?$/gm,(_,i,b,x,c)=>`${i}outs      ${x.trim()}, ${x.trim()}${c||''}`);
  const o=[],L=(s,x)=>o.push(x?s.padEnd(46)+'; '+x:s);
  U.forEach((u,ui)=>{if(!u.run)return;L(`          instr     ${9700+ui}`,'STUDIO: STARTS THE EFFECT AGAIN WHEN ONE OF THESE FADERS MOVES');const names=[],np=u.row.length;if(u.on){L(`kv        chnget    "${u.on}"`);L('kon       =         int(kv+.5)','THE SWITCH OF THIS PEDAL');names.push('kon')}const T=`${TT(u.n)}+${N(u.q*.02+.01)}+kal*.01`;
   for(let p=4;p<np+3;p++){if(u.PF[p]){L(`kv        chnget    "${u.PF[p].ch}"`);L(`kp${p}       =         ${conv(u.PF[p].f,'kv')}`);names.push('kp'+p)}else L(`kp${p}       init      ${u.row[p-3]??0}`)}
   if(u.cy){L(`kv        chnget    "${u.cyf.ch}"`);L(`kp3       =         ${conv(u.cyf.f,'kv')}`);names.push('kp3')}else L(`kp3       init      ${opt.ln?36000:-1}`);names.push(...u.lit.map(l=>l.v));
   L('kwt       init      1','1 = START NOW');L('kst       init      0');L('kal       init      0');L('ktm       init      0');
   if(names.length){L(`kch       changed   ${names.join(', ')}`);L('if kch == 1 && ktm > .05 then');L('kwt       =         .08','WAIT UNTIL THE FADER RESTS');L('endif')}
   L('ktm       =         ktm+ksmps/sr');if(u.cy){L('if ktm >= kp3 then','THE NEXT CYCLE');L('kst       =         1');L('endif')}
   L('if kwt > 0 then');L('kwt       =         (kwt == 1 ? 0 : kwt-ksmps/sr)');L('if kwt <= 0 then');L('kst       =         1');L('kwt       =         0');L('endif');L('endif');
   L('if kst == 1 then');L(`          turnoff2  ${T}, 4, 1`);L('kal       =         1-kal');if(u.on)L('if kon == 1 then');L(`          event     "i", ${T}, 0, ${u.cy?'kp3+.05':'kp3'}${Array.from({length:np-1},(_,i)=>', kp'+(i+4)).join('')}`);if(u.on)L('endif');L('kst       =         0');L('ktm       =         0');L('endif');L('          endin');L('')});
  L('          instr     9982','STUDIO: READS THE FADERS AND THE MIDI CONTROLLERS');L('kstatus, kchan, kdata1, kdata2 midiin');L('gknewcc   =         (kstatus == 176 ? 1 : 0)');L('gkcc      =         kdata1');L('gkccval   =         kdata2');L(`gkDrbLen  =         (${SRCS.map((_,i)=>`gkx_sr == ${i} ? giDrbL${i+1} : `).join('(')}1${')'.repeat(SRCS.length)}`,'THE LENGTH OF THE LOOP');
  CH.forEach((c,i)=>{if(/^w_/.test(c.ch)){L(`kv        StControl "${c.ch}", ${i+2}`);const o='o_'+c.ch.slice(2);if(PB)L(`kon       chnget    "${o}"`);L(`          chnset    ${PB?'kv*int(kon+.5)':'kv'}, "v${c.ch.slice(1)}"`);return}L(`kv        StControl "${c.ch}", ${i+2}`);const G=glob(c);if(G)L(`${G.padEnd(9)} =         ${conv(c.f,'kv')}`);if(c.ch.startsWith('c_')){L(`kreal     =         ${conv(c.f,'kv')}`);L(`          chnset    kreal, "${c.ch.slice(2)}"`)}});L('          endin');L('');
  const ch=Array.from({length:nch},(_,i)=>i===0?'aInL':i===1?'aInR':'aIn'+(i+1)),su=k=>ch.filter((_,i)=>i%2===k).join('+');
  L('          instr     29999','STUDIO: THE OUTPUT OF THE EFFECT PASSES THROUGH HERE');L(ch.join(', ')+' monitor');L(`aL        =         (${su(0)})*${trim}`,'THE LEVEL OF THE EFFECT');L(`aR        =         (${su(1)})*${trim}`);L('aDyL, aDyR DrbIn2','THE DRY SOUND');
  L('if gkx_lc > 21 then','LOW CUT AND HIGH CUT');for(const s of'LR')L(`a${s}        butterhp  a${s}, gkx_lc`);L('endif');L('if gkx_hc < 19500 then');for(const s of'LR')L(`a${s}        butterlp  a${s}, gkx_hc`);L('endif');
  L('kmx       portk     gkx_mx*.01*gkx_on, .02, i(gkx_mx)*.01*i(gkx_on)','MIX; 0 WHEN THE EFFECT IS OFF');for(const s of'LR')L(`a${s}        =         a${s}*kmx+aDy${s}*(1-kmx)${GN===1?'':'/giDrbG'}`);L('kwi       =         gkx_wi*.01','WIDTH');L('aMid      =         (aL+aR)*.5');L('aSid      =         (aL-aR)*.5*kwi');L('kvo       =         ampdb(gkx_vo)');L('kpa       =         gkx_pa*.01');L('aL        =         (aMid+aSid)*kvo*(kpa > 0 ? 1-kpa : 1)');L('aR        =         (aMid-aSid)*kvo*(kpa < 0 ? 1+kpa : 1)');
  L('aL        dcblock   aL, .999','NO CONSTANT VOLTAGE FOR THE LOUDSPEAKERS');L('aR        dcblock   aR, .999');
  L('aL        clip      aL, 0, 2, .6','A SOFT CEILING FOR WILD FEEDBACK');L('aR        clip      aR, 0, 2, .6');L(`          outc      ${ch.map((x,i)=>(i===0?'aL':i===1?'aR':'0')+'-'+x).join(', ')}`,'THE NEW SOUND TAKES THE PLACE OF THE OLD ONE');L('          endin');
  const tail=o.map(l=>/^(if|elseif|else|endif)/.test(l)?'          '+l:l).join('\n');
  const h=['','; STUDIO: THE FIRST VALUES OF THE FADERS (0 TO 1), AND THEIR CC NUMBERS'];CH.forEach(c=>h.push(...(/^w_/.test(c.ch)?[`          chnset    ${c.x}, "v${c.ch.slice(1)}"`]:[]),`          chnset    ${c.x}, "${c.ch}"`,`          chnset    ${Math.max(0,c.c)}, "cc_${c.ch}"`));h.push('          chnset    1, "learn"        ; 1 = NOT LEARNING','          massign   0, 0','          pgmassign 0, 0','gkcc      init      0','gkccval   init      0','gknewcc   init      0','giDrbLive init      0'.padEnd(46)+'; 1 = THE LIVE INPUT, 0 = THE LOOPS');
  for(const c of CH)if(glob(c))h.push(`iStV      chnget    "${c.ch}"`,`${glob(c).padEnd(9)} init      ${conv(c.f,'iStV')}`);
  h.push(`giDrbG    init      ${GN}`+(GN===1?'':'                   ; THIS EFFECT WORKS WITH THE NUMBERS OF 16 BITS'),'giDrbTab  init      29101','gkDrbLen  init      1',...SRCS.map((_,i)=>`giDrbL${i+1}   init      1`));SRCS.forEach((s,i)=>h.push(`iDrb      ftgen     ${29101+i}, 0, 0, -1, "${s[0]}", 0, 0, 1`.padEnd(46)+'; LOOP',`giDrbL${i+1}   =         ftlen(${29101+i})`.padEnd(46)+'; LOOP'));h.push(FXIN,
  '; ONE FADER: THE SCREEN AND A MIDI CC SHARE ONE CHANNEL','          opcode    StControl, k, Si','Sname, inum xin','Scc       sprintf   "cc_%s", Sname','kcc       chnget    Scc','klearn    chnget    "learn"','          if        gknewcc == 1 then','          if        klearn == inum then','kcc       =         gkcc','          chnset    kcc, Scc','          chnset    k(1), "learn"','          endif','          if        gkcc == kcc then','          chnset    gkccval/127, Sname','          endif','          endif','kval      chnget    Sname','isv       chnget    Sname','kval      portk     kval, .02, isv','          xout      kval','          endop','');
  code=code.replace(/^[ \t]*(massign|pgmassign|ctrlinit)\b.*$/gm,'').replace(/^([ \t]*nchnls[ \t]*=[ \t]*)1\b/m,'$12').replace(/^[ \t]*nchnls_i[ \t]*=.*$/gm,'').replace(/^([ \t]*nchnls[ \t]*=[ \t]*\d+.*)$/m,'$1\nnchnls_i  =         2');
  const at=[...code.matchAll(/^[ \t]*(?:sr|kr|ksmps|nchnls|0dbfs|A4|nchnls_i)[ \t]*=.*$/gm)].filter(m=>m.index>code.indexOf('<CsInstruments>')).pop(),p=at?at.index+at[0].length:code.indexOf('<CsInstruments>')+15;code=code.slice(0,p)+'\n'+h.join('\n')+code.slice(p);
  const keep=(code.match(/<CsScore>([\s\S]*?)<\/CsScore>/)||[])[1].split('\n').filter(l=>/^[ \t]*f/.test(l)&&!/^[ \t]*f[ \t]*0\b/.test(l)),S=[...keep.map(l=>l.replace(/^([ \t]*f[ \t]*\S+[ \t]+)\S+/,'$10')),'i 9982 0 36000'];
  U.forEach((u,ui)=>{if(u.run)return S.push(`i ${9700+ui} 0 36000`);const r=[...u.row];if(!(+r[0]>=0&&+r[0]<.2))r[0]=36000;S.push(`i ${num(u.n)?u.n:`"${u.n}"`} 0 ${r.join(' ')}`)});
  code=code.replace(/<CsOptions>[\s\S]*?<\/CsOptions>/,()=>'<CsOptions>\n-odac -Ma -m0\n</CsOptions>').replace('</CsInstruments>',()=>'\n'+tail+'\n</CsInstruments>').replace(/<CsScore>[\s\S]*<\/CsScore>/,()=>'<CsScore>\n'+S.join('\n')+'\ni 29999 0 36000\nf 0 36000\n</CsScore>');return code};
 const cl=make('classic'),mo=make('modern')||cl;if(!cl)return null;const need=(j.need||[]).filter(n=>cl.includes(n)),all=[...need,...SRCS.map(s=>s[0])];
 const pre={},u0=U.find(u=>u.n===M&&u.q===0),seen=new Set();if(u0?.L.length)(R[M]||[]).map(r=>r.slice(1)).filter(r=>fine(r)&&!seen.has(r.slice(1).join(' '))&&seen.add(r.slice(1).join(' '))).slice(0,24).forEach((r,i)=>{const w={};for(const p in u0.PF)w[u0.PF[p].ch]=Math.min(1,Math.max(0,un(u0.PF[p].f,+(r[p-3]??0))));if(u0.cy)w.p3=Math.min(1,Math.max(0,un(u0.cyf.f,+r[0])));pre['Setting '+(i+1)]=w});if(Object.keys(pre).length<2)for(const k in pre)delete pre[k];
 const file=(opt.id||j.id)+'-effect',urls=Object.fromEntries(all.map(n=>[n,'../samples/'+encodeURIComponent(n==='drb-own.wav'?'drb-voice.wav':n)]));return{kind:'fx',how:F0.how,ins:M,run:U.some(u=>u.run),lit:X0.L.length,data:{fx:1,mem:'-fx-'+(opt.id||j.id),score:null,groups:groups.filter(x=>x.length),short,ctl,list:[{file,id:'',title}],need:{[file]:all},csd:{[file]:{classic:cl,modern:mo,cabbage:fxLive(cl)}},urls,factory:{...(j.pre&&K.length?{'Presets of the author':Object.fromEntries(j.pre.map(([n,p])=>[q(n),Object.fromEntries(K.filter(k=>k.t in p&&k.f).map(k=>{const v=p[k.t];return['c_'+k.id,Math.min(1,Math.max(0,k.sw?v:k.o?(v-k.lo)/(k.o.length-1):un(k.f,v)))]}))]))}:{}),...(Object.keys(pre).length?{'Settings of the score':pre}:{})}}}}
/* A whole piece as an instrument: one key plays the score. j.pc (b3/piece.py): len, ev [start, length, instrument, p4 ...], f (tables), rm (lines of the header that start notes).
   The new CSD has a player, instrument 9700, and faders for the piece, for the level of every instrument and for the numbers in the code. */
const PCNUM=/^-?\d+(\.\d+)?$/;
function pieceOf(j){const P=j.pc,out={},A={};let info=null;
 for(const st of['classic','modern']){let c=j[st];if(!c)continue;if(st==='modern'&&(!P.m||c===j.classic)){out[st]=null;continue}
  for(const l of P.rm)c=c.replace('\n'+l+'\n','\n');
  c=c.replace(/^[ \t]*(massign|pgmassign)\b.*$/gm,'').replace(/^[ \t]*instr[ \t]+9(?:7\d\d|98\d|99\d)\b[\s\S]*?^[ \t]*endin[^\n]*\n?/gm,'');
  const INS=[...c.matchAll(/^[ \t]*instr[ \t]+([^\n;/]+)/gm)].map(m=>m[1].split(',').map(x=>x.trim().replace(/^\+/,'').split(/\s/)[0]).filter(Boolean)),used=new Set(P.ev.filter(e=>e[2]!=='f').map(e=>String(e[2]).replace(/^-/,'').replace(/"/g,'').replace(/^(\d+)\.\d+$/,'$1')));
  const nameOf=n=>{const m=c.match(new RegExp('(?:^[ \\t]*;([^\\n]*)\\n)?^[ \\t]*instr[ \\t]+(?:\\w+[ \\t]*,[ \\t]*)*\\+?'+n+'\\b[^\\n;/]*(?:(?:;|\\/\\/)([^\\n]*))?','m')),k=s=>say2((s||'').replace(/[:,|]/g,' ').replace(/\b(midi|exit)\b/gi,'').replace(/^\s*-+|-+\s*$/g,''));let t=(PCNUM.test(n)?'':nice(n.replace(/_/g,' ').replace(/([a-z])([A-Z])/g,'$1 $2')))||k(m?.[2])||k(m?.[1]);return t&&t.length<28&&!/^instr/i.test(t)?t:'Instrument '+n};
  let mix=[],nat=0,lit=[],names={};const seen=new Set();
  const g0=typeof knobs==='function'?knobs(c).K.length:0,room=P.nl?0:Math.max(0,24-g0),sounds=INS.filter(a=>a.some(n=>used.has(n))||!P.ev.length),per=Math.max(1,Math.ceil(room/Math.max(1,INS.length)));
  INS.forEach((a,q)=>{const n=a.find(x=>used.has(x))||a[0];if(seen.has(n))return;seen.add(n);let t=nameOf(n);if(names[t])t+=' '+n;names[t]=1;
   if(room>lit.length&&(used.has(n)||INS.length<9)){const r=lits(c,[n],Math.min(per,room-lit.length));if(r.L.length){const o=lit.length;c=r.code.replace(/\bgkL(\d+)\b/g,(_,x)=>'gkF'+(o+ +x));r.L.forEach(l=>lit.push({...l,part:t}))}}
   const f=fade(c,n);if(f!==c){const k=mix.length+1;mix.push([k,t]);c=f.replace(/^aStRel, kStCut StudioEnv.*$/m,`aStRel    interp    ${k<17?'gkMx'+k:'k(1)'}`.padEnd(46)+'; THE LEVEL OF THIS INSTRUMENT\nkStCut    init      20000')}
   const b=P.nb?c:bend(c,n);if(b!==c){c=b;nat=1}});
  const kn=[],say=(v,x,t,lo,hi,o)=>kn.push(`${v.padEnd(9)} init      ${N(x)} ; ${t}, ${N(lo)} to ${N(hi)}${o?': '+o:''}`),cln=s=>String(s).replace(/[^\w .\-()]/g,' ').replace(/\b(midi|exit)\b/gi,'').replace(/\s+/g,' ').trim().slice(0,34);
  const whole=P.ev.length>1;
  if(whole)say('gkPcTmp',1,'The piece: Tempo',.25,2);if(whole&&P.len>8&&P.len<30000)say('gkPcSt',0,'The piece: Start from (percent)',0,95);say('gkPcLp',P.len<6||!whole?0:1,'The piece: At the end',0,1,'stop|repeat');say('gkPcNw',0,'The piece: The next key',0,1,'restart|new pitch');say('gkPcRe',.6,'The piece: Release',.02,8);
  mix.slice(0,16).forEach(([k,t])=>say('gkMx'+k,1,mix.length>1?'Levels: '+cln(t):'The piece: Level',0,2));
  {const T={};lit.forEach(l=>{l.t=cln(l.part)+': '+cln(l.n);T[l.t]=(T[l.t]||0)+1});const S={};lit.forEach((l,i)=>{if(T[l.t]>1){S[l.t]=(S[l.t]||0)+1;l.t+=' '+S[l.t]}l.t=l.t.replace(/[,|;]/g,' ');let lo=Math.min(l.lo,l.x),hi=Math.max(l.hi,l.x);if(!(hi>lo))hi=lo+1;say('gkF'+(i+1),l.x,l.t,lo,hi)})}
  /* the events in tables of 2500 numbers; a row: time, kind, length, instrument, p4 ... */
  const KD=[],kd=s=>{let i=KD.indexOf(s);if(i<0){i=KD.length;KD.push(s)}return i},D=[];let neg=0;
  for(const e of P.ev){const[t,d,n,...p]=e;if(n==='f'){D.push(t,kd('f|'+p[0]),0,0);continue}if(d<0&&!/^-/.test(n))neg=1;const s=[n,...p].map(x=>typeof x==='number'?'#':x);D.push(t,kd(JSON.stringify(s)),d,typeof n==='number'?n:0,...p.map(x=>typeof x==='number'?x:0))}
  if(KD.length>120)return null;
  const CH=1500,TB=[];for(let i=0;i<D.length;i+=CH)TB.push(D.slice(i,i+CH));
  const L=[],ln=(a,b)=>L.push(b?a.padEnd(46)+'; '+b:a);
  ln('          opcode    PieceNum, k, k','ONE NUMBER OF THE LIST OF NOTES');ln('kx        xin');ln(`ky        tablekt   kx % ${CH}, 29400+int(kx/${CH})`);ln('          xout      ky');ln('          endop');
  ln('          opcode    PiecePlay, k, kk','STARTS ONE NOTE OF THE LIST; kdo 0: ONLY LOOKS FOR THE NEXT ONE');ln('kx, kcut  xin');ln('kd        PieceNum  kx+1');ln('kq3       PieceNum  kx+2');ln('kq1       PieceNum  kx+3');ln('kst       PieceNum  kx');ln('knx       =         kx+4');ln('kdo       =         (kcut < 0 || (kst < kcut && (kq3 < 0 || kst+kq3 > kcut+.3)) ? 1 : 0)','A NOTE THAT BEGAN EARLIER AND STILL SOUNDS');ln('kq3       =         (kcut >= 0 && kq3 > 0 ? kst+kq3-kcut : kq3)');ln('kq3       =         (kq3 > 0 ? kq3/gkPcTmp : kq3)');
  KD.forEach((s,i)=>{ln(`          ${i?'elseif':'if'} kd == ${i} then`);if(s.startsWith('f|')){ln('          if kdo == 1 then');ln('          event     '+s.slice(2).trim().replace(/^f\s*/,'f ').split(/\s+/).map((x,i)=>i?x:'"f"').join(', '));ln('          endif');return}
   const a=JSON.parse(s),R=[];a.slice(1).forEach((x,p)=>{if(x==='#'){ln(`kq${String(p+4).padEnd(8)}PieceNum  kx+${p+4}`);R.push('kq'+(p+4))}else R.push(x)});ln('          if kdo == 1 then');if(a.some(x=>x!=='#')){const V=['kq3'],f=[a[0]==='#'?(V.unshift('kq1'),'%.6f'):a[0].replace(/"/g,'"'),'0','%.6f',...R.map((x,i)=>x[0]==='"'?x:(V.push(x),'%.6f'))].join(' ');ln(`Sev       sprintfk  {{i ${f}}}, ${V.join(', ')}`);ln('          scoreline Sev, 1')}else ln(`          event     "i", ${['kq1','0','kq3',...R].join(', ')}`);ln('          endif');ln(`knx       =         kx+${a.length+3}`)});
  ln('          endif');ln('          xout      knx');ln('          endop');ln('');
  ln('          instr     9700','THE PIECE: A KEY STARTS IT, AND IT ENDS WHEN THE KEY GOES UP');
  ln('giPcCnt   =         giPcCnt+1');ln('icnt      =         giPcCnt');ln('gkPcCnt   init      icnt');ln('irl       =         i(gkPcRe)');ln('ion       =         i(gkPcOn)');ln('          xtratim   irl+.1');ln('krel      release');ln('kend      init      0');ln('kw        init      0');
  ln('kph       init      (ion == 0 ? 2 : (i(gkPcNw) == 1 ? 3 : 0))','0 FADE, 1 WAIT, 2 START, 3 PLAY, 4 STOP');
  ln('          if gkPcCnt == icnt then');ln('          if krel == 1 then');ln('gkPcG     =         max(0, gkPcG-ksmps/(sr*irl))');ln('          if gkPcG <= 0 && kend == 0 then');ln('          event     "i", 9701, 0, .01');ln('gkPcOn    =         0');ln('kend      =         1');ln('          endif');
  ln('          elseif kph == 0 then');ln('gkPcOn    =         1');ln('gkPcG     =         max(0, gkPcG-ksmps/(sr*.01))');ln('          if gkPcG <= 0 then');ln('          event     "i", 9701, 0, .01');ln('kph       =         1');ln('kw        =         0');ln('          endif');
  ln('          elseif kph == 1 then');ln('kw        =         kw+ksmps/sr');ln('kph       =         (kw > .014 ? 2 : 1)');
  ln('          elseif kph == 2 then');ln('gkPcG     =         1');ln('gkPcOn    =         1');ln(`gkPcT     =         ${whole&&P.len>8&&P.len<30000?`gkPcSt*.01*${N(P.len)}`:'0'}`);ln('gkPcN     =         0');ln('kph       =         3');
  ln(`          while gkPcN < ${D.length} && PieceNum(gkPcN) < gkPcT do`,'WHAT BEGAN BEFORE THIS MOMENT AND STILL SOUNDS');ln('gkPcN     PiecePlay gkPcN, gkPcT');ln('          od');
  ln('          elseif kph == 3 then');ln(`          while gkPcN < ${D.length} && PieceNum(gkPcN) <= gkPcT do`);ln('gkPcN     PiecePlay gkPcN, -1');ln('          od');ln(`gkPcT     =         gkPcT+ksmps/sr${whole?'*gkPcTmp':''}`);ln(`          if gkPcT >= ${N(P.len)} then`);if(neg)ln('kph       =         (gkPcLp == 1 ? 0 : 4)');else{ln('          if gkPcLp == 1 then','AGAIN FROM THE BEGINNING');ln('gkPcT     =         0');ln('gkPcN     =         0');ln('          else');ln('kph       =         4');ln('          endif')}ln('          endif');
  ln('          endif');ln('          endif');ln('          endin');ln('');
  ln('          instr     9701','ALL INSTRUMENTS OF THE PIECE STOP');for(const a of INS)for(const n of a)ln(`          turnoff2  ${/^\d+$/.test(n)?n:`nstrnum("${n}")`}, 0, 0`);
  const code0=c.split('\n').map(strip).join('\n'),ga=[...new Set([...code0.matchAll(/^[ \t]*(ga\w+)[ \t]+init[ \t]+0?\.?0*[ \t]*$/gm)].map(m=>m[1]))];for(const v of ga)ln(`${v.padEnd(9)} =         0`);const zk=code0.match(/^[ \t]*zakinit[ \t]+(\d+)/m);if(zk)ln(`          zacl      0, ${zk[1]}`);ln('          endin');
  const HD=['          opcode    StudioOut, a, ak','ain, kx   xin','aout      =         ain*1','          xout      aout','          endop','giPcCnt   init      0','gkPcCnt   init      0','gkPcOn    init      0','gkPcG     init      0','gkPcT     init      0','gkPcN     init      0','gkPcTmp   init      1',...kn,...TB.map((t,i)=>`giPcD${i}    ftgen     ${29400+i}, 0, -${CH}, -2, ${t.map(x=>String(+x)).join(', ')}`.replace(/((?:[^,]+,){24})/g,'$1 \\\n          '))].join('\n');
  if(/^[ \t]*opcode[ \t]+(StudioOut|PieceNum)\b/m.test(c))return null;
  const c1=c.replace(new RegExp(HEAD,'m'),(_,h)=>h+'\n; STUDIO: THE PIECE\n'+(whole?HD.replace('gkPcTmp   init      1\n',''):HD)+'\n');if(c1===c)return null;
  out[st]=c1.replace(/<\/CsInstruments>/,()=>L.join('\n')+'\n</CsInstruments>').replace(/<CsScore[^>]*>[\s\S]*?<\/CsScore>/,()=>'<CsScore>\n'+P.f.join('\n')+`\ni 9700 0 ${N(Math.min(P.len,3600))}\n</CsScore>`);
  if(st==='classic')info={nat,mix:mix.length}}
 if(!out.classic||!info.mix&&!/\bout/.test(j.classic))return null;
 return{...j,classic:out.classic,modern:out.modern||out.classic,live:{i:'9700',rows:[[Math.min(P.len,3600)]],p:[],f:P.f,on:[]},pc:null,pn:info.nat,isPiece:1}}

const boards=Object.fromEntries([...Object.entries(BOARD).map(([i,b])=>[i,b.names]),...Object.entries(PATCH).map(([i,b])=>[i,Object.fromEntries(Object.entries(b).filter(x=>/^\d+$/.test(x[0])))])]);
return{plan,build,effect,fxLive,boards,SRCS,score,RACK,SPACES,PLACES,length}})();
