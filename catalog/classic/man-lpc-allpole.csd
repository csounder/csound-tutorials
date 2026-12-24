<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-lpc-allpole.csd: The Voice in an All-Pole Filter
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

a1        diskin    "fox.wav", 1
a2        diskin    "wave.wav", 1, 0, 1  ; uses noisy wave
fenv      pvsanal   a1, 1024, 256, 1024, 1
kcfs[], krms, kerr pvscfs    fenv, p4
a3        allpole   a2*krms*kerr, kcfs
a3        dcblock   a3
          outs      a3*8, a3*8
          endin
</CsInstruments>
<CsScore>
; order
i 1 0 2.7 3
i 1 3 2.7 30
i 1 6 2.7 70
</CsScore>
</CsoundSynthesizer>
