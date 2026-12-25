<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smd-piano-speaks-modern.csd: A Piano with the Voice of a Speaker
// Victor Lazzarini. From The Csound Catalog: Spectral Music Design, by Victor Lazzarini. Modern (Csound 7) style.
// From the book Spectral Music Design by Victor Lazzarini (Oxford University Press): https://find.library.upenn.edu/catalog/9978022934003681

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  siz:i = 2048
  as:a = diskin2:a("fox.wav", 1, 0, 1)
  as2:a = diskin2:a("mu_piano.aif", 1, 0, 1)
  fs1:f = pvsanal(dcblock2(as), siz, siz / 8, siz, 1)
  fs2:f = pvsanal(dcblock2(as2), siz, siz / 8, siz, 1)
  a2:a = pvsynth(pvsvoc(fs1, fs2, 1, 1))
  outall a2 * 8.5
endin
</CsInstruments>
<CsScore>
i 1 0 11
e
</CsScore>
</CsoundSynthesizer>
