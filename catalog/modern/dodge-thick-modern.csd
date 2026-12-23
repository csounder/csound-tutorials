<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-thick-modern.csd: Thick Sines
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 9, 1, 1, 0)

// thick.o

// this instrument produces "thickened" sine tones by adding together
// five closely-tuned sine tones.
// to create a beating effect between the frequencies of the component
// oscillators, add or subtract a small frequency dependant number to p4.

instr 1, 2, 3

  // p4 = frequency in octave.decimal notation
  // p5 = amplitude

  i1:i = cpsoct(p4)                                   // converts freq from octave.decimal to HZ

  // create two frequency components above the note
  // indicated by multiplying the octave.decimal
  // specification of the note by small constants
  // and adding the result to the HZ value of I1.

  i2:i = i1 + (p4 * 0.13)
  i3:i = i1 + (p4 * 0.23)

  // create two beating components below the note
  // in the same way
  i4:i = i1 - (p4 * 0.19)
  i5:i = i1 - (p4 * 0.11)

  a1:a = oscili:a(p5, i1, 1)                          // F1 is a sine function
  a2:a = oscili:a(p5, i2, 1)
  a3:a = oscili:a(p5, i3, 1)
  a4:a = oscili:a(p5, i4, 1)
  a5:a = oscili:a(p5, i5, 1)

  aout:a = a1 + a2 + a3 + a4 + a5

  env:a = linseg:a(0, p3 / 2, 1, p3 / 2, 0, 0.01, 0)  // the "teepee" envelope for the tone

  outall env * aout
endin
</CsInstruments>
<CsScore>
// Thick.s

//  start dur freq amp
i 1 1     3   6.1  .0763
i . +     .   7.2
i . +     .   8.3
i . +     .   9.4
s
i 1 1 4 6.3 .0458
i 2 1 4 2.1 .0458
i 3 1 4 9.9 .0458
e
</CsScore>
</CsoundSynthesizer>
