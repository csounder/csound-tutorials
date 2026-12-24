<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-fog-modern.csd: FOG: FOF Grains from a Recording
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 131072, 1, "fox.wav", 0, 0, 0)
Tab2@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)

instr 1

  // p4 = transposition factor
  // p5 = speed factor
  // p6 = function table for grain data
  i1:i = sr / ftlen(1)                                    // scaling to reflect sample rate and table length
  a1:a = phasor:a(i1 * p5)                                // index for speed
  sigl:a = fog(0.5, 15, p4, a1, 1, 0, 0.01, 0.5, 0.01, 30, 1, 2, p3) // left channel
  sigr:a = fog(0.4, 25, p4 + 0.2, a1, 1, 0, 0.01, 0.5, 0.01, 30, 1, 2, p3, 0.5) // right channel
  outs sigl, sigr
endin
</CsInstruments>
<CsScore>
i 1 0 10 .7  .1
i 1 + 4  1.2 2
e
</CsScore>
</CsoundSynthesizer>
