<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-high-partials-late-modern.csd: High Partials Come Late
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

ifn:i = ftgen(1, 0, 514, 7, 0, 128, 1, 256, 1, 128, 1)
instr 1
  Sf:S = "celloop1.wav"
  a1:a = diskin2:a(Sf, 1, 0, 1)
  fs1:f = pvsanal(a1, 1024, 128, 1024, 1)
  ih:i, kt:k pvsbuffer fs1, 2
  fs2:f = pvsbufread2(kt, ih, 1, 1)
  a2:a = pvsynth(fs2)
  outall a2
endin
</CsInstruments>
<CsScore>
i 1 0 9
e
</CsScore>
</CsoundSynthesizer>
