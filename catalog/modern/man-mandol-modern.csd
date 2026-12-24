<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-mandol-modern.csd: Mandolin
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 1, "mandpluk.aiff", 0, 0, 0)

instr 1

  amp:k = p4
  size:k = p5
  detune:k = p6
  sig:a = mandol(amp, 880, 0.4, detune, 0.99, size, 1, 220)
  outs sig * 0.67, sig * 0.67

endin
</CsInstruments>
<CsScore>
// "mandpluk.aiff" audio file

i 1 .5 1 1  2  .99
i 1 +  1 .5 1  .99  // lower volume to compensate
i 1 +  3 .3 .3 .99  // lower volume to compensate

i 1 4 1 1  2  .39  // change detune value
i 1 + 1 .5 1  .39
i 1 + 3 .3 .3 .39
e
</CsScore>
</CsoundSynthesizer>
