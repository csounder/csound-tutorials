/* Eighteen ways to change one word. p4 loud, p5 where it stands, p6 to p9 the four knobs of each station */
export const PRE=`giWord ftgen 1, 0, 0, 1, "word.wav", 0, 0, 1
giEnv  ftgen 10, 0, 0, -23, "env.txt"     ; how loud the voice is, a hundred times in each second
giF1   ftgen 11, 0, 0, -23, "f1.txt"      ; the three hills of the mouth, in Hz
giF2   ftgen 12, 0, 0, -23, "f2.txt"
giF3   ftgen 13, 0, 0, -23, "f3.txt"
giCut  ftgen 14, 0, 0, -23, "cuts.txt"    ; where the syllables begin, in seconds
gidur  = ftlen(giWord)/ftsr(giWord)
giCh   ftgen 20, 0, 32, -2, 0,7,12,16, 0,5,12,15, 0,3,7,14, 0,7,14,21, -12,0,7,12, 0,1,6,13, 0,4,7,11, 0,2,7,9
giTu   ftgen 21, 0, 32, -2, 0,7,12,7,3,7,10,7, 0,3,5,7,10,12,10,7, 0,0,12,0,7,0,10,5, 12,10,7,5,3,0,-2,0
gaW    init 0

opcode Word, a, kk                     ; the word, read at any place (in seconds) and any pitch: the phase vocoder
kpos, kpit xin
a1     mincer a(limit(kpos, 0, gidur-.03)), .8, kpit, 1, 1, 2048, 4
       xout a1
endop

opcode Calm, a, ai                     ; a strong sound stays clean: it is turned down before it can break
asig, imax xin
kpk    max_k asig, 1, 1
kenv   init 0
kenv   = max(kpk, kenv*(1-1.4*ksmps/sr))
kg     port imax/max(imax, kenv), .0015, 1
asig   delay asig, .008
       xout asig*interp(kg)
endop
`;
const OUT=(w,p='p5',r='.02',q='.06')=>`kfad   linseg 0, ${r}, 1, max(p3-${r}-${q}, .001), 1, ${q}, 0
asig   = asig*kfad*p4
aL, aR pan2 asig, ${p}
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*${w}
endin`;
export const IN=[
`instr 1                                ; Stretch. p6: how many times longer, p7: higher or lower, p8: from which place, p9: haze
kpos   line p8*gidur, p3, min(gidur, p8*gidur+p3/p6)
a1     mincer a(kpos+.006*randi:k(p9, 13)), .8, semitone(p7), 1, 1, 4096, 8
a2     mincer a(kpos+.05*p9), .8, semitone(p7+.13), 1, 1, 4096, 8
asig   = a1+a2*p9*.8
${OUT('.5','p5','.05','.4')}`,
`instr 2                                ; Crowd. p6: voices, p7: disorder, p8: length of the pieces, p9: how different the people are
kgo    metro p6/p8*.8
kpos   = (timeinsts()/gidur) % 1
if kgo == 1 then
 kn    = int(min(.999, max(0, kpos+rnd31:k(.5*p7, 1)))*ftlen(giCut))
 kat   table kn, giCut
 kat   = kat+random:k(0, .05+.2*p7)
       event "i", 21, random:k(0, .03), p8*random:k(.6, 1.3), p4*random:k(.45, 1), limit(p5+random:k(-.45, .45), 0, 1), kat, semitone(random:k(-p9, p9))
endif
endin

instr 21                               ; one piece, cut out. p6: where, p7: how fast
apos   line p6, p3, p6+p3*p7
asig   tablei (apos % gidur)*sr, giWord
kfad   linseg 0, .004, 1, max(p3-.012, .001), 1, .008, 0
asig   = asig*kfad*p4*1.3
aL, aR pan2 asig, p5
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*.12
endin`,
`instr 3                                ; Mouth. Something that is not a voice says the word. p6: what, p7: its tone, p8: times longer, p9: size of the mouth
kph    = (timeinsts()/p8) % (gidur+.3)
ke     tablei min(kph*100, ftlen(giEnv)-1), giEnv
k1     tablei min(kph*100, ftlen(giEnv)-1), giF1
k2     tablei min(kph*100, ftlen(giEnv)-1), giF2
k3     tablei min(kph*100, ftlen(giEnv)-1), giF3
ke     portk ke, .01
icps   = cpsmidinn(p7)
if p6 < .5 then
 asrc  foscili .5, icps, 1, 1.4, 7      ; a bell
elseif p6 < 1.5 then
 asrc  vco2 .5, icps                    ; strings
 as2   vco2 .5, icps*1.4983
 as3   vco2 .5, icps*2.006
 asrc  = (asrc+as2+as3)*.6
else
 asrc  rand .7                          ; wind
endif
a1     reson asrc, k1*p9, 70, 1
a2     reson asrc, k2*p9, 90, 1
a3     reson asrc, k3*p9, 130, 1
asig   = (a1+a2*.9+a3*.6)*ke*(p6 < 1.5 ? 1.1 : 3)
asig   Calm asig, 1.2
${OUT('.35')}`,
`instr 4                                ; Choir. p6: which chord, p7: times longer, p8: higher or lower, p9: the voice itself
kpos   = (timeinsts()/p7) % gidur
aw     Word kpos, 1
fw     pvsanal aw, 2048, 512, 2048, 1
i1     table int(p6)*4, giCh
i2     table int(p6)*4+1, giCh
i3     table int(p6)*4+2, giCh
i4     table int(p6)*4+3, giCh
f1     pvscale fw, semitone(i1+p8), 1    ; 1: the mouth stays, only the tone moves
f2     pvscale fw, semitone(i2+p8), 1
f3     pvscale fw, semitone(i3+p8), 1
f4     pvscale fw, semitone(i4+p8), 1
a1     pvsynth f1
a2     pvsynth f2
a3     pvsynth f3
a4     pvsynth f4
asig   = (a1+a2+a3+a4)*.42+aw*p9
${OUT('.4')}`,
`instr 5                                ; Sampler. One moment of the word, on all keys. p6: which moment, p7: tempo, p8: which tune, p9: higher or lower
kgo    metro p7/60*2
kn     init 0
if kgo == 1 then
 kt    table (kn % 8)+int(p8)*8, giTu
       event "i", 22, 0, 60/p7*.9, p4, limit(p5+.25*((kn % 3)-1), 0, 1), p6*gidur, semitone(kt+p9)
 kn    += 1
endif
endin

instr 22                               ; one tone of the sampler: other speed, other pitch. A loop of a tenth of a second
ilen   = .11
ist    = min(p6, gidur-ilen-.06)
asig   flooper2 1, p7, ist, ist+ilen, .04, giWord
kenv   expseg .001, .006, 1, .12, .6, max(p3-.126, .01), .01
asig   moogladder2 asig, 700+5500*kenv, .15
asig   = asig*kenv*p4*.9
aL, aR pan2 asig, p5
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*.25
endin`,
`instr 6                                ; Somebody else. p6: the tone of the voice, p7: the size of the mouth, p8: times longer, p9: breath
kpos   = (timeinsts()/p8) % gidur
aw     Word kpos, 1
fw     pvsanal aw, 2048, 512, 2048, 1
f1     pvscale fw, semitone(p6), 1       ; the tone moves, the mouth stays
f2     pvswarp f1, semitone(p7), 0       ; the mouth moves, the tone stays
asig   pvsynth f2
ke     rms asig, 30
ano    rand ke*p9*1.6
ano    butterbp ano, 2600*semitone(p7), 2400
asig   = asig*(1-.4*p9)+ano
${OUT('.15')}`,
`instr 7                                ; Breath. The loudness of the voice opens something else. p6: what, p7: its tone, p8: times longer, p9: the voice itself
kph    = (timeinsts()/p8) % (gidur+.4)
ke     tablei min(kph*100, ftlen(giEnv)-1), giEnv
ke     portk ke, .025
icps   = cpsmidinn(p7)
if p6 < .5 then
 asrc  pinkish 1.6
 asrc  butterbp asrc, 300+4200*ke, 250+1800*ke
elseif p6 < 1.5 then
 a1    vco2 .3, icps
 a2    vco2 .3, icps*1.4983
 a3    vco2 .3, icps*2.3784
 asrc  moogladder2 a1+a2+a3, 120+5200*ke*ke, .25
 asrc  = asrc*1.5
else
 asrc  foscili .8, icps, 1, 1.007, 1+9*ke
endif
aw     Word kph, 1
asig   = asrc*ke+aw*p9*(kph < gidur-.05 ? 1 : 0)
${OUT('.3')}`,
`instr 8                                ; Step back. A chord that makes room for the word. p6: how far, p7: its tone, p8: the word comes every p8 seconds, p9: how slowly it returns
kph    = timeinsts() % p8
aw     Word min(kph, gidur-.04), 1
aw     = aw*portk:k(kph < gidur-.05 ? 1 : 0, .01)
kw     rms aw, 25
kw     lagud kw, .015, p9
kdu    = 1-p6*min(1, kw*7)
icps   = cpsmidinn(p7)
a1     vco2 .25, icps*.5, 12
a2     vco2 .2, icps*1.003
a3     vco2 .2, icps*1.4983
a4     vco2 .2, icps*2.2449
ach    moogladder2 a1+a2+a3+a4, 500+900*kdu+400*lfo:k(1, .13), .15
asig   = ach*kdu*1.3+aw*.9
${OUT('.25')}`,
`instr 9                                ; Stumble. p6: tempo, p7: how many pieces in a bar, p8: how often a piece may repeat, p9: higher or lower
ird    = semitone(p9)
aph    phasor ird/gidur
aw     tablei aph*(ftlen(giWord)-1), giWord
asig   bbcutm aw, p6/60, int(p7), 4, 2, int(p8)
asig   = asig*1.2
${OUT('.08')}`,
`instr 10                               ; Bell. The word strikes ten tuned bars of metal. p6: the tone, p7: how long it rings, p8: the word comes every p8 seconds, p9: the voice itself
kph    = timeinsts() % p8
aw     tablei a(kph)*sr, giWord
aw     = aw*(kph < gidur ? 1 : 0)
icps   = cpsmidinn(p6)
iq     = p7*icps*1.2
am     = 0
am     += mode:a(aw, icps*.5, iq*.5)*.9
am     += mode:a(aw, icps, iq)
am     += mode:a(aw, icps*1.183, iq)*.8
am     += mode:a(aw, icps*1.506, iq)*.7
am     += mode:a(aw, icps*2, iq*1.2)*.8
am     += mode:a(aw, icps*2.514, iq)*.5
am     += mode:a(aw, icps*2.662, iq)*.5
am     += mode:a(aw, icps*3.011, iq)*.4
am     += mode:a(aw, icps*4.166, iq)*.3
am     += mode:a(aw, icps*5.433, iq)*.2
asig   = am*.011+aw*p9
asig   Calm asig, 1.3
${OUT('.4','p5','.01','.5')}`,
`instr 11                               ; Dust. p6: which place, p7: length of a grain in milliseconds, p8: how many in a second, p9: how far the tones spread
kgo    metro p8
if kgo == 1 then
       event "i", 23, random:k(0, 1/p8), p7*.001*random:k(.7, 1.4), p4*random:k(.4, 1), limit(p5+random:k(-.48, .48), 0, 1), limit(p6*gidur+random:k(-.05, .05), 0, gidur-.1), semitone(int(random:k(-p9, p9+.99)))
endif
endin

instr 23                               ; one grain
apos   line p6, p3, p6+p3*p7
asig   tablei limit(apos, 0, gidur-.01)*sr, giWord
kenv   poscil 1, .5/p3
asig   = asig*kenv*kenv*p4*1.1
aL, aR pan2 asig, p5
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*.35
endin`,
`instr 12                               ; Backward. It begins with its end, in a large hall. p6: times longer, p7: the hall, p8: higher or lower, p9: the word comes every p9 seconds
kph    = timeinsts() % p9
kpos   = gidur-kph/p6
aw     Word max(0, kpos), semitone(p8)
aw     = aw*portk:k(kpos > .03 ? 1 : 0, .02)
a1, a2 reverbsc aw, aw, p7, 7000
asig   = aw*.6+(a1+a2)*.5
${OUT('.3','p5','.02','.6')}`,
`instr 13                               ; Freeze. One moment stands still, like a window of glass. p6: which moment, p7: higher or lower, p8: how many panes, p9: how much the light moves
kpos   = limit(p6*gidur+.012*jspline:k(1, .4, 1.1), 0, gidur-.05)
aw     mincer a(kpos), .8, semitone(p7), 1, 1, 4096, 8
fw     pvsanal aw, 2048, 256, 2048, 1
fs     pvsmooth fw, .02, .05
a1     pvsynth fs
f2     pvscale fs, 2
f3     pvscale fs, 2.9966
f4     pvscale fs, .5
a2     pvsynth f2
a3     pvsynth f3
a4     pvsynth f4
asig   = a1+a2*limit(p8-1, 0, 1)*.5+a3*limit(p8-2, 0, 1)*.35+a4*limit(p8-3, 0, 1)*.8
klig   = 900*2^(1.7*poscil:k(1, .071)+.8*jspline:k(1, .1, .3))
ali    reson asig, klig, klig*.25, 1
asig   = asig*(1-.75*p9)+ali*p9*1.6
${OUT('.5','p5','.6','.9')}`,
`instr 14                               ; Blur. The consonants dissolve. p6: how many seconds run into each other, p7: times longer, p8: higher or lower, p9: the word itself
kpos   = (timeinsts()/p7) % gidur
aw     Word kpos, semitone(p8)
fw     pvsanal aw, 2048, 512, 2048, 1
fb     pvsblur fw, p6, 5
fs     pvsmooth fb, .01+.3/(1+p6), .06
asig   pvsynth fs
ao     Word (timeinsts() % (gidur*p7)), 1
asig   = asig*1.5+ao*p9*(timeinsts() % (gidur*p7) < gidur-.05 ? 1 : 0)
${OUT('.45','p5','.3','.8')}`,
`instr 15                               ; Through itself. The word is the room in which the word is spoken. p6: how often, p7: higher or lower, p8: it comes every p8 seconds, p9: the word itself
kph    = timeinsts() % p8
aw     tablei a(min(kph*semitone(p7), gidur-.001))*sr, giWord
aw     = aw*port(kph*semitone(p7) < gidur-.02 ? 1 : 0, .004)
a1     ftconv aw*.0008, giWord, 2048
if p6 > 1.5 then
 a1    ftconv a1*.0011, giWord, 2048
endif
asig   = a1+aw*p9
${OUT('.3','p5','.01','.6')}`,
`instr 16                               ; Shift. Every partial moves by the same number of Hertz, and a voice becomes metal. p6: how many Hertz, p7: how often it goes round, p8: times longer, p9: the word itself
kpos   = (timeinsts()/p8) % gidur
aw     Word kpos, 1
afb    init 0
ain    = aw+afb*p7
ahr, ahi hilbert ain
asi    poscil 1, abs(p6), -1, 0
aco    poscil 1, abs(p6), -1, .25
ash    = ahr*aco-(p6 < 0 ? -1 : 1)*ahi*asi
afb    vdelay3 tone(ash, 6000), a(190+20*poscil:k(1, .13)), 400
asig   = ash+aw*p9
asig   Calm asig, 1.3
${OUT('.35','p5','.05','.6')}`,
`instr 17                               ; Spectral delay. High and low come back at different times. p6: who comes first, p7: how far apart, p8: how often it returns, p9: the word comes every p9 seconds
kph    = timeinsts() % p9
aw     tablei a(min(kph, gidur-.001))*sr, giWord
aw     = aw*port(kph < gidur-.02 ? 1 : 0, .004)
asL    = 0
asR    = 0
${[...Array(12)].map((_,n)=>{const f=Math.round(150*1.42**n);return`ib${n}    = (p6 < .5 ? ${(n/11).toFixed(3)} : p6 < 1.5 ? ${(1-n/11).toFixed(3)} : ${[.3,.9,.1,.6,.45,1,.2,.75,.05,.55,.85,.4][n]})*p7+.02
a${n+1}    butterbp aw, ${f}, ${Math.round(f*.3)}
d${n+1}    = 0
`.replace(/d\d+ +=.*\n/,'')+`a${n+1}    comb a${n+1}, .1+p8*9, ib${n}
as${n%2?'R':'L'}    = as${n%2?'R':'L'}+a${n+1}`}).join('\n')}
kfad   linseg 0, .01, 1, max(p3-.81, .001), 1, .8, 0
gaL    = gaL+(asL+asR*.3)*kfad*p4*sqrt(2*(1-p5))
gaR    = gaR+(asR+asL*.3)*kfad*p4*sqrt(2*p5)
gaW    = gaW+(asL+asR)*kfad*p4*.3
endin`,
`instr 18                               ; Strings. The word blows through strings, and they begin to sing. p6: which chord, p7: its tone, p8: how long they ring, p9: the word itself
kph    = timeinsts() % 7
aw     tablei a(min(kph, gidur-.001))*sr, giWord
aw     = aw*port(kph < gidur-.02 ? 1 : 0, .004)
ain    butterhp aw, 180
icps   = cpsmidinn(p7)
ig     = .9+.0985*p8^.35
a1     streson ain, icps*semitone(table:i(int(p6)*4, giCh)), ig
a2     streson ain, icps*semitone(table:i(int(p6)*4+1, giCh))*1.0015, ig
a3     streson ain, icps*semitone(table:i(int(p6)*4+2, giCh))*.9988, ig
a4     streson ain, icps*semitone(table:i(int(p6)*4+3, giCh))*1.0008, ig
a5     streson ain, icps*.5, ig
asig   dcblock2 (a1+a2+a3+a4+a5)*.1
asig   = asig+aw*p9
asig   Calm asig, 1.3
${OUT('.4','p5','.01','.8')}`];
export const RC=`instr 90                             ; the room, and out
aw1, aw2 reverbsc gaW, delay(gaW, .021), .89, 7500
aL     = (gaL+aw1*gkRoom*1.5)*gkVol
aR     = (gaR+aw2*gkRoom*1.5)*gkVol
kpl    max_k aL, 1, 1                  ; the sum of all may be too strong as well: then both sides are turned down together
kpr    max_k aR, 1, 1
kenv   init 0
kenv   = max(kpl, kpr, kenv*(1-1.4*ksmps/sr))
kg     port .82/max(.82, kenv), .0015, 1
ag     = interp(kg)
       outs limit(delay(aL, .008)*ag, -.95, .95), limit(delay(aR, .008)*ag, -.95, .95)
gaL    = 0
gaR    = 0
gaW    = 0
endin`;
