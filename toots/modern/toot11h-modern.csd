<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// toot11h-modern.csd - Sort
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

instr 6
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

instr 11
  amp:i  = ampdbfs(p4) / 2
  freq:i = p5

  string1:a = pluck(amp, freq, freq, 0, 1)
  string2:a = pluck(amp, freq * 1.003, freq * 1.003, 0, 1)
  outall(string1 + string2)
endin

</CsInstruments>
<CsScore>
//s start dur  dBFS freq
i11  0    1    -20  100            // the plucked strings
i .  +    .    <    <
i .  .    .    <    <
i .  .    .    0    800
i .  .    .    <    <
i .  .    .    <    <
i .  .    .    -20  100
i .  .    .    0    1000
i .  .    .    <    <
i .  .    .    <    <
i .  .    .    <    <
i .  .    .    -20  <
i .  .    8    0    50

//s start dur  dBFS pitch     atk  rel  rate  depth part  wave
i6   0    2    -4   9.00      .03  .1   6     5     .4    1
i6   2    2    -4   9.02      .03  .1   6     5     .4    2
i6   4    2    -4   9.04      .03  .1   6     5     .4    3
i6   6    4    -4   9.05      .05  .1   6     5     .4    4

</CsScore>
</CsoundSynthesizer>
