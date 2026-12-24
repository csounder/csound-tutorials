<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-tabmorph-modern.csd: Between Tables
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
  index:k = phasor:k(440)                                 // read table value at this index
  index = index * 8192                                    // for all 8192 index points
  weightpoint:k = 0.5                                     // set weightpoint
  tabnum1:k = line:k(0, p3, 3)                            // morph through all tables
  tabnum2:k = 2                                           // set to triangle wave
  ksig:k = tabmorph(index, weightpoint, tabnum1, tabnum2, gSine, gSquare, gTri, gSaw)
  ksig = ksig * amp
  asig:a = interp(ksig)                                   // convert to audio signal
  outs asig, asig

endin
</CsInstruments>
<CsScore>
i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
