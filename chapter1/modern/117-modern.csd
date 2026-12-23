<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 117-modern.csd - Grains through an Envelope
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 4096, 10, 1)
Hanning@global:i    = ftgen(3, 0, 4097, 20, 2, 1)

instr 117
  amp:i     = p4
  freq:i    = p5
  window:i  = p6
  attack:i  = p7
  release:i = p8
  bend:i    = p9

  pitch:k    = linseg(freq, p3/2, bend, p3/2, freq)
  density:k  = line(p10, p3, p11)
  ampOff:k   = line(p12, p3, p13)
  pitchOff:k = expon(p14, p3, p15)
  grainDur:k = expon(p16, p3, p17)

  grains:a = grain(amp, pitch, density, ampOff, pitchOff, grainDur, Sine, window, 1)
  outall(linen(grains, attack, p3, release))     // the signal goes through the envelope
endin

</CsInstruments>
<CsScore>
//ins  strt  dur  amp    frq   env  atk  rel  bend  dens1  dens2  ampof1  ampof2  pchof1  pchof2  gdur1  gdur2
i 117  0     5    0.028  440   3    1    .1   430   12000  4000   0.0033  0.0014  .01     .05     .1     .01
i 117  6     10   0.12   1760  3    5    .1   60    5      200    0.015   0.03    10      20000   1      .01

</CsScore>
</CsoundSynthesizer>
