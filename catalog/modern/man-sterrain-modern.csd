<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-sterrain-modern.csd: Wave Terrain on a Superformula
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsine@global:i = ftgen(0, 0, 2^12, 10, 1)

instr 1

  dclk:k = linseg:k(0, 0.1, 1, p3 - 0.02, 1, 0.1, 0)
  kn1:k = transeg:k(2, p3 / 2, -5, 0.15, p3 / 2, 5, 2)

  sig:a = sterrain(0.5, 220, 0.5, 0.5, 0.5, 0.5, 0, gsine, gsine, 4, 4, kn1, 1, 1.5, 1.5, 1, 4)
  sig = dcblock(sig)
  outall sig * dclk

endin
</CsInstruments>
<CsScore>
i 1 0 20

e
</CsScore>
</CsoundSynthesizer>
