<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// toot04-modern.csd - Chorusing
// from An Instrument Design TOOTorial by Dr. Richard Boulanger
// MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr Chorus
  amp:i     = ampdbfs(p4) / 3       // dBFS to linear, shared by 3 oscillators
  freq:i    = cpspch(p5)            // octave.pitch-class to Hz
  attack:i  = p6
  release:i = p7

  env:a   = linen(amp, attack, p3, release)
  mid:a   = poscil(env, freq)
  above:a = poscil(env, freq * 1.004)
  below:a = poscil(env, freq * 0.996)
  outall(mid + above + below)
endin

</CsInstruments>
<CsScore>
//  instrument  start  dur  dBFS  pitch  attack  release
i   "Chorus"    0      1    -15   8.04   0.1     0.7
i   "Chorus"    1      1    -20   8.02   0.07    0.6
i   "Chorus"    2      1    -15   8.00   0.05    0.5
i   "Chorus"    3      1    -20   8.02   0.05    0.4
i   "Chorus"    4      1    -5    8.04   0.1     0.5
i   "Chorus"    5      1    -10   8.04   0.05    0.5
i   "Chorus"    6      2    -0.5  8.04   0.03    1

</CsScore>
</CsoundSynthesizer>
