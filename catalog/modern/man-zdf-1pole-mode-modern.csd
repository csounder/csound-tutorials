<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-zdf-1pole-mode-modern.csd: Low and High from One Pole
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  sig:a = random:a(-1.0, 1.0)
  alp:a, ahp:a zdf_1pole_mode sig, line(220, p3, 10000)
  sig = (p4 == 0) ? alp : ahp
  outs sig * 0.6, sig * 0.6
endin

instr 2
  sig:a = vco2(0.5, 220)
  alp:a, ahp:a zdf_1pole_mode sig, line(220, p3, 10000)
  sig = (p4 == 0) ? alp : ahp
  outs sig * 0.6, sig * 0.6
endin
</CsInstruments>
<CsScore>
i 1 0  4 0
i 1 5  4 1
i 2 10 4 0
i 2 15 4 1
</CsScore>
</CsoundSynthesizer>
