<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-varifilt-modern.csd: Noise That Follows a Melody
// Olivier Karfis. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

// example from the dodge book
// 5.20  variable filter depending on the pitch
// producing glissandoing noise bands

instr 1

  ratio:i = p4
  minimumcf:i = p5
  bwrange:i = p6
  bwrange = p7
  minimumbw:i = p8

  kcf:k = oscil:k(ratio, 1 / p3, 1)     // variation on the center frequency
  mincf:k = kcf * minimumcf

  kbw:k = oscil:k(bwrange, 1 / p3, 1)   // variation on the band width
  bwmin:k = (kbw + minimumbw) * mincf

  anoise:a = rand:a(0.305)              // generates noise
  filt:a = reson(anoise, mincf, bwmin)  // filters the noise

  sound:a = balance(filt, anoise)
  outall sound

endin
</CsInstruments>
<CsScore>
//  ins     strt dur iratio imincf ibwrange

i 1 0 2
</CsScore>
</CsoundSynthesizer>
