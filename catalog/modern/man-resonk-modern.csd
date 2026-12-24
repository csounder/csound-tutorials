<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-resonk-modern.csd: A Resonator for a Control
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsin@global:i = ftgen(0, 0, 2^10, 10, 1)

instr 1

  sig:k = randomh:k(400, 1800, 150)
  aout:a = poscil:a(0.2, 1000 + sig, gsin)
  outs aout * 4.2, aout * 4.2
endin

instr 2

  sig:k = randomh:k(400, 1800, 150)
  khp:k = line:k(1, p3, 400)  // vary high-pass
  sig = resonk(sig, khp, 50)
  aout:a = poscil:a(0.2, 1000 + sig, gsin)
  outs aout * 4.2, aout * 4.2
endin
</CsInstruments>
<CsScore>
i 1 0   5
i 2 5.5 5
e
</CsScore>
</CsoundSynthesizer>
