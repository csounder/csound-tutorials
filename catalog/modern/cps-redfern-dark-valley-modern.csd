<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-redfern-dark-valley-modern.csd: Dark Valley
// Brian Redfern. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // sine
Tab2@global:i = ftgen(2, 0, 1024, 10, 1, 1, 1)  // 3 harmonics
Tab8@global:i = ftgen(8, 0, 8192, 10, 1)

// example by AndrÃ©s Cabrera
// sr = 44100
// ksmps = 32

gSine@global:i = ftgen(0, 0, 2^10, 10, 1)

instr 1                                 // inharmonic additive synthesis
  basefrq:i = cpspch(p4)
  baseamp:i = ampdbfs(p5)
  // create 8 inharmonic partials
  Osc1:a = poscil:a(baseamp, basefrq, gSine)
  Osc2:a = poscil:a(baseamp / 2, basefrq * 1.02, gSine)
  Osc3:a = poscil:a(baseamp / 3, basefrq * 1.1, gSine)
  Osc4:a = poscil:a(baseamp / 4, basefrq * 1.23, gSine)
  Osc5:a = poscil:a(baseamp / 5, basefrq * 1.26, gSine)
  Osc6:a = poscil:a(baseamp / 6, basefrq * 1.31, gSine)
  Osc7:a = poscil:a(baseamp / 7, basefrq * 1.39, gSine)
  Osc8:a = poscil:a(baseamp / 8, basefrq * 1.41, gSine)
  env:k = linen:k(1, p3 / 4, p3, p3 / 4)
  aOut:a = Osc1 + Osc2 + Osc3 + Osc4 + Osc5 + Osc6 + Osc7 + Osc8
  outs aOut * env, aOut * env
endin

instr 2
  // Amplitude-Modulation
  Offset:a = linseg:a(0, 1, 0, 5, 1, 3, 0)
  Sine1:a = poscil:a(0.2, rnd(230), 2)  // -> [230, 460, 690] Hz
  Sine2:a = poscil:a(0.2, rnd(800), 1)
  env:k = linen:k(1, p3 / 4, p3, p3 / 4)
  outs (Sine1 + Offset) * Sine2 * env, (Sine1 + Offset) * Sine2 * env
endin

instr 3
  amp:k = ampdbfs(p4)
  freq:k = rnd(880) + 100
  kc1:k = p5
  kc2:k = p6
  vdepth:k = 0.005
  vrate:k = 6

  sig:a = fmbell(amp, freq, kc1, kc2, vdepth, vrate, 1, 1, 1, 1, 1, p7)
  outs sig, sig
  env:k = linen:k(1, p3 / 2, p3, p3 / 4)
  outs sig * env, sig * env
endin

instr 4
  amp:k = 0.3
  freq:k = p4
  pres1:i = p5
  pres2:i = p6
  // kpres (bow pressure) defined using a random spline
  pres:k = rspline:k(p5, p6, 0.5, 2)
  rat:k = 0.127236
  vibf:k = 4.5
  vibamp:k = 0
  minfreq:i = 20
  // call the wgbow opcode
  SigL:a = wgbow(amp, freq, pres, rat, vibf, vibamp, gSine, minfreq)
  // modulating delay time
  del:k = rspline:k(0.01, 0.1, 0.1, 0.5)
  // bow pressure parameter delayed by a varying time in the right channel
  pres = vdel_k(pres, del, 0.2, 2)
  SigR:a = wgbow(amp, freq, pres, rat, vibf, vibamp, gSine, minfreq)
  outs SigL, SigR
endin
</CsInstruments>
<CsScore>
//           pch       amp

i 1 0   15 8.00 -28
i 1 13  15 9.00 -29
i 1 15  18 9.02 -28
i 1 16  19 7.01 -26
i 1 17  10 6.00 -21
i 1 25  20 8.01 -22
i 1 43  20 4.03 -21
i 1 60  20 8.00 -20
i 1 80  20 7.00 -28
i 1 100 16 8.00 -22
i 1 110 30 6.00 -21
i 1 180 20 7.00 -21
i 1 200 40 7.00 -22
i 1 240 20 6.00 -28
i 1 260 20 7.00 -22
i 1 280 20 6.00 -24
i 1 340 20 7.00 -22
i 1 400 40 7.00 -24
i 1 450 20 6.00 -22

i 2 0   10
i 2 10  5
i 2 15  5
i 2 20  10
i 2 30  15
i 2 45  10
i 2 60  5
i 2 65  10
i 2 80  20
i 2 100 20
i 2 120 20
i 2 180 20
i 2 200 5
i 2 205 5
i 2 210 20
i 2 260 20
i 2 280 20
i 2 300 40
i 2 360 20
i 2 380 20
i 2 400 40
i 2 440 20

i 3 0   10 -28 5 5 16
i 3 10  20 -29 6 4 12
i 3 30  10 -28 3 7 16
i 3 40  10 -29 5 5 16
i 3 50  20 -28 3 7 22
i 3 70  30 -22 8 4 16
i 3 100 10 -22 5 5 16
i 3 110 30 -21 4 3 12
i 3 150 10 -22 5 5 16
i 3 200 10 -28 6 2 18
i 3 260 10 -22 5 5 16
i 3 300 10 -24 6 5 17
i 3 340 10 -22 5 5 16
i 3 400 10 -21 3 5 17
i 3 460 10 -22 4 5 18

i 4 10 480 70  0.03 0.1
i 4 10 480 85  0.03 0.1
i 4 10 480 100 0.03 0.09
i 4 10 480 135 0.03 0.09
i 4 10 480 170 0.02 0.09
i 4 10 480 202 0.04 0.1
i 4 10 480 233 0.05 0.11
</CsScore>
</CsoundSynthesizer>
