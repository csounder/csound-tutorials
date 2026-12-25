<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smd-brahms-speaks.csd: Brahms Speaks
; Victor Lazzarini. From The Csound Catalog: Spectral Music Design, by Victor Lazzarini. Classic style.
; From the book Spectral Music Design by Victor Lazzarini (Oxford University Press): https://find.library.upenn.edu/catalog/9978022934003681

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gifw      =         ftgen(0, 0, 1000, 20, 2, 1)
          instr     1
a1        =         diskin:a("fox.wav", 1, 0, 1)
a2        =         diskin:a("mu_brahms.aif", 1, 0, 1)
          outall    (lpcfilter(a2, dcblock2(a1), 1, 100, 1000, 30, gifw))*2.9
          endin
</CsInstruments>
<CsScore>
i 1 0 11
e
</CsScore>
</CsoundSynthesizer>
