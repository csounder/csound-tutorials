<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// toot11f-modern.csd - Time-warping
// from An Instrument Design TOOTorial by Dr. Richard Boulanger
// MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 11
  amp:i  = ampdbfs(p4) / 2
  freq:i = p5

  string1:a = pluck(amp, freq, freq, 0, 1)
  string2:a = pluck(amp, freq * 1.003, freq * 1.003, 0, 1)
  outall(string1 + string2)
endin

</CsInstruments>
<CsScore>
t    0 60   4 400   8 60          // accelerando, then ritard
//s start dur  dBFS freq
i11  0    1    -20  200
i .  +    .    <    500
i .  .    .    0    800
i .  .    .    <    500
i .  .    .    -20  200
i .  .    .    0    1000
i .  .    .    <    600
i .  .    .    -20  200
i .  .    8    0    100

</CsScore>
</CsoundSynthesizer>
