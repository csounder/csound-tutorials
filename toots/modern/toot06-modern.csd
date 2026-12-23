<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// toot06-modern.csd - GENs
// from An Instrument Design TOOTorial by Dr. Richard Boulanger
// MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// global waveforms, built once when the orchestra is loaded
Sine@global:i  = ftgen(1, 0, 8192, 10, 1)
Saw@global:i   = ftgen(2, 0, 8192, 10, 1, .5, .3, .25, .2, .167, .14, .125, .111)
Square@global:i = ftgen(3, 0, 8192, 10, 1, 0, .3, 0, .2, 0, .14, 0, .111)
Pulse@global:i = ftgen(4, 0, 8192, 10, 1, 1, 1, 1, .7, .5, .3, .1)

instr WaveChorus
  amp:i      = ampdbfs(p4) / 3
  freq:i     = cpspch(p5)
  attack:i   = p6
  release:i  = p7
  vibRate:i  = p8
  vibDepth:i = p9
  vibPart:i  = p10
  wave:i     = p11                    // 1 sine, 2 saw, 3 square, 4 pulse

  fade:i  = 0.01
  delay:i = p3 * (1 - vibPart)
  hold:i  = p3 - (delay + fade)
  vib:k   = lfo(linseg:k(0, delay, vibDepth, hold, vibDepth, fade, 0), vibRate)

  env:a   = linen(amp, attack, p3, release)
  mid:a   = poscil3(env, freq + vib, wave)
  above:a = poscil3(env, freq * 1.001 + vib, wave)
  below:a = poscil3(env, freq * 0.999 + vib, wave)
  outall(mid + above + below)
endin

</CsInstruments>
<CsScore>
//  instrument    start  dur  dBFS  pitch  attack  release  rate  depth  part  wave
i   "WaveChorus"  0      2    -4    8.00   0.03    0.7      6     9      0.8   1
i   "WaveChorus"  3      2    -4    8.02   0.03    0.7      6     9      0.8   2
i   "WaveChorus"  6      2    -4    8.04   0.03    0.7      6     9      0.8   3
i   "WaveChorus"  9      3    -4    8.05   0.03    0.7      6     9      0.8   4

</CsScore>
</CsoundSynthesizer>
