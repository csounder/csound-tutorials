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
