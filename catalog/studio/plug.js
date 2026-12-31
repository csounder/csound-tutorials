/* The icons of the apps and plugins: one family. A C, open to the right, holds Dr. B's beaker; a wave runs through the beaker and out of the C. Color, wave and sign are different for every instrument. Drawn here, in the browser. Dr.B & Dr.C, December 31, 2026 */
const ICON=(()=>{
const H=s=>{let h=2166136261;for(const c of String(s)){h^=c.charCodeAt(0);h=Math.imul(h,16777619)}return h>>>0},R=k=>{let h=H(k);return()=>{h=h+0x6D2B79F5|0;let t=Math.imul(h^h>>>15,1|h);t=t+Math.imul(t^t>>>7,61|t)^t;return((t^t>>>14)>>>0)/4294967296}};
const rgb=c=>{const x=document.createElement('canvas').getContext('2d');x.fillStyle=c;x.fillRect(0,0,1,1);return[...x.getImageData(0,0,1,1).data].slice(0,3)},mix=(a,b,t)=>{a=rgb(a);b=rgb(b);return`rgb(${a.map((v,i)=>Math.round(v+(b[i]-v)*t))})`},lum=c=>{const[r,g,b]=rgb(c);return(.3*r+.59*g+.11*b)/255};
/* what is inside: read from the opcodes of the instrument */
const SIGNS=[['drum',/808|909|kick|snare|drum/i],['cloud',/\b(grain[23]?|partikkel|fog|sndwarp|syncgrain|granule|diskgrain)\b/],['fm',/\b(foscili?|crossfm|crosspm|phasemod|fm[bvr]\w+)\b/],['string',/\b(pluck|wgpluck2?|repluck|wgbow\w*|streson)\b/],['mouth',/\b(fof2?|vocoder|lpread)\b/],['reel',/\b(diskin2?|loscil[3x]?|flooper2?|sfplay\w*|mincer|temposcal)\b/],['spectrum',/\b(pvsanal|pvsynth|pvsadsyn|tradsyn)\b/],['net',/\b(scansynth|scans|scanu2?|wterrain2?)\b/],['bars',/\b(adsynt2?|gbuzz|buzz|hsboscil|resony|vibes|mode)\b/],['steps',/\b(moogladder2?|moogvcf2?|lpf18|K35_lpf|diode_ladder|zdf_ladder|rezzy|tbvcf)\b/],['rings',/\b(reverbsc|freeverb|nreverb|vdelayx?w?|flanger|comb|hrtf\w*)\b/],['bend',/\b(distort1?|table3?i?|powershape|chebyshevpoly)\b/]];
const sign=(csd,t='')=>{const s=String(csd||'').replace(/;[^\n]*/g,'').replace(/\/\*[\s\S]*?\*\//g,'');for(const[k,r]of SIGNS)if(r.test(k==='drum'?t:s))return k;return'note'};
/* a wave: from the sound itself when there is one, otherwise a few partials that belong to this name only */
const own=id=>{const r=R(id+'w'),n=2+Math.floor(r()*5),A=Array.from({length:n},(_,i)=>[i+1+(r()<.3?1:0),(i?.75*r():1)/(1+i*.45),r()*6.283]);return x=>A.reduce((p,[k,a,f])=>p+a*Math.sin(6.2832*k*x*1.5+f),0)};
async function heard(url){const b=await(await fetch(url)).arrayBuffer(),ac=new OfflineAudioContext(1,1,44100),d=(await ac.decodeAudioData(b)).getChannelData(0);let bi=0,bs=0;for(let i=0;i+4096<d.length;i+=4096){let s=0;for(let j=0;j<4096;j+=4)s+=d[i+j]**2;if(s>bs){bs=s;bi=i}}if(bs<1e-4)return null;
 let L=0,v=0;const N=2048,S=d.subarray(bi,bi+N*2+8);let e=1e-9;for(let j=0;j<N;j+=2)e+=S[j]**2;for(let l=60;l<1400;l++){let c=0;for(let j=0;j<N;j+=2)c+=S[j]*(S[j+l]||0);if(c>v*1.03){v=c;L=l}}const per=v/e>.35?L:500,M=96,W=per*2.5,o=[];for(let i=0;i<M;i++){const a=i/M*W,w=W/M*1.6;let s=0,n=0;for(let j=Math.floor(a-w);j<=a+w;j++)if(S[j]!==undefined){s+=S[j];n++}o.push(n?s/n:0)}return x=>{const p=Math.min(M-1.001,Math.max(0,x*M)),i=Math.floor(p);return o[i]+(o[i+1]??o[i])*0+((o[i+1]??o[i])-o[i])*(p-i)}}
const norm=f=>{let a=1e9,b=-1e9;for(let i=0;i<=200;i++){const y=f(i/200);a=Math.min(a,y);b=Math.max(b,y)}const m=(a+b)/2,h=(b-a)/2||1;return x=>(f(x)-m)/h};
/* the small signs, white, about 170 wide around 0,0 */
const DRAW={note(g){g.save();g.rotate(-.35);g.beginPath();g.ellipse(-30,44,37,27,0,0,7);g.fill();g.restore();g.beginPath();g.moveTo(10,28);g.lineTo(10,-74);g.quadraticCurveTo(28,-34,62,-16);g.quadraticCurveTo(64,8,46,32);g.stroke()},
fm(g){for(const x of[-34,34]){g.beginPath();g.arc(x,0,48,0,7);g.stroke()}},
cloud(g,r){for(let i=0;i<17;i++){const a=i*2.4,d=16*Math.sqrt(i)+4;g.beginPath();g.arc(Math.cos(a)*d*1.25,Math.sin(a)*d*.95,5+r()*9,0,7);g.fill()}},
string(g){for(const s of[1,-1]){g.beginPath();g.moveTo(-84,0);g.quadraticCurveTo(0,s*84,84,0);g.stroke()}for(const x of[-84,84]){g.beginPath();g.arc(x,0,14,0,7);g.fill()}},
mouth(g){g.beginPath();g.moveTo(-84,0);g.quadraticCurveTo(-30,-62,0,-38);g.quadraticCurveTo(30,-62,84,0);g.quadraticCurveTo(0,96,-84,0);g.closePath();g.stroke();g.beginPath();g.ellipse(0,8,30,13,0,0,7);g.fill()},
reel(g){g.beginPath();g.arc(0,0,68,0,7);g.stroke();for(let i=0;i<3;i++){const a=i*2.094-1.57;g.beginPath();g.arc(Math.cos(a)*34,Math.sin(a)*34,15,0,7);g.fill()}},
bars(g,r){for(let i=0;i<6;i++){const h=130*(.28+.72/(1+i*.55))*(.75+r()*.25);g.fillRect(-80+i*28,62-h,17,h)}},
spectrum(g,r){for(let i=0;i<5;i++)for(let j=0;j<4;j++){g.globalAlpha=.25+.75*r();g.fillRect(-74+i*31,-58+j*31,25,25)}g.globalAlpha=1},
net(g){for(let i=0;i<4;i++){g.beginPath();for(let x=-78;x<=78;x+=6)g.lineTo(x+i*5-8,-48+i*32+Math.sin(x/26+i*.8)*13);g.stroke()}},
steps(g){g.beginPath();g.moveTo(-82,62);for(let i=0;i<4;i++){g.lineTo(-82+i*41,62-(i+1)*30);g.lineTo(-82+(i+1)*41,62-(i+1)*30)}g.stroke()},
rings(g){for(const r of[20,46,72]){g.beginPath();g.arc(0,0,r,0,7);g.stroke()}},
bend(g){g.beginPath();for(let x=-80;x<=80;x+=4)g.lineTo(x,-58*Math.tanh(x/22));g.stroke()},
drum(g){g.beginPath();g.ellipse(0,-30,74,26,0,0,7);g.stroke();g.beginPath();g.moveTo(-74,-30);g.lineTo(-74,36);g.quadraticCurveTo(0,86,74,36);g.lineTo(74,-30);g.stroke()},
keys(g){for(let i=0;i<4;i++)g.fillRect(-80+i*41,-54,35,112);g.globalCompositeOperation='destination-out';g.globalCompositeOperation='source-over';g.fillStyle='#14162a';for(const x of[-52,-11,30])g.fillRect(x,-54,22,66)},
cube(g){g.beginPath();for(const[x,y]of[[0,-72],[66,-36],[66,38],[0,74],[-66,38],[-66,-36]])g.lineTo(x,y);g.closePath();g.moveTo(-66,-36);g.lineTo(0,2);g.lineTo(66,-36);g.moveTo(0,2);g.lineTo(0,74);g.stroke()},
diamond(g){g.beginPath();g.moveTo(0,-76);g.lineTo(76,0);g.lineTo(0,76);g.lineTo(-76,0);g.closePath();g.stroke();g.beginPath();g.arc(24,-16,17,0,7);g.fill()},
path(g){const p=[[-72,50],[-30,-34],[6,26],[36,-50],[76,8]];g.beginPath();p.forEach(q=>g.lineTo(...q));g.stroke();for(const q of p){g.beginPath();g.arc(...q,14,0,7);g.fill()}},
cells(g){for(const[x,y,r]of[[-40,-24,34],[36,-36,24],[14,36,40],[-58,46,18],[70,14,13]]){g.beginPath();g.arc(x,y,r,0,7);g.stroke()}},
spark(g){for(let i=0;i<8;i++){const a=i*.785;g.beginPath();g.moveTo(Math.cos(a)*24,Math.sin(a)*24);g.lineTo(Math.cos(a)*(i%2?56:78),Math.sin(a)*(i%2?56:78));g.stroke()}},
five(g){for(let i=0;i<5;i++){const a=i*1.2566-1.571;g.beginPath();g.arc(Math.cos(a)*54,Math.sin(a)*54,19,0,7);g.fill()}},
six(g){for(let j=0;j<2;j++)for(let i=0;i<3;i++){g.beginPath();g.arc(-54+i*54,-29+j*58,20,0,7);j?g.fill():g.stroke()}},
four(g){for(const x of[-34,34])for(const y of[-34,34]){g.beginPath();g.arc(x,y,24,0,7);x*y>0?g.fill():g.stroke()}},
pen(g){g.beginPath();g.moveTo(-80,40);g.bezierCurveTo(-50,-90,-20,80,20,-8);g.stroke();g.save();g.translate(44,-34);g.rotate(.78);g.fillRect(-13,-44,26,62);g.beginPath();g.moveTo(-13,22);g.lineTo(13,22);g.lineTo(0,46);g.fill();g.restore()},
score(g){for(const[y,a,b]of[[-56,-76,10],[-28,-20,78],[0,-64,-6],[28,14,66],[56,-76,40]]){g.beginPath();g.moveTo(a,y);g.lineTo(b,y);g.stroke()}},
half(g){g.beginPath();g.arc(0,0,66,1.571,4.712);g.fill();g.beginPath();g.arc(0,0,66,-1.571,1.571);g.stroke()},
faders(g){for(const[x,y]of[[-54,18],[0,-30],[54,34]]){g.globalAlpha=.6;g.beginPath();g.moveTo(x,-68);g.lineTo(x,68);g.stroke();g.globalAlpha=1;g.fillRect(x-22,y-14,44,28)}},
hands(g){g.beginPath();g.moveTo(-30,74);g.lineTo(-30,-74);g.stroke();g.beginPath();g.arc(-62,34,20,0,7);g.stroke();for(const r of[34,60,86]){g.beginPath();g.arc(-30,-20,r,-.6,.6);g.stroke()}},
ladder(g){for(const x of[-38,38]){g.beginPath();g.moveTo(x,-78);g.lineTo(x,78);g.stroke()}for(const y of[-48,-16,16,48]){g.beginPath();g.moveTo(-38,y);g.lineTo(38,y);g.stroke()}},
boxes(g){for(const x of[-80,-24,32])g.strokeRect(x,-26,46,52);for(const x of[-34,22]){g.beginPath();g.moveTo(x,0);g.lineTo(x+10,0);g.stroke()}},
mountain(g){g.beginPath();g.moveTo(-86,58);g.lineTo(-30,-54);g.lineTo(2,8);g.lineTo(30,-34);g.lineTo(86,58);g.closePath();g.fill()},
drawbars(g){[60,40,96,30,70].forEach((h,i)=>{g.fillRect(-78+i*34,-64,20,h);g.beginPath();g.arc(-68+i*34,-64+h,14,0,7);g.fill()})},
stone(g){g.beginPath();g.moveTo(-70,20);g.bezierCurveTo(-80,-50,-10,-72,34,-50);g.bezierCurveTo(90,-20,80,50,20,56);g.bezierCurveTo(-30,62,-62,56,-70,20);g.fill()},
wind(g){for(const[y,w]of[[-40,50],[0,80],[40,34]]){g.beginPath();g.moveTo(-80,y);g.lineTo(w-22,y);g.arc(w-22,y-18,18,1.57,-2.2,true);g.stroke()}},
knob(g){g.beginPath();g.arc(0,0,50,0,7);g.fill();g.strokeStyle='#14162a';g.beginPath();g.moveTo(8,-10);g.lineTo(30,-34);g.stroke();g.strokeStyle='#fff';g.beginPath();g.arc(0,0,78,2.3,.84);g.stroke()},
ring(g){g.beginPath();g.moveTo(-88,0);g.lineTo(88,0);g.stroke();g.lineWidth=24;g.beginPath();g.ellipse(6,0,26,48,0,0,7);g.stroke()},
cable(g){g.beginPath();g.moveTo(-66,-40);g.bezierCurveTo(-60,90,60,90,66,-40);g.stroke();for(const x of[-66,66]){g.beginPath();g.arc(x,-46,24,0,7);g.fill()}},
saws(g){g.beginPath();g.moveTo(-88,46);for(let i=0;i<4;i++){g.lineTo(-88+(i+1)*44,-46);g.lineTo(-88+(i+1)*44,46)}g.stroke()},
square(g){g.beginPath();for(const[x,y]of[[-84,42],[-50,42],[-50,-42],[0,-42],[0,42],[50,42],[50,-42],[84,-42]])g.lineTo(x,y);g.stroke()},
stretch(g){g.beginPath();g.moveTo(-72,0);g.lineTo(72,0);g.stroke();for(const s of[-1,1]){g.beginPath();g.moveTo(s*44,-30);g.lineTo(s*80,0);g.lineTo(s*44,30);g.stroke()}},
frames(g){for(const[x,y]of[[-68,-60],[8,-60],[-68,10],[8,10]])g.strokeRect(x,y,56,48)},
twelve(g){for(let j=0;j<3;j++)for(let i=0;i<4;i++){g.globalAlpha=(i*3+j*5)%4?.45:1;g.beginPath();g.roundRect(-78+i*41,-54+j*40,31,28,7);g.fill()}g.globalAlpha=1},
two(g){for(const y of[-34,34]){g.beginPath();g.moveTo(-82,y+18);g.lineTo(10,y+18);g.quadraticCurveTo(36,y-56,48,y+18);g.lineTo(82,y+26);g.stroke()}},
layers(g){for(const y of[-34,4,42]){g.beginPath();g.moveTo(-78,y);g.lineTo(0,y-34);g.lineTo(78,y);g.lineTo(0,y+34);g.closePath();y===-34?g.fill():g.stroke()}},
under(g){g.fillRect(-80,-70,160,14);[26,46,68,92,118].forEach((h,i)=>g.fillRect(-78+i*34,-46,18,h))},
train(g){for(const x of[-84,-26,32]){g.beginPath();g.roundRect(x,-28,48,46,8);g.fill();for(const w of[12,36]){g.beginPath();g.arc(x+w,34,9,0,7);g.fill()}}},
band(g){[[-66,40],[-22,-34],[22,10],[66,-20]].forEach(([x,y])=>{g.beginPath();g.arc(x,y,16,0,7);g.fill();g.beginPath();g.moveTo(x+13,y);g.lineTo(x+13,y-48);g.stroke()})},
shelf(g){for(let i=0;i<3;i++)for(let j=0;j<3;j++){g.beginPath();g.arc(-48+i*48,-48+j*48,17,0,7);g.fill()}}};
const SYN={analogmemory:'keys',bentphase:'bend',borrowedvoice:'reel',colormoves:'shelf',crosswave:'fm',cubes:'cube',dustydrums:'drum',eightbits:'spectrum',eightcorners:'path',eightorganisms:'cells',fifteen:'twelve',firstablow:'spark',fiveengines:'five',fivevoices:'five',foggyharmonics:'bars',fourcorners:'diamond',fourdrawings:'pen',fouroperators:'four',glassscore:'score',greenpage:'score',halfwires:'half',handsdrawn:'faders',handsinair:'hands',ladder:'ladder',littlebrain:'net',littlegreenboxes:'boxes',livingkeys:'keys',manysines:'bars',marriedmemory:'fm',mountains:'mountain',ninedrawbars:'drawbars',objects:'stone',onebreath:'wind',oneknob:'knob',onering:'ring',othercoast:'faders',patchcords:'cable',pinboard:'shelf',realdrums:'drum',sevensaws:'saws',silverline:'square',sixoperators:'six',sixtyfourwaves:'net',skinandrim:'drum',slides:'faders',stretchedtime:'stretch',talkingtones:'mouth',thirtyways:'boxes',timbreframes:'frames',twelveknocks:'twelve',twofilters:'two',twolayers:'layers',undertones:'under',warpedwaves:'bend',waveseq:'train',wholeband:'band'};
/* o: {id,title,csd,url,bg:[top,bottom],ac,sign} */
async function draw(o){const c=document.createElement('canvas');c.width=c.height=1024;const g=c.getContext('2d'),r=R(o.id),h=H(o.id)%360,h2=(h+110+H(o.id+'b')%130)%360;let[a,b]=o.bg||[`hsl(${h} 46% 27%)`,`hsl(${(h+22)%360} 58% 11%)`],ac=o.ac||`hsl(${h2} 92% 62%)`;const light=(lum(a)+lum(b))/2>.55;if(Math.abs(lum(ac)-(lum(a)+lum(b))/2)<.2)ac=light?mix(ac,'#000',.35):mix(ac,'#fff',.4);
 let f=null;if(o.url)try{f=await heard(o.url)}catch{}f=norm(f||own(o.id));
 const box=()=>{g.beginPath();g.roundRect(100,100,824,824,186)};
 g.save();g.shadowColor='#0008';g.shadowBlur=26;g.shadowOffsetY=12;box();g.fillStyle=b;g.fill();g.restore();g.save();box();g.clip();
 let q=g.createLinearGradient(0,100,0,924);q.addColorStop(0,a);q.addColorStop(1,b);g.fillStyle=q;g.fillRect(0,0,1024,1024);q=g.createRadialGradient(400,220,20,400,260,620);q.addColorStop(0,'#ffffff3a');q.addColorStop(1,'#ffffff00');g.fillStyle=q;g.fillRect(0,0,1024,1024);
 const ink=light?'#14162a':'#ffffff',Y=596,wave=x=>Y-f((x-330)/600)*36;
 /* the C */g.lineCap='round';g.lineWidth=66;g.strokeStyle='#00000045';g.beginPath();g.arc(500,528,314,.62,-.62);g.stroke();q=g.createLinearGradient(190,220,760,840);q.addColorStop(0,mix(ac,'#ffffff',.38));q.addColorStop(1,ac);g.strokeStyle=q;g.beginPath();g.arc(500,520,314,.62,-.62);g.stroke();
 /* the wave runs out of the C */const run=()=>{g.beginPath();for(let x=640;x<=940;x+=4)g.lineTo(x,wave(x))};g.lineJoin='round';run();g.lineWidth=40;g.strokeStyle='#00000038';g.stroke();run();g.lineWidth=26;g.strokeStyle=ink;g.stroke();
 /* the beaker */const X=500,glass=()=>{g.beginPath();g.moveTo(X-66,226);g.lineTo(X-76,446);g.lineTo(X-168,588);g.bezierCurveTo(X-196,650,X-128,786,X,786);g.bezierCurveTo(X+128,786,X+196,650,X+168,588);g.lineTo(X+76,446);g.lineTo(X+66,226);g.closePath()};
 g.save();g.shadowColor='#0009';g.shadowBlur=34;g.shadowOffsetY=14;glass();g.fillStyle='#d9f0fc';g.fill();g.restore();q=g.createLinearGradient(X-170,0,X+170,0);q.addColorStop(0,'#8fcbee');q.addColorStop(.3,'#e6f6ff');q.addColorStop(.62,'#b9e0f6');q.addColorStop(1,'#5fa9d8');glass();g.fillStyle=q;g.fill();
 g.save();glass();g.clip();const liq=k=>{g.beginPath();g.moveTo(X-220,860);for(let x=X-220;x<=X+220;x+=4)g.lineTo(x,wave(x)+k);g.lineTo(X+220,860);g.closePath()};const deep=lum(ac)>.55?mix(ac,'#000',.24):ac;q=g.createLinearGradient(0,560,0,790);q.addColorStop(0,deep);q.addColorStop(1,mix(deep,'#05060f',.5));liq(0);g.fillStyle=q;g.fill();g.lineWidth=13;g.strokeStyle='#ffffffd0';g.beginPath();for(let x=X-220;x<=X+220;x+=4)g.lineTo(x,wave(x));g.stroke();
 g.fillStyle='#ffffff38';for(let i=0;i<7;i++){g.beginPath();g.arc(X-130+r()*260,650+r()*110,5+r()*11,0,7);g.fill()}g.restore();
 g.save();g.translate(X,695);g.scale(.8,.8);g.fillStyle=g.strokeStyle='#fff';g.lineWidth=17;g.shadowColor='#0009';g.shadowBlur=14;(DRAW[o.sign]||DRAW[SYN[o.id.replace(/^synth-/,'')]]||DRAW[sign(o.csd,o.title)])(g,r);g.restore();
 glass();g.lineWidth=9;g.strokeStyle='#2f86c0';g.stroke();g.fillStyle='#ffffff88';g.beginPath();g.roundRect(X-46,250,19,170,9);g.fill();
 g.beginPath();g.roundRect(X-96,196,192,46,23);q=g.createLinearGradient(X-96,0,X+96,0);q.addColorStop(0,'#6db7e2');q.addColorStop(.4,'#e4f5ff');q.addColorStop(1,'#4d9acb');g.fillStyle=q;g.fill();g.stroke();
 g.restore();box();g.lineWidth=5;g.strokeStyle='#ffffff30';g.stroke();return c}
const small=(c,n)=>{let s=c;while(s.width/2>=n){const d=document.createElement('canvas');d.width=d.height=s.width/2;const g=d.getContext('2d');g.imageSmoothingQuality='high';g.drawImage(s,0,0,d.width,d.width);s=d}return s},png=c=>new Promise(y=>c.toBlob(b=>b.arrayBuffer().then(a=>y(new Uint8Array(a))),'image/png'));
/* the icon file of the Mac: PNG pictures in all sizes, each with its four letters */
async function icns(c){const L=[];for(const[t,n]of[['ic11',32],['ic12',64],['ic07',128],['ic13',256],['ic08',256],['ic14',512],['ic09',512],['ic10',1024]])L.push([t,await png(small(c,n))]);const z=8+L.reduce((a,[,p])=>a+8+p.length,0),u=new Uint8Array(z),v=new DataView(u.buffer),w=(t,o)=>{for(let i=0;i<4;i++)u[o+i]=t.charCodeAt(i)};w('icns',0);v.setUint32(4,z);let o=8;for(const[t,p]of L){w(t,o);v.setUint32(o+4,p.length+8);u.set(p,o+8);o+=p.length+8}return new Blob([u])}
return{draw,icns,small,sign,DRAW,uri:(c,n=64)=>small(c,n).toDataURL('image/png')}})();

/* The instrument for the AU, VST3 and app shell: instrument.txt (names, values, CC numbers), instrument.csd, panel.html and the sound files */
const PLUG=(()=>{
const es=s=>String(s).replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'})[c]),js=o=>JSON.stringify(o).replace(/</g,'\\u003c').replace(/\u2028|\u2029/g,' '),flat=s=>String(s??'').replace(/&amp;/g,'&').replace(/&lt;/g,'<').replace(/&gt;/g,'>').replace(/&quot;/g,'"').replace(/[\t\r\n]+/g,' ').trim();
const get=async(u,k='text')=>{const r=await fetch(u);if(!r.ok)throw Error(u.split('/').pop()+' could not be loaded.');return r[k]()};
/* what midi.js needs from Csound, answered by the plugin */
const HOST=`self.HOSTVU=[0,0];self.HOST=(()=>{const N={};MIDI.ctl.forEach(c=>{});const S=(...a)=>{try{webkit.messageHandlers.host.postMessage(a)}catch(e){(self.SENT||=[]).push(a)}},held=new Map(),ix=ch=>HOSTP.indexOf(ch);let quiet=0;
const up=()=>{for(const i of held.keys())S('e',i);held.clear()};addEventListener('pointerup',up,true);addEventListener('pointercancel',up,true);let down=0;addEventListener('pointerdown',()=>down=1,true);addEventListener('pointerup',()=>down=0,true);
return{S,chan(ch,v){if(quiet||ch==='learn')return;if(ch.startsWith('cc_')){const i=ix(ch.slice(3));if(i>=0)S('cc',i,v);return}const i=ix(ch);if(i<0)return;if(!held.has(i)){held.set(i,1);S('b',i)}S('p',i,v);if(!down)up()},midi(a,b,c){S('m',a,b,c||0)},silent(f){quiet=1;try{f()}finally{quiet=0}}}})();
self.hostTick=o=>{HOSTVU[0]=o.vu[0];HOSTVU[1]=o.vu[1];const L=self.midiLab;if(!L)return;for(let i=0;i<o.p.length;i+=2){const c=L.C.find(c=>c.ch===HOSTP[o.p[i]]);if(c){c.v=o.p[i+1];L.draw1(c)}}for(let i=0;i<o.k.length;i+=2)document.querySelector('.kb i[data-n="'+o.k[i]+'"]')?.classList.toggle('dn',!!o.k[i+1]);if(o.cc)o.cc.forEach((n,i)=>{const c=L.C.find(c=>c.ch===HOSTP[i]);if(c){c.cc=n;L.draw1(c)}});if(L.learning())for(let i=0;i<o.c.length;i+=2){if(!L.learning())break;L.ccIn(o.c[i],o.c[i+1])}};`;
const POWER=`async function power(){if(run)return;const cs={async setControlChannel(ch,v){HOST.chan(ch,v)},async midiMessage(a,b,c){HOST.midi(a,b,c)}};run={on:1,cs,out:null,an:{frequencyBinCount:1,fftSize:32,getFloatTimeDomainData(b){b.fill(0)},getByteTimeDomainData(b){b.fill(128)},getFloatFrequencyData(b){b.fill(-120)},getByteFrequencyData(b){b.fill(0)}},ac:{get currentTime(){return performance.now()/1000},outputLatency:0,sampleRate:44100,state:'running'}};$('.pw').textContent='Stop';box.dataset.on=1;say('Playing '+cur.title+'.')}\n`;
/* o: {id,title,by,note,data,C,style,look,presets} -> {name: Blob or text} */
async function files(o){const D=JSON.parse(JSON.stringify(o.data)),V=Object.fromEntries(o.C.map(c=>[c.ch,c])),F=D.csd[D.list[0].file],fx=D.fx,raw=(self.midiLab?.bigCsd||(x=>x))((fx?STU.fxLive:x=>x)(F[o.style]||F.classic)),out={};if(fx){D.ctl=D.ctl.filter(c=>c[0]!=='x_sr');D.groups=D.groups.map(G=>G.map(([t,l])=>[t,l.filter(c=>c!=='x_sr')]));}
 if(D.big)D.big=Object.fromEntries(o.C.filter(c=>c.m).map(c=>[c.ch,c.m]));for(const c of D.ctl){const x=V[c[0]];if(x){c[2]=x.cc;c[3]=+x.v.toFixed(6)}}
 if(o.presets&&Object.keys(o.presets).length)D.factory={'My presets':Object.fromEntries(Object.entries(o.presets).map(([n,p])=>[n.replace(/\*/g,' '),Object.fromEntries(Object.entries(p).map(([k,v])=>[k,v[1]]))])),...D.factory};
 const has=o.C.filter(c=>!(fx&&c.ch==='x_sr')&&raw.includes(`"${c.ch}"`)),rk=c=>/^(x_|s_|t_|e\d_)/.test(c.ch)?1:0;
 /* Live lists the parameters of a plugin by itself when there are 64 or fewer, so the host gets the first 64 (an instrument: 61, because sustain, aftertouch and pitch bend are parameters in a VST3): the faders of the instrument, then the rack in this order. The panel has all of them */
 const RP=(fx?'x_mx x_on x_in x_vo x_lc x_hc x_wi x_pa':'s_mc x_vo x_fc x_fq x_rm x_dm x_cm x_dr x_pa s_at s_de s_su s_re s_gl s_mo t_tu t_vi t_vr x_dt x_df x_rs x_ft x_lo x_mi x_hi x_cr x_cd x_dc x_rc').split(' '),rp=c=>{const i=RP.indexOf(c.ch);return i<0?99:i},sw=c=>fx&&/^(u\d+p0|[ow]_\d+)$/.test(c.ch)?0:1,own=has.filter(c=>!rk(c)).sort((a,b)=>sw(a)-sw(b)),rack=has.filter(rk).sort((a,b)=>rp(a)-rp(b)),LIM=fx?64:61,room=has.length>LIM?Math.min(own.length,LIM-8):own.length;has.splice(0,has.length,...own.slice(0,room),...rack.slice(0,Math.max(0,LIM-room)),...own.slice(room),...rack.slice(Math.max(0,LIM-room)));has.sort((a,b)=>(b.ch==='s_mc')-(a.ch==='s_mc'));let csd=raw;for(const c of has)csd=csd.replace(new RegExp(`(chnset[ (]+)[\\d.]+(, *"${c.ch}")`),`$1${+c.v.toFixed(6)}$2`).replace(new RegExp(`(chnset[ (]+)[\\d.]+(, *"cc_${c.ch}")`),`$1${c.cc}$2`);
 csd=csd.replace(/<CsOptions>[\s\S]*?<\/CsOptions>/,'<CsOptions>\n-n -d -m0 -M0\n</CsOptions>').replace(/<CsScore>[\s\S]*<\/CsScore>/,s=>s.replace(/\b36000\b/g,'36000000')).replace(/^(kp3 +init +)36000\b/gm,'$136000000').replace('iheld == 1 ? 36000 :','iheld == 1 ? 36000000 :');
 out['instrument.csd']=csd;
 const urls=D.urls||{},need=D.need[D.list[0].file]||[];for(const n in urls)if(raw.includes(n))try{out[n]=await(await fetch(urls[n])).blob()}catch(e){if(need.includes(n))throw Error(`The soundfile ${n} could not be loaded.`)}
 const sec={};for(const col of D.groups)for(const[t,l]of col)for(const c of l)sec[c]=flat(t);
 /* the text of a value, from the panel itself */
 const T=c=>{if(c.opts)return c.opts.map(x=>flat(x).replace(/\|/g,'/'));const r=[];for(let i=0;i<=128;i++)r.push(flat(midiLab.text(c,i/128)).replace(/\|/g,'/'));return r};
 out['instrument.txt']=[`id\tcom.richardboulanger.library.${o.id}${fx&&!o.lib?'-fx':''}`,`name\t${named(flat(o.title),fx)}`,...(fx?['kind\tfx']:[]),'vendor\tCsound','version\t1.0.0',`about\t${flat(`${o.title}, by ${o.by||'an unknown author'}. ${o.note||''}`)}`,'url\thttps://csound-tutorials.netlify.app/library/',...has.map(c=>['p',c.ch,sec[c.ch]||'',flat(c.name),+c.v.toFixed(6),c.opts?.length||0,T(c).join('|'),c.cc].join('\t'))].join('\n')+'\n';
 /* the shell takes sound files only by their endings: a font travels under a second ending. sfload does not look at it */
 for(const n of Object.keys(out))if(/\.sf2$/i.test(n)){out[n+'.wav']=out[n];delete out[n];out['instrument.csd']=out['instrument.csd'].split('"'+n+'"').join('"'+n+'.wav"')}
 D.csd={[D.list[0].file]:{classic:raw,modern:raw}};D.urls={};D.mem='-plug-'+o.id;delete D.score;
 let m=await get('midi.js');const css=await get('../app.css'),SJ=await get('synth.js'),SC=await get('synth.css'),st=[...document.querySelectorAll('style')].map(s=>s.textContent).join('\n');
 const a=m.indexOf('async function power('),b=m.indexOf('async function end(');if(a<0||b<a)throw Error('The panel has changed: power() was not found.');
 const sa=m.indexOf('async function stop(',a);m=m.slice(0,a)+POWER+'async function stop(){}\n'+m.slice(b);if(!m.includes('go,halt,'))throw Error('The panel has changed.');
 m=m.replace('go,halt,','go,halt,draw1,learning:()=>!!learn,');
 out['panel.html']=`<!DOCTYPE html><html lang="en"><head><meta charset="utf-8"><title>${es(flat(o.title))}</title><style>${(css+'\n'+st+'\n'+SC).replace(/<\/style/g,'')}
html,body{margin:0;padding:0;background:#101116;overscroll-behavior:none}main{padding:7px 0}.syn{margin:0 6px;box-shadow:none!important}.rock,.pwr>span,.rec,.mi,.midin,.sv,.cb,.sa,.xp,.xa,.pw,[data-p=scope],.q-xb,.q-sw,.pex,.pim{display:none!important}.ml.stu:not(.syn-on){margin:0 10px;padding:14px}</style></head>
<body><main><div class="ml stu${fx?" fxm":""}" id="midilab"></div></main><script>try{localStorage.setItem('csound-style','"classic"')}catch(e){}
self.MIDI=${js(D)};self.HOSTP=${js(has.map(c=>c.ch))};${HOST}<\/script>
<script>${m.replace(/<\/script/g,'<\\/script')}<\/script><script>${SJ.replace(/<\/script/g,'<\\/script')}
(()=>{const K='drb-look-plug-'+${js(o.id)},o={title:${js(flat(o.title))},by:${js(flat(o.by))},key:K,changed:v=>q.value=v};const l=document.createElement('label');l.className='f lk0';l.innerHTML='Panel<select><option value="">Studio</option>'+Object.entries(SYNTH.LOOKS).map(([k,n])=>'<option value="'+k+'">'+n+'</option>').join('')+'</select>';document.querySelector('.ml .top').append(l);const q=l.querySelector('select');q.onchange=()=>{try{localStorage.setItem(K,q.value)}catch(e){}if(q.value)SYNTH.mount(q.value,o);else SYNTH.unmount()};let k=null;try{k=localStorage.getItem(K)}catch(e){}if(k==null)k=${js(o.look||'')};if(k)SYNTH.mount(k,o);q.value=k;midiLab.power();HOST.S('ready')})()<\/script></body></html>`;
 return out}
/* ---- the download: only the instrument, no program. Chrome holds back a ZIP file with unsigned programs in it. install.sh gets the shell, puts the instrument into it, signs it and installs it ---- */
const CT=(()=>{const t=new Uint32Array(256);for(let n=0;n<256;n++){let c=n;for(let k=0;k<8;k++)c=c&1?0xedb88320^(c>>>1):c>>>1;t[n]=c>>>0}return t})(),crc=u=>{let c=~0;for(const b of u)c=CT[(c^b)&255]^(c>>>8);return~c>>>0},E=new TextEncoder;
const file=async(n,b)=>{const u=typeof b==='string'?E.encode(b):new Uint8Array(await new Blob([b]).arrayBuffer()),z=new Uint8Array(await new Response(new Blob([u]).stream().pipeThrough(new CompressionStream('deflate-raw'))).arrayBuffer()),k=z.length<u.length;return{n,m:k?8:0,crc:crc(u),us:u.length,x:(0o100644<<16)>>>0,d:k?z:u}};
function write(L){const P=[],C=[];let o=0;const now=new Date,dt=((now.getFullYear()-1980)<<9|(now.getMonth()+1)<<5|now.getDate())&65535,tm=now.getHours()<<11|now.getMinutes()<<5|now.getSeconds()>>1;for(const e of L){const n=E.encode(e.n),h=new Uint8Array(30+n.length),v=new DataView(h.buffer);v.setUint32(0,0x04034b50,true);v.setUint16(4,20,true);v.setUint16(6,2048,true);v.setUint16(8,e.m,true);v.setUint16(10,tm,true);v.setUint16(12,dt,true);v.setUint32(14,e.crc,true);v.setUint32(18,e.d.length,true);v.setUint32(22,e.us,true);v.setUint16(26,n.length,true);h.set(n,30);const c=new Uint8Array(46+n.length),w=new DataView(c.buffer);w.setUint32(0,0x02014b50,true);w.setUint16(4,0x031e,true);c.set(h.subarray(4,30),6);w.setUint32(38,e.x,true);w.setUint32(42,o,true);c.set(n,46);P.push(h,e.d);C.push(c);o+=h.length+e.d.length}const s=C.reduce((a,c)=>a+c.length,0),z=new Uint8Array(22),y=new DataView(z.buffer);y.setUint32(0,0x06054b50,true);y.setUint16(8,L.length,true);y.setUint16(10,L.length,true);y.setUint32(12,s,true);y.setUint32(16,o,true);return new Blob([...P,...C,z],{type:'application/zip'})}
/* all of them stand together in every list, and everybody sees what they are (Dr. B, December 31, 2026) */
const named=(t,fx)=>(fx?'Csound FX - ':'Csound - ')+String(t).replace(/^Csound( FX)? - /,'');
const code=s=>{let h=2166136261;for(const c of E.encode(s))h=Math.imul(h^c,16777619)>>>0;const A='ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';let r='';for(let i=0;i<4;i++){r+=A[h%62];h=Math.floor(h/62)}return r},clean=t=>flat(t).replace(/[^\p{L}\p{N} ._-]+/gu,' ').replace(/\s+/g,' ').trim().replace(/^\.+/,'')||'Instrument';
const base=()=>new URL('../plugin',location.href).href,line=()=>`curl -fsSL ${base()}/install.sh | bash -s ${base()}`,fname=(t,app)=>`${clean(t)} DrB ${app?'app':'plugin'}`;
/* the icon for the Finder and the Dock. Without it, the instrument still works */
const badge=async o=>{try{return typeof ICON==='undefined'?null:await ICON.icns(await ICON.draw(o))}catch(e){console.warn(e);return null}};
async function pack(o,kinds,say=()=>{}){say('The instrument is being prepared.');const F=await files(o),fx=o.data.fx,T=named(clean(o.title),fx),app=kinds.includes('app'),dir=fname(T,app)+'/',L=[];
 const IC=await badge({id:o.id,title:o.title,csd:F['instrument.csd'],url:o.mp3});if(IC)L.push(await file(dir+'icon.icns',IC));L.push(await file(dir+'drb.txt',[`name\t${T}`,`id\tcom.richardboulanger.library.${o.id.replace(/[^\w-]|_/g,'-')}${fx?'-fx':''}`,`subtype\t${code(o.id+(fx?'-fx':''))}`,...(fx?['kind\tfx']:[]),`about\t${flat(o.title)}, by ${flat(o.by)||'an unknown author'}`,...kinds.map(k=>'make\t'+k)].join('\n')+'\n'),await file(dir+'READ ME FIRST.txt',README(T,flat(o.by),app,fx)));for(const f in F)L.push(await file(dir+'Instrument/'+f,F[f]));return write(L)}
/* an instrument that brings its own panel: F has instrument.csd, instrument.txt, panel.html and its sound files */
async function pack2(o,F,kinds){const T=named(clean(o.title)),app=kinds.includes('app'),dir=fname(T,app)+'/',L=[],IC=await badge({id:o.id,title:o.title,csd:F['instrument.csd'],...o.skin});if(IC)L.push(await file(dir+'icon.icns',IC));L.push(await file(dir+'drb.txt',[`name\t${T}`,`id\tcom.richardboulanger.library.${o.id}`,`subtype\t${code(o.id)}`,`about\t${flat(o.about)}`,...kinds.map(k=>'make\t'+k)].join('\n')+'\n'),await file(dir+'READ ME FIRST.txt',README(T,flat(o.by),app)));for(const f in F)L.push(await file(dir+'Instrument/'+f,F[f]));return write(L)}
const line2=b=>`curl -fsSL ${new URL(b,location.href).href}/install.sh | bash -s ${new URL(b,location.href).href}`;
/* which computer: each has its own line, and its own place to paste it. WIN: the plugins for Windows are tested and online */
const WIN=0,OS=/Windows/.test(navigator.userAgent)?'win':/Linux/.test(navigator.userAgent)&&!/Android/.test(navigator.userAgent)?'linux':'mac',abs=b=>new URL(b||'../plugin',location.href).href,ps=b=>`irm ${abs(b)}/install.ps1 | iex`,sh=b=>`curl -fsSL ${abs(b)}/install.sh | bash -s ${abs(b)}`;
/* the steps after an export: HTML, and the line to copy. o: name (HTML), app, fx, base, n (how many) */
const how=o=>{const L=OS==='win'?ps(o.base):sh(o.base),N=o.n>1?'them':'it',nm=o.n>1?'they all begin with the word Csound':`you find it as <b>${o.name}</b>`;
return OS==='win'?(WIN?{line:L,first:'Open the program PowerShell: press the Windows key, type PowerShell, and press Return. Paste this line with a right click, and press Return.',then:`${o.app?'The apps are only for the Mac, so you get a plugin (VST3). ':''}Then start your music program again: ${nm}. Ableton Live looks for VST3 plugins in one folder of your choice, and the last lines in PowerShell tell you which one to give it.`}:{line:'',first:'The plugins for Windows are being tested at the moment. Keep this download: you will be able to install '+N+' with one line, on this page.',then:''}):OS==='linux'?{line:L,first:'Open a terminal, paste this line, and press Return.',then:`${o.app?'The apps are only for the Mac, so you get a plugin (VST3). ':''}Then start your music program again, for example Reaper, Bitwig or Ardour: ${nm}, among the VST3 plugins.`}:{line:L,first:'Open the program Terminal on your Mac, paste this line, and press Return.',then:''}};
const README=(t,by,app,fx)=>`${t}${by?', by '+by:''}
Made with Dr.B's Csound Instrument Library, csound-tutorials.netlify.app

INSTALL IT ON YOUR MAC (one minute)

1. Leave this download in your Downloads folder.
2. Open the program Terminal (press Command and Space, type Terminal, press Return).
3. Copy the next line, paste it into Terminal, and press Return:

${line()}

If your Mac asks whether Terminal may open your Downloads folder, choose Allow.

${app?'The app goes to your Applications folder and opens at once. It has its audio and MIDI settings in the first menu.':'The Audio Unit goes to your Library folder, Audio/Plug-Ins/Components (Logic, GarageBand, MainStage, Live, Reaper).\nThe VST3 goes to your Library folder, Audio/Plug-Ins/VST3/Csound (Live, Reaper, Cubase, Bitwig, Studio One).\nThen start your music program again. In Live, turn on Audio Units and VST3 in Settings, Plug-Ins, and press Rescan.\n\nWHERE IS IT?\nIt is called: '+t+'\nAll plugins from this Library begin with the word Csound, so they stand together in every list.\nLive: Plug-Ins, then Audio Units or VST3, then Csound. Logic: Csound in the list of the makers.'+(fx?'\n\nThis is an effect. Put it on an audio track, on a return track or behind an instrument.\nReaper: press FX on the track. Logic: Audio FX, Audio Units, Csound. Audacity: open Plugin Manager in the menu Effect or Tools, turn it on, and choose it for the track.':'')}

ON LINUX

The same line works in a terminal. You get a VST3 plugin in the folder .vst3/Csound of your home, for Reaper, Bitwig, Ardour and others.
${WIN?`
ON WINDOWS

Open PowerShell (press the Windows key, type PowerShell, press Return), paste this line with a right click, and press Return:

${ps()}

You get a VST3 plugin. In Ableton Live, open Settings, Plug-Ins, and give Live the folder that the last lines name.
`:''}
WHAT THE LINE DOES

It takes the newest instrument from your Downloads folder, gets the plugin shell with Csound inside from the site of the Library, puts the instrument into it, and signs it on your own Mac with an ad hoc signature. That costs nothing and needs no Apple account.

THE SIGNATURE BY HAND

If your Mac ever refuses the ${app?'app':'plugin'}, type these two lines, with the path of the file:

xattr -cr ${app?`/Applications/"${t}.app"`:`~/Library/Audio/Plug-Ins/Components/"${t}.component"`}
codesign --force --deep --sign - ${app?`/Applications/"${t}.app"`:`~/Library/Audio/Plug-Ins/Components/"${t}.component"`}

GIVE IT TO A FRIEND

Send this download, not the finished ${app?'app':'plugin'}. Your friend puts it into the Downloads folder and does the same three steps.

THE LICENSES

The ${app?'app':'plugin'} has Csound and libsndfile inside. Both are free software under the LGPL 2.1. The source and the steps to build it again are at github.com/csounder/csound-tutorials, in the folders plugin-shell and plugin-shell-pc. The instrument belongs to its author.
VST is a trademark of Steinberg Media Technologies GmbH.
`;
return{OS,WIN,how,zip:async L=>write(await Promise.all(L.map(([n,b])=>file(n,b)))),files,pack,pack2,clean,named,line,line2,fname}})();
