<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// risset-octave-modern.csd: Gradual Change of Octave
// after Jean-Claude Risset. From The Csound Catalog: Risset Catalog. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 128, 8, 0, .5, 0, 63.5, 1, 63.5, 0, .5, 0)

// ;; design to produce gradual change of octave, from risset
// ;; figure 3.31 from dodge & jerse, p.99

instr 1
  phsoff:i = (65 / 5) * 0.01

  ka1:k = p4
  kf1:k = 1 / p3
  ph1:i = 0
  amp1:k = oscil:k(ka1, kf1, 2, ph1)
  freq1:k = p5
  sig1:a = oscil:a(amp1, freq1, 1)

  ka2:k = p4
  kf2:k = 1 / p3
  ph2:i = ph1 + phsoff
  amp2:k = oscil:k(ka2, kf2, 2, ph2)
  freq2:k = p5 * 2
  sig2:a = oscil:a(amp2, freq2, 1)

  ka3:k = p4
  kf3:k = 1 / p3
  ph3:i = ph2 + phsoff
  amp3:k = oscil:k(ka3, kf3, 2, ph3)
  freq3:k = p5 * 3
  sig3:a = oscil:a(amp3, freq3, 1)

  ka4:k = p4
  kf4:k = 1 / p3
  ph4:i = ph3 + phsoff
  amp4:k = oscil:k(ka4, kf4, 2, ph4)
  freq4:k = p5 * 4
  sig4:a = oscil:a(amp4, freq4, 1)

  ka5:k = p4
  kf5:k = 1 / p3
  ph5:i = ph4 + phsoff
  amp5:k = oscil:k(ka5, kf5, 2, ph5)
  freq5:k = p5 * 5
  sig5:a = oscil:a(amp5, freq5, 1)

  add:a = sig1 + sig2 + sig3 + sig4 + sig5
  env:k = linseg:k(0, p3 / 2, 1, p3 / 2, 0)
  aout:a = add * env
  outall aout
endin
</CsInstruments>
<CsScore>
// SCORE FOR 3.31

// p1 p2 p3 p4 p5
//inst start length amp  freq
i 1    0.00  15.00  .153 100
</CsScore>
</CsoundSynthesizer>
