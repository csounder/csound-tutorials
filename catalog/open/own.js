/* Your own CSDs: they live in this browser (IndexedDB) and behave like instruments of the Library. Nothing is sent anywhere. */
self.OWN=(()=>{const DB='drb-own';let db=null;const R={list:[],files:{}},U={},rec={};
const open=()=>new Promise((ok,no)=>{const q=indexedDB.open(DB,1);q.onupgradeneeded=()=>{q.result.createObjectStore('csd',{keyPath:'id'});q.result.createObjectStore('files',{keyPath:'name'})};q.onsuccess=()=>ok(q.result);q.onerror=()=>no(q.error)});
const tx=(s,m,f)=>new Promise((ok,no)=>{const t=db.transaction(s,m),q=f(t.objectStore(s));t.oncomplete=()=>ok(q?.result);t.onerror=t.onabort=()=>no(t.error)});
const sort=()=>{R.list=Object.values(rec).sort((a,b)=>b.date-a.date).map(r=>r.e)};
R.ready=(async()=>{try{db=await open();for(const r of await tx('csd','readonly',s=>s.getAll()))rec[r.id]=r;for(const f of await tx('files','readonly',s=>s.getAll()))R.files[f.name]=f.blob;sort()}catch(e){R.off=1}return R})();
R.is=id=>/^own-/.test(id||'');R.has=id=>!!rec[id];R.rec=id=>rec[id];R.get=id=>rec[id]?.j;
R.put=async r=>{rec[r.id]=r;sort();if(!db)return 0;try{await tx('csd','readwrite',s=>s.put(r));return 1}catch{return 0}};
R.del=async id=>{delete rec[id];sort();if(db)await tx('csd','readwrite',s=>s.delete(id))};
const key=n=>Object.keys(R.files).find(k=>k===n)||Object.keys(R.files).find(k=>k.toLowerCase()===String(n).toLowerCase());
R.addFile=async(name,blob)=>{R.files[name]=blob;delete U[name];if(db)try{await tx('files','readwrite',s=>s.put({name,blob}));return 1}catch{}return 0};
R.file=n=>R.files[key(n)];R.url=n=>{const k=key(n);return k?U[k]||=URL.createObjectURL(R.files[k]):null};
R.audio=id=>rec[id]?.audio?U['a:'+id]||=URL.createObjectURL(rec[id].audio):'';
/* the pages of the Library ask for an instrument here first */
R.inject=(D,by)=>{for(const e of R.list)by[e.id]=e;if(D.src)D.src.own=['Your own CSDs','These files are only in this browser.']};
return R})();
