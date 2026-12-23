<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-dubcar-modern.csd: Double Carrier FM, Formant at 1500 Hz
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 9, 1, 1, 0)

// dubcar.orc

// this instrument implements double carrier FM to impart a formant at 1500 Hz.

instr 1

  // p4  =  freq in Hz.
  // p5  =  amp
  // p6  =  modulation index
  // p7  =  fc2 AMP FACTOR

  i1:i = p6 * p4                 // imax
  i2:i = p7                      // FACTOR FOR REDUCING AMP OF fc2
  i3:i = int((1500 / p4) + 0.5)  // formant at freq of harmonic closest to 1500 Hz
  i3 = i3 * p4                   // fc2
  i4:i = p4                      // fc1

  mpenv1:a = linen:a(i1, p3 * 0.1, p3, p3 * 0.9)
  mpenv2:a = linen:a(p5, 0.01, p3, 0.01)
  mpenv3:a = linen:a(mpenv2 * 0.2, 0.04, p3, 0.04)

  a1:a = oscili:a(mpenv1, i4, 1)
  a2:a = oscili:a(mpenv2, a1 + p4, 1)
  a3:a = i2 * a1
  a4:a = oscili:a(mpenv3, a3 + i3, 1)
  outall a2 + a4

endin
</CsInstruments>
<CsScore>
// dubcar.s

// This is a sample score for the double carrier instrument

// sine wave

f 0 1
i 1 0   .1  261 .305 2.6 .2
i 1 .5  .5  440 .    .   .
i 1 1.5 1.5 880 .    .   .
i 1 4   3   261 .    .   .
e
</CsScore>
</CsoundSynthesizer>
