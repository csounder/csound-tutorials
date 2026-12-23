<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// toot05-modern.csd - Vibrato
// from An Instrument Design TOOTorial by Dr. Richard Boulanger
// MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr VibratoChorus
  amp:i      = ampdbfs(p4) / 3
  freq:i     = cpspch(p5)
  attack:i   = p6
  release:i  = p7
  vibRate:i  = p8
  vibDepth:i = p9                     // in Hz
  vibPart:i  = p10                    // how much of the note has full vibrato

  fade:i  = 0.01
  delay:i = p3 * (1 - vibPart)
  hold:i  = p3 - (delay + fade)

  depth:k = linseg(0, delay, vibDepth, hold, vibDepth, fade, 0)
  vib:k   = lfo(depth, vibRate)

  env:a   = linen(amp, attack, p3, release)
  mid:a   = poscil(env, freq + vib)
  above:a = poscil(env, freq * 1.005 + vib)
  below:a = poscil(env, freq * 0.995 + vib)
  outall(mid + above + below)
endin

</CsInstruments>
<CsScore>
//  instrument       start  dur  dBFS  pitch  attack  release  rate  depth  part
i   "VibratoChorus"  0      3    -4    10.00  0.1     0.7      7     6      0.4
i   "VibratoChorus"  4      3    -4    10.02  1       0.2      6     6      0.4
i   "VibratoChorus"  8      4    -4    10.04  2       1        5     6      0.4

</CsScore>
</CsoundSynthesizer>
