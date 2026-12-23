<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// toot07-modern.csd - Crossfade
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

// our own opcode: three detuned oscillators in one line
opcode Chorus(amp:a, freq:k, detune:i, wave:i):(a)
  mid:a   = poscil3(amp, freq, wave)
  above:a = poscil3(amp, freq * (1 + detune), wave)
  below:a = poscil3(amp, freq * (1 - detune), wave)
  xout(mid + above + below)
endop

instr Crossfade
  amp:i        = ampdbfs(p4) / 6
  freq:i       = cpspch(p5)
  attack:i     = p6
  release:i    = p7
  vibRate:i    = p8
  vibDepth:i   = p9
  vibPart:i    = p10
  waveA:i      = p11
  waveB:i      = p12
  returnPart:i = p13                  // how much of the note fades back

  fade:i  = 0.01
  delay:i = p3 * (1 - vibPart)
  hold:i  = p3 - (delay + fade)
  vib:k   = lfo(linseg:k(0, delay, vibDepth, hold, vibDepth, fade, 0), vibRate)

  env:a  = linen(amp, attack, p3, release)
  first:a  = Chorus(env, freq + vib, 0.003, waveA)
  second:a = Chorus(env, freq + vib, 0.002, waveB)

  cross:a = linseg(0, p3 * (1 - returnPart), 1, p3 * returnPart, 0)
  outall(first * (1 - cross) + second * cross)
endin

</CsInstruments>
<CsScore>
//  instrument   start  dur  dBFS  pitch  attack  release  rate  depth  part  waveA  waveB  return
i   "Crossfade"  0      5    6     8.07   0.03    0.1      5     6      0.99  1      2      0.1
i   "Crossfade"  6      5    6     8.09   0.03    0.1      5     6      0.99  1      3      0.1
i   "Crossfade"  12     8    6     8.07   0.03    0.1      5     6      0.99  1      4      0.1

</CsScore>
</CsoundSynthesizer>
