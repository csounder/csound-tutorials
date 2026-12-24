<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-j204-modern.csd: Study 2.4: Notes without Clicks
// Jacob Joaquin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1
  bias:i = p5
  osc1:a = oscil:a(0.854, cpspch(p4), 1, bias)
  outall osc1
endin
</CsInstruments>
<CsScore>
i 1 0 .25  7.00 0
i 1 + .    .    .
i 1 + .    .    .
i 1 + .    7.02 .
i 1 + .    7.03 .
i 1 + .    .    .
i 1 + .    .    .
i 1 + .    7.05 .
i 1 + .333 7.07 .
i 1 + .    7.05 .
i 1 + .    7.03 .
i 1 + .    7.05 .
i 1 + .    7.03 .
i 1 + .    6.10 .
i 1 + 1    7.00 .
s
f 0 1
s
i 1 0 .25  7.00 0
i 1 + .    .    -1
i 1 + .    .    .
i 1 + .    7.02 .
i 1 + .    7.03 .
i 1 + .    .    .
i 1 + .    .    .
i 1 + .    7.05 .
i 1 + .333 7.07 .
i 1 + .    7.05 .
i 1 + .    7.03 .
i 1 + .    7.05 .
i 1 + .    7.03 .
i 1 + .    6.10 .
i 1 + 1    7.00 .
e
</CsScore>
</CsoundSynthesizer>
