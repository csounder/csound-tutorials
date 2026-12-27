// Exports instruments from the live Studio with WebKit (the engine of Safari), as a visitor does it
import {webkit} from 'playwright';
const U='https://csound-tutorials.netlify.app/catalog/studio/';
const b=await webkit.launch(),c=await b.newContext({acceptDownloads:true,viewport:{width:1300,height:950}});
for(const [i,l] of [['cqt-pipe-synth','graphite'],['accci-02_44_1','porcelain'],['mcc-tr-808-pattern','midnight']]){const p=await c.newPage();p.on('pageerror',e=>console.log('ERR',i,e.message));
 await p.goto(`${U}?i=${i}&look=${l}`);await p.waitForSelector('.syn .xp',{timeout:60000});await p.waitForTimeout(1500);await p.screenshot({path:`out/webkit-${i}.png`});await p.click('.xp');
 const d=p.waitForEvent('download',{timeout:180000});await p.click('.lkc .go');const f=await d;await f.saveAs(`dl/${i}.zip`);console.log(i,f.suggestedFilename());await p.close()}
await b.close();
