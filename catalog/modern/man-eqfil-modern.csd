<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-eqfil-modern.csd: Equalizer Band
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1

  kcf:k = p4
  kfe:k = expseg:k(10, p3 * 0.9, 1800, p3 * 0.1, 175)
  env:k = linen:k(0.03, 0.05, p3, 0.05)  // low amplitude is needed to avoid clipping
  sig:a = buzz(env, kfe, sr / (2 * kfe), 1)
  fil:a = eqfil(sig, kcf, 200, 10)
  outs (fil * 20) * 0.86, (fil * 20) * 0.86

endin
</CsInstruments>
<CsScore>
// a sine wave.

i 1 0 10 200  // filter centre freq=200
i 1 + 10 1500  // filter centre freq=1500
e
</CsScore>
</CsoundSynthesizer>
