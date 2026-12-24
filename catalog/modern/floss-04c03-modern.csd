<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04c03-modern.csd: Ring Modulation with Three Partials
// Alex Hofmann. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // sine
Tab2@global:i = ftgen(2, 0, 1024, 10, 1, 1, 1)  // 3 harmonics

// written by Alex Hofmann (Mar. 2011)

instr 1                            // Ring-Modulation (no DC-Offset)
  Sine1:a = poscil:a(0.3, 200, 2)  // -> [200, 400, 600] Hz
  Sine2:a = poscil:a(0.3, 600, 1)
  outall (Sine1 * Sine2) * 9.8
endin
</CsInstruments>
<CsScore>
i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
