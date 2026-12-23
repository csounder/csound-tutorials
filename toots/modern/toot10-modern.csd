<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// toot10-modern.csd - Filtered Noise
// from An Instrument Design TOOTorial by Dr. Richard Boulanger
// MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

send@global:a = init(0)

instr NoiseSweep
  amp:i       = p4
  startFreq:i = p5
  endFreq:i   = p6
  bandwidth:i = p7
  pan:i       = p8                    // 0 left, 0.5 center, 1 right
  revSend:i   = p9

  env:a   = linen(amp, 0.01, p3, 0.2)
  sweep:k = line(startFreq, p3, endFreq)
  noise:a = rand(0.5)
  band:a  = reson(noise, sweep, bandwidth, 2) * env   // 2 = keep the level even

  left:a, right:a = pan2(band, pan)
  out(left, right)
  send += band * revSend
endin

instr Reverb
  feedback:i = p4
  left:a, right:a = reverbsc(send, send, feedback, 12000)
  out(left, right)
  send = 0
endin

</CsInstruments>
<CsScore>
//  instrument    start  dur  feedback
i   "Reverb"      0      15   0.75
i   "Reverb"      15     10   0.93

//  instrument    start  dur  amp   from  to    bandwidth  pan   revSend
i   "NoiseSweep"  0      2    0.5   5000  500   20         0.85  0.1
i   "NoiseSweep"  3      1    0.5   1500  5000  30         0.05  0.1
i   "NoiseSweep"  5      2    0.5   850   1100  40         0.55  0.1
i   "NoiseSweep"  8      2    0.5   1100  8000  50         0.95  0.1
i   "NoiseSweep"  8      0.5  0.5   5000  1000  30         0.65  0.2
i   "NoiseSweep"  9      0.5  0.5   1000  8000  40         0.25  0.1
i   "NoiseSweep"  11     0.5  0.5   500   2100  50         0.86  0.2
i   "NoiseSweep"  12     0.5  0.5   2100  1220  75         0.04  0.1
i   "NoiseSweep"  13     0.5  0.5   1700  3500  100        0.55  0.2
i   "NoiseSweep"  15     5    0.25  8000  800   60         0.15  0.1

</CsScore>
</CsoundSynthesizer>
