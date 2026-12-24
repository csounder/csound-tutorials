<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-cubic3.csd: Cubic or Straight
; Unknown author. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; UNIFIED ORC/SCO FILE EXAMPLE WITH REALTIME FLAGS
; COMPARATION OF DIFFERENT TYPES OF INTERPOLATIONS

          instr     1

a1        oscil3    .61, p4, p5
a2        oscili    .61, p4, p6
          outs      a1, a2

          endin
</CsInstruments>
<CsScore>
f 1 0 4 10 1  ; SINE OF FOUR POINTS TO VIEW INTERPOLATION QUALITY.
f 2 0 2 9 1 1 90  ; SINE OF TWO POINTS TO VIEW INTERPOLATION QUALITY.

; Four cicles of two-point sine with cubic interpolation
f 3 0 8192 8 0 512 1 1024 -1 1024 1 1024 -1 1024 1 1024 -1 1024 1 1024 -1 512 0
; Four cicles of two-point sine with cubic spline interpolation
f 4 0 8192 8 0 512 1 1024 -1 1024 1 1024 -1 1024 1 1024 -1 1024 1 1024 -1 512 0

i 1 0   1 440 1 1
i 1 1.5 1 440 2 2
i 1 3   1 30  2 3

e
</CsScore>
</CsoundSynthesizer>
