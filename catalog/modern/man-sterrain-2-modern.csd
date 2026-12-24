<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-sterrain-2-modern.csd: A Turning Orbit on the Terrain
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsine@global:i = ftgen(0, 0, 2^12, 10, 1)

instr 1

  dclk:k = linseg:k(0, 0.1, 1, p3 - 0.02, 1, 0.1, 0)
  kb:k = linseg:k(1, p3 / 2, 1.7, p3 / 2, 1)
  rot:k = linseg:k(0, p3, 1)

  sig:a = sterrain(0.5, 220, 0.5, 0.5, 0.5, 0.5, rot, gsine, gsine, 2, 2, 0.5, 2, 2, 0.7, kb, 2)
  sig = dcblock(sig)
  sig = sig * dclk
  aL:a, aR:a reverbsc sig, sig, 0.6, 12000, 44100, 0.5, 1
  outs aL, aR

endin
</CsInstruments>
<CsScore>
i 1 0 40

e
</CsScore>
</CsoundSynthesizer>
