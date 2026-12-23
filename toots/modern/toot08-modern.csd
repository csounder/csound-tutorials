<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// toot08-modern.csd - Soundin
// from An Instrument Design TOOTorial by Dr. Richard Boulanger
// MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr SoundFile
  amp:i     = p4
  skip:i    = p5
  attack:i  = p6
  release:i = p7
  revTime:i = p8
  revGain:i = p9

  env:a   = linen(amp, attack, p3, release)
  voice:a = diskin:a("hellorcb.aif", 1, skip)    // file, speed, skip time
  dry:a   = voice * env
  wet:a   = nreverb(voice, revTime, 0) * revGain
  outall(dry + wet)
endin

</CsInstruments>
<CsScore>
//  instrument   start  dur   amp  skip  attack  release  revTime  revGain
i   "SoundFile"  0      2.28  0.3  0     0.03    0.1      1.5      0.25
i   "SoundFile"  4      1.6   0.3  1.6   0.1     0.1      1.1      0.4
i   "SoundFile"  5.5    2.28  0.3  0     0.5     0.1      2.1      0.2
i   "SoundFile"  6.5    2.28  0.4  0     0.01    0.1      1.1      0.1
i   "SoundFile"  8      2.28  0.5  0.1   0.01    0.1      0.1      0.1

</CsScore>
</CsoundSynthesizer>
