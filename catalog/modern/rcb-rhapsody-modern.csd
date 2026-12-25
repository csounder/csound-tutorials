<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-rhapsody-modern.csd: Rhapsody Macabre
// Unknown author. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, .45, .31, .38, .9, .32, .28, 0, 0, .2, .18, 0, 0, 0, 0, .2, .3, .4, .24, .24, .24, .3)
Tab3@global:i = ftgen(3, 0, 4096, 10, .86, .9, .32, .2, 0, 0, 0, 0, 0, 0, 0, 0, 0, .3, .5)
Tab4@global:i = ftgen(4, 0, 4096, 10, .34, .9, .88, .32, 0, .32, 0, .32, 0, .22, .29, 0, .29, 0, .29, 0, .52, 0, .34, 0, .49, 0, .52)
Tab6@global:i = ftgen(6, 0, 4096, 10, .3, .3, .44, .34, .56, .3, .06, .03)
Tab7@global:i = ftgen(7, 0, 4096, 10, .28, 1, .74, .66, .78, .48, .05, .33, .12, .08, .01, .54, .19, .08, .05, .16, .01, .11, .3, .02, .2)
Tab9@global:i = ftgen(9, 0, 4096, 10, 1, .41, .95, .45, .18, 0, .05)
Tab10@global:i = ftgen(10, 0, 4096, 10, 1, 1, .1, .2, .156, .02, .02, .02)
Tab11@global:i = ftgen(11, 0, 4096, 10, 1, 0, .5, .1, .6, .3, .5, .3, .1, .01)
Tab12@global:i = ftgen(12, 0, 4096, 10, 1, .7, .12, .5, .08, 0, 0, .02, .05, 0, 0, .03)
Tab13@global:i = ftgen(13, 0, 4096, 10, .9, 1, .2, .1, .3, .1, 0, 0, .05)
Tab14@global:i = ftgen(14, 0, 4096, 10, .3, .1, .6, .15)
Tab16@global:i = ftgen(16, 0, 512, 7, 0, 128, 1, 128, .7, 128, .7, 128, 0)
Tab17@global:i = ftgen(17, 0, 512, 5, .01, 128, 1, 128, .7, 128, .7, 128, .01)
Tab18@global:i = ftgen(18, 0, 512, 7, 1, 128, .8, 128, .6, 128, .4, 64, .2, 64, 0)
Tab20@global:i = ftgen(20, 0, 512, 7, 0, 128, 1, 128, .7, 128, .5, 128, 0)
Tab21@global:i = ftgen(21, 0, 512, 7, 0, 64, 1, 128, .8, 64, .6, 128, .4, 128, 0)
Tab22@global:i = ftgen(22, 0, 512, 7, 0, 128, .5, 128, 1, 128, .7, 128, 0)
Tab23@global:i = ftgen(23, 0, 262144, 1, "hamlet.aif", 0, 4, 0)  // 2.55
Tab24@global:i = ftgen(24, 0, 32768, 1, "hamlet.aif", 0, 4, 0)  // 0.55
Tab25@global:i = ftgen(25, 0, 131072, 1, "hamlet.aif", 0, 4, 0)  // 1.47
Tab26@global:i = ftgen(26, 0, 65536, 1, "hamlet.aif", 0, 4, 0)  // 0.978
Tab27@global:i = ftgen(27, 0, 65536, 1, "hamlet.aif", 0, 4, 0)  // 0.96
Tab28@global:i = ftgen(28, 0, 524288, 1, "hamlet.aif", 0, 4, 0)  // 9.12
Tab29@global:i = ftgen(29, 0, 524288, 1, "hamlet.aif", 0, 4, 0)  // 2.4
Tab30@global:i = ftgen(30, 0, 262144, 1, "hamlet.aif", 0, 4, 0)  // 2.56
Tab31@global:i = ftgen(31, 0, 32768, 1, "hamlet.aif", 0, 4, 0)  // 0.39
Tab32@global:i = ftgen(32, 0, 131072, 1, "hamlet.aif", 0, 4, 0)  // 1.65
Tab33@global:i = ftgen(33, 0, 131072, 1, "hamlet.aif", 0, 4, 0)  // 1.59
Tab34@global:i = ftgen(34, 0, 131072, 1, "hamlet.aif", 0, 4, 0)  // 1.71
Tab35@global:i = ftgen(35, 0, 32768, 1, "hamlet.aif", 0, 4, 0)  // 0.61

// Rhapsody Macabre.orc
// "Rhapsody Macabre"   by Sal Sofia (ï¿½) 2000

// < initialization >

gllp@global:a init 0      // instr 94
gllp2@global:a init 0     // instr 95
grvbsig3@global:a init 0  // instr 96
grvbsig4@global:a init 0  // instr 97
grvbsig1@global:a init 0  // instr 98
grvbsig2@global:a init 0  // instr 99

ga1@global:a init 0       // reverb instr 199
ga2@global:a init 0       // reverb instr 199

// < instr 1 >
instr 1

  idb:i = ampdbfs(p4)
  isc:i = (idb * 0.333)

  k1:k = line:k(100, p3, 1000)
  k2:k = line:k(1000, p3, 100)
  k3:k = linen:k(isc, p6, p3, p7)

  k4:k = line:k(1000, p3, 50)
  k5:k = line:k(50, p3, 1000)
  k6:k = linen:k(isc, p6, p3, p7)

  a5:a = oscili:a(k3, p8, p5)
  a6:a = oscili:a(k3, (p8 * 0.999), p5)
  a7:a = oscili:a(k3, (p8 * 1.001), p5)
  a1:a = a5 + a6 + a7

  a8:a = oscili:a(k6, p9, p5)
  a9:a = oscili:a(k6, (p9 * 0.999), p5)
  a10:a = oscili:a(k6, (p9 * 1.001), p5)
  a11:a = a8 + a9 + a10

  a2:a = butterbp(a1, k1, 50)
  a3:a = butterbr(a2, k4, 25)
  a4:a = balance(a3, a1)

  a12:a = butterbp(a11, k2, 50)
  a13:a = butterbr(a12, k5, 25)
  a14:a = balance(a13, a11)

  outs a4, a14
  ga1 = ga1 + a4
  ga2 = ga2 + a14
endin

// < instr 2 >
instr 2

  db1:i = ampdbfs(p9)
  db2:i = ampdbfs(p11)

  rvgain1:i = p12
  rvgain2:i = p13

  k1:k = oscili:k(db1, 1 / p3, p8)
  k2:k = oscili:k(db2, 1 / p3, p10)

  k3:k = linen:k(3, 1, p3, 0.3)

  k4:k = randi:k(k3, 9, 10)
  k5:k = randi:k(k3, 13, 15)

  k6:k = linen:k(p20, p14, p3, p16)
  k7:k = linen:k(p21, p15, p3, p17)

  k8:k = oscili:k(k6, p18, 1)
  k9:k = oscili:k(k7, p19, 1)

  a1:a = oscili:a(k1, p4 + k4 + k8, p5)
  a2:a = oscili:a(k2, p6 + k5 + k9, p7)

  outs a1, a2
  grvbsig1 = grvbsig1 + (a1 * rvgain1)
  grvbsig2 = grvbsig2 + (a2 * rvgain2)
endin

// < instr 5 >

instr 5
  idb:i = ampdbfs(p4)
  isc:i = (idb * 0.333)

  k1:k = line:k(100, p3, 1000)
  k2:k = line:k(1000, p3, 100)
  k3:k = linen:k(isc, p6, p3, p7)

  k4:k = line:k(1000, p3, 50)
  k5:k = line:k(50, p3, 1000)
  k6:k = linen:k(isc, p6, p3, p7)

  a5:a = oscili:a(k3, p8, p5)
  a6:a = oscili:a(k3, (p8 * 0.999), p5)
  a7:a = oscili:a(k3, (p8 * 1.001), p5)
  a1:a = a5 + a6 + a7

  a8:a = oscili:a(k6, p9, p5)
  a9:a = oscili:a(k6, (p9 * 0.999), p5)
  a10:a = oscili:a(k6, (p9 * 1.001), p5)
  a11:a = a8 + a9 + a10

  a2:a = butterbp(a1, k1, 50)
  a3:a = butterbr(a2, k4, 25)
  a4:a = balance(a3, a1)

  a12:a = butterbp(a11, k2, 50)
  a13:a = butterbr(a12, k5, 25)
  a14:a = balance(a13, a11)

  outs a4, a14
  gllp = (a4 * p10)
  gllp2 = (a14 * p10)

  grvbsig3 = grvbsig3 + (a4 * p10)
  grvbsig4 = grvbsig4 + (a14 * p10)
endin

// < instr 6 >
instr 6

  idb:i = ampdbfs(p4)
  isc:i = (idb * 0.333)

  k1:k = line:k(10, p3, 100)
  k2:k = line:k(100, p3, 10)
  k3:k = linen:k(isc, p6, p3, p7)

  k4:k = line:k(100, p3, 5)
  k5:k = line:k(5, p3, 100)
  k6:k = linen:k(isc, p6, p3, p7)

  a5:a = oscili:a(k3, p8, p5)
  a6:a = oscili:a(k3, (p8 * 0.999), p5)
  a7:a = oscili:a(k3, (p8 * 1.001), p5)
  a1:a = a5 + a6 + a7

  a8:a = oscili:a(k6, p9, p5)
  a9:a = oscili:a(k6, (p9 * 0.999), p5)
  a10:a = oscili:a(k6, (p9 * 1.001), p5)
  a11:a = a8 + a9 + a10

  a2:a = butterbp(a1, k1, 500)
  a3:a = butterbr(a2, k4, 250)
  a4:a = balance(a3, a1)

  a12:a = butterbp(a11, k2, 500)
  a13:a = butterbr(a12, k5, 250)
  a14:a = balance(a13, a11)

  outs a4, a14
  gllp = a4 * p10
  gllp2 = a14 * p10
endin

// <instr 94 >
instr 94

  hz1:i = 1 / 6
  hz2:i = 1 / 9.7
  hz3:i = 1 / 13.1
  hz4:i = 1 / 14.73
  hz5:i = 1 / 249
  hz6:i = 1 / 418

  sig:a = gllp
  lp1:a = alpass(sig, 6, hz1)
  lp2:a = alpass(lp1, (6 * 0.909), hz2)
  lp3:a = alpass(lp2, (6 * 0.877), hz3)
  lp4:a = alpass(lp3, (6 * 0.768), hz4)
  lp5:a = alpass(lp4, (6 * 0.643), hz5)
  lp6:a = alpass(lp5, (6 * 0.531), hz6)

  env:a = linen:a(lp6, 0.003, p3, 0.4)
  outs env, (env * 0)
  gllp = 0
endin

// <instr 95 >
instr 95

  hz1:i = 1 / 12
  hz2:i = 1 / 49.7
  hz3:i = 1 / 143.1
  hz4:i = 1 / 274.73
  hz5:i = 1 / 1149
  hz6:i = 1 / 2418

  sig:a = gllp2

  lp1:a = alpass(sig, 1.6, hz1)
  lp2:a = alpass(lp1, (1.6 * 0.909), hz2)
  lp3:a = alpass(lp2, (1.6 * 0.877), hz3)
  lp4:a = alpass(lp3, (1.6 * 0.768), hz4)
  lp5:a = alpass(lp4, (1.6 * 0.643), hz5)
  lp6:a = alpass(lp5, (1.6 * 0.531), hz6)

  env:a = linen:a(lp6, 0.003, p3, 0.2)
  outs env * 0, env
  gllp2 = 0
endin

// <instr 96 - 97 reverb>
instr 96

  rvtime:i = p4
  a1:a = reverb2(grvbsig3, rvtime, 0.9)
  k1:k = line:k(50, p3, 2500)
  a13:a = butterbr(a1, k1, 10)
  a14:a = balance(a13, a1)
  outs a14, (a14) * 0
  grvbsig3 = 0
endin

instr 97

  rvtime:i = p4
  a1:a = reverb2(grvbsig4, rvtime, 0.1)
  k1:k = line:k(2500, p3, 100)
  a13:a = butterbr(a1, k1, 50)
  a14:a = balance(a13, a1)
  outs (a14) * 0, a14
  grvbsig4 = 0
endin

// <instr 98 - 99 reverb>
instr 98

  rvtime:i = p4
  a1:a = reverb2(grvbsig1, rvtime, 0.5)
  outs a1, (a1) * 0
  grvbsig1 = 0
endin

instr 99

  rvtime:i = p4
  a1:a = reverb2(grvbsig2, rvtime, 0.25)
  outs (a1) * 0, a1
  grvbsig2 = 0
endin

// <instr 199 reverb>
instr 199

  revfactor:i = p4
  lowpass:i = 9000
  outputscale:i = p5

  del1:i = 1237.000 / sr
  del2:i = 1381.000 / sr
  del3:i = 1607.000 / sr
  del4:i = 1777.000 / sr
  del5:i = 1949.000 / sr
  del6:i = 2063.000 / sr
  del7:i = 307.000 / sr
  del8:i = 97.000 / sr
  del9:i = 71.000 / sr
  del10:i = 53.000 / sr
  del11:i = 47.000 / sr
  del12:i = 37.000 / sr
  del13:i = 31.000 / sr

  csc1:i = 0.822 * revfactor
  csc2:i = 0.802 * revfactor
  csc3:i = 0.773 * revfactor
  csc4:i = 0.753 * revfactor
  csc5:i = 0.753 * revfactor
  csc6:i = 0.753 * revfactor

  csc7:i = 0.7 * revfactor

  comb1:a = comb(ga1, csc1, del1)
  comb2:a = comb(ga1, csc2, del2)
  comb3:a = comb(ga1, csc3, del3)
  comb4:a = comb(ga1, csc4, del4)
  comb5:a = comb(ga1, csc5, del5)
  comb6:a = comb(ga1, csc6, del6)

  comball:a = comb1 + comb2 + comb3 + comb4 + comb5 + comb6

  llp1:a = alpass(comball, csc7, del7)
  llp2:a = alpass(llp1, csc7, del8)
  llp3:a = alpass(llp2, csc7, del9)
  low:a = tone(llp3, lowpass)
  llp4:a = alpass(low, csc7, del10)
  llp5:a = alpass(llp4, csc7, del12)

  revout1:a = llp5 * outputscale

  comb1 = comb(ga2, csc1, del1)
  comb2 = comb(ga2, csc2, del2)
  comb3 = comb(ga2, csc3, del3)
  comb4 = comb(ga2, csc4, del4)
  comb5 = comb(ga2, csc5, del5)
  comb6 = comb(ga2, csc6, del6)

  comball = comb1 + comb2 + comb3 + comb4 + comb5 + comb6

  llp1 = alpass(comball, csc7, del7)
  llp2 = alpass(llp1, csc7, del8)
  llp3 = alpass(llp2, csc7, del9)
  low = tone(llp3, lowpass)
  llp4 = alpass(low, csc7, del10)
  llp6:a = alpass(llp4, csc7, del13)

  revout2:a = llp6 * outputscale

  outs revout1, revout2

  ga1 = 0
  ga2 = 0

endin

// < end >
</CsInstruments>
<CsScore>
// Rhapsody Macabre.sco
// "Rhapsody Macabre" by Sal Sofia (ï¿½) 2000

// < FUNCTIONS >
// Samples f23 - f27 (ï¿½) 1999 Dr. Richard Boulanger from "The Csound Catalog", used
// in this composition in Mono format.
// Samples f28 - f35 (ï¿½) 1999 Sal Sofia

s

// < SECTION 3 >
// <instr 199 - 1 - 94 - 95 - 5 - 6>

//ins strt dur rvbtime rvbreturn
i 199 0    36  2.1     .4

//ins st dur ampdb func attack decay freq1 freq2
i 1   0  36  -35   10   3      0.1   44.00 45.1880

// in   st  dur
i 94 0 36
i 95 0 36

//in st dur rvt
i 96 0  36  4
i 97 0  36  1

//ins st  dur ampdb func att dec freq1 freq2 alpg
i 5   0   24  -20   23   3   3   1.30  0.250 2
i 5   0.1 24  -20   24   3   3   0.02  0.025 1
i 6   0.3 24  -20   24   3   3   0.93  0.825 3

i 5 24   16   -20 25 2 3 1.30 0.250 3
i 5 24.1 15.9 -30 25 1 3 0.02 0.025 2
i 6 24.2 15.8 -22 26 1 3 0.93 0.825 5

e

// < end >
</CsScore>
</CsoundSynthesizer>
