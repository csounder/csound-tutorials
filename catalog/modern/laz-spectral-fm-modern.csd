<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-spectral-fm-modern.csd: Modulated Spectrum of a Violin
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  Sname:S = "violin.aif"
  sig:a = diskin2:a(Sname, p5, 0, 1)
  cps:k, amp:k ptrack sig, 1024
  cps = port(cps, 0.01)
  mod:a = oscili:a(p4 * cps, cps * 2.33)
  fs1:f = pvsanal(sig, 1024, 1, 1024, 1)
  fs2:f = pvshift(fs1, mod, 0)
  ahr:a = pvsynth(fs2)
  outall ahr * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 4 0 1
i 1 4 4 1 1
i 1 8 6 5 .5
e
</CsScore>
</CsoundSynthesizer>
