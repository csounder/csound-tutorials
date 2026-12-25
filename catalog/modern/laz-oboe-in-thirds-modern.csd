<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-oboe-in-thirds-modern.csd: Oboe in Parallel Thirds
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  siz:i = 2048
  Sf:S = "mu_oboeScale.aif"
  sig:a = diskin2:a(Sf, 1)
  fs1:f = pvsanal(sig, siz, siz / 8, siz, 1)
  fs2:f = pvscale(fs1, p4, 1)
  ahr:a = pvsynth(fs2)
  adi:a = delay(sig, siz * 1.125 / sr)
  outall linenr:a(ahr * p6 + adi * p5, 0.02, 0.1, 0.01)
endin
</CsInstruments>
<CsScore>
i 1 0 9 1.25 .5 .5
i 1 0 9 .75  0  .4
e
</CsScore>
</CsoundSynthesizer>
