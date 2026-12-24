<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04c04-modern.csd: Amplitude Modulation with Three Partials
// Alex Hofmann. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // sine
Tab2@global:i = ftgen(2, 0, 1024, 10, 1, 1, 1)  // 3 harmonics

// written by Alex Hofmann (Mar. 2011)

instr 1                            // Amplitude-Modulation
  Offset:a = linseg:a(0, 1, 0, 5, 1, 3, 0)
  Sine1:a = poscil:a(0.3, 230, 2)  // -> [230, 460, 690] Hz
  Sine2:a = poscil:a(0.3, 600, 1)
  outall ((Sine1 + Offset) * Sine2) * 2.2
endin
</CsInstruments>
<CsScore>
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
