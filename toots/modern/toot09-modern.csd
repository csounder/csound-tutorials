<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// toot09-modern.csd - Global Stereo Reverb
// from An Instrument Design TOOTorial by Dr. Richard Boulanger
// MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

send@global:a = init(0)               // a global bus feeding the reverb

instr SoundFile
  amp:i     = p4
  skip:i    = p5
  attack:i  = p6
  release:i = p7
  pan:i     = p8                      // 0 left, 0.5 center, 1 right
  revSend:i = p9

  env:a   = linen(amp, attack, p3, release)
  voice:a = diskin:a("hellorcb.aif", 1, skip) * env

  left:a, right:a = pan2(voice, pan)
  out(left, right)
  send += voice * revSend
endin

instr Reverb                          // comes last, so it runs last
  feedback:i = p4
  left:a, right:a = reverbsc(send, send, feedback, 12000)
  out(left, right)
  send = 0
endin

</CsInstruments>
<CsScore>
//  instrument   start  dur   feedback
i   "Reverb"     0      13.5  0.85

//  instrument   start  dur   amp  skip  attack  release  pan  revSend
i   "SoundFile"  0      1.2   0.5  0     0.02    0.1      0    0.2
i   "SoundFile"  2      1.4   0.5  0     0.03    0.1      1    0.3
i   "SoundFile"  3.5    2.28  0.5  0     0.9     0.1      0.5  0.1
i   "SoundFile"  4.5    2.28  0.5  0     1.2     0.1      1    0.2
i   "SoundFile"  5      2.28  0.5  0     0.2     0.1      0    0.3
i   "SoundFile"  9      2.28  0.7  0     0.1     0.1      0.5  0.03

</CsScore>
</CsoundSynthesizer>
