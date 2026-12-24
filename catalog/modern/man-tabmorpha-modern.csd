<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-tabmorpha-modern.csd: Glide through Four Waveforms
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
  weightpoint:a = a(0)                                    // set weightpoint
  tabnum1:a = line:a(0, p3, 3)                            // morph through all tables
  tabnum2:a = a(2)                                        // set to triangle wave
  sig:a = tabmorpha(index, weightpoint, tabnum1, tabnum2, gSine, gSquare, gTri, gSaw)
  sig = sig * amp
  outs sig, sig

endin
</CsInstruments>
<CsScore>
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
