<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-tabmorphak-modern.csd: Between Tables at Audio Rate
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 8193, 10, 1)                 // sine wave
gSquare@global:i = ftgen(0, 0, 8193, 7, 1, 4096, 1, 0, -1, 4096, -1) // square wave
gTri@global:i = ftgen(0, 0, 8193, 7, 0, 2048, 1, 4096, -1, 2048, 0) // triangle wave
gSaw@global:i = ftgen(0, 0, 8193, 7, 1, 8192, -1)         // sawtooth wave, downward slope

instr 1

  amp:i = 0.7
  index:a = phasor:a(110)                                 // read table value at this index
  weightpoint:k = expon:k(0.001, p3, 1)                   // using the weightpoint to morph between two tables exponentially
  tabnum1:k = p4                                          // first wave, it morphs to
  tabnum2:k = p5                                          // the second wave
  sig:a = tabmorphak(index, weightpoint, tabnum1, tabnum2, gSine, gSquare, gTri, gSaw)
  sig = sig * amp
  outs sig, sig

endin
</CsInstruments>
<CsScore>
i 1 0 5 0 1  // from sine to square wave
i 1 6 5 2 3  // from triangle to saw
e
</CsScore>
</CsoundSynthesizer>
