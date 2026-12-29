/* From the analysis to a composition: the curves of a piece become tables, and an instrument of our own follows them. Dr.B & Dr.C */
const f3=x=>String(+(+x).toFixed(3));
export const FORM=({title,len,dur,T,cuts,letters})=>{const row=a=>{const L=[];for(let i=0;i<a.length;i+=16)L.push(a.slice(i,i+16).map(f3).join(', '));return L.join(', \\\n       ')},n=T.loud.length,tb=(nm,a,c)=>`${nm.padEnd(8)}ftgen 0, 0, ${-n}, -2, \\\n       ${row(a)} ; ${c}`;
return`<CsoundSynthesizer>
; A piece of your own on the form of: ${title}
; Made with the Csound Analyzer, Dr.B's Csound Instrument Library. Dr.B & Dr.C
; There is not one sound of the original in here, only its curves: how loud, how bright, how dense, how noisy, how wide.
; Now change the instruments, the scale and the length. The form is the teacher, and the piece is yours.
<CsOptions>
-odac -d -m0
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

giLen  init ${f3(len)}              ; <- how long YOUR piece is, in seconds. The original: ${f3(dur)}
giN    init ${n}
${tb('giLoud',T.loud,'loudness, 0 to 1')}
${tb('giBrt',T.bright,'brightness, in octaves above 60 Hz')}
${tb('giDens',T.dens,'events in a second of the original')}
${tb('giNoi',T.noise,'0 a tone, 1 noise')}
${tb('giWide',T.wide,'0 in the middle, 1 everywhere')}
giNsec init ${cuts.length}
giCut  ftgen 0, 0, ${-Math.max(2,cuts.length)}, -2, ${cuts.map(f3).join(', ')}${cuts.length<2?', 2':''} ; where the sections begin, 0 to 1
giLet  ftgen 0, 0, ${-Math.max(2,cuts.length)}, -2, ${letters.join(', ')}${cuts.length<2?', 0':''} ; their letters: 0 is A, 1 is B. The same letter, the same material
gaL    init 0
gaR    init 0
gkSec  init 0

instr 1                              ; THE COMPOSER: it reads the curves and decides
kx     = timeinsts()/giLen
if kx >= 1 then
         turnoff
endif
kp     = kx*(giN-1)
kloud  tablei kp, giLoud
kbrt   tablei kp, giBrt
kdens  tablei kp, giDens
knoi   tablei kp, giNoi
kwide  tablei kp, giWide
; ---- which section?
ksec   = 0
kn     = 1
while kn < giNsec do
  kcut table kn, giCut
  ksec = (kx >= kcut ? kn : ksec)
  kn  += 1
od
klet   table ksec, giLet
if changed2(ksec) == 1 && kx > .001 then
         schedulek 4, 0, 6, klet, kloud
endif
; ---- how often: as in the original, and faster if your piece is shorter
krate  = limit(kdens*${f3(Math.max(.5,Math.min(3,dur/len)))}, .15, 14)
ktrig  metro krate
if ktrig == 1 && kloud > .04 then
  kmid = 60*2^kbrt
  khz  = kmid*2^random:k(-.9, .9)
  kdur = limit(1.6/krate, .08, 5)*random:k(.6, 1.6)
  kpan = .5+(random:k(0, 1)-.5)*kwide
  if random:k(0, 1) < knoi then
         schedulek 3, 0, kdur, khz, kloud, kpan, klet
  else
         schedulek 2, 0, kdur, khz, kloud, kpan, klet
  endif
endif
endin

instr 2                              ; A TONE. Each letter has its own scale and its own metal
ilet   = p7
isc    = 2+(ilet % 4)                ; the steps: 2, 3, 4 or 5 half-tones
imid   = 12*log2(p4/261.6)
icps   = 261.6*2^(round(imid/isc)*isc/12)
irat   = 1+.5*((ilet*3) % 5)+.007
aph    phasor icps
am     poscil expon:k(.4+4*p5, p3, .05), icps*irat
asig   = sin(6.2831853*aph+am)*expseg:a(.01, .01+.1*p3, 1, .9*p3, .003)
asig   = asig*p5*.32*(300/(icps+300))^.3
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 3                              ; NOISE, in a band around the same place
ano    rand .5, 2, 1
kfr    expon p4, p3, p4*(1+((p7 % 3)-1)*.45)
asig   = reson(ano, limit:k(kfr, 40, 15000), p4*(.04+.1*(p7 % 3)), 2)
asig   = asig*expseg:a(.01, .004+.12*p3*(p7 % 2), 1, .9*p3, .004)*p5*.6
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 4                              ; A NEW SECTION: something deep says so
icps   = 41.2*2^((p4 % 5)*2/12)
asig   = poscil(.4, icps)+poscil(.25, icps*2.76)*expon:a(1, p3, .001)+poscil(.12, icps*5.4)*expon:a(1, p3*.5, .001)
asig   = asig*expseg:a(.01, .02, 1, p3-.02, .001)*(.15+.5*p5)
gaL    = gaL+asig
gaR    = gaR+asig
endin

instr 90
aL, aR reverbsc gaL, gaR, .88, 7000
       outs tanh(gaL+aL*.3), tanh(gaR+aR*.3)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1  0 ${f3(len)}
i 90 0 ${f3(len+5)}
</CsScore>
</CsoundSynthesizer>
`};
