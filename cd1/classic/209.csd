<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 209.csd: The Bohlen-Pierce Scale
; Bill Alves. From The Csound Book, CD-ROM chapter 1. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     209
itritave  =         int(p5)           ; THE TRITAVE NUMBER
istepno   =         100*frac(p5)      ; THE STEP NUMBER (00 TO 12)
ifact     pow       3, itritave+istepno/13 ; MULTIPLICATION FACTOR
ifreq     =         ifact*cpspch(1.00) ; 1.00 (C1) IS THE BASE PITCH
kenv      expseg    .001, .01, 1, p3-.01, .001
asig      vco2      p4*kenv, ifreq, 12
asig      butterlp  asig, ifreq*5
          outall    asig
          endin
</CsInstruments>
<CsScore>
; THIRTEEN EQUAL STEPS IN A 3/1
; ins  strt  dur    amp  pch
i 209  0     0.375  .4   4.00
i 209  0.25  0.375  .4   4.01
i 209  0.5   0.375  .4   4.02
i 209  0.75  0.375  .4   4.03
i 209  1     0.375  .4   4.04
i 209  1.25  0.375  .4   4.05
i 209  1.5   0.375  .4   4.06
i 209  1.75  0.375  .4   4.07
i 209  2     0.375  .4   4.08
i 209  2.25  0.375  .4   4.09
i 209  2.5   0.375  .4   4.10
i 209  2.75  0.375  .4   4.11
i 209  3     0.375  .4   4.12
i 209  3.25  0.375  .4   5.00

; A CHORD CLOSE TO 3:5:7
; ins  strt  dur    amp  pch
i 209  4     3      .2   4.00
i 209  4     3      .2   4.06
i 209  4     3      .2   4.10
</CsScore>
</CsoundSynthesizer>
