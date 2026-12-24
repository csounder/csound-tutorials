<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-distort-modern.csd: Distortion by Table
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

gifn@global:i = ftgen(0, 0, 257, 9, 0.5, 1, 270)  // define a sigmoid, or better
// gifn ftgen 0,0, 257, 9, .5,1,270,1.5,.33,90,2.5,.2,270,3.5,.143,90,4.5,.111,270

instr 1

  dist:k = line:k(0, p3, 2)                       // and over 10 seconds
  sig:a = poscil:a(0.3, 440, 1)
  aout:a = distort(sig, dist, gifn)               // gradually increase the distortion
  outs aout, aout

endin
</CsInstruments>
<CsScore>
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
