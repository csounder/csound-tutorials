<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// toot11e-modern.csd - Tempo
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
//s start dur  dBFS freq
i11  0    .5   0    200            // durations cut in half
i .  +    .    <    <
i .  .    .    <    400
i .  .    .    <    <
i .  .    2    -20  200
s
f0   1                   // one second of silence
s
t    0    120                     // double time via tempo
//s start dur  dBFS freq
i11  0    1    0    200
i .  +    .    <    <
i .  .    .    <    400
i .  .    .    <    <
i .  .    4    -20  200

</CsScore>
</CsoundSynthesizer>
