/* How many voices does a small chip carry? The limits were measured by Aman Jagwani and Victor Lazzarini, ICSC 2026. Dr.B & Dr.C, December 31, 2026 */
import{$,say,boot,save}from'./mini.js';
const ORC=`sr     = 48000
ksmps  = 128                         ; as in the paper
nchnls = 2
0dbfs  = 1
gaL    init 0
gaR    init 0

instr 1                              ; an FM voice: one carrier, one modulator
kenv   linsegr 0, .6, 1, 1.2, 0
kidx   = 1.6+1.2*lfo:k(1, .07+p4*.013)
asig   foscili .5*kenv*p6, cpsmidinn(p5), 1, 2.003, kidx
aL, aR pan2 asig, frac(p4*.382)
gaL    += aL
gaR    += aR
endin

instr 2                              ; a subtractive voice: two oscillators, one filter
kenv   linsegr 0, .6, 1, 1.2, 0
a1     vco2 .5, cpsmidinn(p5)*.997
a2     vco2 .5, cpsmidinn(p5)*1.003
kcut   = 500+1500*(.5+.5*lfo:k(1, .05+p4*.011))
asig   moogladder2 a1+a2, kcut, .3
asig   = asig*kenv*p6*2.2
aL, aR pan2 asig, frac(p4*.382)
gaL    += aL
gaR    += aR
endin

instr 98                             ; everything off, and it may fade away
       turnoff2 1, 0, 1
       turnoff2 2, 0, 1
       turnoff
endin

instr 99
aL, aR reverbsc gaL, gaR, .84, 8000
       outs tanh(gaL+aL*.35), tanh(gaR+aR*.35)
       clear gaL, gaR
endin`,PC=[38,50,57,62,66,69,74,78,81,85,45,54,64,76,83,88,90,93,59,71,95,42,52,68,80,97,100,47,86,61,73,102,33,79,92,56],LIM={fm:{s3:9,p4:28},sub:{s3:5,p4:11}};
let E=null,on=new Map,run=0,md='pc',ty='fm';const n=()=>+$('#nv').value,lim=()=>md==='pc'?36:LIM[ty][md],amp=k=>.34/Math.sqrt(Math.max(4,k)),off=k=>{E.cs.readScore(`i -${on.get(k)} 0 0\n`);on.delete(k)};
const hush=()=>{on.clear();E.cs.readScore('i 98 0 .1\n')};
async function sync(){if(!run)return hush();const want=run?Math.min(n(),lim()):0;for(const k of[...on.keys()])if(k>=want)off(k);for(let k=0;k<want;k++)if(!on.has(k)){const i=(ty==='fm'?1:2)+'.'+String(k+1).padStart(3,'0');on.set(k,i);E.cs.readScore(`i ${i} ${(k*.01).toFixed(2)} -1 ${k+1} ${PC[k]} ${amp(20).toFixed(4)}\n`)}}
function show(){const v=n();$('#nvt').textContent=`${v} ${v===1?'voice':'voices'}`;for(const c of['s3','p4']){const L=LIM[ty][c],ok=v<=L;$(`#b-${c} i`).style.width=Math.min(100,v/L*100)+'%';$(`#b-${c}`).classList.toggle('full',!ok);$(`#b-${c} b`).textContent=ok?`carries them all. It has room for ${L}.`:`carries ${L} of them. ${v-L} would stay silent.`}document.querySelectorAll('[data-m]').forEach(b=>b.setAttribute('aria-pressed',b.dataset.m===md));document.querySelectorAll('[data-y]').forEach(b=>b.setAttribute('aria-pressed',b.dataset.y===ty))}
$('#go').onclick=async()=>{if(run){run=0;sync();$('#go').textContent='Play the chord';return}try{E=await boot(ORC);await E.ac.resume()}catch{return}run=1;$('#go').textContent='Stop';sync()};$('#nv').oninput=()=>{show();if(run)sync()};
document.addEventListener('click',e=>{const m=e.target.closest('[data-m]')?.dataset.m,y=e.target.closest('[data-y]')?.dataset.y;if(m){md=m;show();if(run)sync()}if(y&&y!==ty){if(run)hush();ty=y;show();if(run)setTimeout(sync,150)}});
const csd=()=>{const k=Math.min(n(),lim()),i=ty==='fm'?1:2;return`<CsoundSynthesizer>\n; ${k} ${ty==='fm'?'FM':'subtractive'} voices, as a test for a small chip. Dr.B & Dr.C, Dr.B's Csound Instrument Library\n<CsOptions>\n-odac\n</CsOptions>\n<CsInstruments>\n${ORC}\n</CsInstruments>\n<CsScore>\ni 99 0 14\n${Array.from({length:k},(_,j)=>`i ${i} ${(j*.15).toFixed(2)} ${(10-j*.15).toFixed(2)} ${j+1} ${PC[j]} ${amp(20).toFixed(4)}`).join('\n')}\n</CsScore>\n</CsoundSynthesizer>\n`};
$('#csd').onclick=()=>{save('voices-on-a-chip.csd',csd());say('Saved.')};show();self.CHIP={E:()=>E,on,csd};
