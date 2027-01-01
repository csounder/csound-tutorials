/* How it works: the text and the diagrams under every instrument of the Studio */
const LEARN=(()=>{
const OPS=Object.fromEntries(`oscil,oscili,oscil3,poscil,poscil3|Reads a table round and round. The table is one cycle of a wave, so the speed of the reading is the pitch.
linseg|A line through points that you choose: value, time, value, time. The most common way to draw an envelope.
expseg|Like linseg, but every segment is a curve. Loudness and pitch sound even to the ear when they move this way. No value may be zero.
linsegr,expsegr,transegr,cossegr|An envelope with one more segment that waits until the key goes up. That is what makes it work on a keyboard.
linen,linenr|A fade in and a fade out around a sound. The r at the end means that the fade out begins when the key goes up.
line|One straight line from a value to another one.
expon|One curved line from a value to another one. A plucked or struck sound dies away like this.
transeg|An envelope in which you choose how much every segment is curved.
adsr,madsr,xadsr,mxadsr|The four classic stages: attack, decay, sustain, release. The versions with m wait for the key to go up.
envlpx|An envelope that takes the shape of its attack from a table.
cpspch|Turns 8.09 (octave 8, semitone 9) into a frequency in Hz.
cpsmidinn,pchmidinn,octmidinn,mtof|Turns the number of a MIDI key into a frequency or a pitch. Key 69 is 440 Hz.
cpsoct,octpch,octcps|Conversions between octaves, pitch classes and Hz. In octaves, a vibrato has the same width on every note.
cpstuni,cps2pch|Looks up a pitch in a tuning that you made yourself.
semitone,cent,octave|Turns an interval into a number to multiply a frequency with. Twelve semitones are a factor of 2.
ampdb,ampdbfs,dbamp|Turns decibels into an amplitude, or back. 6 dB is about twice the amplitude.
ftgen,ftgentmp,ftgenonce|Makes a function table: a wave, an envelope, a scale, or any list of numbers.
table,tablei,table3|Looks up one value in a table. The i and the 3 mean that it finds the values between two points, too.
tablew,tablewa|Writes a value into a table while the instrument plays.
phasor|A ramp from 0 to 1 that starts again and again. Send it to a table and you have built an oscillator by hand.
rand,noise|White noise: every frequency at the same time.
randi,randomi,rspline,jspline|Random values with a smooth way from one to the next. Good for the small movements of a living sound.
randh,randomh|Random values that jump and then stay. The classic sample and hold.
random,rnd,rnd31,birnd|One random number.
jitter|A random movement around zero, made for the unsteady pitch of a player.
gauss,trirand,linrand,exprand,unirand|Random numbers that prefer some values. Their distribution has a shape.
pinkish,fractalnoise|Noise with more energy in the low frequencies. Softer than white noise.
dust,dust2|Single clicks at random moments, like dust on a record.
gausstrig|Clicks at almost regular moments.
reson,resonx,resonr,resonz|A band-pass filter with one center frequency and a bandwidth. A narrow band rings like a tone.
areson|The opposite of reson: it takes one band away.
balance|Gives a sound the loudness of another one. Filters can make a sound very loud or very soft, and this repairs it.
tone,tonex|A gentle low-pass filter. It takes away the brightness.
atone,atonex|A gentle high-pass filter. It takes away the low end.
butterlp,butlp|A Butterworth low-pass filter, twice as steep as tone.
butterhp,buthp|A Butterworth high-pass filter.
butterbp,butbp|A Butterworth band-pass filter: a center and a bandwidth.
butterbr,butbr|A Butterworth band-reject filter: it cuts a hole.
moogvcf,moogvcf2,moogladder,moogladder2|A model of the Moog ladder filter. It becomes thinner and begins to sing when the resonance goes up.
rezzy,lpf18,lowres,lowresx,bqrez,tbvcf,K35_lpf,diode_ladder,mvclpf3|A resonant low-pass filter in the manner of an analog synthesizer.
clfilt|A filter in which you choose the type and the steepness.
biquad,filter2|A filter that you give the numbers of its equation yourself.
pareq,eqfil|One band of an equalizer: frequency, gain and width.
mode|A resonator that rings like one mode of an object. Hit several of them and you have a bar or a bell.
dcblock,dcblock2|Takes away an offset that you cannot hear but that moves the loudspeaker.
delay,delay1|Holds a sound back for a fixed time.
delayr,delayw|A piece of tape: delayw writes on it, and delayr reads it at the other end.
deltap,deltapi,deltap3,deltapn,deltapx|A playback head somewhere on the tape of delayr. When it moves, the pitch bends.
vdelay,vdelay3,vdelayx|A delay with a time that can change while it plays.
flanger|A very short, moving delay with feedback. It makes the sweep of a jet.
multitap|Several echoes with their own times and levels.
comb,vcomb|A delay that feeds itself. When it is short enough, the echoes become a pitch.
alpass,valpass|A comb that colors nothing and only blurs. The building block of a reverb.
phaser1,phaser2|A chain of all-pass filters. The holes that it cuts move up and down.
reverb,reverb2,nreverb|Schroeder's reverb: combs and all-passes that turn a sound into the sound of a room.
reverbsc|A smooth stereo reverb by Sean Costello, built from eight delay lines that feed each other.
freeverb|A well-known stereo reverb with a room size and a damping.
buzz|A sum of harmonics that are all equally strong. Rich and bright, ready for a filter.
gbuzz|Like buzz, but you choose the lowest harmonic and how fast the upper ones get weaker.
vco,vco2|A sawtooth, square or triangle without the false tones that a computer can add.
mpulse|Single pulses at regular moments.
foscil,foscili|Two oscillators in one: the first one moves the frequency of the second. This is Chowning's FM.
crossfm|Two oscillators that modulate each other.
pluck|A string by Karplus and Strong: a burst of noise goes round in a table and loses its brightness.
repluck,wgpluck,wgpluck2|A plucked string made from delay lines, with a place to pluck and a place to listen.
wgbow,wgflute,wgclar,wgbrass,wgbowedbar|A physical model by Perry Cook. You control the breath, the bow or the lips, not the wave.
mandol,marimba,vibes,gogobel,shaker,moog,voice,bamboo|An instrument from Perry Cook's collection of physical models.
fmbell,fmrhode,fmwurlie,fmb3,fmpercfl,fmmetal|A complete FM instrument with four oscillators, ready to play.
wguide1,wguide2|A tube or a string: a delay line with a filter and feedback.
streson|A string that sounds along with whatever goes into it.
barmodel,prepiano|A bar or a string that is computed from its physics.
scanu,scans,scantable,scanhammer|Scanned synthesis: a slow virtual string moves, and its shape is the wave that you hear.
fof,fof2|Short bursts of a sine wave, one for every vibration of the voice. One fof is one formant.
fog|A fof that takes its grains from a recording.
fofilter|A filter with the formant shape of the voice.
vosim|Pulses that imitate the voice, after Kaegi and Tempelaars.
hsboscil|Octaves on top of each other, with a brightness that moves through them.
grain,grain2,grain3|Many tiny pieces of a sound. You choose how long, how many and how random.
granule|A cloud of up to 128 voices of grains.
partikkel|One opcode that does nearly every kind of granular synthesis there is.
syncgrain,diskgrain|Grains in step with each other, from a table or from a file.
sndwarp,sndwarpst|Changes the length and the pitch of a recording, one without the other.
mincer,temposcal|Freezes and stretches a sound in a table with a phase vocoder.
pvoc,pvstanal,pvsanal|Takes a sound apart into its frequencies, many times in a second.
pvsynth|Puts the frequencies together again so that you can hear them.
pvscale,pvshift|Moves all the frequencies of an analysed sound: a new pitch, the same length.
pvsblur,pvsfreeze,pvsfilter,pvscross,pvsmorph,pvsarp,pvsvoc|Changes a sound while it is taken apart into frequencies.
soundin,diskin,diskin2|Plays a soundfile from the disk.
loscil,loscil3,lposcil,lposcil3|A sampler: it plays a recording at the pitch of the key and can loop it.
flooper,flooper2|A loop of a recording with a crossfade, so that you do not hear the seam.
bbcutm|Cuts a beat into pieces and repeats them, after Nick Collins.
lfo|A slow oscillator that you do not hear. It moves something else.
vibr,vibrato|A ready-made vibrato.
port,portk,tonek,lineto|Makes a jump smooth. This is how a slide between two notes is made.
interp,upsamp|Turns a control signal into an audio signal.
downsamp|Turns an audio signal into a control signal.
rms,follow,follow2|Measures how loud a sound is.
compress,compress2,dam|Turns loud moments down.
gain|Holds a sound at a level that you choose.
clip,limit,mirror,wrap|What happens at the edge: cut it off, stop there, bounce back or come in on the other side.
tanh|Bends the peaks of a wave softly. It adds odd harmonics, like a tube that works hard.
distort,distort1,powershape,chebyshevpoly,fold,pdhalf,pdclip|Waveshaping: the wave goes through a curve and comes out with new harmonics.
exciter|Adds new high harmonics to a sound that has too few.
wterrain|The wave is a walk over a landscape. The path decides the timbre.
metro,mpulse|A clock.
trigger|Gives a signal when a value crosses a line.
schedkwhen,schedwhen,schedule,event,event_i,schedulek|Starts a note from inside an instrument.
turnoff,turnoff2|Ends a note.
timout,reinit,rireturn|Lets a part of a note start again while it plays.
ihold,tival|For notes that go on until another one takes over. This is how legato works.
loopseg|An envelope that repeats.
samphold|Holds a value until the gate opens again.
changed|Tells whether a value has moved since the last look.
active|Counts how many notes of an instrument play right now.
release,xtratim|Knows when the key went up, and gives the note extra time.
setksmps|Lets a part of the code run at a finer time grid. Feedback needs it.
sum,vincr,zar,zaw,zawm,chnmix|Collects the sounds of several notes in one place, so that one effect can work on all of them.
chnget,chnset|A named wire to the world outside: a knob on the screen, a slider, a MIDI controller.
ntrpol|A crossfade between two signals.
pan2,pan|Puts a sound somewhere between left and right.
vbap4,vbap8,bformenc1,bformdec1,hrtfmove,hrtfmove2,hrtfstat,locsig,spat3d,space|Puts a sound at a place in the space around you.
hilbert,resyn|Splits a sound in a way that lets you shift all its frequencies.
convolve,dconv,pconvolve,ftconv|Multiplies the spectrum of two sounds. A recording of a room becomes a reverb.
adsynt,adsynt2,oscbnk,tradsyn|A whole bank of oscillators in one line.
opcode,xin,xout|An opcode that the author wrote. Look for the lines between opcode and endop.
seed|Decides whether chance is the same every time.
integ,diff|Adds up a signal, or takes the difference between two moments.
linenr|A fade in and out that waits for the key.
ampmidi,veloc,notnum,cpsmidi,pchbend,ctrl7,midictrl,aftouch|Listens to the MIDI keyboard.
sfload,sfplay,sfinstr|Plays a SoundFont.
gendy,gendyc,gendyx|A wave whose corner points walk at random, after Iannis Xenakis.
planet,lorenz,chuap|An equation of physics or of chaos, listened to as a wave.`.split('\n').flatMap(l=>{const[a,b]=l.split('|');return a.split(',').map(o=>[o,b])}));
const TECH={additive:['Additive synthesis','A sound is a sum of simple tones. Each partial can have its own level, its own pitch and its own envelope, and the ear melts them into one timbre.','Listen for the moment when the upper partials are gone and only the lower ones are left. Most natural sounds lose their high partials first.'],
subtractive:['Subtractive synthesis','It begins with a sound that has too much: a sawtooth, a pulse or noise. A filter takes away what you do not want. The movement of the filter is the character.','Turn Cutoff down to the middle and play from soft to loud. The filter of the note opens with your touch.'],
fm:['Frequency modulation','One oscillator, the modulator, moves the frequency of another one, the carrier, so fast that you hear new partials and not a vibrato. The ratio of the two decides where the partials are, and the index how many you hear.','Find the fader for the index or the depth of the modulation, and move it slowly from the bottom up. Then change a ratio: whole numbers are harmonic, others sound like bells.'],
physical:['Physical modelling','The code does not describe a wave, it describes an object: a string, a tube, a bar. A burst of energy goes in, travels, comes back, and loses a little every time.','Play very low and very high notes. A model changes its timbre with the pitch in a way that a sample does not.'],
formant:['Formant synthesis','A voice has a few regions that are always strong, whatever note it sings. These formants make a vowel. The instrument builds them on purpose.','Hold one note and change a formant or the vowel. Then stay on the vowel and change the note. The ear follows the two things separately.'],
granular:['Granular synthesis','The sound is made of very short pieces, often shorter than a tenth of a second. A few of them are a rhythm, many of them are a texture, and very many are a tone.','Look for the faders for the grain duration and the density. Make the grains long and few, and then short and many.'],
sampling:['Sampling','A recording is played back, faster for a higher pitch and slower for a lower one. Loops, cuts and envelopes turn it into an instrument.','Play it two octaves lower. You hear details that went by too fast before.'],
waveshaping:['Waveshaping','A simple wave goes through a curve that is not straight. The curve adds partials, and a louder wave uses more of the curve. So the timbre follows the loudness.','Compare a soft and a loud note. Then turn up Warmth in the rack, which is waveshaping for the whole sound.'],
am:['Amplitude and ring modulation','Two signals are multiplied. Each partial becomes two new ones, above and below. The result often sounds like metal or like a robot.','Bend the pitch while you hold a note. The partials do not move together.'],
nonstandard:['Equations and functions','The wave comes from mathematics that was not made for music: chaos, landscapes, planets, iterated functions. Nobody can fully predict the sound.','Move one fader by a very small amount. In some of these instruments a tiny change makes a different sound.'],
spectral:['Working on the spectrum','The sound is taken apart into its frequencies, changed, and put together again. Pitch and time are no longer tied to each other.','Listen for the slight blur at the attacks. It is the price for seeing the frequencies.'],
modal:['Banks of resonators','A short impulse hits a group of narrow filters. Each one rings at its own frequency, like the modes of a real object.','A wood block has few modes that die at once, and a bell has many that ring. Try the envelope decay with both in mind.'],
delay:['Delay lines','The sound is stored and heard again a moment later. From long to short this gives an echo, a chorus, a flanger and at last a pitch.','Set the delay of the rack to its shortest time and turn the feedback up. The echo becomes a tone.'],
reverb:['Reverb','Thousands of echoes, too close to hear one by one. They tell the ear how large the room is and what its walls are made of.','Choose the preset without effects, and then bring only the reverb of the rack back.'],
spatial:['Sound in space','The place of a sound comes from tiny differences between the two ears in time, in level and in brightness.','Use headphones, and choose the ambisonic setting in Space with some Turn.'],
algorithmic:['The computer composes, too','The instrument starts notes or makes choices by itself, by rules or by chance.','Hold one key and wait. Then hold it again. Is it the same?'],
effects:['An effect is an instrument','The interesting part is what happens to a sound after it was made.','Take the effects of the rack away first, so that you hear the one in the code.'],
filter:['Filters','A filter makes some frequencies louder and others softer. When it moves, we hear it almost like speech.','Turn up the resonance and move the cutoff slowly over a long note. You can hear the partials one after the other.']};
/* what a fader does, by the words in its name */
const FAD=[[/envelope attack|^attack/i,'the time from silence to the full level. Short is a strike, long is a swell'],[/release/i,'how long the sound goes on after the key is up'],[/decay/i,'how fast the sound falls after its attack'],[/sustain/i,'the level that stays while you hold the key'],[/modulation index|^index|highest index|index/i,'how strongly the modulator acts. More index means more partials'],[/modulator ratio|modulator freq|modulator cycles/i,'where the new partials of the FM are. Whole numbers are harmonic'],[/carrier ratio|carrier freq/i,'the pitch of the oscillator that you hear in the FM'],[/modulation depth/i,'how far the modulator pushes the frequency'],[/vibrato (rate|freq)/i,'how fast the pitch swings. A singer is near 5 or 6 in a second'],[/vibrato (depth|width)/i,'how far the pitch swings'],[/vibrato (delay|fade)/i,'how long the note is still before the vibrato begins'],[/tremolo/i,'a regular change of the loudness'],[/cutoff|filter (frequency|at)|brightness/i,'where the filter works, and so how bright the sound is'],[/resonance|\bq\b|sharpness/i,'how much the filter rings at its own frequency'],[/bandwidth/i,'how wide the band is that gets through. Narrow sounds like a pitch, wide like noise'],[/formant/i,'a strong region that gives the sound its vowel'],[/vowel/i,'which vowel the sound speaks'],[/pan|left|right/i,'the place between the two loudspeakers'],[/reverb/i,'how much of the sound goes to the room'],[/feedback/i,'how much of the output goes back to the input'],[/delay|echo/i,'the time or the strength of the echo'],[/grain (dur|size)/i,'the length of one grain'],[/density|grains per/i,'how many grains there are in a second'],[/number of harmonics|harmonics/i,'how many partials there are'],[/transposition|detune|offset|tuning/i,'a shift of the pitch, away from the key or between two voices'],[/table|waveform|wave\b/i,'which stored shape the instrument reads'],[/seed/i,'the start of the random numbers. Another seed is another performance'],[/random/i,'how much is left to chance'],[/pitch at|glissando|gliss|glide|bend/i,'a movement of the pitch'],[/pluck|strike|hammer|bow|breath|embouchure|reed|lip/i,'how the player touches the instrument'],[/damping/i,'how fast the high partials get lost'],[/speed|rate/i,'how fast something moves'],[/level|amp|velocity|volume|loud/i,'how loud this part is'],[/duration|time/i,'how long this part takes'],[/frequency|pitch|hz|formant/i,'a frequency in the sound']];
const es=s=>String(s).replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'})[c]);
/* the diagram of the MIDI version, drawn from what the version has */
function flow(B,j){const has=c=>B.data.ctl.some(x=>x[0]===c),env=has('s_at'),P=B.data.ctl.filter(c=>/^p\d+$/.test(c[0])&&c[0]!=='p3').map(c=>c[1]),K=B.data.ctl.filter(c=>/^c_/.test(c[0])).map(c=>c[1]);const out=[],W=760;
 const box=(x,y,w,h,t,s='',c='u')=>{const L=[].concat(s).filter(Boolean);out.push(`<g class="node ${c}">${c==='src'?`<path stroke-width="1.6" d="M${x+10},${y}h${w-20}q10,0 10,10v${h-20}q0,10 -10,10h-${w-20}q-10,0 -10,-10v-${h-20}q0,-10 10,-10z"/>`:`<polygon stroke-width="1.6" points="${x},${y} ${x+w},${y} ${x+w},${y+h} ${x},${y+h}"/>${c.includes('big')?`<polygon stroke-width="1.6" fill="none" points="${x+4},${y+4} ${x+w-4},${y+4} ${x+w-4},${y+h-4} ${x+4},${y+h-4}"/>`:''}`}<text text-anchor="middle" x="${x+w/2}" y="${y+h/2-(L.length*7)+4}">${es(t)}</text>${L.map((l,i)=>`<text text-anchor="middle" x="${x+w/2}" y="${y+h/2-(L.length*7)+4+15*(i+1)}">${es(l)}</text>`).join('')}</g>`)};
 const arr=(x1,y1,x2,y2,d)=>{const a=Math.atan2(y2-y1,x2-x1),p=(r,t)=>`${(x2-r*Math.cos(a+t)).toFixed(1)},${(y2-r*Math.sin(a+t)).toFixed(1)}`;out.push(`<g class="edge"><path stroke-width="1.4"${d?' stroke-dasharray="5,3"':''} d="M${x1},${y1}L${x2},${y2}"/><polygon points="${x2},${y2} ${p(9,.38)} ${p(9,-.38)}"/></g>`)};
 const cut=(l,n)=>l.length>n?l.slice(0,n-1)+'…':l,lines=(l,n)=>{const r=[];for(const x of l){if(r.length===3){r.push('and '+(l.length-3)+' more');break}r.push(cut(x,n))}return r};
 box(0,0,170,54,'KEY','pitch','src');box(195,0,170,54,'VELOCITY','how hard you play','src');box(390,0,170,54,'BEND, AFTERTOUCH','and vibrato, tuning','src');box(585,0,175,54,'FADERS AND KNOBS','CC, learned or standard','src');
 const D=lines(P.length?P:K,24);box(180,104,400,56+D.length*15,'THE INSTRUMENT'+(B.ins?' (instr '+String(B.ins).replace(/"/g,'')+')':''),['its own design: see the first diagram',...(D.length?['faders: '+D[0],...D.slice(1)]:[])],'u ex2 big');const y1=104+56+D.length*15;
 arr(85,54,215,104,1);arr(280,54,320,104,1);arr(475,54,440,104,1);arr(672,54,545,104,1);let y=y1;
 if(env){arr(380,y,380,y+36);box(290,y+36,180,46,'FILTER OF THE NOTE','zdf_2pole');box(20,y+36,200,46,'KEY + VELOCITY','high and hard = brighter','src');arr(220,y+59,290,y+59,1);y+=82;arr(380,y,380,y+30);box(290,y+30,180,46,'× ENVELOPE','attack to release');box(20,y+30,200,46,'KEY UP','starts the release','src');arr(220,y+53,290,y+53,1);y+=76}
 arr(380,y,380,y+36);box(250,y+36,260,40,'ALL NOTES TOGETHER',['monitor'],'src');y+=76;out.push(`<text class="cap" x="540" y="${y-18}">from here on: one rack for all notes</text>`);
 const fx=B.fx||[],own=at=>fx.filter(f=>f.at===at).map(f=>[cut(f.n.toUpperCase(),15),'your effect']),in_=(at,x)=>{const o=own(at);return o.length?o:[x]},R=[...own('+0'),...in_('=eq',['EQ','3 bands']),...in_('=dr',['WARMTH','tanh']),...own('+1'),...in_('=ch',['CHORUS','2 delays']),...in_('=dl',['DELAY','crosses sides']),...own('+2'),...in_('=rv',['REVERB','reverbsc']),...own('+3'),['SPACE','wide, ambisonic'],['LIMITER','looks ahead'],['VOLUME, PAN','then out']],w=136,g=20;y+=34;arr(380,y-34,68,y);
 R.forEach(([t,s],i)=>{const r=Math.floor(i/5),c=i%5,x=c*(w+g);box(x,y+r*84,w,46,t,s,i===R.length-1?'src':'u');if(i===R.length-1);else if(c<4)arr(x+w,y+23+r*84,x+w+g,y+23+r*84);else arr(x+w/2,y+46+r*84,68,y+84+r*84)});y+=84*Math.floor((R.length-1)/5)+46;
 return`<svg class="md stf" viewBox="-3 -3 ${W+8} ${y+8}" role="img" aria-label="Block diagram of the MIDI version: the key, the velocity, the pitch bend and the faders go into the instrument. Every note has its own filter and envelope. All notes together go through EQ, warmth, chorus, delay, reverb, space, limiter and volume.">${out.join('')}</svg>`}
function part(code,re){const m=code.match(re);return m?m[0].replace(/\n{3,}/g,'\n\n').trimEnd():''}
function html(j,e,B,D){const file=B.data.list[0].file,C=B.data.csd[file].classic,M=B.data.csd[file].modern,ins=B.ins!=null?String(B.ins).replace(/"/g,''):null,T=e.q.filter(t=>TECH[t]).slice(0,3),ops=e.o.filter(o=>OPS[o]),faders=B.data.ctl.filter(c=>/^(p\d+|c_)/.test(c[0])&&c[0]!=='p3');
 const seen=new Set(),FL=faders.map(([ch,n])=>{const f=FAD.find(x=>x[0].test(n));return f?[n,/^p/.test(ch)?ch:'',f[1]]:null}).filter(Boolean).filter(x=>{const k=x[2]+x[0].replace(/\W*\d+\W*$/,'');if(seen.has(k))return 0;seen.add(k);return 1}).slice(0,14);
 const man=o=>`https://csound.com/docs/manual/${o}.html`,A=ins?part(C,new RegExp('^[ \\t]*instr[ \\t]+(?:\\w+[ \\t]*,[ \\t]*)*'+ins+'\\b[\\s\\S]*?^[ \\t]*endin[^\\n]*','m')):'',A2=ins?part(M,new RegExp('^[ \\t]*instr[ \\t]+(?:\\w+[ \\t]*,[ \\t]*)*'+ins+'\\b[\\s\\S]*?^[ \\t]*endin[^\\n]*','m')):'',KY=part(C,/^ +instr +9980\b[\s\S]*?^ +endin/m),EN=part(C,/^ +opcode +StudioEnv[\s\S]*?^ +endop\n[\s\S]*?^ +endop/m),RK=part(C,/^ +instr +29999\b[\s\S]*?^ +endin/m),pre=(a,b)=>`<pre class="m-classic">${es(a)}</pre>${b&&b!==a?`<pre class="m-modern">${es(b)}</pre>`:`<pre class="m-modern">${es(a)}</pre>`}`;
 return`<h2 id="learn">How it works</h2><p>${es(j.about||e.s)}</p>${T.map(t=>`<h3>${TECH[t][0]}</h3><p>${TECH[t][1]}</p>`).join('')}
 <h3>The design</h3>${j.dia.length?'<div id="tdg">'+j.dia.map(([t,s])=>(t?`<p class="ui"><b>${es(t)}</b></p>`:'')+`<div class="dg">${s}</div>`).join('')+`</div><p><button type="button" id="tdb" data-i="${es(j.id)}">Touch the diagram, and hear each box</button> <span role="status" id="tds"></span></p>`+'<p class="soft">Solid lines carry sound and dashed lines carry control. The diagram is drawn from the code.</p>':'<p>There is no diagram for this one yet.</p>'}
 <h3>The MIDI version around it</h3><p>The instrument in the middle is the one above. Everything around it is the same in all the MIDI versions, so once you understand it, you can put it around a design of your own.</p><div class="dg">${flow(B,j)}</div>
 ${FL.length?`<h3>What the faders do</h3><ul class="fdl">${FL.map(([n,p,t])=>`<li><b>${es(n)}</b>${p?` <small>${p}</small>`:''}: ${t}.</li>`).join('')}</ul>`:''}
 <h3>Try this</h3><ol>${[j.tryit&&es(j.tryit),...T.map(t=>TECH[t][2]),'Choose the preset Original sound, no effects. Then bring the effects back one at a time, and ask what each one adds.','Open the complete code in the panel above, change one number in the instrument, and press Run my changes. If it breaks, the console tells you the line, and Back to the original repairs it.'].filter(Boolean).slice(0,6).map(t=>`<li>${t}</li>`).join('')}</ol>
 <h3>Read the code</h3><p>These are the parts of the MIDI version. The first one is the design itself. The Classic and Modern buttons at the top of the page change the style.</p>
 ${A?`<details open><summary>1. The instrument</summary><p>The line with StudioEnv was added. It gives each note its envelope and its filter. StudioOut puts them on the sound. In the frequencies, gkStPch is the pitch bend.</p>${pre(A,A2)}</details>`:''}${KY?`<details><summary>${A?2:1}. One key</summary><p>Csound starts this instrument for each key. It reads the key and the velocity, collects the faders, and starts the note. When the key goes up, it ends the note.</p>${pre(KY)}</details>`:''}${EN?`<details><summary>${A?3:2}. Envelope and filter of one note</summary><p>Two opcodes that you can copy into your own instruments.</p>${pre(EN)}</details>`:''}<details><summary>${A?EN?4:3:EN?3:2}. The effects rack</summary><p>It has a high instrument number, so it runs after all the others. The opcode monitor gives it everything that was sent to the output, and it replaces that with the new sound.</p>${pre(RK)}</details>
 ${ops.length?`<h3>The opcodes in it</h3><dl class="opl">${ops.map(o=>`<dt><a href="${man(o)}" target="_blank" rel="noopener"><code>${o}</code></a></dt><dd>${OPS[o]}</dd>`).join('')}</dl><p class="soft">Each name opens the page of the Csound Reference Manual. <a href="../#/?op=${ops[0]}">More instruments with ${ops[0]}</a>.</p>`:''}
 ${j.near?.length?`<h3>Compare it with</h3><p>${j.near.slice(0,5).map(([i])=>D.list.find(x=>x.id===i)).filter(Boolean).map(x=>`<a href="../compare/?a=${j.id}&b=${x.id}">${es(x.t)}</a>`).join('<br>')}</p>`:''}`}
/* the diagram that can be touched: touch/cat.js, loaded at the first press */
let js=null;document.addEventListener('click',async ev=>{const b=ev.target.closest?.('#tdb');if(!b)return;const S=document.querySelector('#tds');b.disabled=true;S.textContent='One moment.';try{self.CATHUSH=()=>{if(self.midiLab?.run)midiLab.power()};await(js||=new Promise((ok,no)=>{const x=document.createElement('script');x.src='../../touch/cat.js';x.onload=ok;x.onerror=no;document.head.append(x)}));const r=await fetch(`../i/${encodeURIComponent(b.dataset.i)}.json`);if(!r.ok)throw 1;const j=await r.json();await CATTOUCH(document.querySelector('#tdg'),b.dataset.i,j.classic,j.need);b.parentNode.remove()}catch{js=self.CATTOUCH?js:null;b.disabled=false;S.textContent='There is no touchable diagram for this instrument yet.'}});
return{html,OPS,TECH,flow}})();
