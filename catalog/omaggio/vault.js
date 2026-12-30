/* the last recording stays in this browser, so that one room can hand it to the next. It is never sent anywhere. Dr.B & Dr.C, December 2026 */
const db=()=>new Promise((ok,no)=>{const q=indexedDB.open('drb-omaggio',1);q.onupgradeneeded=()=>q.result.createObjectStore('v');q.onsuccess=()=>ok(q.result);q.onerror=()=>no(q.error)});
export const keepVoice=async o=>{try{const d=await db();d.transaction('v','readwrite').objectStore('v').put(o,'last')}catch{}};
export const lastVoice=async()=>{try{const d=await db();return await new Promise(ok=>{const q=d.transaction('v').objectStore('v').get('last');q.onsuccess=()=>ok(q.result||null);q.onerror=()=>ok(null)})}catch{return null}};
