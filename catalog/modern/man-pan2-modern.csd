<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pan2-modern.csd: Pan2
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 2^10, 10, 1)

instr 1

  kline:k = line:k(0, p3, 1)         // straight line
  ain:a = oscili:a(0.6, 440, gSine)  // audio signal..
  aL:a, aR:a pan2 ain, kline         // sent across image
  outs aL, aR

endin
</CsInstruments>
<CsScore>
i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
