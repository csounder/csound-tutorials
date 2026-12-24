<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-j401-modern.csd: Study 4.1: An Oscillator from Two Opcodes
// Jacob Joaquin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1
  amp:i = p4
  freq:i = p5

  aphasor:a = phasor:a(freq)

  atable:a = table:a(aphasor * 8192, 1, 0, 0, 1)
  outall atable * amp
endin
</CsInstruments>
<CsScore>
i 1 0 2 .854 262
</CsScore>
</CsoundSynthesizer>
