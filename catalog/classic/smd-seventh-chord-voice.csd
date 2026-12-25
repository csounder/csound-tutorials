<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smd-seventh-chord-voice.csd: A Voice in a Seventh Chord
; Victor Lazzarini. From The Csound Catalog: Spectral Music Design, by Victor Lazzarini. Classic style.
; From the book Spectral Music Design by Victor Lazzarini (Oxford University Press): https://find.library.upenn.edu/catalog/9978022934003681

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
isiz      =         2048
a1        diskin2   "fox.wav", 1, 0, 1
fs1       =         pvsanal(dcblock2(a1), isiz, isiz/8, isiz, 1)
a2        =         pvsynth(pvscale(fs1, 5/4, 1, 2))  ; major 3
a3        =         pvsynth(pvscale(fs1, 3/2, 1, 2))  ; perf 5
a4        =         pvsynth(pvscale(fs1, 7/4, 1, 2))  ; just min 7th
a1        =         delay(a1, (isiz*9/8)/sr)
          outall    (a2+a3+a4+a1)/4
          endin
</CsInstruments>
<CsScore>
i 1 0 8.3
e
</CsScore>
</CsoundSynthesizer>
