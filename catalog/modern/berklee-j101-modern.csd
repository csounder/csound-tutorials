<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-j101-modern.csd: Study 1.1: DC Offset
// Jacob Joaquin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1
  bias:i = p4
  osc:a = oscil:a(0.305, 440, 1)
  osc = osc + bias
  outall osc
endin
</CsInstruments>
<CsScore>
i 1 0 2 0
i 1 3 2 .305
</CsScore>
</CsoundSynthesizer>
