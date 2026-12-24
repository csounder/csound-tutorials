<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-fmfeed1a-modern.csd: An Oscillator That Bends Itself
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

instr 1
  fm1:a init 0
  fm2:a init 0
  sine:i = 1
  caramp:i = p4
  carfreq:i = p5
  feedscale:i = p6
  amp:k = linseg:k(0, p3 * 0.01, 1, p3 * 0.98, 1, p3 * 0.01, 0)
  feedamp:k = linseg:k(0, p3 * 0.03, 1, p3 * 0.97, 0)
  feedampinv:k = linseg:k(1, p3 * 0.03, 0, p3 * 0.97, 1)
  fm1 = oscili:a(caramp, (carfreq + fm2) + feedampinv, sine)
  fm2 = (fm1 * feedscale) * feedamp
  sig:a = fm1 * amp
  // display   afm1, .25
  // display   afm2, .25
  outall sig / 5851
endin
</CsInstruments>
<CsScore>
i 1 0 6 5000 200 .02
s
i 1 0 6 5000 200 .03
s
i 1 0 6 5000 200 .04
s
i 1 0 6 5000 200 .05
s
i 1 0 6 5000 200 .06
s
i 1 0 6 5000 200 .07
s
i 1 0 6 5000 200 .08
s
i 1 0 6 5000 200 .09
s
i 1 0 6 5000 200 .1
s
i 1 0 6 5000 200 .11
e
</CsScore>
</CsoundSynthesizer>
