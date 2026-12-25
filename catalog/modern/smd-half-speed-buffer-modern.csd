<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smd-half-speed-buffer-modern.csd: Live, at Half Speed
// Victor Lazzarini. From The Csound Catalog: Spectral Music Design, by Victor Lazzarini. Modern (Csound 7) style.
// From the book Spectral Music Design by Victor Lazzarini (Oxford University Press): https://find.library.upenn.edu/catalog/9978022934003681

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  siz:i = 2048
  as[] = diskin2("fox.wav", 1, 0, 1)
  fs1:f = pvsanal(as[0], siz, siz / 8, siz, 1)
  ihn:i, kt:k pvsbuffer fs1, 10
  fs2:f = pvsbufread(kt / 2, ihn)
  outall pvsynth(fs2)
endin
</CsInstruments>
<CsScore>
i 1 0 9
e
</CsScore>
</CsoundSynthesizer>
