// Exports plugins and an app from the live Studio with WebKit (the engine of Safari), as a visitor does it. Prints the line for Terminal.
import {webkit} from 'playwright';import fs from 'fs';import os from 'os';
const U='https://csound-tutorials.netlify.app/catalog/studio/',J=[['cqt-pipe-synth','graphite','.xp'],['accci-02_44_1','porcelain','.xp'],['mcc-tr-808-pattern','midnight','.xp'],['cqt-pipe-synth','walnut','.xa']][process.argv[2]];
const b=await webkit.launch(),c=await b.newContext({acceptDownloads:true,viewport:{width:1300,height:950}}),p=await c.newPage();p.on('pageerror',e=>console.error('ERR',J[0],e.message));
await p.goto(`${U}?i=${J[0]}&look=${J[1]}`);await p.waitForSelector('.syn '+J[2],{timeout:60000});await p.waitForTimeout(1500);await p.click(J[2]);
const d=p.waitForEvent('download',{timeout:180000});await p.click('.lkc .go');const f=await d;await f.saveAs(`${os.homedir()}/Downloads/${f.suggestedFilename()}`);console.error(J[0],f.suggestedFilename());await p.waitForTimeout(500);await p.screenshot({path:`out/webkit-${process.argv[2]}.png`});
fs.writeFileSync('line.txt',await p.innerText('.lkc code'));await b.close();
