<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-basic-fm-modern.csd: Basic FM
// François Pinot. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1
  dur:i = p3
  amp:i = p4
  carcps:i = cpspch(p5)
  ratio:i = p6
  ndxmul:i = p7
  modcps:i = carcps / ratio

  ndx:k = adsr:k(0.4, 0.5, 0.1, 0.05)
  // in Frequency Modulation, modulation index depends upon modulator frequency
  kmod:k = ndx * ndxmul * modcps
  amod:a = oscili:a(1, modcps, 1)
  car:a = oscili:a(1, carcps + kmod * amod, 1)
  env:k = adsr:k(0.1, 0.2, 0.8, 0.1)
  outall (amp * env * car) * 2.6
endin
</CsInstruments>
<CsScore>
// single sinewave

//     dur  amp   pch    ratio  mul
i 1 0 1 .33 8.00 1.414 1.0
i 1 1 1 .33 8.04 2.0   2.0
i 1 2 1 .33 8.02 4.0   2.0
i 1 3 1 .33 7.07 4.0   4.0

e
</CsScore>
</CsoundSynthesizer>
