<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 905.csd: Tutorial 5: Dynamic Changes
; Matt Ingalls. From The Csound Book, CD-ROM chapter 9. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     905               ; p4 AND p5 ARE NOW THE STARTING POINTS
kamp      line      p4, p3, 0         ; GOES FROM p4 TO 0 (A LINEAR FADE)
kpitch    line      p5, p3, 1000      ; GOES FROM p5 TO 1000 Hz
asig      oscili    kamp, kpitch, 1
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine wave

; ins  strt  dur  amp  cps
i 905  0     3    .15  500
i 905  1     2    .06  750
i 905  2     2    .21  100
i 905  2.5   3    .15  4000
</CsScore>
</CsoundSynthesizer>
