<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-tvconv-modern.csd: Convolution That Can Be Frozen
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 7, 0, 512, 0, 1, 1, 511, 1)

instr 1

  sig:a = diskin:a("fox.wav", 1, 0, 1)
  air:a = diskin:a("beats.wav", 1, 0, 1)
  air = buthp(air / 0dbfs, 1000)
  k1:k = linseg:k(0, p3 / 3, 0, 0, 1, 2 * p3 / 3, 1)
  a1:a = oscili:a(k1, 0.5, 1)
  a2:a = oscili:a(k1, 0.6, 1)
  sig = tvconv(sig, air, 1 - a2, 1 - a1, 256, 1024)
  sig = clip(sig, 1, 0dbfs)
  outs sig * 0.85, sig * 0.85

endin
</CsInstruments>
<CsScore>
i 1 0 30
e
</CsScore>
</CsoundSynthesizer>
