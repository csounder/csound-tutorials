<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-kingfof1-modern.csd: Algorithmic Furniture Music
// King. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 10, 6, 3, 5, 3, 5, 4, 3, 1, 2, 1)
Tab2@global:i = ftgen(2, 0, 513, 7, 0, 512, 0)
Tab3@global:i = ftgen(3, 0, 513, 5, .001, 512, 1)
Tab4@global:i = ftgen(4, 0, 8193, 9, 0.25, 1, 0)
Tab5@global:i = ftgen(5, 0, 8193, 9, 0.25, 1, 90)
Tab6@global:i = ftgen(6, 0, 512, 10, 1, 0, .111, 0, .04, 0, .02, 0, .012)
Tab7@global:i = ftgen(7, 0, 512, 10, 1, .5, .3, .25, .2, .167, .14, .125, .111)
Tab8@global:i = ftgen(8, 0, 512, 10, 1, 0, .3, 0, .2, 0, .14, 0, .111)
Tab9@global:i = ftgen(9, 0, 512, 10, 1, 1, 1, 1, .7, .5, .3, .1)
Tab10@global:i = ftgen(10, 0, 513, 5, .1, 32, 1, 480, .01)

instr 1

  amp1:k = line:k(p5, p3, 0)
  amp2:k = line:k(p5 * 0.35, p3, 0)
  amp3:k = envlpx:k(p5, 0.02, p3 / 2, 0.03, 3, 1, 0.01, -0.5)

  a1:a = pluck(amp1, cpspch(p4), cpspch(p4) * 0.95, 7, 1)
  a2:a = fof(amp2, cpspch(p4), 50, 0, 0.4, 0.003, 0.02, 0.007, 57, 1, 3, p3)

  // a3       loscil    1, cpspch(p4), 11, 440, 0

  outs a1, a2

endin

instr 2

  amp1:k = line:k(p5, p3, 0)
  amp2:k = line:k(p5 * 0.35, p3, 0)
  amp3:k = envlpx:k(p5, 0.02, p3 / 2, 0.03, 3, 1, 0.01, -0.5)

  a1:a = pluck(amp1, cpspch(p4), cpspch(p4) * 1.05, 7, 2, 3)
  a2:a = oscil:a(amp2, cpspch(p4), 1)

  // a3       loscil    1, cpspch(p4), 11, 440, 0

  outs a2, a1

endin

instr 3

  amp1:k = line:k(p5, p3, 0)
  amp2:k = line:k(p5 * 0.35, p3, 0)
  amp3:k = envlpx:k(p5, 0.02, p3 / 2, 0.03, 3, 1, 0.01, -0.5)

  a1:a = pluck(amp1, cpspch(p4), cpspch(p4) * 0.95, 8, 2, 3)
  a2:a = oscil:a(amp2, cpspch(p4), 1)

  // a3       loscil    1, cpspch(p4), 11, 440, 0

  outs a1, a2

endin

instr 4

  amp1:k = line:k(p5, p3, 0)
  amp2:k = line:k(p5 * 0.35, p3, 0)
  amp3:k = envlpx:k(p5, 0.02, p3 / 2, 0.03, 3, 1, 0.01, -0.5)

  a1:a = pluck(amp1, cpspch(p4), cpspch(p4) * 1.05, 1, 2, 3)
  a2:a = oscil:a(amp2, cpspch(p4), 1)

  // a3       loscil    1, cpspch(p4), 11, 440, 0

  outs a2, a1

endin
</CsInstruments>
<CsScore>
// algorithmic furniture music
// SINE WAVE
// RAMP
// EXPONENTIAL RISE SHAPE
// Quarter sine in 8192 locations + guard point
// QUARTER COSINE WAVE
// TRIANGLE WAVE
// SAWTOOTH WAVE
// SQUARE WAVE
// NARROW PULSE WAVE
// EXPONENTIAL RISE AND DECAY
// LOSCIL
// f11  0  0  -1  c:\csound\a.wav  0  4  0
t 0 35

i 1 1.5  1.5  6    0
i 1 0.5  1.5  6    .19
i 1 0.75 1.25 6    .19
i 1 3    6    5    .214
i 1 1.67 2.33 5    .19
i 1 3.67 1.33 5    .19
i 1 4.94 1.06 5    .19
i 1 5.5  1.5  6    .214
i 1 5    3    6    .19
i 1 6    3    5    .19
i 1 8    2    5    .19
i 1 7    4    5    .214
i 1 10   2    6    .19
i 2 2.33 2.33 7.11 .19

i 2 6 1.06 7.04 .19

i 2 1 1 7.07 .19

i 2 1.67 1.33 7.02 .214

i 2 2.25 1.75 7.11 .19

i 2 2.67 2.33 6.1 .19

i 2 3.67 2.33 6.07 .19

i 2 5.25 1.75 7.05 .214

i 2 5 3 7.06 .19

i 2 3 6 6.09 .19

i 2 6 4 7.1 .19

i 2 5 6 7.1 .214

i 3 8 8 7.02 .19

i 3 0.75 1.75 8 .19

i 3 0.75 1.25 7.04 .19

i 3 1 4 8.04 .214

i 3 1 3 7.11 .19

i 3 3.94 1.06 8 .19

i 3 4.67 1.33 7.02 .19

i 3 5.67 1.33 7.04 .214

i 3 0 8 8.07 .19

i 3 7.5 1.5 7 .19

i 3 8.88 1.12 7.11 .19

i 3 8 3 8.05 .214

i 4 1.33 1.33 8.1 .19

i 4 6 1.06 8.07 .19

i 4 6 8 8 .19

i 4 1.25 1.75 9.02 .214

i 4 2.75 1.25 8.1 .19

i 4 3 8 9.09 .19

i 4 4 2 9 .19

i 4 4 3 9.11 .214

i 4 5.67 2.33 9.06 .19

i 4 6 3 9.06 .19

i 4 4 6 9.07 .19

i 4 8.67 2.33 9 .214

i 4 9 3 9.11 .19
</CsScore>
</CsoundSynthesizer>
