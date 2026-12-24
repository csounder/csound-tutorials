<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-week12_4-modern.csd: Lesson 12: Five Noisy Oscillators
// Keith Hamel. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 7, 0, 16, 1, 224, 1, 16, 0, 16, -1, 224, -1, 16, 0, 512, 0)  // GEN 7 FUNCTION TABLE

instr 1

  ist:i = cpspch(p5)                          // start pitch
  end:i = cpspch(p5 + 1.00)                   // end pitch

  kpitch:k = line:k(ist, p3, end)             // gliss from start to end
  env:k = linseg:k(0, p3 / 2, p4, p3 / 2, 0)  // up-down envelope
  krand:k = randi:k(kpitch * 0.03, kr)        // a band of frequencies
  index1:a = phasor:a(kpitch)
  index2:a = phasor:a(kpitch + 2)
  index3:a = phasor:a(kpitch - 2)
  index4:a = phasor:a(kpitch + 5)
  index5:a = phasor:a(kpitch - 5)
  sig1:a = table:a(index1 * 1024, 1)
  sig2:a = table:a(index2 * 1024, 1)
  sig3:a = table:a(index3 * 1024, 1)
  sig4:a = table:a(index4 * 1024, 1)
  sig5:a = table:a(index5 * 1024, 1)
  sig:a = (sig1 + sig2 + sig3 + sig4 + sig5) * 0.2

  outall sig * env                            // output signal

endin
</CsInstruments>
<CsScore>
//       st      dur     amp        pitch

i 1 0 2 .854 8.00  // MIDDLE C PLAYED FOR 2 SECONDS
</CsScore>
</CsoundSynthesizer>
