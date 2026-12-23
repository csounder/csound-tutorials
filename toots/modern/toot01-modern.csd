<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// toot01-modern.csd - Play One Note
// from An Instrument Design TOOTorial by Dr. Richard Boulanger
// MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr Tone
  tone:a = poscil(0.3, 440)     // amp, freq (sine wave by default)
  outall(tone)
endin

</CsInstruments>
<CsScore>
//  instrument  start  dur
i   "Tone"      0      4

</CsScore>
</CsoundSynthesizer>
