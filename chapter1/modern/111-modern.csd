<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 111-modern.csd - P-Field Granular
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 4096, 10, 1)
Hanning@global:i    = ftgen(3, 0, 4097, 20, 2, 1)

instr 111
  amp:i      = p4
  pitch:i    = p5
  density:i  = p6                     // grains per second
  ampOff:i   = p7                     // random amplitude added to each grain
  pitchOff:i = p8                     // random pitch added to each grain, in Hz
  grainDur:i = p9

  sig:a = grain(amp, pitch, density, ampOff, pitchOff, grainDur, p10, p11, p12)
  outall(sig)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur  amp   pitch  dens  ampoff  pchoff  gdur  wave  env  maxdur
i 111  0     3    0.12  440    55    0.12    10      .05   1     3    1
i 111  4     3    0.12  220    20    0.06    110     .08   1     3    1
i 111  7     4    0.03  110    1760  0       7040    .03   1     3    1

</CsScore>
</CsoundSynthesizer>
