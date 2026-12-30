<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-fordham-times-modern.csd: Turbulent Times
// Matt Fordham. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 9, 1, 1, 0)
Tab2@global:i = ftgen(2, 0, 512, 5, 4096, 512, 1)
Tab3@global:i = ftgen(3, 0, 512, 9, 10, 1, 0, 16, 1.5, 0, 22, 2, 0, 23, 1.5, 0)
Tab4@global:i = ftgen(4, 0, 512, 9, 1, 1, 0)
Tab8@global:i = ftgen(8, 0, 512, 5, 256, 512, 1)
Tab9@global:i = ftgen(9, 0, 512, 5, 1, 512, 1)
Tab10@global:i = ftgen(10, 0, 512, 7, 0, 50, 1, 50, .5, 300, .5, 112, 0)
Tab11@global:i = ftgen(11, 0, 2048, 10, 1)
Tab13@global:i = ftgen(13, 0, 1024, 7, 0, 256, 1, 256, 0, 256, -1, 256, 0)
Tab14@global:i = ftgen(14, 0, 512, 7, 1, 17, 1, 0, 0, 495)
Tab15@global:i = ftgen(15, 0, 512, 7, 0, 512, 1, 0)
Tab16@global:i = ftgen(16, 0, 512, 7, 1, 512, 0, 0)
Tab17@global:i = ftgen(17, 0, 1024, 7, .5, 256, 1, 256, .5, 256, 0, 256, .5)
Tab18@global:i = ftgen(18, 0, 512, 5, 1, 512, 256)
Tab20@global:i = ftgen(20, 0, 1024, 10, 1, 0, 0, 0, .7, .7, .7, .7, .7, .7)
Tab12@global:i = ftgen(12, 0, 4096, 10, 1)
Tab21@global:i = ftgen(21, 0, 513, 7, 0, 10, 1, 246, 1, 10, 0, 246, 0)
Tab19@global:i = ftgen(19, 0, 1024, -8, .1, 512, .9, 512, .1)
Tab111@global:i = ftgen(111, 0, 4096, 10, 1)
Tab211@global:i = ftgen(211, 0, 4096, 10, 1, .5, .333, .25, .2, .166, .142, .125, .111, .1, .09, .083, .076, .071, .066, .062)
Tab911@global:i = ftgen(911, 0, 513, 5, .001, 128, .8, 128, .6, 256, 1)
Tab171@global:i = ftgen(171, 0, 513, 7, 0, 10, 1, 246, 1, 10, 0, 246, 0)

// reverb initialization

grvbsig@global:a init 0

// delay initialization

gsig@global:a init 0

instr 12
  dur:i = p3
  amp:i = p4
  frq:i = cpspch(p5)
  beans:i = p6
  damp:i = p7
  itimes:i = p8
  cut1:i = p9
  cut2:i = p10
  resgn:i = p11
  panfrq:i = p12

  cut:k = expon:k(cut1, dur, cut2)
  kpan:k = oscil:k(0.5, panfrq, 1)

  shake:a = shaker(amp, frq, beans, damp, itimes, 0)

  abpf:a = butterbp(shake, cut, cut * 0.2)
  lpf:a = butterlp(shake, cut)
  mix:a = lpf + (abpf * resgn)

  panlfo:k = kpan + 0.5

  outs (mix * panlfo) / 5554, (mix * (1 - panlfo)) / 5554

endin

// INSTUMENT 1 - three branch instr

instr 1

  i1:i = p5 * 0.3
  i2:i = p4 * 0.98
  i3:i = 1 / p3
  i4:i = p5 * 0.6
  i5:i = p4
  freq1:k = p6
  freq2:k = p7
  amp2:k = p8
  panfrq:i = p10

  // 1 - noise branch
  a1:a = randi:a(i4, p9)                       // i4 was p5
  a1 = oscil:a(a1, i3, 10)
  a1 = oscil:a(a1, 3000, 11)                   // a1 is the noise output

  // 2 - RM branch
  amp1:k = linen:k(amp2, p3 * 0.2, p3, p3 * 0.2)
  sig1:a = oscil:a(amp1 / 6, freq1, 11)        // amp is controlled by linen, freq is controlled by p6
  sig2:a = oscil:a(amp2 / 6, freq2, 3)         // amp is controlled by p8, freq is controlled by p7
  osc2:a = sig1 * sig2

  a2:a = osc2 * 0.085                          // the output a2 is scaled

  // 3 - low sine branch
  k3:k = oscil:k(i4, i3, 8)                    // f8 = exp env
  a3:a = oscil:a(k3, i5, 4)                    // f4 = sine wave (lo res)

  a3 = a3 * 0.5                                // a3 provides the low sine tone

  // output to filter, reverb and panning
  amp:i = p8 * 0.4
  aout:a = a1 + a2 + a3
  kcf:k = linseg:k(0, p3 / 2, 850, p3 / 2, 0)  // this controls the filter frq
  // kpan      oscil     1,0.1,17                 ; TRIANGLE WITH OFFSET (0-1) CONTROLS PANNING
  kpan:k = oscil:k(0.5, panfrq, 1)
  alp:a = butterlp(aout, kcf)                  // three branches are mixed & fed through butterlp
  env:k = linen:k(amp, p3 * 0.8, p3, p3 * 0.2) // this is the main env on the output

  lpout:a = env * alp
  panlfo:k = kpan + 0.5

  // outs      alpout*kpan,alpout*(1-kpan) ; STEREO OUTS

  outs (lpout * panlfo) / 5554, (lpout * (1 - panlfo)) / 5554

  grvbsig = grvbsig + (lpout * 0.5)            // send .2 of the sig to rvb

endin

instr 2

  i1:i = p5 * 0.3
  i2:i = p4 * 0.98
  i3:i = 1 / p3
  i4:i = p5 * 0.6
  i5:i = p4
  freq1:k = p6
  freq2:k = p7
  amp2:k = p8
  retrig:i = p9
  panfrq:i = p10

  // 1 - noise branch
  // a1        randi     i4, p9                   ;i4 WAS p5
  // a1        oscil     a1, i3, 10
  // a1        oscil     a1, 3000, 11             ;a1 IS THE NOISE OUTPUT

  // 2 - RM branch
  amp1:k = linen:k(amp2, p3 * 0.2, p3, p3 * 0.2)
  sig1:a = oscil:a(amp1 / 6, freq1, 11)        // amp is controlled by linen, freq is controlled by p6
  sig2:a = oscil:a(amp2 / 6, freq2, 3)         // amp is controlled by p8, freq is controlled by p7
  osc2:a = sig1 * sig2

  a2:a = osc2 * 0.085                          // the output a2 is scaled

  // 3 - low sine branch
  k3:k = oscil:k(i4, i3, 8)                    // f8 = exp env
  a3:a = oscil:a(k3, i5, 4)                    // f4 = sine wave (lo res)

  a3 = a3 * 0.5                                // a3 provides the low sine tone

  // output to filter, reverb and panning
  amp:i = p8 * 0.4
  aout:a = a2 + a3
  kcf:k = linseg:k(0, p3 / 2, 850, p3 / 2, 0)  // this controls the filter frq
  // kpan      oscil     1,0.1,17                 ; TRIANGLE WITH OFFSET (0-1) CONTROLS PANNING
  kpan:k = oscil:k(0.5, panfrq, 1)
  alp:a = butterlp(aout, kcf)                  // three branches are mixed & fed through butterlp
  env:k = linen:k(amp, p3 * 0.8, p3, p3 * 0.2) // this is the main env on the output

  lpout:a = env * alp
  panlfo:k = kpan + 0.5

  // outs      alpout*kpan,alpout*(1-kpan) ; STEREO OUTS

  outs (lpout * panlfo) / 5554, (lpout * (1 - panlfo)) / 5554

  grvbsig = grvbsig + (lpout * 0.5)            // send .2 of the sig to rvb

endin

// output to filter, reverb and panning
// iamp      =         p8*.4
// aout      =         a2+a3
// kcf       linseg    0,p3/2,850,p3/2,0        ; THIS CONTROLS THE FILTER FRQ
// kpan      oscil     1,0.1,17                 ; TRIANGLE WITH OFFSET (0-1) CONTROLS PANNING
// alp       butterlp  aout, kcf                ; THREE BRANCHES ARE MIXED & FED THROUGH BUTTERLP
// kenv      linen     iamp,p3*.8,p3,p3*.2      ; THIS IS THE MAIN ENV ON THE OUTPUT

// kenv1   oscil   iamp, p3 * iretrig, 1
// alpout    =         kenv*alp*kenv1

// outs      alpout*kpan,alpout*(1-kpan) ; STEREO OUTS

// garvbsig  =         garvbsig+(alpout*.2)     ; SEND .2 OF THE SIG TO RVB

// endin

// global reverb

instr 99

  a1:a = reverb2(grvbsig, p4, p5)
  outs a1 / 5554, a1 / 5554

  grvbsig = 0

endin

// global delay

instr 98                                       // this delay is in parallel config

  a1:a = delay(gsig, p4)                       // delay=1.25
  a2:a = delay(gsig, p4 * 2)                   // delay=2.50
  outs a1 / 5554, a2 / 5554

  gsig = 0

endin

instr 136
  dur:i = p3
  amp:i = ampdb(p4)
  frq:i = cpspch(p5)
  lfodep:i = p6
  lfofrq:i = p7
  lfofun:i = p8
  rat1:i = p9
  rat2:i = p10
  msdel:i = p11
  gate:k = linen:k(1, 0.01, dur, 0.1)
  klfo:k = oscil:k(lfodep, lfofrq, lfofun)
  rate:k = line:k(rat1, dur, rat2)
  alfo:a = oscil:a(msdel, rate / dur, 19)
  plk:a = pluck(amp, frq + klfo, frq, 0, 1)
  del4:a = vdelay(plk, alfo, msdel)
  del3:a = vdelay(del4, alfo, msdel)
  del2:a = vdelay(del3, alfo, msdel)
  del1:a = vdelay(del2, alfo, msdel)
  del0:a = vdelay(del1, alfo, msdel)
  mix:a = del0 + del1 + del2 + del3 + del4
  outs (mix * gate) / 5554, (mix * gate) / 5554
endin

instr 141
  dur:i = p3
  amp:i = ampdb(p4)
  frq:i = cpspch(p5)
  fun:i = p6
  atk:i = p7
  rel:i = p8
  atkfun:i = p9
  modpth:i = p10
  modfrq:i = p11
  modfun:i = p12
  panfrq:i = p13
  rvbsnd:i = p14
  env:k = envlpx:k(amp, atk, dur, rel, atkfun, 0.7, 0.01)
  kpan:k = oscil:k(0.5, panfrq, 111)
  klfo:k = oscil:k(modpth, modfrq, modfun)
  sig:a = oscil:a(klfo * env, frq, fun)
  panlfo:k = kpan + 0.5
  outs (sig * panlfo) / 5554, (sig * (1 - panlfo)) / 5554
  grvbsig = grvbsig + (sig * rvbsnd)
endin
</CsInstruments>
<CsScore>
// f311  0 4097 20   2  1
// f161 0 513 7 0 256 1 256  0
// f181 0 513 7 0 10  1

// this is for reverb settings
// p1  p2   p3   p4   p5
//instr strt dur rvbtime hfdif
i 99    0    190  12      .2

// this is for the delay line
// p1  p2   p3   p4
//instr strt dur dltime
i 98    0    190  .76

// straight line
//               f.losin   namp|     ring mod__________| noisefrq
// P1  p2   p3         p4   p5   p6   p7   p8   p9
// instr    strt       dur  freq   amp     kfreq1    kfreq2    kamp2     nfrq

i 1 0 40 200 600 7000 122 15 30000 .5
i 1 0 43 100 600 7000 122 20 40000 1

i 2 25 .5 200 6000 300  900 15 6 1
i 2 +  .5 300 6000 <    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 .    210 .  . .
i 2 .  .5 200 6000 .    900 .  . .
i 2 .  .5 300 6000 .    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 900  210 .  . .
i 2 .  .5 200 6000 400  900 .  . .
i 2 .  .5 300 6000 <    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 .    210 .  . .
i 2 .  .5 200 6000 .    900 .  . .
i 2 .  .5 300 6000 .    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 900  210 .  . .
i 2 .  .5 200 6000 0    900 .  . .
i 2 .  .5 300 6000 2000 83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 .    210 .  . .
i 2 .  .5 200 6000 .    900 .  . .
i 2 .  .5 300 6000 .    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 900  210 .  . .
i 2 .  .5 200 6000 300  900 .  . .
i 2 .  .5 300 6000 <    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 .    210 .  . .
i 2 .  .5 200 6000 .    900 .  . .
i 2 .  .5 300 6000 .    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 900  210 .  . .
i 2 .  .5 200 6000 400  900 .  . .
i 2 .  .5 300 6000 <    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 .    210 .  . .
i 2 .  .5 200 6000 .    900 .  . .
i 2 .  .5 300 6000 .    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 900  210 .  . .
i 2 .  .5 200 6000 0    900 .  . .
i 2 .  .5 300 6000 2000 83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 .    210 .  . .
i 2 .  .5 200 6000 .    900 .  . .
i 2 .  .5 300 6000 .    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 900  210 .  . .
i 2 .  .5 200 6000 300  900 .  . .
i 2 .  .5 300 6000 <    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 .    210 .  . .
i 2 .  .5 200 6000 .    900 .  . .
i 2 .  .5 300 6000 .    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 900  210 .  . .
i 2 .  .5 200 6000 400  900 .  . .
i 2 .  .5 300 6000 <    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 .    210 .  . .
i 2 .  .5 200 6000 .    900 .  . .
i 2 .  .5 300 6000 .    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 900  210 .  . .
i 2 .  .5 200 6000 0    900 .  . .
i 2 .  .5 300 6000 2000 83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 .    210 .  . .
i 2 .  .5 200 6000 .    900 .  . .
i 2 .  .5 300 6000 .    83  .  . .
i 2 .  .5 400 5000 .    638 .  . .
i 2 .  .5 100 6000 900  210 .  . .

i 1 40 1   880  3500 60  120 . 440  .5
i 1 +  1.5 1100 5000 500 450 . 1000 .
i 1 .  .5  780  4000 250 700 . 660  .
i 1 .  1   970  2600 385 187 . 345  .
i 1 .  1   880  3500 60  120 . 440  .
i 1 .  1.5 1100 5000 500 450 . 1000 .
i 1 .  .5  780  4000 250 700 . 660  .
i 1 .  1   970  2600 385 187 . 345  .
i 1 .  1   880  3500 60  120 . 440  .
i 1 .  1.5 1100 5000 500 450 . 1000 .
i 1 .  .5  780  4000 250 700 . 660  .
i 1 .  1   970  2600 385 187 . 345  .
i 1 .  1   880  3500 60  120 . 440  .
i 1 .  1.5 1100 5000 500 450 . 1000 .
i 1 .  .5  780  4000 250 700 . 660  .
i 1 .  1   970  2600 385 187 . 345  .
i 1 .  1   880  3500 60  120 . 440  .
i 1 .  1.5 1100 5000 500 450 . 1000 .
i 1 .  .5  780  4000 250 700 . 660  .
i 1 .  1   970  2600 385 187 . 345  .
i 1 .  1   880  3500 60  120 . 440  .
i 1 .  1.5 1100 5000 500 450 . 1000 .
i 1 .  .5  780  4000 250 700 . 660  .
i 1 .  1   970  2600 385 187 . 345  .

i 1 . 2   680  3500 60  120 . 440  .
i 1 . 1.5 880  5000 500 450 . 1000 .
i 1 . .5  780  4000 23  700 . 660  .
i 1 . 1   970  2600 35  187 . 345  .
i 1 . 3   880  3500 60  120 . 440  .
i 1 . 1.5 1100 5000 500 450 . 1000 .
i 1 . .5  780  4000 250 700 . 660  .
i 1 . 3   970  2600 385 187 . 345  .
i 1 . 1   880  3500 60  120 . 440  .
i 1 . 1   1100 5000 500 450 . 1000 .
i 1 . .5  580  4000 250 700 . 660  .
i 1 . 1   370  2600 385 187 . 345  .
i 1 . .5  180  4000 250 700 . 660  .
i 1 . 6   90   2600 385 187 . 345  .
i 1 . 6   40   2600 385 187 . 345  .

//ins strt dur amp frq  lfpdep lfofrq lfofun rat1 rat2 imsdel
i 136 1    16  50  4.09 14     5      12     10   15   1

// ins    strt   dur    amp frq  beans  damp   times  cut 1  cut2    rez  panfrq  rvdsnd

i 12 55 1.5 50 880 5 .89 50 15000 5000 75 1
i 12 +  1.5 .  .   5 .   50 14000 6000 80 1
i 12 .  1.5 45 .   5 .   50 13000 5100 95 .
i 12 .  1.5 30 .   5 .   50 12000 6000 90 .
i 12 .  1.5 20 .   5 .   50 15000 6000 75 .
i 12 .  1.5 5  .   5 .   50 15000 6000 75 .

//ins strt dur amp frq  fn  atk rel atkfun modpth modfrq modfun panfrq rvbsnd
i 141 75   12  40  5.09 211 .5  .5  911    2      3      17     1      .6
</CsScore>
</CsoundSynthesizer>
