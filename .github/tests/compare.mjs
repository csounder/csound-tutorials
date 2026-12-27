// Compare on the live site: do A and B both sound, also after many changes, and does the page stay quick?
import * as pw from 'playwright';import fs from 'fs';
const E=process.argv[2],opt=E==='chrome'?{channel:'chrome'}:{},b=await pw[E==='chrome'?'chromium':E].launch(opt),c=await b.newContext({viewport:{width:1300,height:950}}),p=await c.newPage(),L=[],say=(...a)=>{const s=a.map(x=>typeof x==='string'?x:JSON.stringify(x)).join(' ');console.log(s);L.push(s);fs.writeFileSync(`out/compare-${E}.txt`,L.join('\n'))};
p.on('pageerror',e=>say('ERR',e.message.slice(0,200)));p.on('console',m=>m.type()==='error'&&say('CON',m.text().slice(0,200)));
const U=process.env.U||'https://csound-tutorials.netlify.app/catalog/compare/';
const lev=s=>p.evaluate(s=>{const m=cmp.lab(s);if(!m)return'no lab';if(!m.run)return'no run '+(document.querySelector('#f'+s).contentDocument.querySelector('.msg')?.textContent||'');if(!m.run.an)return['loading',m.run.ac?.state];const a=new Float32Array(4096);m.run.an.getFloatTimeDomainData(a);let x=0;for(const v of a)x=Math.max(x,Math.abs(v));return[m.run.on,m.run.ac.state,+x.toFixed(3),+m.run.ac.currentTime.toFixed(1)]},s);
const lag=()=>p.evaluate(async()=>{let w=0,t=performance.now();for(let i=0;i<20;i++){await new Promise(r=>setTimeout(r,20));const n=performance.now();w=Math.max(w,n-t);t=n}return Math.round(w)});
const begin=async()=>{const t=Date.now();try{await p.waitForFunction(()=>document.querySelector('#go').textContent!=='Loading',null,{timeout:60000})}catch{say('STILL LOADING after 60 s')}say('ready',((Date.now()-t)/1000).toFixed(1),await p.innerText('#pm'))};
const play=async()=>{for(const h of['a','b']){await p.click(`[data-h=${h}]`);await p.keyboard.down('c');await p.waitForTimeout(700);say(' hear',h,'A',await lev('a'),'B',await lev('b'),'lag',await lag());await p.keyboard.up('c');await p.waitForTimeout(250)}};
try{await p.goto(U+'?a=cbg-gbuzz-synth&b=mcc-mono-poly');await p.waitForFunction('self.cmp',null,{timeout:60000});await p.waitForTimeout(2500);await p.click('#go');await begin();await play();
for(let k=0;k<9;k++){const s=k%3===2?'a':'b';await p.click(`.pk [data-s=${s}] .al button >> nth=${k%4}`);await p.waitForTimeout(400);say('change',s,await p.evaluate(()=>[cmp.S.a.id,cmp.S.b.id]));await begin();await play()}
// as a visitor: search, choose, Start
for(const q of['pipe synth','tr-808','buchla']){await p.fill('.pk [data-s=b] input',q);await p.waitForTimeout(300);await p.click('.pk [data-s=b] ul button >> nth=0');await p.waitForTimeout(300);await p.click('#go');say('search',q);await begin();await play()}}catch(e){say('PROBLEM',e.message.slice(0,300))}
await p.screenshot({path:`out/compare-${E}.png`});await b.close();
