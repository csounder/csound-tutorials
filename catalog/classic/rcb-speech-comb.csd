<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-speech-comb.csd: A Voice in a Pipe
; Unknown author. From The Csound Catalog: Processing Studies. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     7
idur      =         p3
iamp      =         p4
igain     =         p5
iloopt    =         p6
kenv      linen     iamp, .01, idur, .01
ain       diskin    "hamlet.aif", 1.1
acomb     comb      ain*kenv, igain, iloopt, 0
          outall    ain+acomb
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

i 7 0 30 .5 10 .5
</CsScore>
</CsoundSynthesizer>
