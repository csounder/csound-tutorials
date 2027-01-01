/* the tunes, the scales and the school of Csound Learns. Dr.B & Dr.C, January 2027 */
import{Net,copy,look,learn,V,HOLD,REST,CTX,before,place,tasks}from'./net.js';
const N64=64;
export const MO={dorian:['Dorian',[0,2,3,5,7,9,10]],minor:['Minor',[0,2,3,5,7,8,10]],major:['Major',[0,2,4,5,7,9,11]],lydian:['Lydian',[0,2,4,6,7,9,11]],phrygian:['Phrygian',[0,1,3,5,7,8,10]],whole:['No home: whole tones',[0,2,4,6,8,10,12]]};
const T=t=>{const o=[];for(const w of t.trim().split(/\s+/)){const[a,n]=w.split(':'),k=a==='x'?REST:+a;for(let i=0;i<+(n||1);i++)o.push(i&&k!==REST?HOLD:k)}while(o.length<N64)o.push(REST);return o.slice(0,N64)};
export const TU={lantern:['The Lantern',T('4:2 7:2 6:1 5:1 4:2  2:3 4:1 3:4  4:2 7:2 8:1 9:1 7:2  6:6 x:2  9:2 8:1 7:1 8:2 6:2  7:2 6:1 5:1 4:4  3:2 4:1 5:1 4:2 2:2  0:6 x:2'),'dorian'],
stairs:['Up the Stairs, Two at a Time',T('0:1 2:1 1:1 3:1 2:1 4:1 3:2  1:1 3:1 2:1 4:1 3:1 5:1 4:2  2:1 4:1 6:2 5:1 4:1 5:2  4:6 x:2  7:1 5:1 6:1 4:1 5:1 3:1 4:2  6:1 4:1 5:1 3:1 4:1 2:1 3:2  0:1 2:1 4:2 3:1 1:1 2:2  0:6 x:2'),'major'],
heron:['The Heron Waits',T('7:5 6:1 4:2  x:2 4:1 6:1 7:4  9:3 7:1 6:2 4:2  3:6 x:2  x:2 4:2 3:1 1:1 0:2  1:4 3:4  4:3 6:1 4:2 3:2  0:7 x:1'),'phrygian'],
market:['Market Day',T('4:1 4:1 7:1 4:1 9:1 7:1 4:2  5:1 5:1 7:1 5:1 8:1 7:1 5:2  4:1 7:1 9:1 11:1 9:1 7:1 9:2  8:1 7:1 6:1 5:1 4:4  11:2 9:1 7:1 9:2 7:2  8:1 7:1 5:1 4:1 5:2 x:2  4:1 7:1 6:1 5:1 4:1 2:1 1:2  0:2 7:2 0:2 x:2'),'lydian'],
moth:['The Moth and the Lamp',T('11:1 9:1 x:1 8:1 9:3 x:1  11:1 9:1 x:1 7:1 6:3 x:1  8:1 7:1 x:1 6:1 7:2 4:2  5:6 x:2  11:1 9:1 x:1 8:1 9:1 11:1 13:2  12:1 11:1 x:1 9:1 8:4  7:1 6:1 x:1 4:1 5:1 4:1 2:2  4:7 x:1'),'minor']};
export const right=(N,s)=>{let c=0;s.forEach((y,i)=>{const p=look(N,before(s,i),place(i)).p;let b=0;for(let k=1;k<V;k++)if(p[k]>p[b])b=k;c+=b===y});return c/s.length};
export function school(s,seed,from){const N=from?copy(from):Net(seed,CTX,8),D=tasks(s),C=[],L=[[0,copy(N),right(N,s)]];for(let e=1;e<=260;e++){C.push(learn(N,D));if(e<12||e%4===0){const q=right(N,s);if(q>L.at(-1)[2]+.015||e===260)L.push([e,copy(N),q])}}return{N,C,L}}
export function chords(m){return Array.from({length:8},(_,b)=>{const w=Array(7).fill(0);let c=null;for(let i=0;i<b*8+8;i++){const y=m[i];if(y<HOLD)c=y;if(y===REST)c=null;if(i>=b*8&&c!=null)w[c%7]+=i%4?1:1.6}const f=r=>w[r]*1.3+w[(r+2)%7]+w[(r+4)%7]*.9+(r===0?(b===0||b===7?3:.4):0);return[0,3,4,5].reduce((a,r)=>f(r)>f(a)?r:a)}).map(r=>r>3?r-7:r)}
