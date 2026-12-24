<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-sc-phasor-modern.csd: A Phasor with a Reset
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  rate:k = linseg:k(1, p3, 40)
  trig:k = metro(rate)
  kx:k = sc_phasor(trig, rate / kr, 0, 1)
  sine:a = oscili:a(0.2, kx * 500 + 500)
  outch 1, sine
endin

instr 2
  rate:k = linseg:k(1, p3, 40)
  trig:a = mpulse(1, 1 / rate)
  ax:a = sc_phasor(trig, rate / sr, 0, 1)
  sine:a = oscili:a(0.2, ax * 500 + 500)
  outch 2, sine
endin
</CsInstruments>
<CsScore>
i 1 0 20
i 2 0 20
</CsScore>
</CsoundSynthesizer>
