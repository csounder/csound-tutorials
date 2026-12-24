<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; glasgow-groovy.csd: Groovy
; Susanne Hein. From The Csound Catalog: University of Glasgow, students of Eduardo Miranda. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; CENTRE FOR MUSIC TECHNOLOGY - GLASGOW UNIVERSITY
; SOFTWARE SYNTHESIS AND COMPOSITION SYSTEMS
; TUTOR: DR MIRANDA
; STUDENT NAME: SUSANNE HEIN
; INSTRUMENT: GROOVY.ORC

          instr     1
ksafenv   linseg    0, 0.05, p5*.122, p3-0.5, p5*.122, 0.45, 0
kcps      randi     p4*.2, 4, 0.1111
kcps      =         kcps+p4
kndex     randi     2.0, 5, 0.2343
kndex     =         kndex+2.1
kkspeed   randi     1.181/2, 1.0, 0.45252
kkspeed   =         1.181+kkspeed
kmod      oscil     1, kkspeed, 2
afm       foscil    ksafenv, kcps, 1, kmod, kndex, 1
arev      alpass    afm, 0.5, 0.02
          outall    arev
          endin
</CsInstruments>
<CsScore>
; Centre for music technology - glasgow university
; Software synthesis and composition systems
; TUTOR: DR MIRANDA
; STUDENT NAME: SUSANNE HEIN
; SCORE FOR: GROOVY.ORC
f 1 0 4096 10 1 .5
f 2 0 1024 -7 1 500 1 6 2 500 2 6 1
i 1 0 10 440      1
i 1 0 10 554.3654 1
i 1 0 10 659.2552 1
i 1 0 10 739.9890 1
e
</CsScore>
</CsoundSynthesizer>
