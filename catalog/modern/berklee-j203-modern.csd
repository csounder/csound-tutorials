<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-j203-modern.csd: Study 2.3: Phase and Loudness
// Jacob Joaquin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1
  phase:i = p4
  osc1:a = oscil:a(0.305, 440, 1)
  osc2:a = oscil:a(0.305, 440, 1, phase)
  mix:a = osc1 + osc2
  outall mix
endin
</CsInstruments>
<CsScore>
i 1 0  2 0
i 1 3  2 .125
i 1 6  2 .25
i 1 9  2 .375
i 1 12 2 .5
i 1 15 2 .625
i 1 18 2 .75
i 1 21 2 .875
i 1 25 2 1
</CsScore>
</CsoundSynthesizer>
