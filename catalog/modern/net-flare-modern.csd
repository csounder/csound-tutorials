<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-flare-modern.csd: Flare
// Dennis Miller. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 9, 1, 1, 0)
Tab2@global:i = ftgen(2, 0, 512, 7, 0, 256, 1, 256, 0)

// 7/25/89
// flare.orc  low FM clar with dynamic index and filter

ga1@global:a init 0

instr 1                                                   // a;ternate source with new ampseg,reverb, and panning

  k1:k = expseg:k(p4 * 0.001, p3 * 0.05, p4, p3 * 0.7, p4, p3 * 0.2, p4 * 0.05) // ampseg
  // p9=scaling of cresc
  k2:k = expseg:k(p7, p3 * 0.1, p8, p3 * 0.9, p8)         // indx seg
  k3:k = expseg:k(p5 * 1.03, p3 * 0.05, p5, p3 * 0.95, p5) // carrier seg
  k4:k = expseg:k(p6 * 1.02, p3 * 0.05, p6, p3 * 0.95, p6) // mod seg
  k5:k = expseg:k(p5 * 1.05, p3 * 0.05, p5 * 0.95, p3 * 0.85, p5, p3 * 0.1, p5 * 5)
  k6:k = linseg:k(p9, p3, p9 * 0.1)                       // p9=kcf
  k7:k = linseg:k(p10 * 0.5, p3, p10 * 2)                 // p10=kbw
  ga1 = foscili(k1, 1, p5, p6, k2, 1, 0)
  ga2@global:a = reson(ga1, k6, k7, 0, 0)
endin

instr 2                                                   // alternate global reverb must be turned on for duration
  ga3@global:a = reverb(ga2, 0.75)                        // pan instr should be one long note for dur
endin

instr 3                                                   // global pan must be turned on for duration of all pan
  k1:k = oscil:k(1, 1 / p3, 2)                            // pan instr should be one long note for dur
  outs1 (ga3 * k1) / 32768
  outs2 (ga3 * (1 - k1)) / 32768
endin
</CsInstruments>
<CsScore>
i 2 0 10.75
i 3 0 10.75

i 1 0   .1 25 300 200 1 20 300 500
i 1 .15 .2 25 >   200 1 20 >   1000
i 1 .3  .2 25 >   200 1 20 >   500
i 1 .45 .2 25 >   200 1 20 >   1000

i 1 .6  .2 25 > 200 1 20 > 500
i 1 .75 .2 25 > 200 1 20 > 1000

i 1 .9   .2 25 > 200 1 20 > 500
i 1 1.05 .2 25 > 200 1 20 > 1000

i 1 1.20 .2 25 > 200 1 20 > 500
i 1 1.35 .2 25 > 200 1 20 > 1000

i 1 1.5  .2 25 > 200 1 20 > 500
i 1 1.65 .2 25 > 200 1 20 > 1000

i 1 1.8  .2 25 > 200 1 20 > 500
i 1 1.95 .2 25 > 200 1 20 > 1000

i 1 2.1  .2 25 > 200 1 20 > 500
i 1 2.25 .2 25 > 200 1 20 > 1000

i 1 2.4  .2 25 > 200 1 20 > 500
i 1 2.55 .2 25 > 200 1 20 > 1000

i 1 2.7  .2 25 > 200 1 20 > 500
i 1 2.85 .2 25 > 200 1 20 > 1000

i 1 3    .2 25 > 200 1 20 > 500
i 1 3.15 .2 25 > 200 1 20 > 1000

i 1 3.3  .2 25 > 200 1 20 > 500
i 1 3.45 .2 25 > 200 1 20 > 1000

i 1 3.6  .2 25 > 200 1 20 > 500
i 1 3.75 .2 25 > 200 1 20 > 1000

i 1 3.9  .2 25 > 200 1 20 > 500
i 1 4.05 .2 25 > 200 1 20 > 1000

i 1 4.2  .2 25 > 200 1 20 > 500
i 1 4.35 .2 25 > 200 1 20 > 1000

i 1 4.5  .2 25 >   200 1 20 >   500
i 1 4.65 .2 25 600 200 1 20 600 1000
e

i 1 0 .5 25 300 200 4 12 1300 1500  // P9 GOES P9 TO P9*.1
i 1 1 .5 25 300 200 4 12 1300 1000  // P10 GOES P10*.5 TO P10*2
i 1 2 .5 25 75  50  4 12 1300 1300
i 1 3 .5 25 100 75  4 12 1500 1600
s

i 2 0 4.5
i 3 0 4.5

i 1 1 .5 25 300 200 1 20 300 500
i 1 2 .5 25 300 200 1 20 300 1000
i 1 3 .5 25 175 150 1 20 30  300
i 1 4 .5 25 100 75  1 20 150 600
s

i 2 0 4.5
i 3 0 4.5

i 1 1 .5 25 300 200 10 22 300 50
i 1 2 .5 25 300 200 10 22 300 100
i 1 3 .5 25 175 150 10 22 150 300
i 1 4 .5 25 100 66  10 22 150 600
s

i 2 0 4.5
i 3 0 4.5

i 1 1 .5 25 160 140 2 22 160 140
i 1 2 .5 25 200 140 2 22 200 140
i 1 3 .5 10 175 150 2 22 175 150
i 1 4 .5 10 100 66  2 22 166 160
s
e
i 2 0 23
i 3 0 23

i 1 0  5 25 300 200 4 12 1300 1500  // P9 GOES P9 TO P9*.1
i 1 6  5 25 300 200 4 12 1300 1000  // P10 GOES P10*.5 TO P10*2
i 1 12 5 25 75  50  4 12 1300 1300
i 1 18 5 25 100 75  4 12 1500 1600
s

i 2 0 23
i 3 0 23

i 1 0  5 25 300 200 1 20 300 500
i 1 6  5 25 300 200 1 20 300 1000
i 1 12 5 25 75  50  1 20 30  300
i 1 18 5 25 100 75  1 20 150 600
s

i 2 0 23
i 3 0 23

i 1 0  5 25 300 200 10 22 300 50
i 1 6  5 25 300 200 10 22 300 100
i 1 12 5 25 75  50  10 22 30  30
i 1 18 5 25 100 66  10 22 150 60
s

i 2 0 23
i 3 0 23

i 1 0  5 25 60  40  2 22 40  50
i 1 6  5 25 200 140 2 22 140 100
i 1 12 5 10 75  50  2 22 20  30
i 1 18 5 10 100 66  2 22 66  60
s

e
</CsScore>
</CsoundSynthesizer>
