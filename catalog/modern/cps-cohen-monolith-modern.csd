<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-cohen-monolith-modern.csd: The Monolith
// Jean-Luc Cohen-Sinclair. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, .221, 0.440000, .3, .4)
Tab2@global:i = ftgen(2, 0, 2048, 10, 1, .9, .8, .7, .6, .5)
Tab3@global:i = ftgen(3, 0, 4096, 10, 1)
Tab4@global:i = ftgen(4, 0, 1024, 10, 1, .2, .6, .8, .4, .7)
Tab5@global:i = ftgen(5, 0, 1024, 10, 1, .5, .5, .6, .3, .7, .5)
Tab6@global:i = ftgen(6, 0, 1024, 20, 6)
Tab7@global:i = ftgen(7, 0, 1024, 10, 1, .5)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)
Tab25@global:i = ftgen(25, 0, 16, -2, 7.01, 7.06, 7.02, 7.10, 7.11, 7.07, 7, 7.03, 7.04, 7.09, 7.05, 7.023, 7.054, 7.13, 7.091)
Tab26@global:i = ftgen(26, 0, 16, -2, 8.01, 8.06, 8.02, 8.10, 8.11, 8.07, 8, 8.03, 8.04, 8.09, 8.05, 8.023, 8.054, 8.13, 8.091)

// the monolyth
// BY
// jean-luc cohen
// berklee college of music

instr 1

  // p3       =        duration of note
  // p4       =        amplitude of carrier
  // p5       =        freq of carrier
  // p6       =        start freq of modulator
  // p7       =        endin freq of modulator
  // p8       =        start amp of carrier
  // p9       =        endin amp of modulator
  // p10      =        time 2 for carrier env

  k1:k = expseg:k(p6, p3, p7)        // envellope for modulator freq
  k2:k = linseg:k(p8, p3, p9)        // envellope for modulator amp
  k3:k = linseg:k(0, p10, p4, p11, 0) // envellope for carrier amp

  alfo:a = oscil:a(1000, 5, 3)       // LFO
  a2:a = oscil:a(k1, k2, 2)          // modulating oscilator
  a1:a = oscil:a((k3 + alfo), p5 + a2, 1) // carrier oscilator

  del:a = delay(a1, 0.5)

  outs (a1 * 0.5) / 49648, (del * 0.5) / 49648

endin

instr 2                              // bell like sound

  a8:a = oscil:a(80, (p5 * 0.52), 3)
  k2:k = expon:k(p4, p3, 0.001)      // carrier env
  a1:a = oscil:a(k2, p5 * a8 / 8, 3) // carrier oscil

  k3:k = expon:k(6000, p3, 0.01)     // mod env
  a2:a = oscil:a(k3, p5 + 1.17, 3)   // mod oscil

  k9:k = expon:k(6000, p3, 0.001)
  a3:a = oscil:a(k9, p5 + 2.75, 3)

  k9 = expon:k(3000, p3, 0.001)
  a4:a = oscil:a(k9, p5 + 111, 3)

  k9 = expon:k(5000, p3, 0.001)
  a5:a = oscil:a(k9, p5 + 0.56, 3)

  k9 = expon:k(p4, p3, 0.1)
  a6:a = oscil:a(k9, (p5 / 2), 3)    // sine wave

  a5 = a1 + a2 + a3 + a4 + a5 + a6   // defining output
  ga5@global:a = a5

  outs (a5 * 0.25) / 49648, (a5 * 0.25) / 49648 // mix out dry+verb
endin

instr 3                              // plucked instrument

  k1:k = expon:k(15000, p3 / 2, 10)  // envellope 4 LP filter left
  k2:k = expon:k(1000, p3, 2775)     // envellope 4 LFO amp
  k3:k = expon:k(1, p3, 8)           // envellope 4 LFO freq
  k4:k = expon:k(20000, p3, 3)       // envellope 4 LP filter right

  a4:a = oscil:a(300, 15000, 4)      // oscil 4 ringmod

  alfo:a = oscil:a(k2, k3, 3)        // LFO

  a1:a = pluck(10000, 32, 128, 0, 3, 1)

  a3:a = (a1 * a4) + alfo            // ringmod+LFO

  al:a = butterlp(a3, k1)            // LP filter left

  a5:a = vdelay(a3, 200, 10000)      // delay right

  ar:a = butterlp(a5, k4)            // LP filter right

  outs (al / 60) / 49648, (ar / 60) / 49648

endin

instr 14                             // random midrotonal instrument

  iseed:i = p6
  dur:i = p3
  lforate:k = linseg:k(5, p3, 25)
  index:k = randh:k(int(15), lforate, iseed)
  k1:k = oscil:k(2, 4, 1)            // vib
  kpitch:k = table:k(abs(index), 25)

  k1 = oscil:k(2, 4, 1)              // vib

  a1:a = fof(p4, cpspch(kpitch) + k1, 150, 1, 60, 0.01, 0.1, 0.05, 20000, 1, 19, 100)
  a2:a = fof(p4, cpspch(kpitch) + k1, 50, 1, 60, 0.001, 0.1, 0.05, 20000, 1, 19, 100)

  a5:a = (a1 / 2) + (a2 / 2)

  // display   a5,.1

  kpan:k = linseg:k(1, p3, 0)
  kmp:k = linseg:k(0.5, 5 * (p3 / 6), 1, p3 / 6, 0)
  outs ((a5 * kmp) / 10) / 49648, (a5 * kmp) / 49648

endin

instr 15                             // yet another random microtonal instrument

  iseed:i = p5
  dur:i = p3
  lforate:k = linseg:k(5, p3, 15)
  index:k = randh:k(int(15), lforate, iseed)
  k1:k = oscil:k(2, 4, 1)            // vib
  kpitch:k = table:k(abs(index), 26)

  k1 = oscil:k(2, 4, 1)              // vib

  a1:a = fof(5000, cpspch(kpitch) + k1, 500, 2, 120, 0.01, 0.05, 0.5, 20000, 3, 19, 100)
  a2:a = fof(5000, cpspch(kpitch) + k1, 1500, 2, 120, 0.001, 0.05, 0.5, 20000, 3, 19, 100)

  a5:a = (a1 + a2)

  kmp:k = linseg:k(0.2, 5 * (p3 / 6), 1, p3 / 6, 0)

  kpan:k = linseg:k(1, p3, 0)

  outs ((a5 / 2) * kmp) / 49648, ((a5 * kmp) / 10) / 49648

endin

instr 10                             // granular synthesis

  amp:k = linseg:k(1500, p3, 3000)
  pcs:k = linseg:k(660, p3, 520)
  dens:k = linseg:k(1, p3, 400)
  env:k = linseg:k(0.001, p3 * 0.5, 0.9)
  var1:k = linseg:k(50, p3 / 2, 10)
  var2:k = linseg:k(60, p3 / 2, 10)

  a1:a = grain(amp, pcs, dens, 50, var1, env, 1, 2, 0.9)
  a2:a = grain(amp, pcs * 0.87, dens, 60, var2, env, 1, 2, 0.9)

  outs (a1 / 2) / 49648, (a2 / 2) / 49648

endin

instr 20

  amp:k = linseg:k(1000, p3, 2000)
  pcs:k = linseg:k(1220, p3, 745)
  dens:k = linseg:k(5, p3, 250)
  env:k = linseg:k(0.001, p3 * 0.5, 0.9)

  a1:a = grain(amp, pcs, dens, 50, 20, env, 3, 2, 0.9)
  a2:a = grain(amp, pcs * 0.87, dens, 60, 20, env, 1, 2, 0.9)

  outs (a1 / 2) / 49648, (a2 / 2) / 49648

endin

instr 30

  amp:k = linseg:k(1000, p3, 1500)
  pcs:k = linseg:k(2390, p3, 2390)
  dens:k = linseg:k(10, p3, 10)
  env:k = linseg:k(0.001, p3 * 0.5, 0.9)

  a1:a = grain(amp, pcs, dens, 50, 20, env, 1, 2, 0.9)
  a2:a = grain(amp, pcs * 0.87, dens, 60, 20, env, 2, 2, 0.9)

  // a3       grain     kamp,1600*kp,500,0,10,.05,1,2,.1

  outs (a1 / 2) / 49648, (a2 / 2) / 49648

endin
</CsInstruments>
<CsScore>
//p1 p2  p3 p4   p5   p6  p7   p8   p9   p10 p11
i 1  0   60 9000 80   110 5200 1000 9000 15  15
i 1  0.1 60 9000 40   110 5200 1000 9000 15  15
i 1  0   60 5000 8000 107 5200 1000 9000 15  15
i 1  0   60 7000 2000 109 5200 1000 9000 15  15

i 3 0 10

i 2 15 45 7000 98
i 2 15 45 7000 40
i 2 15 45 7000 200

i 2 18 45 7000 120
i 2 18 45 7000 60
i 2 18 45 7000 200

i 2 20 40 7000 50
i 2 20 40 7000 20
i 2 20 40 7000 100

i 3 31 10
i 3 33 10

i 2 35 45 7000 50

i 2 23 65 7000 500

i 2 27 45 7000 1000

i 2 61 64 700  1000
i 2 67 65 300  2000
i 2 67 74 300  4000
i 2 69 70 500  3700
i 2 71 73 600  3600
i 2 74 77 600  3500
i 2 77 80 400  3450
i 2 82 90 1000 40
i 2 87 94 250  2000
i 2 87 94 250  2100
i 2 87 94 250  2150
i 2 87 94 250  2200

i 1 60 40 9000 80 1100 80000 1000 12000 30 10

i 14 60 40 23000 .9
i 15 76 26 23000 .1

i 10 104 50

i 20 110 44

e
</CsScore>
</CsoundSynthesizer>
