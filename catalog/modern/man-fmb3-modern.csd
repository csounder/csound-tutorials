<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-fmb3-modern.csd: Hammond B3 by FM
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)

instr 1

  freq:k = 220
  kc1:k = p4
  kc2:k = p5
  vrate:k = 6

  vdpth:k = line:k(0, p3, p6)
  sig:a = fmb3(0.4, freq, kc1, kc2, vdpth, vrate)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
// sine wave.

i 1 0 2 5  5  0.1
i 1 3 2 .5 .5 0.01
e
</CsScore>
</CsoundSynthesizer>
