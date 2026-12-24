<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-wow-modern.csd: Wow
// Soderquist. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // USE GEN10 TO COMPUTE A SINE WAVE
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, 0, 2, 0, 3, 0, 4, 0, 5, 0, 6, 0, 7, 0, 8, 0, 9)
Tab3@global:i = ftgen(3, 0, 4096, 10, 1, 0, .9, 0, .8, 0, .7, 0, .6, 0, .5, 0, .4, 0, .3, 0, .2, 0, .1)
Tab4@global:i = ftgen(4, 0, 4096, 10, 1, 0, .8, 0, .6, 0, .4, 0, .2, 0, .1)
Tab5@global:i = ftgen(5, 0, 4096, 10, 1, .77, 0, 0, .66, .55, 0, 0, .44, .33, 0, 0, .2, .1)
Tab6@global:i = ftgen(6, 0, 4096, 10, 1, .8, 0, .7, 0, .6, 0, .5, 0, .4, 0, .3, 0, .2, 0, .1)

// toot1.orc

ga1@global:a init 0
instr 1
  amp:i = ampdb(p4)
  note:i = cpspch(p5)
  iscale:i = note * 0.333
  ipan:i = p18
  left:i = sqrt(ipan)
  right:i = sqrt(1 - ipan)
  env:k = linen:k(amp, p6, p3, p7)
  enny:k = linseg:k(0, p14, p15, p16, p15, p17, 0)
  krand:k = randh:k(p8, p9)
  ken:k = linen:k(amp, p12, p3, p13)
  oss:k = oscil:k(enny, 5, 1)
  kup:k = linen:k(amp * 0.5, p3 / 2, p3, p3 / 2)
  laa:k = krand + kup
  k1:k = linen:k(amp, p10, p3, p11)
  sqr:a = oscil:a(env * 0.33, (note + oss), 4)
  top:a = oscil:a(ken, note + laa, 5)
  sig:a = top + sqr
  a1:a = butterlp(sig, 1000)
  ab3:a = oscil:a(k1 * 0.25, note * 0.996, 6)
  ab2:a = oscil:a(k1 * 0.25, note * 1.004, 6)
  ab1:a = oscil:a(k1 * 0.25, note, 6)
  day:a = ab1 + ab2 + ab3
  a2:a = butterlp(day, 700)
  bye:a = a1 + a2

  outs (bye * left) / 32768, (bye * right) / 32768
  ga1 = (ga1 + bye) * 0.4
endin

instr 2

  amp:i = ampdb(p4)
  note:i = cpspch(p5)
  envy:k = linen:k(amp * 0.5, p6, p3, p7)
  af:a = oscil:a(envy * 1.46, 1 / p3 * 0.35, 3)
  ae:a = oscil:a(envy * 1.67, 1 / p3 * 0.325, 3)
  ad:a = oscil:a(envy * 2.67, 1 / p3 * 0.55, 3)
  ac:a = oscil:a(envy * 1.8, 1 / p3 * 0.65, 3)
  ab:a = oscil:a(envy * 0.67, 1 / p3 * 0.9, 3)
  aa:a = oscil:a(envy, 1 / p3, 3)
  a6:a = oscil:a(af, note * 1.7, 1)
  a5:a = oscil:a(ae, note * 1.19, 1)
  a4:a = oscil:a(ad, note * 0.92 + 1.7, 1)
  a3:a = oscil:a(ac, note * 0.92, 1)
  a2:a = oscil:a(ab, note * 0.56 + 1, 1)
  a1:a = oscil:a(aa, note * 0.56, 1)
  all:a = a1 + a2 + a3 + a4 + a5 + a6
  outs all / 32768, all / 32768
  ga1 = (ga1 + all) * 0.4
endin

instr 100

  rvbtime:i = 10
  verb:a = reverb(ga1, rvbtime)
  outs verb / 32768, verb / 32768
  ga1 = 0
endin
</CsInstruments>
<CsScore>
// toot1.sco
//  INSTRUMENT    START    DURATION
//   p1  p2 p3 p4  p5    p6    p7   p8   p9     p10  p11  p12  p13 ' p14   p15  p16  p17 p18
i 1 0  10 80 8.00 .5 .5 1 10 .7 .1 .2 .2 1  10 2 4 1
i 1 11 1  00 8.00
i 2 14 6  80 8.07 3  3
i 1 19 4  80 8.00 3  1  1 10 3  1  0  4  3  5  0 1 0
i 2 24 10 75 8.05 .1 9
i 1 35 20 85 7.00 1  19 2 12 19 1  10 10 18 10 1 1 .5

i 100 53 65
e  // INDICATES THE END OF THE SCORE
</CsScore>
</CsoundSynthesizer>
