/* Csound Body & Mind, the baseline: what is normal for this one person, today? After the method in NeuroVis and the Csound Brain Lab. Dr.B & Dr.C, December 30, 2026 */
export const SETTLE=5,GATE=.25,WARM=20,WIN=100,RUN=20,IN=4,OUT=6;
/* the share of each band in the whole, and its logarithm against the mean of all: so that one louder band does not push the others down */
export const share=p=>{const s=p.reduce((a,b)=>a+b,0)||1;return p.map(v=>v/s)},clr=p=>{const l=share(p).map(v=>Math.log(Math.max(v,1e-6))),m=l.reduce((a,b)=>a+b,0)/l.length;return l.map(v=>v-m)};
const med=l=>{const s=[...l].sort((a,b)=>a-b);return s[s.length>>1]};
/* leaves out what jumps away from the running median: blinks, a cough, a hand at the headband. But after twenty jumps in a row it is no accident any more */
export function gate(){let ok=[],run=0,held=[];return p=>{const s=share(p);if(ok.length>=WARM&&s.some((v,i)=>Math.abs(v-med(ok.map(q=>q[i])))>GATE)){held.push(s);if(++run<RUN)return false;ok=held}run=0;held=[];ok.push(s);if(ok.length>WIN)ok.shift();return true}}
export const stat=l=>{const m=l.reduce((a,b)=>a+b,0)/l.length;return{m,s:Math.sqrt(l.reduce((a,b)=>a+(b-m)**2,0)/Math.max(1,l.length-1))}};
/* rows of numbers, one for each tenth of a second -> the baseline of each column */
export const profile=rows=>rows.length<100?null:rows[0].map((_,i)=>stat(rows.map(r=>r[i])));
export const z=(v,b)=>(v-b.m)/Math.max(b.s,1e-6);
/* z = 0 is the middle, two and a half standard deviations up or down are the ends, bent softly */
export const unit=q=>.5+.5*Math.tanh(q/1.8);
