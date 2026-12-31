<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-week7_1-modern.csd: Lesson 7: Noise
// Keith Hamel. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // A SINE WAVE

instr 1

  sig:a = rand:a(0.854)  // produce values between -10000 and 1000
  outall sig*0.158

endin
</CsInstruments>
<CsScore>
//       st      dur     amp

i 1 0 2 -
</CsScore>
</CsoundSynthesizer>
