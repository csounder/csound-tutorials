<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2102a.csd: A Voice-Controlled Synthesizer
; Barry Vercoe. From The Csound Book, chapter 21. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2102              ; THE VOICE PLAYS A SYNTHESIZER
a1        diskin2   "Hamlet.aif", 1
a1        reson     a1, 0, 3000, 1    ; APPLY SOME EQ
w1        spectrum  a1*32768, .02, 6, 24, 12, 1, 3
koct, kamp specptrk w1, 1, 6, 8.9, 7, 10, 7, .7, 0, 3, 1
kfr       port      cpsoct(koct > 0 ? koct : 7), .02, 131
aenv      follow2   a1, .01, .1       ; HOW LOUD IS THE VOICE?
kenv      downsamp  aenv
atone     vco2      1, kfr            ; A SAWTOOTH THAT SINGS ALONG
atone     moogladder atone, 300+kenv*6000, .3
          outall    atone*kenv*2*(koct > 0 ? 1 : 0)
          endin
</CsInstruments>
<CsScore>
; ins   strt  dur
i 2102  0     24
</CsScore>
</CsoundSynthesizer>
