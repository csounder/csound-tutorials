<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-02_01_6b-modern.csd: Three Approximations to a Bell, with reinit
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab11@global:i = ftgen(11, 0, 1024, 9, 1, 1, 0)

// accci:     02_01_6b.orc
// timbre:    bell
// synthesis: additive with same units(02)
// basic instrument(01)
// additive bell with EXPON
// coded:     jpg 8/93

instr 1            // *****************************************************************
  dur:i = p3
  amp:i = p4 / 11  // scale iamp to the number of oscillators
  fqc:i = p5

  ae1:a = expon:a(amp, dur, 1)
  ae2:a = expon:a((amp * 0.67), (dur * 0.9), 1)
  ae3:a = expon:a(amp, (dur * 0.65), 1)
  ae4:a = expon:a((amp * 1.8), (dur * 0.55), 1)
  ae5:a = expon:a((amp * 2.67), (dur * 0.325), 1)
  ae6:a = expon:a((amp * 1.67), (dur * 0.35), 1)
  ae7:a = expon:a((amp * 1.46), (dur * 0.25), 1)
  ae8:a = expon:a((amp * 1.33), (dur * 0.2), 1)
  ae9:a = expon:a((amp * 1.33), (dur * 0.15), 1)
  e10:a = expon:a(amp, (dur * 0.1), 1)
  e11:a = expon:a((amp * 1.33), (dur * 0.075), 1)

  a1:a = oscili:a(ae1, (fqc * 0.56), 11)
  a2:a = oscili:a(ae2, (fqc * 0.56 + 1), 11)
  a3:a = oscili:a(ae3, (fqc * 0.92), 11)
  a4:a = oscili:a(ae4, (fqc * 0.92 + 1.7), 11)
  a5:a = oscili:a(ae5, (fqc * 1.19), 11)
  a6:a = oscili:a(ae6, (fqc * 1.7), 11)
  a7:a = oscili:a(ae7, (fqc * 2), 11)
  a8:a = oscili:a(ae8, (fqc * 2.74), 11)
  a9:a = oscili:a(ae9, (fqc * 3), 11)
  a10:a = oscili:a(e10, (fqc * 3.76), 11)
  a11:a = oscili:a(e11, (fqc * 4.07), 11)

  outall (a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9 + a10 + a11) / 32768

endin
</CsInstruments>
<CsScore>
// ACCCI: 02_01_6B.SCO
// coded: jpg 8/93

// GEN functions
// waveform

// score

//       idur  iamp    ifqc
i 1 0 20 20000 440
i 1 + 4  .     633
i 1 . .  .     211
i 1 . .  .     999

s

i 1 1 20 1500 633
i 1 + 4  .    211
i 1 . .  .    999
i 1 . .  .    80

e
</CsScore>
</CsoundSynthesizer>
