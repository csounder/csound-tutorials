<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// toot03-modern.csd - Envelopes
// from An Instrument Design TOOTorial by Dr. Richard Boulanger
// MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr Tone
  amp:i     = p4
  freq:i    = p5
  attack:i  = p6
  release:i = p7

  env:a  = linen(amp, attack, p3, release)
  tone:a = poscil(env, freq)
  outall(tone)
endin

</CsInstruments>
<CsScore>
//  instrument  start  dur  amp   freq  attack  release
i   "Tone"      0      1    0.3   440   0.05    0.7
i   "Tone"      1.5    1    0.3   440   0.9     0.1
i   "Tone"      3      1    0.15  880   0.02    0.98
i   "Tone"      4.5    1    0.15  880   0.7     0.01
i   "Tone"      6      2    0.6   220   0.5     0.5

</CsScore>
</CsoundSynthesizer>
