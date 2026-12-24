<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-zdf-1pole-modern.csd: One Pole without Delay
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  sig:a = random:a(-1.0, 1.0)
  sig = zdf_1pole(sig, line(220, p3, 10000), p4)
  outs sig * 0.46, sig * 0.46
endin

instr 2
  sig:a = vco2(0.5, 220)
  sig = zdf_1pole(sig, line(220, p3, 10000), p4)
  outs sig * 0.46, sig * 0.46
endin
</CsInstruments>
<CsScore>
i 1 0  4 0
i 1 5  4 1
i 1 10 4 2
i 2 15 4 0
i 2 20 4 1
i 2 25 4 2
</CsScore>
</CsoundSynthesizer>
