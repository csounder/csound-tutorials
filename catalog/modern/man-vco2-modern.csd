<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-vco2-modern.csd: Analog Oscillator
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// user defined waveform -1: trapezoid wave with default parameters (can be
// accessed at ftables starting from 10000)
tmp:i = ftgen(1, 0, 16384, 7, 0, 2048, 1, 4096, 1, 4096, -1, 4096, -1, 2048, 0)
ift:i = vco2init(-1, 10000, 0, 0, 0, 1)
// user defined waveform -2: fixed table size (4096), number of partials
// multiplier is 1.02 (~238 tables)
tmp = ftgen(2, 0, 16384, 7, 1, 4095, 1, 1, -1, 4095, -1, 1, 0, 8192, 0)
ift = vco2init(-2, ift, 1.02, 4096, 4096, 2)

instr 1
  cps:k = expon:k(p4, p3, p5)               // instr 1: basic vco2 example
  a1:a = vco2(12000, cps)                   // (sawtooth wave with default
  outall a1 / 32768                         // parameters)
endin

instr 2
  cps:k = expon:k(p4, p3, p5)               // instr 2:
  kpw:k = linseg:k(0.1, p3 / 2, 0.9, p3 / 2, 0.1) // PWM example
  a1:a = vco2(10000, cps, 2, kpw)
  outall a1 / 32768
endin

instr 3
  cps:k = expon:k(p4, p3, p5)               // instr 3: vco2 with user
  a1:a = vco2(14000, cps, 14)               // defined waveform (-1)
  env:a = linseg:a(1, p3 - 0.1, 1, 0.1, 0)  // de-click envelope
  outall (a1 * env) / 32768
endin

instr 4
  cps:k = expon:k(p4, p3, p5)               // instr 4: vco2ft example,
  kfn:k = vco2ft(cps, -2, 0.25)             // with user defined waveform
  a1:a = oscilikt:a(12000, cps, kfn)        // (-2), and sr/4 bandwidth
  outall a1 / 32768
endin
</CsInstruments>
<CsScore>
i 1 0  3 20  2000
i 2 4  2 200 400
i 3 7  3 400 20
i 4 11 2 100 200

e
</CsScore>
</CsoundSynthesizer>
