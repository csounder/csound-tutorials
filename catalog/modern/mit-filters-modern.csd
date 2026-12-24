<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-filters-modern.csd: Write Your Own Reson
// MIT, examples from the class. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// two instruments to do second order digital filtering
// score data:  p5 = center freq,   p6 = bandwidth  (CPS)

instr 1
  setksmps 1
  yt1:a init 0
  yt2:a init 0

  i3:i = exp(-6.283185 * p6 / sr)
  i2:i = 4 * i3 * cos(6.283185 * p5 / sr) / (1 + i3)
  i1:i = (1 - i3) * sqrt(1 - i2 * i2 / (4 * i3))  // for scale 1

  // i4       =         (i3+1)
  // i1       =         sqrt((1-i3)/i4*(i4*i4-i2*i2)            ;FOR SCALE 2

  sig:a = rand:a(p4)

  filt:a = i1 * sig + i2 * yt1 - i3 * yt2
  yt2 = yt1
  yt1 = filt

  aout:a = linen:a(filt, 0.01, p3, 0.01)
  outall aout * 15.9
endin

instr 2
  setksmps 1
  sig:a = rand:a(p4)
  filt:a = reson(sig, p5, p6, 1)
  aout:a = linen:a(filt, 0.01, p3, 0.01)
  outall aout * 15.9
endin
</CsInstruments>
<CsScore>
i 1 0 3 .2 500 200
i 2 4 3 .2 500 200
e
</CsScore>
</CsoundSynthesizer>
