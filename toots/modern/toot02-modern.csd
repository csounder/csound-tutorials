<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// toot02-modern.csd - P-Fields
// from An Instrument Design TOOTorial by Dr. Richard Boulanger
// MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr Tone
  amp:i  = p4
  freq:i = p5

  tone:a = poscil(amp, freq)
  outall(tone)
endin

</CsInstruments>
<CsScore>
//  instrument  start  dur  amp     freq
i   "Tone"      0      1    0.0625  880
i   "Tone"      1.5    1    0.125   440
i   "Tone"      3      1    0.25    220
i   "Tone"      4.5    1    0.5     110
i   "Tone"      6      1    0.98    55

</CsScore>
</CsoundSynthesizer>
