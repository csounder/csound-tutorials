<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-weibull-modern.csd: Random: Weibull
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1                                 // every run time same values

  tri:k = weibull:k(100, 1)
  aout:a = oscili:a(0.8, 440 + tri, 1)  // & listen
  outs aout, aout
endin

instr 2                                 // every run time different values

  seed 0
  tri:k = weibull:k(100, 1)
  aout:a = oscili:a(0.8, 440 + tri, 1)  // & listen
  outs aout, aout
endin

instr 3                                 // every run time different values

  seed 0
  tri:k = weibull:k(100, 10)            // closer to ksigma..
  aout:a = oscili:a(0.8, 440 + tri, 1)  // & listen
  outs aout, aout
endin
</CsInstruments>
<CsScore>
// sine wave

i 1 0 2
i 2 3 2
i 3 6 2
e
</CsScore>
</CsoundSynthesizer>
