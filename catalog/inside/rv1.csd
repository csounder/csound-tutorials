<CsoundSynthesizer>
; The reverb by Sean Costello, as an opcode by Istvan Varga: reverbsc. Phrase and instrument: Dr.B & Dr.C
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
gaL init 0
gaR init 0
instr 1
kenv expsegr 1, p3, .02, .1, .001
a1   foscili p5*kenv, cpsmidinn(p4), 1, 2.01, 2.4*kenv
aL, aR pan2 a1, p6
gaL += aL
gaR += aR
endin
instr 9                       ; the room: 8 delay lines that feed each other
aL, aR reverbsc gaL, gaR, .9, 11000
     outs gaL+aL*.62, gaR+aR*.62
     clear gaL, gaR
endin
</CsInstruments>
<CsScore>
i 1 0   .5 74 .22 .3
i 1 .45 .5 77 .2  .6
i 1 .9  .5 81 .2  .4
i 1 1.35 .7 84 .24 .7
i 1 2.1 .5 79 .2  .3
i 1 2.55 .9 76 .22 .6
i 1 3.6 1.2 62 .26 .5
i 9 0 8.5
</CsScore>
</CsoundSynthesizer>
