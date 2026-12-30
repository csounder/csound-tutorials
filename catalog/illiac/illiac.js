/* Csound Illiac Suite: a string quartet out of random numbers and rules. After Lejaren Hiller and Leonard Isaacson, 1956. Dr.B & Dr.C, December 30, 2026 */
import{$,$$,clamp,r3,mm,say,es,nm,NM,dl,system,CSD,canvas,OUT}from'./core.js';import{sheet}from'./sheet.js';import{xml,sound}from'./engrave.js';import{midi}from'./voice.js';import{render}from'./space.js';import*as I from'./rules.js';
const GM='sf_GMbank.sf2',Q4={str:['String quartet',[40,40,41,42],[1.02,1.02,1.1,.98]],sec:['String orchestra',[48,48,48,48],[.9,.9,.9,.95]],wood:['Flute, oboe, clarinet, bassoon',[73,68,71,70],[.85,.67,.99,1.38]],sax:['Four saxophones',[64,65,66,67],[.95,1.27,1.8,1.66]],brass:['Two trumpets, horn, trombone',[56,56,60,57],[1.22,1.22,.73,1.62]],voc:['Four voices',[52,52,52,52],[1.29,1.29,1.29,1.29]],pno:['Piano',[0,0,0,0],[1.3,1.3,1.3,1.3]],hps:['Harpsichord',[6,6,6,6],[2.5,2.5,2.5,2.5]]};
const NAME=['','Learning to Walk','Out of Chaos','Everything a Bow Can Do','Loaded Dice'],SH2={mv:'this interval is not allowed',rep:'the same tone too often',two:'two leaps in the same direction',turn:'it must turn back after the leap',oct:'too far away for one phrase',ends:'this is not home',ha:'these two do not sound together',six:'a fourth above the bass',full:'the chord is not complete',cross:'the voices cross',par:'parallel fifths or octaves',hid:'a jump into a fifth or octave',same:'everybody in the same direction',cad:'no B that leads up to C',step:'the step is too large, or there is none',trit:'after a tritone, one semitone back',octs:'an octave with another voice'};
const E0=()=>({1:{n:9,bpm:104},2:{n:9,bpm:92,rev:0},3:{bars:30,mat:'all',row:'',hold:6,dens:.5,tech:1,dyn:1,aba:1,bpm:126},4:{bars:32,a:1,b:1,own:null,plan:'all',coda:1,bpm:76}});
const fresh=()=>({il:1,title:'',by:'',room:.3,vol:1.3,ex:1,z:{1:21,2:7,3:12,4:5},q:'str',R:{...I.ALL},mv:[...I.MV],ha:[...I.HA],tries:50,e:E0()});let X=null,P={},sel=null;const BX=[];
const cfg=(S,x)=>({...S.e[x],R:S.R,mv:S.mv,ha:S.ha,tries:S.tries}),make=x=>{const S=X.S,p=I.EX[x](cfg(S,x),S.z[x]);const own=S.title.trim();return{...p,cl:['G','G','C','F'],fifths:0,mode:'none',t:own?(x===S.ex?own:`${own}, ${NAME[x]}`):NAME[x],by:S.by.trim()||'a computer, and you',pre:''}};
const piece=()=>P=make(X.S.ex);
/* ---- Csound ---- */
const ORC=`giGM   sfload "${GM}"                ; 128 instruments
gindx  = 0
while gindx < 128 do
 gip   sfpreset gindx, 0, giGM, gindx
 gindx = gindx+1
od

instr 47                             ; a player. p4 key, p5 loudness, p6 left and right, p7 instrument, p8 how it is played, p9 slide to this key, p10 level
iprog  = p7
if p8 == 1 || p8 == 6 then
iprog  = 45                          ; plucked
elseif p8 == 2 then
iprog  = 44                          ; tremolo
endif
ikey   = (p8 == 9 ? p4+12 : p4)      ; a harmonic sounds an octave higher
kfr    init 1
if p8 == 8 then
kfr    expseg 1, p3*.4, 1, p3*.55, semitone(p9-p4), .1, semitone(p9-p4)
endif
if p8 == 5 || p8 == 7 then           ; wood: a short noise in a resonator
ahit   rand 1
ahit   = ahit*expon(1, .03, .001)*(linseg:a(1, .03, 1, .001, 0))
ifq    = (p8 == 5 ? cpsmidinn(p4) : 170+(p4 % 12)*23)
a1     reson ahit, ifq, ifq*(p8 == 5 ? .02 : .12), 2
a2     reson ahit, ifq*2.7, ifq*.3, 2
asig   = (a1+a2*.4)*p5*(p8 == 5 ? 1.3 : 1.9)
else
aL, aR sfplay3 int(35+80*p5), int(ikey), 1, kfr, iprog
aenv   linsegr 0, (p8 == 1 || p8 == 6 ? .003 : .025), 1, max(p3-.05, .01), 1, .16, 0
asig   = (aL+aR)/65536*aenv*p5*p10*4
if p8 == 3 then                      ; near the bridge
ahi    butterhp asig, 2200
alo    butterhp asig, 500
asig   = alo*.35+ahi*2.6
elseif p8 == 4 || p8 == 10 then      ; over the fingerboard, or with a mute
asig   butterlp asig, (p8 == 4 ? 950 : 1500)
asig   = asig*1.25
elseif p8 == 9 then
asig   butterlp asig, cpsmidinn(ikey)*2.2
asig   = asig*.8
elseif p8 == 6 then                  ; the string hits the wood
ahit   rand .5*p5
ahit   = ahit*expseg:a(1, .012, .001, 1, .001)
ahit   butterbp ahit, 1900, 1800
asig   = asig*1.3+ahit
endif
endif
${OUT('p6')}
endin`;
let gm=null;const bank=()=>gm||=fetch('../samples/'+GM).then(r=>{if(!r.ok)throw Error('The instruments could not be loaded.');return r.arrayBuffer()}).then(b=>new Uint8Array(b)).catch(e=>{gm=null;throw e});
const PAN=[.22,.4,.62,.8],rowN=(n,at,k=0)=>{const S=X.S,q=Q4[S.q],e=n.e||{},tk=['str','sec'].includes(S.q)?e.tk||0:e.tk===8?8:0,z=clamp(e.z??n.dy??.6,.1,1)*.56;return`i 47 ${r3(at)} ${r3(Math.max(.06,n.d-k))} ${n.k} ${r3(z)} ${PAN[n.st]} ${q[1][n.st]} ${tk} ${tk===8?e.to??n.k:n.k} ${tk===1||tk===6?1.32:tk===2?1.46:q[2][n.st]}`};
const evs=(N,pre='')=>N.map((n,i)=>({id:pre+i,s:n.s,d:n.d+.1,n,row:(a,c)=>rowN(n,a,c||0)}));
const SH=sheet({X:()=>X,Q:piece,inst:()=>[],size:()=>38,foot:'Dr.B\u2019s Csound Instrument Library',click:n=>why(n),after:S=>{for(const n of S.n)if(n.e.tk!==1&&n.e.tk!==5&&n.d>.3)n.d+=.03},done:()=>{stats();X&&X.done()}});
const A={key:'drb-illiac',ext:'il',name:'my-quartet',film:'Csound Illiac Suite',empty:'There is no quartet yet.',nums:[47],room:[.86,8200],w:1800,h:1000,fresh,events:()=>evs(SH.S.n),end:SH.end,live:()=>ORC,files:async()=>[[GM,(await bank()).slice()]],draw:SH.draw,paint:SH.paint,
 csd(){const S=X.S;return CSD(S,{what:`Made with the Csound Illiac Suite, experiment ${S.ex}`,room:A.room,extra:`; ${P.st.all} tones drawn, ${P.st.out} thrown away, number ${S.z[S.ex]}\n`,orc:ORC,score:score(SH.S.n,0)+`\n\ni 90 0 ${(A.end()+3).toFixed(2)}   ; the room`})},
 stems:()=>({names:['first violin','second violin','viola','cello'],tag:l=>[.22,.4,.62,.8].indexOf(+l.trim().split(/\s+/)[6])})};
const score=(N,t)=>[0,1,2,3].map(v=>`; ---- ${I.VN[v]}\n`+N.filter(n=>n.st===v).map(n=>rowN(n,n.s+t)).join('\n')).join('\n\n');
/* ---- what the machine did ---- */
const num=x=>x.toLocaleString('en-US'),stats=()=>{if(!P.st)return;const s=P.st,x=X.S.ex,kept=SH.S.n.length;$('#n').textContent=`${kept} tones, ${mm(SH.S.len)}`;$('#s-t').innerHTML=x===4?`The dice fell <b>${num(s.all)}</b> times. Nothing was thrown away: in this experiment, no rule says no. The dice themselves have been changed.`:s.out?`The machine drew <b>${num(s.all)}</b> tones, and threw away <b>${num(s.out)}</b>. ${s.back?`It lost its way ${num(s.back)} ${s.back===1?'time':'times'}, and had to go back.`:''}${s.br?` <b>${s.br}</b> ${s.br===1?'time':'times'} there was no way out at all, and it broke a rule.`:''}`:'Nothing was thrown away. Nobody asked for anything.';
 const l=x===4?P.cnt.map((c,i)=>[I.IV[i],c]):Object.entries(s.no).sort((a,b)=>b[1]-a[1]).map(([k,c])=>[SH2[k],c]),m=Math.max(1,...l.map(q=>q[1]));$('#s-l').innerHTML=l.map(([t,c])=>`<li><span>${t}</span><i style="width:${(c/m*100).toFixed(1)}%"></i><b>${num(c)}</b></li>`).join('');$('#s-h').textContent=x===4?'How often each interval came':'Why it said no'};
function why(n){const g=n.e.lg;sel=n;const b=$('#why');b.hidden=false;let t='';if(g.coda)t='Here nobody rolled the dice. This is the ending.';else if(g.iv!=null)t=`The dice said: <b>${I.IV[g.iv]}</b>, counted from ${nm(g.from)}, which is ${g.home?'home':'the tone before'}. So it became ${nm(n.k)}.`;else if(g.M==='row')t='This tone did not come from the dice. It was next in the row.';else if(!g.T.length)t='The first tone that the machine drew was good. It was kept at once.';else{const L=g.T.slice(-14);t=`Before ${nm(n.k)}, the machine drew <b>${g.T.length}</b> other ${g.T.length===1?'tone':'tones'}, and threw ${g.T.length===1?'it':'them'} away:</p><ol>${g.T.length>14?`<li>${g.T.length-14} more</li>`:''}${L.map(([k,w])=>`<li><b>${nm(k)}</b>: ${SH2[w]}</li>`).join('')}</ol><p>Then it drew <b>${nm(n.k)}</b>. ${g.br?`This one breaks a rule, too (${SH2[g.br]}), but there was no way out.`:'Nobody objected.'}`}$('#why-t').innerHTML=`<p>${t}</p>`;$('#why-h').textContent=`${nm(n.k)}, ${I.VN[n.st]}`}
/* ---- slow motion: one hears and sees how it searches ---- */
let SL=null;const C2=canvas($('#slow'),()=>slowDraw()),CO=['#ffd21f','#ff8f7a','#5fe0a0','#7cc0ff'];
async function slow(){if(X.play)X.halt();const N=[...SH.S.n].sort((a,b)=>a.s-b.s||b.st-a.st);let i=sel?N.findIndex(n=>n.s===sel.s&&n.st===sel.st):N.findIndex(n=>n.s>=X.head-.01);if(i<0)i=0;const L=[],t0=N[i].s;let t=.2;const rows=[];for(const n of N.slice(i,i+30)){const T=(n.e.lg?.T||[]).slice(-7),m=(n.e.lg?.T||[]).length;L.push({n,T,m,t,a:t+T.length*.19});for(const[k]of T){rows.push(`i 47 ${r3(t)} .1 ${k} .2 .5 45 1 ${k} 1.2`);t+=.19}rows.push(rowN({...n,d:.55},t));t+=.42;if(t>45)break}for(const o of L){o.ch=L.filter(q=>q.n.s===o.n.s)}rows.push('');$('#slow').scrollIntoView({block:'nearest',behavior:'smooth'});await X.hear(rows.join('\n'),'');SL={L,at:performance.now()+330,end:t+.8,cols:[...new Set(L.map(o=>o.n.s))]};cancelAnimationFrame(slow.r);const f=()=>{slowDraw();if(SL&&performance.now()-SL.at<SL.end*1000)slow.r=requestAnimationFrame(f)};f()}
function slowDraw(){const{g,w,h}=C2;if(!w)return;g.fillStyle='#14162a';g.fillRect(0,0,w,h);const y=k=>h-26-(k-38)/(86-38)*(h-90);g.strokeStyle='#ffffff14';g.lineWidth=1;for(let k=48;k<=84;k+=12){g.beginPath();g.moveTo(0,y(k));g.lineTo(w,y(k));g.stroke();g.fillStyle='#ffffff66';g.font='600 12px Archivo,Arial';g.fillText('C'+(k/12-1),6,y(k)-4)}g.textAlign='left';if(!SL){g.fillStyle='#fffdf6cc';g.font='600 17px Archivo,Arial';g.fillText('Press “Watch it search”.',40,34);return}const t=(performance.now()-SL.at)/1000,cw=Math.min(84,(w-90)/Math.max(6,SL.cols.length));let msg='',mc='#fffdf6';for(const o of SL.L){if(t<o.t)break;const x=60+SL.cols.indexOf(o.n.s)*cw,c=CO[o.n.st];o.T.forEach(([k,no],j)=>{const s=o.t+j*.19;if(t<s)return;const age=t-s;if(age<.19||t<o.a){g.globalAlpha=age<.19?1:.35;g.strokeStyle='#ff5a4a';g.lineWidth=2.5;g.beginPath();g.arc(x,y(k),7,0,7);g.moveTo(x-9,y(k)-9);g.lineTo(x+9,y(k)+9);g.stroke();g.globalAlpha=1;if(age<.19){msg=`${nm(k)}? No: ${SH2[no]}.`;mc='#ff9a8d'}}});if(t>=o.a){const fr=Math.max(0,1-(t-o.a)*2);g.fillStyle=c;g.beginPath();g.ellipse(x,y(o.n.k),9+fr*5,7+fr*4,-.3,0,7);g.fill();if(t-o.a<.42){msg=`${nm(o.n.k)}, ${I.VN[o.n.st]}: yes.${o.m>7?` After ${o.m} others.`:''}`;mc=c}}}g.fillStyle=mc;g.font=`700 ${w<560?16:21}px Archivo,Arial`;g.fillText(msg,40,34)}
/* ---- the desk ---- */
const again=async()=>{sel=null;$('#why').hidden=true;const p=X.play?X.now():null;await SH.refresh();if(p!=null)X.start(p<A.end()-1?p:0)},ch=f=>{X.keep();f();return again()};
A.show=()=>{const S=X.S,x=S.ex,e=S.e[x];$$('#pre [data-p]').forEach(b=>b.setAttribute('aria-pressed',+b.dataset.p===x));$$('[data-x]').forEach(d=>d.hidden=!d.dataset.x.includes(x));$('#qq').innerHTML=Object.entries(Q4).map(([k,q])=>`<option value="${k}"${k===S.q?' selected':''}>${q[0]}</option>`).join('');$('#bpm').value=e.bpm;if(e.n!=null)$('#ln').value=e.n;for(const k of['bars','hold','dens','a','b'])if(e[k]!=null)$('#'+k).value=e[k];for(const k of['rev','tech','dyn','aba','coda'])if(e[k]!=null)$('#'+k).checked=!!e[k];if(x===3){$('#mat').value=e.mat;$('#rowt').value=e.row}if(x===4){$('#plan').value=e.plan;$('#bars2').value=e.bars}$('#tries').value=S.tries;$('#seed').value=S.z[x];lab();
 $('#rules').innerHTML=['Melody','Harmony','Both together'].map(g=>`<div><h3>${g}</h3>${I.RL.filter(r=>r[1]===g).map(r=>`<label class="ck"><input type="checkbox" data-r="${r[0]}"${S.R[r[0]]?' checked':''}> ${r[2]}</label>`).join('')}</div>`).join('');for(const[i,k]of[['mvs','mv'],['has','ha']])$('#'+i).innerHTML=S[k].map((q,j)=>`<button type="button" data-j="${j}" aria-pressed="${!!q}">${k==='ha'&&!j?'octave':I.IV[j]}</button>`).join('');tabs();SH.refresh()};
const lab=()=>{const S=X.S,e=S.e[S.ex];$('#bpm-t').textContent=e.bpm;if(e.n!=null)$('#ln-t').textContent=`${e.n} ${S.ex===1?'tones':'chords'}`;if(e.bars!=null)for(const q of['bars-t','bars2-t'])$('#'+q).textContent=`${e.bars} measures`;if(e.hold)$('#hold-t').textContent=`${e.hold} measures`;$('#tries-t').textContent=S.tries};
/* the table of the dice */
const tabs=()=>{const e=X.S.e[4],w=I.tab(e.a,e.b,e.own),m=Math.max(1,...w);$('#tab').innerHTML=w.map((q,i)=>`<label>${I.IV[i]}<input type="range" data-w="${i}" min="0" max="26" step=".5" value="${Math.min(26,q)}" aria-label="${I.IV[i]}"><b>${Math.round(q/Math.max(1e-6,w.reduce((a,b)=>a+b,0))*100)} %</b></label>`).join('')};
$('#tab').oninput=()=>{const w=$$('#tab input').map(i=>+i.value),s=w.reduce((a,b)=>a+b,0)||1;$$('#tab b').forEach((b,i)=>b.textContent=Math.round(w[i]/s*100)+' %')};$('#tab').onchange=()=>{const w=$$('#tab input').map(i=>+i.value);if(!w.some(Boolean))w[0]=1;ch(()=>X.S.e[4].own=w)};$('#tab0').onclick=()=>ch(()=>{const e=X.S.e[4];e.own=null;e.a=e.b=1}).then(A.show);
$('#pre').onclick=e=>{const b=e.target.closest('[data-p]');if(!b)return;X.keep();if(X.play)X.halt(1);X.head=0;sel=null;$('#why').hidden=true;X.S.ex=+b.dataset.p;A.show();X.start(0)};let tm=0;
for(const k of['bpm','n','bars','hold','dens','a','b'])$(k==='n'?'#ln':'#'+k).oninput=()=>{const S=X.S;S.e[S.ex][k]=+$(k==='n'?'#ln':'#'+k).value;if(k==='a'||k==='b'){S.e[4].own=null;if(!S.e[4].a&&!S.e[4].b)S.e[4][k]=.1;tabs()}lab();clearTimeout(tm);tm=setTimeout(()=>{X.keep();again()},260)};
for(const k of['rev','tech','dyn','aba','coda'])$('#'+k).onchange=()=>ch(()=>X.S.e[X.S.ex][k]=$('#'+k).checked?1:0);$('#mat').onchange=()=>ch(()=>X.S.e[3].mat=$('#mat').value);$('#plan').onchange=()=>ch(()=>X.S.e[4].plan=$('#plan').value);$('#rowt').onchange=()=>ch(()=>X.S.e[3].row=$('#rowt').value.slice(0,60));$('#qq').onchange=()=>ch(()=>X.S.q=$('#qq').value);
$('#bars2').oninput=()=>{X.S.e[4].bars=+$('#bars2').value;lab();clearTimeout(tm);tm=setTimeout(()=>{X.keep();again()},260)};$('#tries').oninput=()=>{X.S.tries=+$('#tries').value;lab();clearTimeout(tm);tm=setTimeout(()=>{X.keep();again()},260)};$('#seed').onchange=()=>ch(()=>X.S.z[X.S.ex]=clamp(Math.round(+$('#seed').value)||1,1,99999));$('#z').onclick=async()=>{X.keep();const p=!!X.play;if(p)X.halt(1);X.head=0;X.S.z[X.S.ex]=1+Math.floor(Math.random()*9999);$('#seed').value=X.S.z[X.S.ex];await again();X.start(0)};
$('#rules').onchange=e=>{const k=e.target.dataset.r;if(k)ch(()=>X.S.R[k]=e.target.checked?1:0)};for(const[i,k]of[['mvs','mv'],['has','ha']])$('#'+i).onclick=e=>{const b=e.target.closest('[data-j]');if(!b)return;const j=+b.dataset.j,l=[...X.S[k]];l[j]=l[j]?0:1;if(!l.some(Boolean))return say('At least one interval must stay.',1);b.setAttribute('aria-pressed',!!l[j]);ch(()=>X.S[k]=l)};
const ST={old:[I.ALL,I.MV,I.HA],none:[{},Array(13).fill(1),Array(12).fill(1)],forth:[{mv:1,rep:1,ha:1,cross:1,ends:1},[0,1,1,0,0,1,0,1,0,0,0,0,1],[1,0,1,0,0,1,0,1,0,0,1,0]],wrong:[{mv:1,rep:1,ha:1},[0,0,0,1,1,1,1,1,1,1,1,1,1],[1,1,1,0,0,0,1,0,0,0,1,1]]};$('#styles').onclick=e=>{const b=e.target.closest('[data-s]');if(!b)return;const[R,m,h]=ST[b.dataset.s];ch(()=>{X.S.R={...R};X.S.mv=[...m];X.S.ha=[...h]}).then(()=>{A.show()})};
$('#sl').onclick=slow;$('#why-s').onclick=slow;$('#why-p').onclick=()=>{if(sel)X.hear(()=>SH.S.n.filter(n=>n.s<=sel.s+.01&&n.s+n.d>sel.s+.01).map(n=>rowN({...n,d:1.2},0)).join('\n'),'')};
/* the whole suite */
const suite=()=>{let t=0,o='',n=0;for(const x of[1,2,3,4]){const q=make(x),s=sound(xml(q),q);o+=`; ======== ${x}. ${NAME[x]}, from ${mm(t)}\n${score(s.n,t)}\n\n`;n+=s.n.length;t+=s.len+3.5}return{o,t,n}};const sCSD=()=>{const S=X.S,s=suite();return[CSD({...S,title:(S.title.trim()||'My Illiac Suite')},{what:'Made with the Csound Illiac Suite, all four experiments',room:A.room,orc:ORC,score:s.o+`i 90 0 ${(s.t+2).toFixed(2)}   ; the room`}),s]};
$('#su-c').onclick=async()=>{const[c,s]=sCSD(),{zip}=await import('./space.js');dl('my-illiac-suite.zip',zip([['my-illiac-suite.csd',new TextEncoder().encode(c)],[GM,(await bank()).slice()]]));say(`Saved: my-illiac-suite.zip, four movements, ${mm(s.t)}. Unpack it, and open the CSD.`)};$('#su-w').onclick=async()=>{const b=$('#su-w');b.disabled=true;if(X.play)X.halt();say('Csound plays the whole suite into a file. This takes a moment.');try{const[[,u]]=await render(sCSD()[0]);dl('my-illiac-suite.wav',u);say(`Saved: my-illiac-suite.wav, ${(u.length/1e6).toFixed(1)} MB.`)}catch(e){say(e.message||String(e),1)}b.disabled=false};
/* the small ILLIAC inside one CSD */
let au=null;$('#tiny').onclick=async()=>{const b=$('#tiny');if(au&&!au.paused){au.pause();b.textContent='Let it compose';return}b.disabled=true;if(X.play)X.halt();$('#tiny-s').textContent='Csound is composing.';try{const t=await(await fetch('illiac.csd')).text(),s=t.replace('seed 0','seed '+(1+Math.floor(Math.random()*1e6))).replace('i 1  0 .1 8','i 1  0 .1 4').replace('i 99 0 75','i 99 0 42'),q=await import('./space.js'),g=q.give;g(()=>[]);const[[,u]]=await render(s);g(()=>A.files(false));au?.pause();au=new Audio(URL.createObjectURL(new Blob([u],{type:'audio/wav'})));au.onended=()=>b.textContent='Let it compose';await au.play();$('#tiny-s').textContent='This has never existed before.';b.textContent='Stop'}catch(e){$('#tiny-s').textContent=e.message||String(e)}b.disabled=false};
X=system(A);const midi4=()=>{if(!X.some())return;dl(X.fn('.mid'),new Blob([midi(SH.S.n.map(n=>({s:n.s,d:n.d,key:n.k,loud:clamp(n.e.z??.6,.1,1),ch:n.st})),P.bpm)],{type:'audio/midi'}));say(`Saved: ${X.fn('.mid')}. The four players have the channels 1 to 4.`)};
self.IL={X,A,SH,why,slow,make,sCSD,get P(){return P},get SL(){return SL}};
(async()=>{SH.wire();$('#mid').onclick=midi4;await X.init();fetch('illiac.csd').then(r=>r.text()).then(t=>$('#tiny-c').textContent=t).catch(()=>{});self.IL.ok=1})();
