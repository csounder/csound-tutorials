<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-j202-modern.csd: Study 2.2: Phase of a Pan
// Jacob Joaquin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 2, -2, 0, 1)

instr 1
  phase:i = p4
  kosc1:k = oscil:k(1, 1, 2, phase)
  aosc1:a = oscil:a(0.854, 262, 1)
  outs aosc1 * sqrt(1 - kosc1), aosc1 * sqrt(kosc1)
endin
</CsInstruments>
<CsScore>
i 1 0 2 0
i 1 3 2 .5
</CsScore>
</CsoundSynthesizer>
