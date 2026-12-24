<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-yevgenfinal1-modern.csd: Moving Pans, Final Project
// Yevgen Stupka. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 256, 7, 1, 126, 1, 2, .2, 126, .2, 2, 1)
Tab3@global:i = ftgen(3, 0, 256, 7, 0, 40, 1, 216, 0)
Tab4@global:i = ftgen(4, 0, 256, 7, 0, 128, 1, 128, 0)
Tab5@global:i = ftgen(5, 0, 4096, 10, 1, .9, .8, .7, .6, .5, .4, .3, .2, .1)
Tab6@global:i = ftgen(6, 0, 4096, 10, 1, .5, .3, .25, .2, .167, .14, .125, .111)
Tab7@global:i = ftgen(7, 0, 4096, 10, 1, 0, .3, 0, .3, 0, .14, 0, .111)
Tab8@global:i = ftgen(8, 0, 4096, 10, 1, 1, 1, 1, .7, .5, .3, .1)
Tab9@global:i = ftgen(9, 0, 4096, 10, 0, 1, .1, .9, .2, .8, .3, .7, .4, .6, .5, .5)
Tab10@global:i = ftgen(10, 0, 4096, 10, .2, .4, .6, .8, 1)
Tab11@global:i = ftgen(11, 0, 4096, 10, 1, 0, 0, 0, .2, 1, .1, 0, 0, .4, 1, 0, 0.6)

instr 1
  k5:k = line:k(3, p3, 50)
  k4:k = line:k(0, p3, 20)
  k3:k = oscil:k(k4, k5 / p3, 2)
  k2:k = linen:k(p4, p8, p3, p9)
  k1:k = oscil:k(k2, k3, 1)
  a1:a = oscil:a(k1, p6, 1)
  outs2 a1
endin

instr 2

  k4:k = line:k(p8, p3, p9)
  k3:k = line:k(p10, p3, p11)
  k2:k = oscil:k(p5, k3 / p3, 2)          // p5 = freq mod depth
  k1:k = oscil:k(1, k3 / p3, 4)           // p6 = mod freq
  panr:k = linseg:k(0, p13, p15, p17, 0)  // p7 = audio freq
  panl:k = linseg:k(0, p14, p16, p18, 0)  // p10 = from howfast?
  a2:a = oscil:a(k2, k4, 1)               // p11 = to howfast?
  a1:a = oscil:a(panr * k1, a2 + p7, 1)   // p12 =
  a3:a = oscil:a(panl * (1 - k1), a2 + p7, 1)
  outs a1, a3
endin

instr 3

  ibalance:i = p11
  amp:k = linen:k(p4, p8, p3, p9)
  koscil:k = oscil:k(p5, p6, 1)
  a1:a = oscil:a(p4, koscil + p7, p10)
  a2:a = oscil:a(p4, koscil + p7, p10)
  outs a1 * ibalance, a2 * (1 - ibalance)
endin
</CsInstruments>
<CsScore>
// p1                  p5
i 1 0  32 .000137
i 1 6  6  .282    10  440 261 2   4
i 1 17 22 .282    10  185 555 5   12
i 2 0  14 2100    100 333 220 111 333 40 20 . 4 6 .854 .854 10 8
i 2 10 12 2100    80  552 420 552 69  60 60 . 3 3 .684 .684 7  7

i 3 15 .25 0    89  562  165 .1 .1 6  0
i 3 +  .25 <    <   <    330 .  .  11 <
i 3 +  .25 <    200 <    494 .  .  1  <
i 3 +  .25 <    <   893  82  .  .  7  <
i 3 +  .25 <    150 <    247 .  .  9  <
i 3 +  .25 <    <   <    587 .  .  4  <
i 3 +  .25 <    260 2058 494 .  .  6  <
i 3 +  .25 <    <   <    330 .  .  10 <
i 3 +  .25 <    99  <    131 .  .  1  <
i 3 +  .25 <    250 287  247 .  .  5  <
i 3 +  .25 <    <   <    587 .  .  8  <
i 3 +  .25 <    260 2058 494 .  .  6  <
i 3 +  .25 <    89  562  165 .  .  4  <
i 3 +  .25 <    <   <    330 .  .  9  <
i 3 +  .25 <    200 <    494 .  .  1  <
i 3 +  .25 <    <   893  82  .  .  5  <
i 3 +  .25 <    150 <    247 .  .  8  <
i 3 +  .25 <    <   <    587 .  .  4  <
i 3 +  .25 <    260 2058 494 .  .  6  <
i 3 +  .25 <    <   <    330 .  .  10 <
i 3 +  .25 <    99  <    131 .  .  1  <
i 3 +  .25 <    250 287  247 .  .  5  <
i 3 +  .25 <    <   <    587 .  .  11 <
i 3 +  .25 <    260 2058 494 .  .  6  <
i 3 +  .25 <    89  562  165 .  .  8  <
i 3 +  .25 <    <   <    330 .  .  5  <
i 3 +  .25 <    200 <    494 .  .  1  <
i 3 +  .25 <    <   893  82  .  .  4  <
i 3 +  .25 <    150 <    247 .  .  8  <
i 3 +  .25 <    <   <    587 .  .  10 <
i 3 +  .25 <    260 2058 494 .  .  6  <
i 3 +  .25 <    <   <    330 .  .  4  <
i 3 +  .25 <    99  <    131 .  .  1  <
i 3 +  .25 <    250 287  247 .  .  5  <
i 3 +  .25 <    <   <    587 .  .  9  <
i 3 +  .25 .854 260 2058 494 .  .  6  1
e
</CsScore>
</CsoundSynthesizer>
