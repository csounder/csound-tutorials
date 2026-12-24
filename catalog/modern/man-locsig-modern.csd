<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-locsig-modern.csd: Walk Away in Half a Circle
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

ga1@global:a init 0
ga2@global:a init 0

instr 1

  revsend:k = p4
  aout:a = diskin2:a("beats.wav", 1, 0, 1)
  degree:k = line:k(0, p3, 180)  // left to right
  distance:k = line:k(1, p3, 30)
  a1:a, a2:a locsig aout, degree, distance, p4
  ar1:a, ar2:a locsend
  ga1 = ga1 + ar1
  ga2 = ga2 + ar2
  outs a1, a2

endin

instr 99                         // reverb instrument
  a1:a = reverb2(ga1, 2.5, 0.5)
  a2:a = reverb2(ga2, 2.5, 0.5)
  outs a1, a2
  ga1 = 0
  ga2 = 0

endin
</CsInstruments>
<CsScore>
// sine wave.

i 1  0 4 .1  // with reverb
i 1  + 4 0  // no reverb
i 99 0 7
e
</CsScore>
</CsoundSynthesizer>
