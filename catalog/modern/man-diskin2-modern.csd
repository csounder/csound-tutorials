<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-diskin2-modern.csd: Diskin2
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  trans:k = linseg:k(1, 5, 2, 10, -2)
  a1:a = diskin2:a("beats.wav", trans, 0, 1, 0, 32)
  outs a1 * 0.86, a1 * 0.86

endin
</CsInstruments>
<CsScore>
i 1 0 15
e
</CsScore>
</CsoundSynthesizer>
