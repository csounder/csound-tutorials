<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// sumy-auralcombitones-modern.csd: Tones Made by Your Ear
// Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)

// aural combination tones
// when two or more tones are presented simultaneously, various nonlinear processes in the ear produce
// combination tones. the most important combination tones are the "difference tones" of various orders,
// with frequencies F1 - n(F2 - F1), where "n" is an interger, and F2 - F1.
// two prominent difference tones are the quadratic difference tone F2 - F1, or simply the "difference
// tone", and the cubic tone 2F1 - F2. if F1 remains constant (at 1000HZ in this demonstration) while F2
// the cubic difference tone moves in the opposite direction. at low levels (@ 50db), they can be heard
// from about F2/F1 = 1.2 to 1.4, but at 80db they are audible over nearly an entire octave (F2/F1 = 1
// to 2. in this case, quadratic and cubic difference tones cross over at 1.5.
// in this demonstration, which follows no. 19 on the "harvard tapes," tones with frequencies of 1000
// and 1200HZ are first presented. when an 804HZ tone is added, it beats with the 800HZ (quadratic) dif
// ference tone.
// next, the frequency of the upper tone is slowly increased from F2 = 1200 to 1600HZ and back again.
// you should hear the cubic difference tone moving opposite to F2, soon joined by the quadratic dif
// ference tone, which first becomes audible at a low pitch and moves in the same direction as F2. they
// should cross over when F2 = 1500HZ.
// over part of the frequency range, the quartic difference tone 3F1 - F2 may be audible.
// header

instr 1

  amp:i = ampdbfs(p4)  // p4 = amplitude in db
  freq:i = p5          // p5 = frequency

  k1:k = linen:k(amp, 0.03, p3, 0.03)
  a1:a = oscili:a(k1, freq, 1)
  outs a1, a1
endin

instr 2

  amp:i = ampdbfs(p4)  // p4 = amplitude in db

  k1:k = linen:k(amp, 0.03, p3, 0.03)
  a2:a = linseg:a(1200, 21, 1600, 21, 1200)
  a1:a = oscili:a(k1, a2, 1)
  outs a1, a1
endin
</CsInstruments>
<CsScore>
// AURAL COMBINATION TONES
//    p1      p2      p3     p4      p5
//inst strt dur  amp ifreq
i 1    1.0  23.0 -10 1000.00
i 1    1.0  23.0 -10 1200.00
i 1    4.0  3.0  -12 804.00
i 1    10.0 3.0  -12 804.00
i 1    16.0 3.0  -12 804.00
s
// F2 VARIES FROM 1200 TO 1600HZ
//    p1      p2      p3     p4      p5
//inst strt dur amp ifreq
i 1    1.0  45  -10 1000
i 2    1.0  42  -10
e
</CsScore>
</CsoundSynthesizer>
