<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// toot11g-modern.csd - Sections and extra time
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
i11  0    2    0    100
f0   4                             // the f0 statement
s                                  // the section statement
i11  0    1    0    800
i .  +    .    .    400
i .  .    .    .    100
f0   5
s
i11  0    4    0    50

</CsScore>
</CsoundSynthesizer>
