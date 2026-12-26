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
 const O=L.map((l,i)=>{if(/<CsInstruments>/.test(l)){on=true;return l}if(/<\/CsInstruments>/.test(l)){on=false;return'instr 9990\n'+head.join('\n')+'\nendin\n'+(ph?`instr 9991\nevent_i "i", ${ph.n}+p4/1000, 0, -1, p4, p5\nendin\ninstr 9992\nevent_i "i", -(${ph.n}+p4/1000), 0, 0, p4, 0\nendin\n`:'')+l}if(!on)return l;
  if(/^\s*0dbfs/.test(l))H=i;if(/^\s*opcode\b/.test(l))udo=true;if(/^\s*endop\b/.test(l)){udo=false;return l}if(/^\s*instr\b/.test(l)){ins=1;TYN={};return l}if(/^\s*endin\b/.test(l)){ins=null;return l}if(udo)return l;
  const bd=ins&&l.match(/^([ \t]*)(k?\w*bend\w*)(:k)?([ \t]+)init[ \t]+0[ \t]*((?:;|\/\/).*)?$/i);if(bd){bend=/\boct\b/i.test(bd[5]||'')?1/6:1;return bd[3]?`${bd[1]}${bd[2]}:k = chnget:k("knbend")`:`${bd[1]}${bd[2]} chnget "knbend"`}
  const TY=TYN;TYN={...TYN};if(ins)for(const q of l.matchAll(/(?:^|,)\s*([A-Za-z]\w*):([ikaSf])\b/g))TYN[q[1]]=q[2];const m=l.match(KNOB);if(!m)return l;const mod=/\/\//.test(l)&&!!(m[3]||m[4]||m[5]||!/^[ \t]+init[ \t]+$/.test(m[6])),v=+m[7],r=m[8].match(RANGE);let t=(r?r[1]:m[8]).replace(/[_\s]+/g,' ').trim(),lo=r?+r[2]:0,hi=r?+r[3]:1;if(hi>1e6)hi=v?Math.max(1,+(Math.abs(v)*4).toPrecision(1)):1;if(lo<-1e6)lo=-hi;if(r&&!t)t=m[2].replace(/^g?k/,'');if(!/[a-z]/i.test(t)||t.length>38||/on ?\/ ?off|exit|live input|initiali|\bcc?#?\d|=|midi/i.test(t.replace(/\(.*?\)/,''))||(!r&&(v!==0&&v!==1||t.length>24||t===t.toUpperCase()&&t.length>8))||lo===hi)return l;
  const ty=!m[4]&&mod&&(TY[m[2]]||/^g[ik]/.test(m[2])&&m[2][1]);if(ty==='a'||ty==='S'||ty==='f')return l;const rate=m[4]===':i'||ty==='i'||!m[4]&&!ty&&/^i/.test(m[2])?'i':'k';if(rate==='i'&&!r||!r&&!mod&&!/^g?k/.test(m[2]))return l;const nm=r&&r[4]?r[4].split('|').map(x=>x.trim()):null,same=K.find(k=>k.nm===m[2]&&k.t0===t&&k.v===v&&!!k.hi===!!hi&&(k.sw||k.a===lo&&k.b===hi)),id=same?same.id:'kn'+(K.length+1);if(same)same.more.push(i);else{
  const t0=t;if(/^controller \d+$/i.test(t))t+=': '+m[2].replace(/^g?k/,'');K.push({id,line:i,more:[],nm:m[2],t0,a:lo,b:hi,o:nm&&nm.length===hi-lo+1&&v>=lo&&v<=hi&&v%1===0?nm:null,t:t[0].toUpperCase()+t.slice(1),v,lo:Math.min(lo,hi,v),hi:Math.max(lo,hi,v),sw:!r,next:rate==='i',log:r&&v>0&&Math.min(lo,hi)>0&&Math.max(lo,hi)/Math.min(lo,hi)>=50&&!nm})}
  if(!ins){if(rate==='i')return same||K.pop(),l;head.push(mod?`${m[2]} = chnget:k("${id}")`:`${m[2]} chnget "${id}"`);return l}
  const T=mod?`${m[1]}${m[2]}${m[3]||''}${m[4]||(ty?'':rate==='k'?':k':':i')}${m[5]||''}`:m[1]+m[2],at0=rate==='k'; /* i(kx) must find the value too */
  return mod?(at0?`${T} init chnget:i("${id}")\n${m[1]}${m[2]} = chnget:k("${id}")`:`${T} = chnget:${rate}("${id}")`):(at0?`${T} init chnget:i("${id}")\n`:'')+`${T} chnget "${id}"`});
 if(K.length&&H>=0)O[H]+='\n'+K.map(k=>`chnset ${k.v}, "${k.id}"`).join('\n');
 return{K,ph,bend,code:held3(O.join('\n'),ph).replace(/(<CsScore>)([\s\S]*)(<\/CsScore>)/,(_,a,s,c)=>a+'\ni 9990 0 36000\n'+(ph?ph.rest(s)+'\nf 0 36000':hold(s))+'\n'+c)}}
/* an instrument that shapes the sound with the length of the note (p3) needs one: a held key gets a long note, and a fade when the key goes up */
function held3(code,ph){if(!ph||!/^\d+$/.test(ph.n))return code;const re=new RegExp('(^[ \\t]*instr[ \\t]+'+ph.n+'\\b[^\\n]*\\n)([\\s\\S]*?)(^[ \\t]*endin)','m'),m=code.match(re);if(!m)return code;let t=m[2].replace(/(;|\/\/).*/g,'');for(const o of code.matchAll(/^[ \t]*opcode[ \t]+(\w+)([\s\S]*?)^[ \t]*endop/gm))if(new RegExp('\\b'+o[1]+'\\b').test(m[2])&&/\bp3\b/.test(o[2]))t+=o[2].replace(/(;|\/\/).*/g,'');
 if(!/\bp3\b|\bdeclick\b/.test(t)||/linsegr|expsegr|transegr|cossegr|madsr|mxadsr|linenr|envlpxr|xtratim|release|^\s*p3\s*(:i)?\s*=/m.test(t))return code;
 const falls=t.split('\n').some(l=>/\bp3\b/.test(l)&&/expon|expseg|transeg|cosseg/.test(l)&&!/([\w.* ]+),\s*p3[^,]*,\s*\1\s*[,)]/.test(l))||/linseg:a\([^)]*p3[^,]*, ?0\)/.test(t),len=falls?6:3600;
 const body=m[2].replace(/^([ \t]*)(outs|outall|out)([ \t]+|\()([^\n;]*?)(\)?)([ \t]*(?:;|\/\/)[^\n]*)?$/gm,(q,i,o,b,x,z,c)=>{if(b!=='(')x+=z;const A=[];let d=0,w='';for(const h of x){if(h===','&&!d){A.push(w);w='';continue}if('(['.includes(h))d++;if(')]'.includes(h))d--;w+=h}A.push(w);const y=A.map(v=>`(${v.trim()})*aknrel`).join(', ');return`${i}${o}${b==='('?`(${y})`:' '+y}`});if(body===m[2])return code;
 return code.replace(re,(q,h,b,e)=>h+'aknrel linsegr 1, 1, 1, .12, 0\n'+body+e).replace(`event_i "i", ${ph.n}+p4/1000, 0, -1, p4, p5`,`event_i "i", ${ph.n}+p4/1000, 0, ${len}, p4, p5`).replace(`event_i "i", -(${ph.n}+p4/1000), 0, 0, p4, 0`,`turnoff2 ${ph.n}+p4/1000, 4, 1`)}
/* instruments that were made for a MIDI keyboard carry a phrase in the score: p4 = key, p5 = velocity */
function phrase(csd){const sc=(csd.match(/<CsScore>([\s\S]*)<\/CsScore>/)||[])[1]||'',i=sc.search(/(?:;|\/\/) *a phrase for the keyboard/);if(i<0){const d=sc.match(/a MIDI keyboard can play instrument (\d+):[^\n]*\n\s*(i[ \t]*(\d+)[ \t]+0[ \t]+\d+[ \t]+0[ \t]+0[^\n]*)/);if(!d)return null;const N=[[0,.6,48,100],[.6,.6,55,80],[1.2,.6,60,90],[1.8,.6,63,85],[2.4,.6,67,95],[3,.6,72,110],[3.6,.6,70,90],[4.2,1.2,67,80],[5.4,2.6,48,85],[5.4,2.6,60,85],[5.4,2.6,63,85],[5.4,2.6,67,85]];return{n:d[1],N,len:8.2,drone:d[3],rest:s=>hold(s.replace(d[2],''))}}const L=sc.slice(i).split('\n'),N=[];let n=null;
 for(const l of L.slice(1)){const m=l.match(/^[ \t]*i[ \t]*("?[\w]+"?)[ \t]+([\d.]+)[ \t]+([\d.]+)[ \t]+(\d+)[ \t]+(\d+)[ \t]*$/);if(!m||n&&m[1]!==n)continue;n=m[1];N.push([+m[2],+m[3],+m[4],+m[5]])}
 if(!n)return null;const t0=Math.min(...N.map(x=>x[0]));N.forEach(x=>x[0]-=t0);const q=new RegExp('^[ \\t]*i[ \\t]*'+n.replace(/"/g,'"')+'[ \\t].*$','gm');
 return{n:/^"/.test(n)?`nstrnum(${n})`:n,N,len:Math.max(...N.map(x=>x[0]+x[1])),rest:s=>hold(s.replace(q,'')).replace(/^([ \t]*i[ \t]*"?[\w.]+"?[ \t]+[\d.]+[ \t]+)(\d{1,3}(?:\.\d+)?)(?=[ \t]|$)/gm,(_,a,d)=>+d>=5?a+36000:a+d)}}
/* the score goes on while you turn the knobs: long notes stay, a short phrase starts again */
function hold(s){const X=[...s.matchAll(/^[ \t]*i[ \t]*("?[\w.]+"?)[ \t]+([\d.]+)[ \t]+(-?[\d.]+)/gm)].filter(m=>m[1]!=='1999'),end=Math.max(0,...X.map(m=>+m[2]+Math.abs(+m[3]))),phrase=X.filter(m=>+m[3]>0&&+m[2]+ +m[3]<end*.98-.01||+m[3]<6&&+m[3]>0).length;
 s=s.replace(/^[ \t]*(i[ \t]*1999\b|e\b).*$/gm,'').replace(/^[ \t]*f[ \t]*0[ \t].*$/gm,'');
 if(phrase>1&&end>0&&!/^[ \t]*[tsrvm]\b/m.test(s)){const P=X.map(m=>m[0]);let out=s,all='';for(let n=1;n<=Math.min(200,Math.ceil(900/end));n++)all+=s.split('\n').filter(l=>/^[ \t]*i/.test(l)&&!/^[ \t]*i[ \t]*"?[\w.]+"?[ \t]+0*\.?0*[ \t]+(\d{3,}|-)/.test(l)).filter(l=>{const m=l.match(/^[ \t]*i[ \t]*"?[\w.]+"?[ \t]+([\d.]+)[ \t]+(-?[\d.]+)/);return m&&!(+m[1]<.2&&+m[2]>=end*.95)}).map(l=>l.replace(/^([ \t]*i[ \t]*"?[\w.]+"?[ \t]+)([\d.]+)/,(_,a,b)=>a+(+b+n*end).toFixed(4))).join('\n')+'\n';
  out=out.replace(/^([ \t]*i[ \t]*"?[\w.]+"?[ \t]+)([\d.]+)([ \t]+)([\d.]+)/gm,(q,a,b,c,d)=>+b<.2&&+d>=end*.95?a+b+c+36000:q);return out+'\n'+all}
 return s.replace(/^([ \t]*i[ \t]*"?[\w.]+"?[ \t]+)([\d.]+)([ \t]+)([\d.]+)/gm,(q,a,b,c,d)=>+d>=end*.6&&+d>=3?a+b+c+36000:q)}

const STU=(()=>{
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
function fade(code,n,env){const[re,m]=body(code,n);if(!m)return code;const split=x=>{const A=[];let d=0,w='';for(const h of x){if(h===','&&!d){A.push(w);w='';continue}if('(['.includes(h))d++;if(')]'.includes(h))d--;w+=h}A.push(w);return A},mul=v=>/\bigoto\b/.test(m[2])?`(${v.trim()})*aStRel`:`StudioOut((${v.trim()})*aStRel, kStCut)`,cm=c=>c?' '+c.trim():'';
 let b=m[2].replace(/^([ \t]*)(outs1|outs2|outs|outall|outc|outq|out)([ \t]+|\()([^\n;]*?)(\)?)([ \t]*(?:;|\/\/)[^\n]*)?$/gm,(_,i,o,b,x,z,c)=>{if(b!=='('){x+=z;z=''}const y=split(x).map(mul).join(', ');return`${i}${o}${b==='('?`(${y})`:' '+y}${cm(c)}`})
  .replace(/^([ \t]*)(g?a\w*)([ \t]*=[ \t]*)\2([ \t]*\+[ \t]*)([^\n;]*?)([ \t]*(?:;|\/\/)[^\n]*)?$/gm,(q,i,v,e,p,x,c)=>/^ga/.test(v)?`${i}${v}${e}${v}${p}${mul(x)}${cm(c)}`:q)
  .replace(/^([ \t]*)(ga\w*)([ \t]*\+=[ \t]*)([^\n;]*?)([ \t]*(?:;|\/\/)[^\n]*)?$/gm,(_,i,v,e,x,c)=>`${i}${v}${e}${mul(x)}${cm(c)}`)
  .replace(/^([ \t]*)vincr([ \t]+|\()(ga\w*)[ \t]*,([^\n;]*?)(\)?)([ \t]*(?:;|\/\/)[^\n]*)?$/gm,(_,i,b,v,x,z,c)=>{if(b!=='('){x+=z;z=''}return`${i}vincr${b}${v}, ${mul(x)}${z}${cm(c)}`})
  .replace(/^([ \t]*)(chnmix|zawm)([ \t]+|\()([^\n;]*?)(\)?)([ \t]*(?:;|\/\/)[^\n]*)?$/gm,(_,i,o,b,x,z,c)=>{if(b!=='('){x+=z;z=''}const A=split(x);A[0]=mul(A[0]);return`${i}${o}${b}${A.join(',')}${z}${cm(c)}`});
 if(b===m[2])b=b.replace(/^([ \t]*)(ga\w*)([ \t]*=[ \t]*)([^\n;]*?)([ \t]*(?:;|\/\/)[^\n]*)?$/gm,(q,i,v,e,x,c)=>/^[-\d.]+$/.test(x.trim())?q:`${i}${v}${e}${mul(x)}${cm(c)}`);
 if(b===m[2])return code;
 return code.replace(re,(_,h,x,z)=>h+`aStRel, kStCut StudioEnv p1, ${env?.div||1}, ${env?.own?1:0}, ${env?.vl?1:0}`.padEnd(46)+'; STUDIO: ENVELOPE, KEY AND VELOCITY\n'+b.replace(/^aknrel linsegr.*$/m,'aknrel init 1')+z)}
/* pitch bend, vibrato and tuning: the frequency of every oscillator, string, pipe and sample player is multiplied with gkStPch */
const FARG={0:'phasor|phasorbnk|syncphasor|grain2|grain3|crossfm|crosspm|crosspmi|crossfmi|vco2ft',1:'oscil|oscili|oscil3|oscilikt|poscil|poscil3|buzz|gbuzz|vco|vco2|foscil|foscili|pluck|fof|fof2|grain|loscil|loscil3|lposcil|lposcil3|flooper2|lposcila|wgbow|wgflute|wgclar|wgbrass|wgbowedbar|mandol|marimba|vibes|gogobel|moog|voice|shaker|fmbell|fmrhode|fmwurlie|fmmetal|fmpercfl|fmb3|fmvoice|scans|xscans|vosim|adsynt|adsynt2|oscbnk|wterrain|squinewave|diskin|diskin2|sndloop|pvsadsyn_|gendy_',2:'fog|sndwarp|sndwarpst|syncgrain|mincer|temposcal|pvsadsyn'},FAT={};for(const k in FARG)for(const o of FARG[k].split('|'))FAT[o]=+k;FAT.syncphasor=0;
const NOB=/\bp3\b|\bi?dur\b|\bik?nd?ur\b|gkStPch/;
function bendIn(txt){const sp=x=>{const A=[];let d=0,w='',q=0;for(const h of x){if(h==='"')q=!q;if(h===','&&!d&&!q){A.push(w);w='';continue}if('(['.includes(h))d++;if(')]'.includes(h))d--;w+=h}A.push(w);return A},mul=(A,k)=>{const v=A[k];if(v==null||NOB.test(v)||/^\s*(-?[\d.]+)\s*$/.test(v)&&+v<20)return 0;A[k]=(v.match(/^\s*/)[0]||' ')+`(${v.trim()})*gkStPch`;return 1};
 return txt.split('\n').map(l=>{const c=l.search(/;|\/\//),t=c<0?l:l.slice(0,c),z=c<0?'':l.slice(c);
  let m=t.match(/^(\s*)((?:g?a\w*)(?:\s*,\s*g?a\w*)*)(\s+)(\w+)(\s+)([^=(].*|\([^=]*)$/);if(m&&m[4]in FAT&&!/^\s*=/.test(m[6])){const A=sp(m[6]);if(mul(A,FAT[m[4]]))return m[1]+m[2]+m[3]+m[4]+m[5]+A.join(',').trimEnd()+(z?' '+z:'')}
  /* functions: poscil(a, f, t), poscil:a(...) */
  if(/^\s*(g?[ki]\w*\s*(=|\+=)|\w+(@global)?:[kiS]\s*=|if\b|elseif\b)/.test(t))return l;let o='',i=0,ch=0;const re=/\b([a-z]\w*)(:a)?\(/g;let x;while(x=re.exec(t)){if(!(x[1]in FAT)||x.index<i)continue;let d=1,j=re.lastIndex;while(j<t.length&&d){if('(['.includes(t[j]))d++;if(')]'.includes(t[j]))d--;j++}const A=sp(t.slice(re.lastIndex,j-1));for(let q=0;q<A.length;q++)if(q!==FAT[x[1]]&&/\w\(/.test(A[q]))A[q]=bendIn(' ax = '+A[q]).slice(6);const h=mul(A,FAT[x[1]]);if(!h&&A.join(',')===t.slice(re.lastIndex,j-1))continue;o+=t.slice(i,re.lastIndex)+A.join(',')+')';i=j;ch=1;re.lastIndex=j}return ch?o+t.slice(i)+z:l}).join('\n')}
function bend(code,n){const[re,m]=body(code,n);if(!m)return code;let t=m[2],c=code.replace(re,(_,h,x,z)=>h+bendIn(x)+z);const seen=new Set();for(let go=1;go;){go=0;for(const u of c.matchAll(/^[ \t]*opcode[ \t]+(\w+)[^\n]*\n([\s\S]*?)^[ \t]*endop/gm))if(!seen.has(u[1])&&!/^StudioEnv|^StControl/.test(u[1])&&new RegExp('\\b'+u[1]+'\\b').test(t)){seen.add(u[1]);t+=u[2];const w=bendIn(u[2]);if(w!==u[2]){c=c.replace(u[2],()=>w)}go=1;break}}return c}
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
/* what can the keyboard do with this instrument? */
function plan(j){const g=typeof knobs==='function'?knobs(j.classic):{K:[]},v=j.live;if(g.ph)return{kind:'kb',g};if(!v||!v.rows.length)return null;
 const P=v.p.filter(p=>p.p-3<v.rows[0].length&&!p.nu).map((p,i)=>({...p,i,vary:new Set(v.rows.map(r=>r[p.p-3])).size>1})),m0=P.find(p=>['pch','cps','key'].includes(p.k));if(m0?.k==='cps')for(const p of P)if(!p.k&&/fre?q|cps|hz/i.test(p.label)&&/mod|car/i.test(p.label)&&Math.max(...v.rows.map(r=>r[p.p-3]))>20)p.k='cps'; /* the modulators of FM go with the key */
 const pit=P.filter(p=>['pch','cps','key'].includes(p.k)),main=pit[0],amp=P.find(p=>p!==main&&(p.k==='db'||AMPL.test(p.label)&&!(/^level$/i.test(p.label)&&Math.max(...v.rows.map(r=>Math.abs(r[p.p-3])))>4)));return{kind:main?'pitch':'notes',g,v,P,pit,main,amp}}
function benda(j,pl){if(pl.kind==='kb'){const g=pl.g;if(g.bend)return 1;const t=sounding(g.code,g.ph.n);return t&&bend(g.code,t[0])!==g.code}const n=String(pl.v.i).replace(/"/g,'');return bend(j.classic,n)!==j.classic}
function build(j,title,trim=1,km=0,kd='',fx=[]){const pl=plan(j);if(!pl)return null;const OUT=gone(fx),RK=RACK.map(([n,l])=>[n,l.filter(c=>!OUT.has(c[0]))]).filter(x=>x[1].length),CF=new Set(fx.flatMap(f=>f.cc||[]).filter(c=>c>=0));const ctl=[],groups=[[],[],[]],short={},presets={},used=new Set([64,CC_AT,CC_RE,5,29,30,65,75,76,77,78,92,93,94,...CF,...RK.flatMap(r=>r[1].map(c=>c[3]))]);let fi=0;
 const cc=()=>{while(used.has(FREE[fi]))fi++;const c=FREE[fi]??-1;used.add(c);return c};
 const add=(list,ch,name,sh,c,v,f)=>{if(CF.has(c)&&!/^e\d/.test(ch))c=null;ctl.push([ch,name,c??cc(),Math.min(1,Math.max(0,+(+v).toFixed(6))),f]);short[ch]=sh;list.push(ch)};
 const fmt=(lo,hi,int,k)=>int&&hi-lo<=12&&hi>lo?['opt',Array.from({length:hi-lo+1},(_,i)=>String(lo+i))]:lo>0&&hi/lo>=50?['exp',lo,hi,k||'']:['lin',lo,hi,k||''],un=(f,x)=>f[0]==='opt'?(f[1].length<2?0:f[1].indexOf(String(Math.round(x)))/(f[1].length-1)):f[0]==='exp'?Math.log(Math.max(x,f[1])/f[1])/Math.log(f[2]/f[1]):f[2]===f[1]?0:(x-f[1])/(f[2]-f[1]);
 const real={},round=new Set(),K=pl.g.K||[],inst=[];let long1=x=>x,d00=1,v=pl.v,F={},env=0;const addEnv=()=>{if(!env)return;const l=[];add(l,'s_at','Envelope attack','Attack',CC_AT,0,['exp',.001,3,'s']);add(l,'s_de','Envelope decay','Decay',29,.5,['exp',.01,8,'s']);add(l,'s_su','Envelope sustain','Sustain',30,1,['lin',0,100,'%']);add(l,'s_re','Envelope release','Release',CC_RE,env.own?1:.38,['exp',.02,8,'s',env.own?'its own':'']);add(l,'s_va','Velocity to attack: soft notes start slowly','Vel. to attack',94,/^(drum|pluck|bell|keys|effect)$/.test(kd)?0:.12,['lin',0,100,'%']);groups[0].push(['Envelope, for the whole note',l])},addPit=()=>{const l=[];add(l,'t_tu','Tuning','Tuning',75,.5,['lin',-12,12,'st']);add(l,'t_be','Range of the pitch bend','Bend range',78,2/12,['lin',0,12,'st']);add(l,'t_vi','Vibrato depth (also aftertouch)','Vibrato',77,0,['lin',0,1,'st']);add(l,'t_vr','Vibrato rate','Rate',76,.45,['lin',1,10,'Hz']);PG=['Pitch',l]};let PG=null;
 if(pl.kind!=='kb'){const rows=v.rows,r0=rows[0],play=[];const hiD=Math.max(12,2*Math.max(...rows.map(r=>r[0]))),loD=Math.min(.05,...rows.map(r=>Math.max(r[0],.01)));
  for(const p of pl.P){if(!p.show&&!p.vary)continue;const xs=rows.map(r=>r[p.p-3]);let lo=Math.min(p.lo,...xs),hi=Math.max(p.hi,...xs);if(!(hi>lo))hi=lo+1;const all=p.int&&xs.every(Number.isInteger);if(all&&!/rate|fre?q|speed|depth|time|level|hz|dur|amp|pan|cutoff|index|cf\b|bw/i.test(p.label))round.add('p'+p.p);const int=p.int&&xs.every(Number.isInteger)&&Number.isInteger(lo)&&Number.isInteger(hi)&&/\bfn\b|fn$|table|type|wave|\bnum|\bop\b|algo|ftable|mode|switch/i.test(p.label);F[p.p]=p===pl.main&&p.k==='pch'?['lin',lo,hi,'']:fmt(lo,hi,int,p.k==='cps'?'Hz':p.k==='db'?'dB':'')}
  const names=pl.P.map(p=>p.label.toLowerCase()),odd=p=>/^level$/i.test(p.label)&&Math.max(...rows.map(r=>Math.abs(r[p.p-3])))>4,lb=l=>/^i[a-z]{2,8}\d*$/i.test(l)&&!/^(in|iter|imp|int|ind)/i.test(l)?l.slice(1):l,nm=p=>/^p\d+$|=/i.test(p.label.replace(/^p\d+ = /i,''))?'p'+p.p:(l=>q(l[0].toUpperCase()+l.slice(1)))(lb(p.label.replace(/^p\d+ = /i,''))).slice(0,34)+(names.filter(n=>n===p.label.toLowerCase()).length>1?' p'+p.p:'');
  if(rows.length>1)add(play,'s_km','What the keys play','Keys',null,pl.main&&!km||rows.length<3?0:1,['opt',[pl.main?'the pitch of the key':'the faders','the notes of the score']]);
  add(play,'s_ln','Length of a note','Length',null,0,['opt',['while you hold the key','the Duration fader']]);
  const Fd=['exp',+loD.toPrecision(3),+hiD.toPrecision(4),'s'];F[3]=Fd;/* a held key wants a long note, when the sound is not a struck or plucked one */
  /* a note needs time for its own envelopes: the usual length of a note becomes at least this many seconds, and all notes grow by the same factor */
  const ds=rows.map(r=>r[0]).sort((a,b)=>a-b),med=Math.max(ds[ds.length>>1],.001),want=/^drum$/.test(kd)?1:/^(pluck|keys)$/.test(kd)?3:/^(bell|effect)$/.test(kd)?4:5,grow=Math.max(1,want/med),_l=long1=x=>+Math.min(Math.max(x*grow,want*.3),Math.max(x,want*2)).toFixed(3),d0=d00=pl.main?Math.max(long1(r0[0]),want):long1(r0[0]);
  add(play,'p3','Duration','Duration',null,un(Fd,Math.max(d0,loD)),Fd);
  {const c=j.classic,n=String(v.i).replace(/"/g,'');if(fade(c,n)!==c)env={own:length(c,n).rel,div:1,vl:!pl.amp}}
  if(pl.amp||env)add(play,'s_to','Touch: how much the key velocity does','Touch',null,.6,['lin',0,100,'%']);
  groups[0].push(['Keys and notes',play]);addEnv();const list=[];
  for(const p of pl.P)if(F[p.p]&&!(p===pl.main&&pl.pit.length<2)){const s=p===pl.main?'Root of the chord':nm(p);add(list,'p'+p.p,s,s,null,un(F[p.p],r0[p.p-3]),F[p.p])}
  if(list.length){const h=list.length>9?Math.ceil(list.length/2):list.length;groups[0].push(['The instrument',list.slice(0,h)]);if(list.length>h)groups[1].push(['The instrument, more',list.slice(h)])}
  rows.slice(0,40).forEach((r,i)=>{const o={p3:un(Fd,pl.main?Math.max(long1(r[0]),want):long1(r[0]))};if(rows.length>1)o.s_km=0;for(const p of pl.P)if(F[p.p]&&ctl.some(c=>c[0]==='p'+p.p))o['p'+p.p]=un(F[p.p],r[p.p-3]);presets['Note '+(i+1)]=o});
 }
 if(pl.kind==='kb'){const c=pl.g.code,t=sounding(c,pl.g.ph.n);if(t)env={own:length(c,t[0]).rel&&!/aknrel/.test(c),div:t[1]};addEnv()}
 if(K.length&&!j.nk){const list=[];K.forEach(k=>{const f=k.sw?['opt',['off','on']]:k.o?['opt',k.o.map(q),k.lo]:k.log?['exp',k.lo,k.hi,'']:['lin',k.lo,k.hi,''];k.f=f;const s=q(k.t);add(list,'c_'+k.id,s.slice(0,40),s,null,k.sw?k.v:k.o?(k.v-k.lo)/(k.o.length-1):un(f,k.v),f)});if(list.length>14){/* a big panel fills all three columns */const occ=[groups[0].flat().reduce((n,x)=>n+(Array.isArray(x)?x.length+1:0),0)+(env?6:0),15,17],T=Math.ceil((list.length+occ[0]+occ[1]+occ[2])/3);let at=0;[0,1,2].forEach(k=>{const n=k===2?list.length-at:Math.max(0,Math.min(list.length-at,T-occ[k]));if(n)groups[k].push([at?'The instrument, more':'The instrument',list.slice(at,at+=n)])})}else{const h=list.length>9&&!groups[0].length?Math.ceil(list.length/2):list.length;groups[pl.kind!=='kb'&&groups[0].length>1?1:0].push([pl.kind==='kb'?'The instrument':'Knobs of the code',list.slice(0,h)]);if(list.length>h)groups[1].push(['The instrument, more',list.slice(h)])}}
 const mel=pl.kind!=='notes',MONO=/^bass$/.test(kd)||/\blead\b|mono ?synth/i.test(title)&&!/^(drum|texture)$/.test(kd);{const l=[];add(l,'s_mo','Voices','Voices',65,MONO&&!km?(mel?.5:1):0,['opt',mel?['many','one','one, legato']:['many','one']]);if(mel)add(l,'s_gl','Glide time','Glide',5,MONO?.32:.45,['exp',.004,2,'s']);groups[0].splice(groups[0].length?1:0,0,['One voice and glide',l])}
 const FC=pl.kind==='notes'||/^(drum|effect)$/.test(kd)?.98:.88;addPit();PG.nat=benda(j,pl)?1:0;
 const size=G=>G.reduce((n,g)=>n+g[1].length+1,0);
 if(PG){const G=[...groups].sort((a,b)=>size(a)-size(b))[0];G.push(PG)}
 for(const[n,l]of RK){const L=[];l.forEach(([ch,name,s,c,x,f])=>add(L,ch,name,s,c,ch==='x_fc'?FC:x,f));if(n==='Filter and EQ'&&env)L.splice(3,0,...(()=>{const q=[];add(q,'s_kt','Key tracking of the filter','Key tracking',92,pl.kind==='notes'||km||kd==='drum'?0:.4,['lin',0,150,'%']);add(q,'s_vf','Velocity to filter','Vel. to filter',93,.3,['lin',0,100,'%']);return q})());const G=[...groups].slice(size(groups[0])>14?1:0).sort((a,b)=>size(a)-size(b))[0];G.push([n,L])}
 fx.forEach((f,i)=>{const k=i+1,L=[],c=f.cc||[],nm=q(f.n).slice(0,24);add(L,`e${k}_a`,`${nm}: how much of it`,'Amount',c[0],f.at[0]==='='?.6:.5,['lin',0,100,'%']);FX.names(f.c).forEach((x,m)=>{if(x&&!/^(mix|-)$/i.test(x))add(L,`e${k}_${m+1}`,`${nm}: ${q(x)}`,q(x),c[m+1]>=0?c[m+1]:null,/^dry$/i.test(x)?0:.5,['lin',0,1,''])});const G=[...groups].sort((a,b)=>size(a)-size(b))[0];G.push([nm,L])});
 const CH=ctl.map(([ch,,c,x,f])=>({ch,c,x,f})),conv=(f,x)=>f[0]==='opt'?(f[2]?`${N(f[2])}+`:'')+`int(${x}*${f[1].length-1}+.5)`:f[0]==='exp'?`${N(f[1])}*${N(f[2]/f[1])}^${x}`:f[1]===0?`${x}*${N(f[2])}`:`${N(f[1])}+${x}*${N(f[2]-f[1])}`;
 const make=(style)=>{const src=j[style],g=knobs(src);let code=g.code;if(style!=='classic'&&K.length){/* the knobs of the modern code answer to the faders by their names, also where it has one more or one less */const T={},M={};K.forEach(k=>(T[k.t.toLowerCase()]||=[]).push(k.id));g.K.forEach(k=>M[k.id]=(T[k.t.toLowerCase()]||[]).shift()||'kx'+k.id.slice(2));code=code.replace(/"(kn\d+)"/g,(q,a)=>M[a]?`"${M[a]}"`:q)}const n=pl.kind==='kb'?g.ph?.n:v.i;if(pl.kind==='kb'&&!g.ph)return null;if(pl.kind==='kb'){const t=sounding(code,n);if(t&&!g.bend)code=bend(code,t[0]);if(t)code=fade(code,t[0],env)}const nch=+(code.match(/^[ \t]*nchnls[ \t]*=[ \t]*(\d+)/m)||[,1])[1],o=[],line=(a,b)=>o.push(b?a.padEnd(46)+(a.length>45?' ; ':'; ')+b:a);
  let sco,p9=[];const RELEASE=(st,key,inst)=>{if(env){line('kre       chnget    "s_re"');line(`if ${env.own?'kre < .995':'1 == 1'} then`,'THE GLOBAL ENVELOPE TAKES OVER THE RELEASE');line(`          tablew    ${st}, ${key}, giStKey`);line(`          event     "i", 9981, 0.02*400^kre+.03, .01, ${inst}, 0`);line('else');line(`          turnoff2  ${inst}, 4, 1`);line('endif')}else line(`          turnoff2  ${inst}, 4, 1`)};
  const UP=(held)=>{line('kzero     init      0');line('krel      release');line('if krel == 1 then');line('          tablew    kzero, inum, giStDn');line('if imo >= 1 then','ONE VOICE: IS ANOTHER KEY STILL DOWN?');line('klast     =         -1');line('kbest     =         0');line('kk        =         0');line('while kk < 128 do');line('kdn       table     kk, giStDn');line('klast     =         (kdn > kbest ? kk : klast)');line('kbest     =         max(kdn, kbest)');line('kk        =         kk+1');line('od');line('if klast >= 0 then');if(mel){line('if ipk == inum then');line('gkStTgt   =         klast','THEN THE PITCH GOES BACK TO IT');line('endif')}else line('kbest     =         0');line('else');if(held)line('if iheld == 1 then');RELEASE('gkStSt+1','gkStMK','gkStInst');if(held)line('endif');line('endif');line('else');if(held)line('if iheld == 1 then');RELEASE('kstroke','inum','inst');if(held)line('endif');line('endif');line('          turnoff');line('endif');line('          endin');line('');line('          instr     9981','STUDIO: ENDS A NOTE AFTER ITS RELEASE');line('irls      =         (p5 == 1 ? 0 : 1)');line('          turnoff2  p4, 4, irls');line('          endin')},
  /* p: the p-fields after p2, dur: how long the note can sound */
  DOWN=(n,p,dur,row)=>{line('iv        chnget    "s_mo"','MANY VOICES, ONE VOICE, OR ONE VOICE THAT SLIDES');line(`imo       =         int(iv*${mel?2:1}+.5)`);line(`ipk       =         ${mel?(row?'(i_s_km == 1 ? 60 : inum)':'inum'):'60'}`);line('itm       times');line('iother    =         -1');line('ik        =         0');line('while ik < 128 do','IS ANOTHER KEY DOWN?');line('idn       table     ik, giStDn');line('iother    =         (idn > 0 && ik != inum ? ik : iother)');line('ik        =         ik+1');line('od');line('giStCnt   =         giStCnt+1');line('          tableiw   giStCnt, inum, giStDn');line('istroke   table     inum, giStKey','COUNTS THE STROKES OF THIS KEY');line('istroke   =         istroke+1');line('kstroke   init      istroke+1');line(`inst      =         ${n}+inum/1000+(istroke % 9)/100000`);
   line('if imo == 2 && iother >= 0 && ipk == inum && i(gkStEnd) > itm then','LEGATO: THE SAME NOTE SLIDES TO THE NEW KEY');line('gkStTgt   init      inum');line('else');
   line('if imo >= 1 && i(gkStInst) > 0 then','ONE VOICE: THE OLD NOTE MAKES ROOM');if(env){line('          tableiw   i(gkStSt), i(gkStMK), giStCut');line('          tableiw   i(gkStSt)+1, i(gkStMK), giStKey');line('istroke   table     inum, giStKey');line('istroke   =         istroke+1');line('kstroke   init      istroke+1');line(`inst      =         ${n}+inum/1000+(istroke % 9)/100000`);line('          event_i   "i", 9981, .015, .01, i(gkStInst), 1')}else line('          event_i   "i", 9981, 0, .01, i(gkStInst), 0');line('endif');
   line('          tableiw   istroke, inum, giStKey');line('          tableiw   ivel/127, inum, giStVel');line(`          event_i   "i", inst, 0, ${p}`);line('gkStSnp   init      (imo == 1 && i(gkStInst) > 0 ? 0 : 1)');line('gkStInst  init      (imo >= 1 ? inst : 0)');line('gkStMK    init      inum');line('gkStSt    init      istroke');line('gkStEnd   init      itm+'+dur);line('gkStBase  init      (imo >= 1 ? ipk : 60)');line('gkStTgt   init      (imo >= 1 ? ipk : 60)');line('endif')};
  
  if(pl.kind==='kb'){sco=(code.match(/<CsScore>([\s\S]*)<\/CsScore>/)||[])[1]||'';
   line('          instr     9980','STUDIO: ONE KEY OF THE KEYBOARD');line('inum      notnum');line('ivel      veloc');const dur=(code.match(/^event_i "i", [^\n]*?\+p4\/1000, 0, (-?[\d.]+), p4, p5$/m)||[])[1]||'-1';DOWN(n,`${dur}, inum, ivel`,+dur<0?1e9:dur);UP()}
  else{const len=length(code,n),rows=v.rows,np=rows[0].length;if(env)code=fade(code,String(n).replace(/"/g,''),env);code=bend(code,String(n).replace(/"/g,''));sco='\n'+v.f.join('\n')+'\n'+v.on.join('\n')+'\ni 9990 0 36000\n';const hold=pl.main&&pl.P.length>=0;
   const I=(ch,c)=>`i_${ch}`,get=(ch)=>{const c=CH.find(c=>c.ch===ch);line(`iv        chnget    "${ch}"`);line(`i_${ch.padEnd(8)}=         ${conv(c.f,'iv')}`);if(round.has(ch))line(`i_${ch.padEnd(8)}=         round(i_${ch})`)};
   if(rows.length>1)p9.push(`giStRows  ftgen     29004, 0, -${rows.length*np}, -2, ${rows.map(r=>[long1(r[0]),...r.slice(1)]).flat().map(N).join(', ')}`.replace(/((?:[^,]+,){24})/g,'$1 \\\n          '));
   line('          instr     9980',pl.main?'STUDIO: ONE KEY PLAYS ONE NOTE':'STUDIO: ONE KEY STARTS ONE NOTE');line('inum      notnum');line('ivel      veloc');
   for(const c of CH)if(/^(p\d+|s_)/.test(c.ch))get(c.ch);
   const has=c=>CH.some(x=>x.ch===c),val={};val[3]='i_p3';for(const p of v.p)val[p.p]=N(rows[0][p.p-3]??0);for(const p of pl.P)val[p.p]=has('p'+p.p)?'i_p'+p.p:N(rows[0][p.p-3]);
   const set=(p,x)=>line(`ip${String(p).padEnd(8)}=         ${x}`);
   for(let p=3;p<np+3;p++)set(p,val[p]);
   if(pl.main){const m=pl.main,note=m.k==='pch'?'pchmidinn(inum)':m.k==='cps'?'cpsmidinn(inum)':'inum';if(pl.pit.length>1){line('iroot     =         '+(m.k==='pch'?`cpspch(ip${m.p})`:m.k==='cps'?`ip${m.p}`:`cpsmidinn(ip${m.p})`),'THE OTHER PITCHES MOVE WITH THE KEY');line('imove     =         cpsmidinn(inum)/max(iroot, .01)');for(const p of pl.pit.slice(1))set(p.p,p.k==='pch'?`pchoct(octcps(cpspch(ip${p.p})*imove))`:p.k==='cps'?`ip${p.p}*imove`:`ip${p.p}+12*log(imove)/log(2)`)}set(m.p,note)}
   if(rows.length>1){line('if i_s_km == 1 then','EACH KEY PLAYS ITS OWN NOTE OF THE SCORE; THE FADERS CHANGE ALL OF THEM');line(`irow      =         ((inum-48) % ${rows.length} + ${rows.length}) % ${rows.length}`);for(let p=3;p<np+3;p++){const c=CH.find(c=>c.ch==='p'+p);line(`ix        table     irow*${np}+${p-3}, giStRows`);const f=c?.f,r=rows[0][p-3];set(p,c&&p===3?`ix*ip3/${N(d00)}`:c&&f[0]!=='opt'&&!(pl.main&&pl.pit.some(z=>z.p===p))?`limit(ix+ip${p}-${N(r)}, ${N(f[1])}, ${N(f[2])})`:'ix')}line('endif')}
   if(pl.amp){const p=pl.amp.p;line('itouch    =         1+i_s_to*.01*(ivel/100-1)','VELOCITY');set(p,pl.amp.k==='db'?`ip${p}+dbamp(max(itouch, .01))`:`ip${p}*itouch`)}
   line('iheld     =         (i_s_ln == 0 ? 1 : 0)');if(!len.shape)line('ip3       =         (iheld == 1 ? 3600 : ip3)');else line('ip3       =         max(ip3, .02)',"THIS SOUND IS SHAPED BY ITS LENGTH: THE DURATION FADER SETS IT");
   const nn=/^\d+$/.test(n)?n:`nstrnum(${n})`;DOWN(nn,Array.from({length:np},(_,i)=>'ip'+(i+3)).join(', '),'(ip3 < 0 ? 1e9 : ip3)',rows.length>1);UP(1)}
  line('');line('          instr     9982','STUDIO: READS THE MIDI CONTROLLERS');line('kstatus, kchan, kdata1, kdata2 midiin');line('gknewcc   =         (kstatus == 176 ? 1 : 0)');line('gkcc      =         kdata1');line('gkccval   =         kdata2');
  CH.forEach((c,i)=>{line(`kv        StControl "${c.ch}", ${i+2}`);if(/^(?:[xt]_|e\d_)/.test(c.ch))line(`gk${c.ch}    =         ${conv(c.f,'kv')}`);if(c.ch.startsWith('c_')){line(`kreal     =         ${conv(c.f,'kv')}`);line(`          chnset    kreal, "${c.ch.slice(2)}"`)}});
  if(PG){line('if kstatus == 224 then','PITCH BEND, FROM -1 TO 1');line('gkStBnd   =         (kdata2*128+kdata1-8192)/8192');line('elseif kstatus == 208 then','AFTERTOUCH IS VIBRATO');line('gkStAft   =         kdata1/127');line('endif');line('kbend     portk     gkStBnd, .01');line('kaft      portk     gkStAft, .05');line('kvib      lfo       1, gkt_vr');if(mel){const f=CH.find(c=>c.ch==='s_gl').f;line('kv        chnget    "s_gl"','GLIDE: THE PITCH GOES TO THE NEW KEY IN THIS TIME');line(`kgl       =         ${conv(f,'kv')}`);line('gkStCur   =         (gkStSnp == 1 ? gkStTgt : gkStCur+(gkStTgt-gkStCur)*(1-exp(-3*ksmps/(sr*kgl))))');line('gkStSnp   =         0')}line(`gkStSem   =         gkt_tu+kbend*gkt_be+kvib*(gkt_vi+kaft*.5)${mel?'+gkStCur-gkStBase':''}`);line('gkStPch   =         semitone(gkStSem)');if(pl.kind==='kb'&&g.bend)line(`          chnset    gkStSem*${g.bend===1?1:'1/12'}, "knbend"`)}
  line('          endin');line('');const tail=o.map(l=>/^(if|elseif|else|endif|while|od$)/.test(l)?'          '+l:l).join('\n')+'\n'+rackCsd(nch,trim,!env,!PG.nat,fx);
  const h=['','; STUDIO: THE FIRST VALUES OF THE FADERS (0 TO 1), AND THEIR CC NUMBERS'];CH.forEach(c=>{h.push(`          chnset    ${c.x}, "${c.ch}"`,`          chnset    ${Math.max(0,c.c)}, "cc_${c.ch}"`)});h.push('          chnset    1, "learn"        ; 1 = NOT LEARNING','          massign   0, 9980           ; ALL MIDI CHANNELS PLAY THE KEYS','          pgmassign 0, 0','gkcc      init      0','gkccval   init      0','gknewcc   init      0');
  h.push('gkStPch   init      1','gkStSem   init      0','gkStBnd   init      0','gkStAft   init      0');for(const c of CH)if(/^(?:[xt]_|e\d_)/.test(c.ch)){h.push(`iStV      chnget    "${c.ch}"`,`gk${c.ch}    init      ${conv(c.f,'iStV')}`)}h.push(...p9,ENVCODE,...fx.flatMap((f,i)=>[`; EFFECT ${i+1}: ${q(f.n)}`,mine(f.c.trim(),i+1)]));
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
return{plan,build,score,RACK,SPACES,PLACES,length}})();
