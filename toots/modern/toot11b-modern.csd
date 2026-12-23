<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// toot11b-modern.csd - The + sign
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
i11  0    1    0    200            // with +
i .  +    .    .    300
i .  .    .    .    500
s
f0   1                   // one second of silence
s
//s start dur  dBFS freq
i11  0    1    0    200            // written out
i11  1    1    0    300
i11  2    1    0    500

</CsScore>
</CsoundSynthesizer>
