<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-tt1-modern.csd: The Third Toot, First Homework
// Larry Shurtzor (Big Thunder). From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1, 1, 1, 1, .7, .5, .3, .1)  // SINE WAVE

// oo3.orc

instr 3                           // p3=duration of note
  k1:k = linen:k(p4, p6, p3, p7)  // p4=amp
  a1:a = oscil:a(k1, p5, 1)       // p5=freq
  outall a1                       // p6=attack time
endin                             // p7=release time
</CsInstruments>
<CsScore>
// oo3.sco

//  ins     strt dur       amp(p4)   freq(p5)  attack(p6)  release(p7)
i 3 0 18 .781  20   .1 5
i 3 2 13 .391  120  5  9
i 3 4 8  .195  220  5  5
i 3 6 6  .0977 1400 5  5
i 3 8 2  .0586 1800 .1 9
e
</CsScore>
</CsoundSynthesizer>
