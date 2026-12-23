<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 416a.csd: One Way to Optimize It
; Paris Smaragdis. From The Csound Book, chapter 4. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     416                      ; ONE WAY TO OPTIMIZE IT
iscl      =         5000/sqrt(30)            ; ALL THE SCALING, DONE ONCE
kamp      expseg    .001*iscl, .5, iscl, p3/3, .8*iscl, p3/3, 6*iscl, p3/3-.5, .001*iscl
a1        oscili    kamp, 1320, 1            ; THE ONLY HARMONIC THAT WAS USED
a1        =         a1*a1
a2        delay1    a1
a3        delay1    a2
a1        oscil     .3, 440+a1+a2+a3, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1 ; sine

; ins  strt  dur
i 416  0     10
</CsScore>
</CsoundSynthesizer>
