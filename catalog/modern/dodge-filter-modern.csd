<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-filter-modern.csd: Buzz through Two Moving Filters
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 9, 1, 1, 0)

// FILTER.orc

instr 1                              // buzz source
  cps:i = cpsoct(p4)                 // convert fundamental in octave notation to Hz
  harm:i = int((8000 / cps) + 0.66)  // number of harmonics for buzz (rounded up)
  beat:i = p6 * cps                  // SLIGHT ALTERATION OF icps FOR BEATING IN BUZZ
  amp:i = p5                         // amplitude
  bw1:i = p7 * cps                   // bw max for FILTER1
  bw2:i = p8 * cps                   // bw max for FILTER2

  env:k = linseg:k(0, p3 * 0.5, amp, p3 * 0.5, 0, 0.01, 0) // amplitude envelope
  env1:k = env / amp                 // with guard point
  // exp envelope between 0-1
  // buzz source
  buzz1:a = buzz(env, cps, harm, 1)
  buzz2:a = buzz(env, beat, harm, 1)
  src:a = buzz1 + buzz2

  // parallel filters for buzz source
  filt1:a = reson(src, cps, bw1 * env1, 1, 0)
  filt2:a = reson(src, cps * 2, bw2 + env1, 1, 0)

  aout:a = balance(filt1 + filt2, src)
  outall aout
endin

instr 2                              // noise source
  cps:i = cpsoct(p4)                 // convert fundamental in octave notation to Hz
  harm:i = int((8000 / cps) + 0.66)  // number of harmonics for buzz (rounded up)
  beat:i = p6 * cps                  // SLIGHT ALTERATION OF icps FOR BEATING IN BUZZ
  amp:i = p5                         // amplitude
  bw1:i = p7 * cps                   // bw max for FILTER1
  bw2:i = p8 * cps                   // bw max for FILTER2

  env:k = linseg:k(0, p3 * 0.5, amp, p3 * 0.5, 0, 0.01, 0) // amplitude envelope
  env1:k = env / amp                 // with guard point
  // exp envelope between 0-1
  // noise source
  src:a = rand:a(env)

  // parallel filters for noise source
  filt1:a = reson(src, cps, bw1 * env1, 2, 0)
  filt2:a = reson(src, cps * 2, bw2 + env1, 2, 0)

  aout:a = balance(filt1 + filt2, src)
  outall aout
endin

// try:
// different envelopes on each filter or buzz
// different relationships of center frequencies between resons
// resons in series instead of parallel
</CsInstruments>
<CsScore>
// filter.s

//  start dur pitch amp  beating %bw1 %bw2
i 1 0     10  8.5   .305 1.001   .025 .013
i 2 10    10  8.5   .305 1.001   .025 .013
e
</CsScore>
</CsoundSynthesizer>
