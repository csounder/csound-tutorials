<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-cheby-keys-modern.csd: Chebyshev Tones
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 513, 10, 1)  // SINE
Tab3@global:i = ftgen(3, 0, 513, 10, 3, 1, 0, .25, .3, .76)
Tab4@global:i = ftgen(4, 0, 513, 9, 1, 1, 90)  // COSINE
Tab5@global:i = ftgen(5, 0, 513, 10, 1, .2, 0, .06, 0, .4)  // ALTERED SINE
Tab8@global:i = ftgen(8, 0, 256, 7, 0, 0, 1, 128, 1, 0, -1, 128, -1)  // SQUARE
Tab31@global:i = ftgen(31, 0, 513, 13, 1, 1, .9, .8, .7, .6, .5, .4, .3, .2, .1)  // GEN 13 FOR TABLE LOOK UP
Tab32@global:i = ftgen(32, 0, 513, 13, 1, 1, .9, .8, .7, .6, .7, .8, .9, 1)  // GEN 13 FOR TABLE LOOK UP

instr 1

  note:i = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc, 0, 0.5, 0.01)

  i1:i = note
  // long or short cheby variant
  k1:k = linen:k(0.5, 3 * 0.4, 3, 5 * 0.2)                // driving oscil env
  k2:k = line:k(1, 3, 0.5)
  k1 = k2 * k1
  k10:k = expseg:k(0.0001, 3 / 20, 0.142, 0.85 * 3, 0.142 * 0.8, 3, 0.0001) // amp env
  a1:a = oscili:a(k1, i1, 3)
  a2:a = tablei:a(a1, 32, 1, 0.5)                         // tables A1 to FN13, others normalize
  a3:a = balance(a2, a1)
  a4:a = comb(a3, 1, 1 / i1)
  a5:a = ((a3 * 0.15) + (a4 * 0.25)) * k10
  outall a5 * gate
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
