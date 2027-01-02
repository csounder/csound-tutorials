/* How a beat is made, and how it grows. Only numbers, no sound. Dr.B & Dr.C, January 2027 */
import{rnd,r3,clamp}from'./core.js';
export const V=['k','s','c','h','o','t','u','p'],VN={k:'Kick',s:'Snare',c:'Clap',h:'Closed hat',o:'Open hat',t:'Low hand drum',u:'High hand drum',p:'Percussion',b:'Bass'};
const P=s=>[...s.replace(/ /g,'')].map(c=>({'.':0,o:1,x:2,X:3}[c]));
/* name, tempo, swing, patterns in the order of V, kit, arc, bass, feel */
export const STYLE={
house:['House',124,.12,['X...X...X...X...','................','....X.......X...','x.o.x.o.x.o.x.oo','..X...X...X...X.','..........o.....','......o.......o.','...x......x..x..'],'909','techno','off','even'],
techno:['Techno',132,0,['X...X...X...X...','................','............x...','x.xox.xox.xox.xo','..x...x...x...x.','...x......x.....','......x......x..','.x....x....x....'],'909','techno','kick','even'],
trance:['Trance',138,0,['X...X...X...X...','....x.......x...','....X.......X...','xoxoxoxoxoxoxoxo','..X...X...X...X.','................','..............o.','...x..x..x..x...'],'909','trance','off','push'],
hip:['Hip-hop',90,.45,['X......x.xX.....','....X..o.o..X...','................','x.x.x.x.x.x.x.xo','......o.......x.','................','...............o','..........x.....'],'dust','song','kick','late'],
trap:['Trap',140,0,['X.....X...x.....','........X.......','........X......o','x.x.xxx.x.x.xoxo','..............x.','............x...','..........x.....','...x.......x....'],'808','song','kick','even'],
pop:['Pop and rock',116,.08,['X......xX.......','....X.......X...','............o...','X.x.X.x.X.x.X.x.','..............x.','................','................','x...x...x...x...'],'dust','song','kick','even'],
dnb:['Drum and bass',174,.05,['X.........X.....','....X..o.o..X..o','................','x.x.x.x.x.x.x.x.','......x.......x.','................','...........x....','...o......o.....'],'dust','trance','kick','push'],
electro:['Electro',118,0,['X.....X...X.....','....X.......X...','....x.......x..o','x.xxx.xxx.xxx.xx','..........x.....','.......x........','.........x......','X..x..x.X..x..x.'],'808','techno','kick','even'],
carib:['Three, three, two',98,.05,['X.......X.......','...x..x....x..x.','................','x.x.x.x.x.x.x.x.','................','...x..x....x..x.','..............x.','X..x..x.X..x..x.'],'808','song','kick','late'],
dice:['Only dice',118,0,['................','................','................','................','................','................','................','................'],'new','river','none','even']};
export const pat=k=>STYLE[k][3].map(P);
/* name, bars, who plays (b = bass), r = a roll that gets faster, f = the filter closes, q = it opens */
const ALL='kschotupb';
export const ARC={
loop:['Only one loop',[['The loop',16,ALL,'']]],
river:['A river: it changes all the time, and has no parts',[['The river',32,ALL,'']]],
techno:['One after the other: a layer comes in, and another one',[['Kick',4,'k',''],['Hats come in',4,'kh',''],['The clap',4,'khc',''],['The bass',4,'khcb',''],['Everybody',8,ALL,''],['Without the kick',4,'hotup','f'],['Everybody again',8,ALL,'']]],
trance:['Breakdown, build-up, drop',[['Kick and hats',4,'kh',''],['The bass',4,'khob',''],['Full',8,ALL,''],['Breakdown',4,'pub','q'],['Build-up',4,'chp','rf'],['The drop',8,ALL,''],['Going home',4,'khp','']]],
song:['A song: verse, chorus, bridge',[['Intro',2,'h',''],['Verse',8,'kshb',''],['Chorus',8,ALL,''],['Verse',4,'kshpb',''],['Chorus',8,ALL,''],['Bridge',4,'tup',''],['Last chorus',8,ALL,'r']]],
masses:['Masses: parts of 3, 5, 8, 5 and 3 bars',[['Metal alone',3,'hop',''],['Skins against metal',5,'khtu',''],['All of them',8,ALL,''],['Wood and a siren',5,'scp',''],['What is left',3,'ko','']]],
mix:['Eight rooms by chance',[['First room',2,'kcp',''],['Second room',3,'hso',''],['Almost nothing',1,'u',''],['Fourth room',5,'ksctup',''],['Fifth room',1,'op',''],['Sixth room',3,'schtu',''],['Silence, nearly',2,'k',''],['Last room',4,ALL,'']]]};
export const WAY={none:['Nothing changes','A loop, as it is. Sometimes this is right.'],move:['One hit moves','Somewhere, one hit goes one step to the left or to the right. Nobody notices, and after two minutes it is another beat.'],die:['A die for every step','Each step asks a die whether it may sound. Strong steps nearly always win. Micah Frank’s Beatfox works with dice, too.'],turn:['A wheel turns','One drum turns its whole pattern by one step. The others stay.'],grow:['It fills up','Each bar gets one more small hit, until it is full. Then it empties again.'],even:['As evenly as possible','One drum spreads its hits over the bar as evenly as it can, and then tries it with one more or one less.']};
export const TIME={grid:['On the grid','Sixteen equal steps in a bar.'],rubber:['Rubber time','The tempo swells and sinks like breath.'],own:['Everybody has an own tempo','Seven drums, seven speeds. They meet only where a part begins.'],gold:['Golden gaps','The gaps between the hits grow and shrink in the numbers of Fibonacci.'],chance:['By chance','Each hit falls somewhere in its part. Only the number of hits is known.']};
export const FEEL={even:['Straight',{}],late:['Laid back: the snare is late',{s:.018,c:.015,h:.006,p:.01,t:.008}],push:['Pushing: the hats are early',{h:-.008,o:-.006,s:-.004}],drunk:['Drunk: the kick wanders, too',{k:.014,s:.026,h:-.006,p:.02}]};
const euclid=(n,N=16,r=0)=>Array.from({length:N},(_,i)=>((((i+r)%N)*n)%N)<n?2:0),WEAK=[3,7,11,15,1,5,9,13,2,6,10,14,8,4,12,0];
export const sections=S=>{let b=0;return ARC[S.arc][1].map(([n,l,on,f])=>{l*=S.long;const o={n,b,l,on,f};b+=l;return o})};
/* the whole track: hits, and for every bar the pattern that was played */
export function track(S){const r=rnd(S.seed+1),h=rnd(S.seed+77),st=60/S.bpm/4,SC=sections(S),H=[],BARS=[],drift={};let cur=S.pat.map(x=>[...x]),n=0;const E=S.evo,hum=S.hum;
 const push=(v,t,vel,d=.5,x={})=>{H.push({id:n++,v,t,vel,d,...x})};let fillTo=-1;
 for(const sec of SC){const t0=sec.b*16*st,T=sec.l*16*st;for(let i=0;i<sec.l;i++){const bar=sec.b+i;
  if(S.home&&bar%S.home===0)cur=S.pat.map(x=>[...x]);else if(bar&&S.way!=='none')for(let m=0,M=E*3+r()*E*2;m<Math.round(M);m++)mutate(cur,S,r,bar);
  let now=cur.map(x=>[...x]);if(S.way==='die')now=now.map((row,v)=>row.map((x,j)=>{const w=j%4===0?1:j%2===0?.75:.5;if(x===3)return r()<1-E*.12?3:0;if(x)return r()<1-E*.55*(1.2-w)?x:0;return r()<S.dens[v]*E*(1.25-w)*.5?1+(r()<.35):0}));if(S.style==='dice'||S.allDice)now=now.map((row,v)=>row.map((x,j)=>r()<S.dens[v]*(j%4===0?1.15:.9)?(r()<.3?3:2):0));
  const last=i===sec.l-1,fill=(last||(bar+1)%4===0)&&r()<S.fill&&!/r/.test(sec.f);BARS.push({bar,now,sec,fill});
  for(let v=0;v<8;v++){const k=V[v];if(!sec.on.includes(k)||S.mute[v])continue;for(let j=0;j<16;j++){let x=now[v][j];if(fill&&j>=12&&(v===1||v===2))x=0;if(!x)continue;
   const base=bar*16*st+j*st,acc=j%4===0?1:j%2===0?.9:.8;drift[k]=(drift[k]||0)*.82+(h()-.5)*.0115*hum;let t=base+(j%2?S.swing*st*.667:0)+(FEEL[S.feel][1][k]||0)*(S.feel==='drunk'&&k==='k'?(h()-.5)*2.4:1)+drift[k]+(h()-.5)*.007*hum,vel=[0,.38,.72,1][x]*(1-hum*.25+hum*.25*acc)*(1+(h()-.5)*.36*hum);
   if((k==='h'||k==='p')&&x<3&&r()<S.roll*.4){const q=r()<.6?2:r()<.6?3:4;for(let z=0;z<q;z++)push(k,t+z*st/q,vel*(.55+.45*(z+1)/q),st/q,{j,bar});continue}push(k,Math.max(0,t),clamp(vel,.05,1.15),k==='o'?st*3.6:.5,{j,bar})}}
  if(fill){const K=r()<.5?['s','s','s','s']:['u','u','t','t'];for(let j=0;j<4;j++){const q=r()<.35?2:1;for(let z=0;z<q;z++)push(K[j],(bar*16+12+j+z/q)*st+(h()-.5)*.01*hum,.5+.14*j,.4,{j:12+j,bar,fl:1})}}
  if(/r/.test(sec.f)&&i>=sec.l-Math.min(4,sec.l)){const q=i-(sec.l-Math.min(4,sec.l)),m=[4,8,16,32][Math.min(3,q+(4-Math.min(4,sec.l)))];for(let z=0;z<m;z++)push('s',(bar*16+z*16/m)*st,.3+.5*((q+z/m)/4),.3,{j:Math.floor(z*16/m),bar,fl:1})}
  /* the bass listens to the kick drum */
  if(S.bass!=='none'&&sec.on.includes('b')&&!S.mute[8]){const R=[0,0,3,-2][Math.floor(bar/2)%4],kk=now[0];for(let j=0;j<16;j++){const z=S.bass==='kick'?kk[j]:S.bass==='off'?(j%4===2?2:j%4===3?1:0):(j%2===0?2:0);if(!z)continue;let L=1;while(L<4&&j+L<16&&!(S.bass==='kick'?kk[j+L]:(S.bass==='off'?(j+L)%4>1:(j+L)%2===0)))L++;const q=r()<.15?7:r()<.1?12:0;push('b',(bar*16+j)*st+(j%2?S.swing*st*.667:0),.55+.15*z,L*st*.85,{j,bar,key:S.root+R+q})}}}
  if(/[fq]/.test(sec.f))H.push({id:n++,v:'flt',t:t0,d:T,f:/f/.test(sec.f)?[20,620,18000,18000]:[20,20,700,18000]},{id:n++,v:'flt',t:t0+T,d:.05,f:[/f/.test(sec.f)?620:20,20,18000,18000]})}
 const len=SC.at(-1).b*16*st+SC.at(-1).l*16*st;if(S.time!=='grid')warp(S,H,SC,st,len);
 return{H:H.sort((a,b)=>a.t-b.t),BARS,SC,len,st}}
function mutate(c,S,r){const vs=[1,2,3,4,5,6,7,7,6,5,3,0].filter(v=>!S.mute[v]&&(v||r()<.25)),v=vs[Math.floor(r()*vs.length)],row=c[v],on=row.map((x,j)=>x?j:-1).filter(j=>j>=0),free=j=>!(S.anchor&&((v===0&&j===0)||((v===1||v===2)&&(j===4||j===12||j===8)&&row[j]===3)));
 if(S.way==='move'){const l=on.filter(free);if(!l.length)return;const j=l[Math.floor(r()*l.length)],q=(j+(r()<.5?15:1))%16;if(!row[q]){row[q]=row[j];row[j]=0}}
 else if(S.way==='turn'){if(v===0&&S.anchor)return;const l=r()<.5?[...row.slice(1),row[0]]:[row[15],...row.slice(0,15)];for(let j=0;j<16;j++)row[j]=l[j]}
 else if(S.way==='grow'){const n=c.slice(1).flat().filter(Boolean).length;if(n<52){const j=WEAK.find(j=>!row[j]&&r()<.7);if(j!=null)row[j]=1+(r()<.3)}else for(let q=1;q<8;q++)for(let j=0;j<16;j++)if(c[q][j]===1)c[q][j]=0}
 else if(S.way==='even'){if(v<3&&S.anchor)return;const k=clamp(on.length+(r()<.5?-1:1),1,13),l=euclid(k,16,Math.floor(r()*16));for(let j=0;j<16;j++)row[j]=l[j]}}
/* the same hits, in another kind of time */
function warp(S,H,SC,st,len){const r=rnd(S.seed+5),RT=[1,.8,1.25,.875,1.143,.667,1.333,.9,1];for(const sec of SC){const a=sec.b*16*st,T=sec.l*16*st,L=H.filter(h=>h.v!=='flt'&&h.t>=a-.05&&h.t<a+T-.05);if(S.time==='rubber')L.forEach(h=>{const u=(h.t-a)/T;h.t=a+T*clamp(u+.09*Math.sin(u*Math.PI*4)+.05*Math.sin(u*Math.PI*10),0,.995)});else if(S.time==='chance')L.forEach(h=>h.t=a+r()*T*.98);else for(const v of[...new Set(L.map(h=>h.v))]){const l=L.filter(h=>h.v===v).sort((x,y)=>x.t-y.t),i=Math.max(0,V.indexOf(v));if(S.time==='own')l.forEach(h=>{const q=(h.t-a)*RT[i];h.t=a+q%T;h.t=Math.min(h.t,a+T*.99)});else{const F=[1,1,2,3,5,8,5,3,2,1],g=l.map((_,j)=>F[(j+i*3)%F.length]),s=g.reduce((x,y)=>x+y,0)||1;let c=r()*.03*T;l.forEach((h,j)=>{h.t=a+c;c+=g[j]/s*T*.95})}}}H.forEach(h=>{h.t=Math.max(0,h.t)})}
