<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smd-half-speed-buffer.csd: Live, at Half Speed
; Victor Lazzarini. From The Csound Catalog: Spectral Music Design, by Victor Lazzarini. Classic style.
; From the book Spectral Music Design by Victor Lazzarini (Oxford University Press): https://find.library.upenn.edu/catalog/9978022934003681

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
isiz      =         2048
as[]      =         diskin2("fox.wav", 1, 0, 1)
fs1       =         pvsanal(as[0], isiz, isiz/8, isiz, 1)
ihn, kt   pvsbuffer fs1, 10
fs2       =         pvsbufread(kt/2, ihn)
          outall    pvsynth(fs2)
          endin
</CsInstruments>
<CsScore>
i 1 0 9
e
</CsScore>
</CsoundSynthesizer>
