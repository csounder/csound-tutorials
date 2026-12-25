<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-antosca-filter-drum-modern.csd: Filter Drum
// Steve Antosca. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 7, 1, 51, 2, 1, 1, 1)
Tab3@global:i = ftgen(3, 0, 513, 7, 1, 51, 2, 10, 1, 1)
Tab4@global:i = ftgen(4, 0, 513, 5, 0.001, 51, 2, 1, 1, 1)
Tab5@global:i = ftgen(5, 0, 513, 5, 1, 51, 2, 0.001, 1, 1)

// filterdrum.orc

// p3  =   duration
// p4  =   amplitude
// p5  =   pitch in pch
// p6  =   pitch bend in oct

instr 1                                               // filtered/stretched drum

  ipitch:i = cpspch(p5)                               // converts pitch to cps
  pchg:k = oscil1i(0.41, p6, (p3 - 0.1), 3)
  kpitch:k = cpsoct(pchg + (octpch(p5)))              // converts oct to cps
  amp:k = linen:k(p4, 0.3, p3, (p3 * 0.84))           // kamp, irise, idur, idec
  bwd:k = oscil1i(0.5, (ipitch * 0.6), p3, 2)         // bandwidth description
  kbw:k = bwd + (ipitch * 0.1)
  arnd:a = rand:a(amp, -1)                            // amp, seed
  flt1:a = reson((arnd * 0.4), kpitch, kbw, 2)        // filter set 1
  flt2:a = reson((arnd * 0.6), (kpitch * 1.5), (kbw * 0.9), 2) // asig, center frq, band width, fdback
  flt3:a = reson((arnd * 1.3), (kpitch * 3), (kbw * 1.7), 2)
  flt4:a = reson(flt1, kpitch, kbw, 1)                // filter set 2
  flt5:a = reson(flt2, (kpitch * 0.5), (kbw * 1.2), 1)
  flt6:a = reson(flt3, (kpitch * 2), (kbw * 1.9), 1)
  bal:a = balance(flt4 + flt5 + flt6, arnd)           // balance filtered signal with rand
  plk:a = pluck(p4, kpitch, ipitch, 0, 4, 0.5, 1.11)  // Karplus-Strong stretched drum
  // algorithm:  amp, kcps, icps, f#,
  // meth, roughness, stretch
  sig:a = (bal * 0.68) + (plk * 0.39)                 // add filtered signal to drum
  outs sig, sig
endin
</CsInstruments>
<CsScore>
// FILTERDRUM.SCO

// p3 = duration
// p4 = amplitude
// p5 = pitch in pch
// p6 = pitch bend in oct

// sine wave

// linear rise

// linear decay

// exponential rise

// exponential decay

//p1 p2   p3   p4   p5    p6
i 1  0.00 7.00 .458 11.00 -1.00
e
</CsScore>
</CsoundSynthesizer>
