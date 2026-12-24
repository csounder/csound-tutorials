<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-linen-modern.csd: Linen
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // sine wave

instr 1
  // p4=amp
  // p5=freq
  // p6=attack time
  // p7=release time
  res:a = linen:a(p4, p6, p3, p7)
  sig:a = poscil:a(res, p5, 1)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
//ins strt dur amp freq attack release
i 1   0    1   .5  440  0.5    0.7
i 1   1.5  1   .2  440  0.9    0.1
i 1   3    1   .2  880  0.02   0.99
i 1   4.5  1   .2  880  0.7    0.01
i 1   6    3   .7  220  0.5    0.5
e
</CsScore>
</CsoundSynthesizer>
