<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smd-stuttering-freeze.csd: Stuttering Freeze
; Victor Lazzarini. From The Csound Catalog: Spectral Music Design, by Victor Lazzarini. Classic style.
; From the book Spectral Music Design by Victor Lazzarini (Oxford University Press): https://find.library.upenn.edu/catalog/9978022934003681

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
isiz      =         2048
k1        oscili    1.5, 0.8
kfa       =         abs(k1)
k2        oscili    1.5, 0.7
kff       =         abs(k2)
as        =         diskin2:a("fox.wav", 1, 0, 1)
fs1       =         pvsanal(as, isiz, isiz/8, isiz, 1)
          outall    pvsynth(pvsfreeze(fs1, kfa, kff))
          endin
</CsInstruments>
<CsScore>
i 1 0 11
e
</CsScore>
</CsoundSynthesizer>
