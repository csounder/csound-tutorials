<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-train-modern.csd: Train
// Pride. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)
Tab2@global:i = ftgen(2, 0, 2048, 10, 1, .8, .6, .4, .2, 1.2, 1.4, 1.8)
Tab3@global:i = ftgen(3, 0, 2048, 10, 1, 1, 1, .5, .3, .1)
Tab4@global:i = ftgen(4, 0, 2048, 10, 1, 1, 1, 1, .7, .5, .3, .1)
Tab5@global:i = ftgen(5, 0, 2048, 10, 1, .5, 1)
Tab6@global:i = ftgen(6, 0, 2048, 10, 1, 1, 1, 1, .7, .5, .3, .1)

instr 1                             // random section

  ibalance:i = p7
  ireverb:i = p8
  randamp:a = randh:a(p5, p6)       // p5amp p6cps
  patch:a = oscil:a(p4, randamp, 1) // p5amp
  anoise:a = randamp + patch
  sig:a = anoise
  outs (sig * ibalance) / 131072, (sig * (1 - ibalance)) / 131072
  grvbsig@global:a = sig * p8

endin

instr 2                             // AM modulating wave

  ibalance:i = p6
  ireverb:i = p7

  apitch:a = oscil:a(p4, p5, 3)
  kfc:k = oscil:k(p4 * 0.5, p6, 4)  // p4amp p6cps
  modulation:a = oscil:a(p4 * 0.5, p9, 2)
  sig:a = (apitch * modulation) * kfc

  outs (sig * ibalance) / 131072, (sig * (1 - ibalance)) / 131072
  grvbsig = sig * p7

endin

instr 3                             // FM buzz/alarm

  ibalance:i = p7
  ireverb:i = p8

  pitch1:a = oscil:a(p4, p5, 5)
  fc1:k = oscil:k(p4, p5, 6)        // p4amp p6cps
  sound1:a = pitch1 * fc1

  sig:a = sound1
  outs (sig * ibalance) / 131072, (sig * (1 - ibalance)) / 131072
  grvbsig = sig * p8

endin

instr 99
  rvbtime:i = p4
  sig:a = reverb(grvbsig, rvbtime)  // put global sig into reverb
  outs sig / 131072, sig / 131072
  grvbsig = 0                       // then clear it
endin
</CsInstruments>
<CsScore>
// instr  start  dur  amp  freq (p6)  (p7)  (p8)  (p9)  (p10)  (p11)  (p12)  (p13)  (p14)
i 1 9  3  3000 440  25 1  .4
i 1 11 5  4000 880  50 .7 .5
i 1 25 5  1000 1200 60 0  .5
i 1 20 10 6000 60   5  .3 .5

// instr  start  dur  amp  freq (p6)  (p7)  (p8)  (p9)  (p10)  (p11)  (p12)  (p13)  (p14)
i 1 12   5 500 550 25 .3 .4
i 1 11.7 2 700 990 50 .7 .4

// instr  start  dur  amp  freq (p6)  (p7)  (p8)  (p9)  (p10)  (p11)  (p12)  (p13)  (p14)
i 2 20 4  80 440  .2 .3
i 2 1  10 80 2200 .4 .3
i 2 20 4  80 4400 .6 .3
i 2 1  10 80 8800 .8 .3

// instr  start  dur  amp  freq (p6)  (p7)  (p8)  (p9)  (p10)  (p11)  (p12)  (p13)  (p14)
i 3 0  5  100 440  .2 .5
i 3 2  15 70  30   .8 .6
i 3 10 1  300 4400 .0 .7
i 3 12 1  300 4400 .1 .8
i 3 14 1  300 4400 .2 .9
i 3 16 1  300 4400 .3 1
i 3 18 1  300 4400 .4 1.2
i 3 20 1  300 4400 .5 1.4

i 3 22 .5 300 4400 .6 .3
i 3 23 .5 300 4400 .7 .2
i 3 24 .5 350 4400 .8 .3
i 3 25 .5 300 4400 .9 .2

i 99 0 30 2.6
e
</CsScore>
</CsoundSynthesizer>
