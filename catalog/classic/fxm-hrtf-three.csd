<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-hrtf-three.csd: Three Places around the Head
; Brian Carty. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

iAz       =         p4
iElev     =         p5

itim      =         ftlptim(1)
; transeg a   dur   ty  b  dur    ty  c    dur   ty  d
kamp      transeg   0, p3*.1, 0, .9, p3*.3, -3, .5, p3*.3, -2, 0
ain       loscil3   kamp, 50, 1
aleft, aright hrtfstat  ain, iAz, iElev, "hrtf-44100-left.dat", "hrtf-44100-right.dat"
          outs      aleft, aright

          endin
</CsInstruments>
<CsScore>
f 1 0 0 1 "Church.wav" 0 0 0  ; Csound computes tablesize

; Azim Elev
i 1 0 7 90  0  ; to the right
i 1 3 7 -90 -40  ; to the left and below
i 1 6 7 180 90  ; behind and up
e
</CsScore>
</CsoundSynthesizer>
