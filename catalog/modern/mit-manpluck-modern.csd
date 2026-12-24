<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-manpluck-modern.csd: Guitar with Hammer-Ons
// Maney. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// guitar
instr 1
  amp:k = linseg:k(0.0, 0.015, p4, p3 - 0.065, p4, 0.05, 0.0)
  sig:a = pluck(amp, p5, p5, 0, 1)
  af1:a = reson(sig, 110, 80)
  af2:a = reson(sig, 220, 100)
  af3:a = reson(sig, 440, 80)
  aout:a = balance(0.6 * af1 + af2 + 0.6 * af3 + 0.4 * sig, sig)
  outall aout
endin

// hammer/pull
instr 2
  amp:k = linseg:k(0.0, 0.015, p4, p3 - 0.065, p4, 0.05, 0.0)
  freq:k = linseg:k(p5, p7 * p3, p5, 0.005, p6, (1 - p7) * p3 - 0.005, p6)
  sig:a = pluck(amp, freq, p5, 0, 1)
  af1:a = reson(sig, 110, 80)
  af2:a = reson(sig, 220, 100)
  af3:a = reson(sig, 440, 80)
  aout:a = balance(0.6 * af1 + af2 + 0.6 * af3 + 0.4 * sig, sig)
  outall aout
endin

// harmonics
instr 3
  amp:k = linseg:k(0.0, 0.015, p4, p3 - 0.035, p4, 0.02, 0.0)
  sig:a = pluck(amp, p5, p5, 0, 6)
  outall sig
endin
</CsInstruments>
<CsScore>
t 0 180
i 3 0  16 .751 164.8
i 3 1  3  .97  246.9
i 3 2  2  1.19 329.6
i 3 3  1  1.41 415.3
i 2 4  4  1.75 740   659.3 0.25
i 1 6  2  1.13 493.9
i 1 7  1  .876 415.3
i 2 8  8  1.5  554.4 493.9 0.125
i 1 10 2  1.04 415.3
i 1 11 1  .876 329.6
i 2 12 4  1.5  440   415.3 0.25
i 1 14 2  1.04 329.6
e
</CsScore>
</CsoundSynthesizer>
