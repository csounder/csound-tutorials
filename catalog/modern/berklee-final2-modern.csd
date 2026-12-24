<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-final2-modern.csd: Madness
// Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// madness.orc
instr 1

  // foscili   xamp,kcps,kcar,kmod,kndx,ifn[,iphs]

  // carrier
  // p4        =         pitch class
  // p5        =         start amplitude
  // p6        =         end amplitude

  // modulator
  // p7        =         starting ratio
  // p8        =         ending ratio
  // p9        =         starting mod index
  // p10       =         ending mod index

  // pan/ampmod control

  note:i = cpspch(p4)

  carenv:k = expon:k(p5, p3, p6)
  modfreq:k = line:k(p7, p3, p8)
  modindx:k = expon:k(p9, p3, p10)
  madness:a = foscili(carenv, note, 1, modfreq, modindx, 1)

  panfreq:k = line:k(1, p3, 100)

  panctrl1:a = oscili:a(0.5, panfreq, 1, 0.707106)  // start oscili from 45¡ phase point in wavetable
  panoff:a = panctrl1 + 0.5                         // do not allow negative phase

  outs madness * panoff, madness * (1 - panoff)
endin
</CsInstruments>
<CsScore>
// final2.sco

//  foscili  xamp,kcps,kcar,kmod,kndx,ifn[,iphs]

// CARRIER
// p4 = PITCH CLASS
// p5 = START AMPLITUDE
// p6 = END AMPLITUDE

// MODULATOR
// p7 = STARTING RATIO
// p8 = ENDING RATIO
// p9 = STARTING MOD INDEX
// p10 = ENDING MOD INDEX

//  p2   p3 p4 p5   p6   p7 p8 p9  p10
i 1 0    15 8  .854 .256 1  1  3   200
i 1 15.2 15 8  .854 .256 1  1  200 3
e
</CsScore>
</CsoundSynthesizer>
