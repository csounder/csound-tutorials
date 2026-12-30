/* Sets that type themselves, for The Csound LiveCodist. Written with the library csound-live-code by Steven Yi. Music and program: Dr.B & Dr.C, December 30, 2026 */
const P1='instr P1\nendin\n';
/* a step: [beats to wait before it, what to do, the text, (the new text), a word about it] */
export const SETS={
four:{t:'Four on the Floor, Then Not',s:'a drum, a clap, a bass, and then the floor moves',bpm:122,go:`start("ReverbMixer")
set_tempo(122)
set_scale("min")
set_root(57)

${P1}`,l:[
[2,'add','hexplay("8", "BD", p3, in_scale(-1, 0), ampdbfs(-5))','','8 is 1000: one stroke at the beginning of each beat.'],
[16,'add','hexplay("2", "CHH", p3, in_scale(-1, 0), ampdbfs(-17))','','2 is 0010: the hi-hat, exactly between the beats.'],
[16,'add','hexplay("0808080c", "Clap", p3, in_scale(-1, 0), ampdbfs(-15))','','The clap on the second and the fourth beat. At the end of the second bar, c is 1100: two claps.'],
[16,'add','hexplay("a2b2", "Sub5", p3, in_scale(-2, 0), ampdbfs(-9))','','The bass. Four digits are one bar.'],
[16,'rep','in_scale(-2, 0)','in_scale(-2, xoscm(4, array(0, 0, 3, 4)))','Now the bass walks: a new tone in every bar.'],
[24,'add','hexplay("9228", "Plk", beats(1), in_scale(1, xoscb(3, array(0, 2, 4, 6, 7))), ampdbfs(-13))','','9228 is the son clave. The pitches go around in three beats, the rhythm in four. They meet again only after twelve.'],
[32,'rep','"8", "BD"','"9220", "BD"','And now the floor moves. The bass drum goes off the beat.'],
[16,'rep','"2", "CHH"','"f", "CHH"','f is 1111: all four sixteenths.'],
[16,'rep','"a2b2"','"d6b5"','A bass that never rests.'],
[24,'add','hexplay("8000800080008888", "Cowbell", p3, in_scale(-1, 0), ampdbfs(-24))','','Sixteen digits are four bars. The cowbell counts down.'],
[16,'rep','"9220", "BD"','"8", "BD"','Home again: four on the floor.'],
[32,'del','"BD"','','Take away what everybody holds on to.'],
[16,'del','"Clap"','',''],
[8,'del','"Sub5"','','Only the clave remains.'],
[12,'end','fade_out_mix(8)','','']]},
rain:{t:'Rain on Six Corners',s:'no drums, only chance, and a very long room',bpm:66,go:`start("ReverbMixer")
xchnset("Reverb.fb", .88)
xchnset("Reverb.cut", 6000)
xchnset("rvb.default", .5)
set_tempo(66)
set_scale("maj")
set_root(62)

${P1}`,l:[
[1,'add','hexplay("8000", "Organ2", measures(1.1), in_scale(-2, 0), ampdbfs(-19))','','One low tone in each bar. It is a little longer than the bar, so that there is no hole.'],
[16,'add','cause("Plk", 0, 4, in_scale(1, int(random(0, 9))), choose(.25)*ampdbfs(-15))','','Rain. On every sixteenth, a coin with four sides is thrown.'],
[20,'add','cause("Mode1", 0, 3, in_scale(2, int(random(0, 7))), choose(.08)*ampdbfs(-20))','','Now and then a glass.'],
[16,'rep','in_scale(-2, 0)','in_scale(-2, xoscm(4, array(0, 5, 3, 4)))','The ground begins to walk. The rain does not know it.'],
[24,'add','hexplay("80000000", "VoxHumana", measures(2), in_scale(0, xoscm(8, array(4, 2, 5, 6))), ampdbfs(-22))','','A voice, one tone in two bars.'],
[24,'rep','choose(.25)','choose(xlin(phsm(8), .1, .8))','The rain gets heavier, for eight bars.'],
[36,'rep','choose(xlin(phsm(8), .1, .8))','choose(.12)','It is nearly over.'],
[12,'del','"VoxHumana"','',''],
[8,'del','"Mode1"','',''],
[8,'del','"Organ2"','','Only some drops.'],
[12,'end','fade_out_mix(10)','','']]},
clave:{t:'Son, Rumba, and Their Cousins',s:'Euclid counts, and hands play',bpm:104,go:`start("ReverbMixer")
set_tempo(104)
set_scale("min")
set_root(55)

${P1}`,l:[
[2,'add','hexplay("9228", "Claves", p3, in_scale(0, 0), ampdbfs(-14))','','9228: 1001 0010 0010 1000. The son clave, five strokes in one bar.'],
[16,'add','euclidplay(7, 16, "Maraca", p3, in_scale(0, 0), ampdbfs(-17))','','Seven strokes on sixteen places, as evenly as possible. The numbers do the rest.'],
[16,'add','hexplay("8c08", "LowConga", p3, in_scale(0, 0), ampdbfs(-13))','',''],
[12,'add','hexplay("0230", "HiConga", p3, in_scale(0, 0), ampdbfs(-13))','','Two hands, two lines.'],
[16,'add','hexplay("2a2a", "Bass", p3*1.6, in_scale(-1, xoscm(2, array(0, 3, 4, 3))), ampdbfs(-12))','','The bass avoids the one. That is where the swing comes from.'],
[24,'rep','"9228"','"9128"','9128: only one stroke comes a sixteenth later. Now it is a rumba clave.'],
[24,'add','cause("Mode1", 0, beats(.6), in_scale(1, xoscb(5, array(0, 4, 2, 6, 7))), euclid(5, 12)*ampdbfs(-16))','','Five on twelve above all this. It needs three bars to come home.'],
[36,'rep','"8c08"','"dd2c"','The low conga wakes up.'],
[24,'del','"Bass"','','Without bass.'],
[16,'add','hexplay("2a2a", "Bass", p3*1.6, in_scale(-1, xoscm(2, array(0, 3, 4, 3))), ampdbfs(-12))','','And there it is again.'],
[32,'del','"Mode1"','',''],[8,'del','"Bass"','',''],[8,'del','"Maraca"','',''],
[8,'del','Conga','',''],[4,'del','Conga','','It ends as it began.'],
[12,'end','fade_out_mix(5)','','']]},
wave:{t:'The Clock Is a Circle',s:'the loudness, the tone, and the filter follow one round clock',bpm:96,go:`start("FBReverbMixer")
set_tempo(96)
xchnset("FB.dur", beats(.75))
xchnset("FB.amt", .45)
set_scale("min")
set_root(52)

${P1}`,l:[
[1,'add','cause("Sub2", 0, p3, in_scale(0, 0), ampdbfs(xcos(phsb(4), -22, 7)))','','No drum pattern. Every sixteenth sounds, but the loudness follows a cosine, once around in four beats.'],
[20,'rep','in_scale(0, 0)','in_scale(0, xoscb(3, array(0, 4, 7)))','The pitch goes around in three beats.'],
[24,'rep','phsb(4)','phsb(5)','And now the loudness goes around in five. Three against five: only after fifteen beats are they together again.'],
[30,'add','hexplay("8", "BD", p3, in_scale(-1, 0), ampdbfs(-8))','','A drum, so that the feet know where they are.'],
[24,'add','cause("SynHarp", 0, beats(1.5), in_scale(1, xoscb(7, array(0, 1, 4, 6, 8, 6, 4))), euclid(3, 8)*ampdbfs(-17))','','Seven beats, above three on eight.'],
[36,'rep','"8", "BD"','"8020", "BD"','Half as much drum.'],
[24,'rep','in_scale(0, xoscb(3','in_scale(xoscm(8, array(0, 0, -1, 1)), xoscb(3','Every bar decides in which octave it lives.'],
[40,'del','"BD"','','The feet let go.'],
[16,'del','"SynHarp"','',''],
[20,'end','fade_out_mix(9)','','']]}};
/* what a step makes of the code: {text, eval: the block that Csound reads now} */
export function step(code,[,op,a,b]){let t=code;if(op==='add')t=code.replace(/\nendin\s*$/,()=>`\n ${a}\nendin\n`);else if(op==='rep'){if(!code.includes(a))return null;t=code.replace(a,()=>b)}else if(op==='del'){const L=code.split('\n'),i=L.findIndex(l=>/play\(|cause\(/.test(l)&&l.includes(a));if(i<0)return null;L.splice(i,1);t=L.join('\n')}else if(op==='end')return{text:code.trimEnd()+'\n\n'+a+'\n',ev:a};return{text:t,ev:/instr P1[\s\S]*?\nendin/.exec(t)[0]}}
/* a performance as a CSD: the library, and then each piece of code at the moment when it was read */
export function replay(orc,log,end,{title='A live set',by='',seed=0,g=1}={}){const q=s=>s.replace(/\}\}/g,'} }');return`<CsoundSynthesizer>
; ${title}${by?', by '+by:''}
; A live coding performance, saved by The Csound LiveCodist, Dr.B's Csound Instrument Library
; It contains the library csound-live-code by Steven Yi, https://github.com/kunstmusik/csound-live-code (MIT License)
<CsOptions>
-odac -d -m0
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 64
nchnls = 2
0dbfs  = 1
seed ${seed}

${orc.trimEnd()}

; ---- the performance: each instrument from 1000 on is one moment in which the player pressed the keys ----
${log.map(([t,c],i)=>`instr ${1000+i}                          ; after ${t.toFixed(2)} seconds\n ires compilestr {{\n${q(c)}\n}}\nendin\nschedule(${1000+i}, ${t.toFixed(3)}, .1)`).join('\n')}
instr 999                            ; the end
 event_i "e", 0, 0
endin
schedule(999, ${end.toFixed(2)}, .1)
</CsInstruments>
<CsScore>
f 0 ${Math.ceil(end+2)}
</CsScore>
</CsoundSynthesizer>
`}
