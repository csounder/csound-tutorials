<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 416.csd: An Instrument for You to Optimize
; Paris Smaragdis. From The Csound Book, chapter 4. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     416                      ; NEEDING USER OPTIMIZATION
kamp      expseg    .001, .5, 1, p3/3, .8, p3/3, 6, p3/3-.5, .001
kfr       =         440                      ; GENERATE A 3 HARMONIC WAVEFORM
a1        oscili    kamp*5000, kfr, 1
a2        oscili    kamp*5000, kfr*2, 1
a3        oscili    kamp*5000, kfr*3, 1
a4        =         a3*a3                    ; SQUARE THE SIGNAL
a4d       delay1    a4                       ; REMOVE SOME HIGH FREQUENCIES ...
a4dd      delay1    a4d                      ; ... BY FILTERING
a5        =         a4/3+a4d/3+a4dd/3        ; USE THAT AS A MODULATION TO ...
a6        oscil     .3, 440+a5/10, 1         ; ... ANOTHER OSCILLATOR
          outall    a6                       ; SEND THE SIGNAL OUT
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1 ; sine

; ins  strt  dur
i 416  0     10
</CsScore>
</CsoundSynthesizer>
