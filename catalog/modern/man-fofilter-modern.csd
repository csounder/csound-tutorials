<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-fofilter-modern.csd: A Filter That Rings Like a Formant
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1

  kfe:k = expseg:k(10, p3 * 0.9, 180, p3 * 0.1, 175)
  env:k = linen:k(0.1, 0.05, p3, 0.05)
  sig:a = buzz(env, kfe, sr / (2 * kfe), 1)
  fil:a = fofilter(sig, 900, 0.007, 0.04)
  outs fil * 3.9, fil * 3.9

endin
</CsInstruments>
<CsScore>
// sine wave

i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
