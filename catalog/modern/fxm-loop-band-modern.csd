<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-loop-band-modern.csd: Rhythm from Loopseg
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1)

instr 1
  setksmps 1
  dclick:k = linen:k(1, 0.1, p3, 0.1)
  freq1:k = expon:k(p6, p3, p7)
  lpl:k = loopseg(freq1, 0, 0, 0, 0.01, p4, 1, 0, 0)
  sigl:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  sigr:a = sigl
  sig:a = sigl + sigr
  sig = sig * lpl
  outall (sig * dclick) * 0.43
endin
</CsInstruments>
<CsScore>
// ENTER BPM HERE!

// ENTER BEATS PER MEASURE HERE!

i 1 0    4.4 1 440 5.454545 0.681818  // 1 bar ofsixteenth to quarter notes
i 1 4.4  4.4 1 440 2.727273 174.545455  // 1 bar ofsixteenth to quarter notes
i 1 8.8  4.4 1 440 5.454545 698.181818  // 1 bar of eighth note triplets morphing to sixteenth trips
i 1 13.2 4.4 1 440 2.727273 698.181818  // 1 bar ofsixteenth to quarter notes
i 1 17.6 4.4 1 440 2.727273 1396.363636  // 1 bar ofsixteenth to quarter notes
i 1 22   4.4 1 440 2.727273 2792.727273  // 1 bar ofsixteenth to quarter notes
i 1 26.4 4.4 1 440 2.727273 5585.454545  // 1 bar ofsixteenth to quarter notes
s
i 1 0    4.4 1 440 0.681818   5.454545  // 1 bar ofsixteenth to quarter notes
i 1 4.4  4.4 1 440 174.545455 2.727273  // 1 bar ofsixteenth to quarter notes
i 1 8.8  4.4 1 440 698.181818 5.454545  // 1 bar of eighth note triplets morphing to sixteenth trips
i 1 13.2 4.4 1 440 698.181818 2.727273  // 1 bar ofsixteenth to quarter notes
</CsScore>
</CsoundSynthesizer>
