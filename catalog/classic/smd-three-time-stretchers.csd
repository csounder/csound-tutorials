<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smd-three-time-stretchers.csd: Half Speed, Three Ways
; Victor Lazzarini. From The Csound Catalog: Spectral Music Design, by Victor Lazzarini. Classic style.
; From the book Spectral Music Design by Victor Lazzarini (Oxford University Press): https://find.library.upenn.edu/catalog/9978022934003681

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gifn      =         ftgen(0, 0, 0, 1, "fox.wav", 0, 0, 1)

          instr     1
kspd      =         p4
kscl      =         1.5/kspd
a1        =         diskin:a("fox.wav", kspd)
fs1       =         pvsanal(a1, 4096, 512, 4096, 1)
          outall    (pvsynth(pvscale(fs1, kscl))*.8)*.68
          endin

          instr     2
a1        temposcal p4, 1, 1.5, gifn, 1
          outall    (a1*.8)*.68
          endin

          instr     3
fs1       =         pvstanal(p4, 1, p5, gifn)
fs2       =         pvswarp(fs1, 1/p5, 0)
          outall    (pvsynth(fs2))*.68

          endin
</CsInstruments>
<CsScore>
i 1 0   5.5 .5  ; slower playback, and the pitch is set right again
i 2 5.5 5.5 .5  ; temposcal
i 3 11  5.5 .5 1.5  ; pvstanal, the formants stay
e
</CsScore>
</CsoundSynthesizer>
