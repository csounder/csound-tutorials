const fs=require('fs');eval(fs.readFileSync('/home/claude/cat/studio/core.gen.js','utf8')+';globalThis.STU=STU');
const O=JSON.parse(fs.readFileSync('/tmp/own.json')),out=process.argv[2];fs.mkdirSync(out,{recursive:true});const c={},L=[];
for(const[n,r]of Object.entries(O)){const j={id:n,classic:r.classic,modern:r.modern||r.classic,live:r.live,need:r.need,near:[],dia:[]};let b;try{b=STU.build(j,r.title,1,0,'',[])}catch(e){c.ERR=(c.ERR||0)+1;if(c.ERR<8)console.log(n,String(e).slice(0,120));continue}if(!b){c.none=(c.none||0)+1;continue}c[b.kind]=(c[b.kind]||0)+1;L.push(n);const f=b.data.list[0].file;fs.writeFileSync(`${out}/${n}.csd`,b.data.csd[f].classic);fs.writeFileSync(`${out}/${n}-m.csd`,b.data.csd[f].modern)}
console.log(c);fs.writeFileSync('/tmp/own.ids',L.join(' '));
