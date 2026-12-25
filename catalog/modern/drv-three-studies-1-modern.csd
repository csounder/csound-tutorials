<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-three-studies-1-modern.csd: Three Studies with Delay Lines, No. 1
// Thorkell Atlason. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 8, 0, 2532, 1, 1564, 0)
Tab3@global:i = ftgen(3, 0, 4097, -5, 0.00001, 2532, 1, 1564, 0.000001)
Tab4@global:i = ftgen(4, 0, 4096, -7, 0, 969, .3, 598, .5, 967, 1, 968, .3, 594, 0)
Tab5@global:i = ftgen(5, 0, 4097, -8, 0, 2048, 1, 2048, 0)
Tab6@global:i = ftgen(6, 0, 4097, -7, 0, 1257, 0.2, 792, 1, 682, 0.3, 683, 0.1, 683, 0)
Tab7@global:i = ftgen(7, 0, 4096, -7, 0, 41, 1, 4055, 0)
Tab8@global:i = ftgen(8, 0, 4096, -8, 0, 1365, 1, 1365, .3, 1366, 0)
Tab9@global:i = ftgen(9, 0, 1024, 10, 1, 0, .5, 0, .25, 0, .125, 0)
Tab10@global:i = ftgen(10, 0, 4096, 7, 1, 4096, 0)
Tab11@global:i = ftgen(11, 0, 8192, 7, 0, 1365, .5, 1366, 1, 1365, .3, 1366, 0, 2730, 0)
Tab12@global:i = ftgen(12, 0, 4096, 7, 0, 41, .8, 4014, .95, 41, 0)
Tab13@global:i = ftgen(13, 0, 8192, 7, 0, 41, .8, 5514, .95, 41, 0, 2596, 0)
Tab14@global:i = ftgen(14, 0, 8192, 7, 0, 2730, 0, 2731, 1, 2731, 0)
Tab15@global:i = ftgen(15, 0, 4097, 7, 0, 1000, 0, 41, .8, 3000, .95, 96, .0)
Tab16@global:i = ftgen(16, 0, 8193, 9, .25, 1, 0)
Tab17@global:i = ftgen(17, 0, 4096, 7, 0, 1024, 0, 64, .3, 2048, .5, 512, .0)

// Three studies with delay lines#1
// by Thorkell Atlason

giv1@global:i = 0.5
giv2@global:i = 0.5
giv3@global:i = 0.5
giv4@global:i = 0.5
giv5@global:i = 0.5
giv6@global:i = 0.5
giv7@global:i = 0.5
giv8@global:i = 0.5
gkFl@global:k init 0.5
gkFr@global:k init 0.5
gkRl@global:k init 0.5
gkRr@global:k init 0.5

grvb@global:a init 0
gdsig@global:a init 0
gifn@global:i = 0
gfn1@global:i = 0

gtim@global:i = 0

instr 101

  tim:i = p3

  is1:i = p4
  is2:i = p5
  is3:i = p6
  is4:i = p7

  is5:i = p8
  is6:i = p9
  is7:i = p10
  is8:i = p11

next:
  giv1 = giv1 * is1 * (1 - giv1)
  giv2 = giv2 * is2 * (1 - giv2)
  giv3 = giv3 * is3 * (1 - giv3)
  giv4 = giv4 * is4 * (1 - giv4)

  giv5 = giv5 * is5 * (1 - giv5)
  giv6 = giv6 * is6 * (1 - giv6)
  giv7 = giv7 * is7 * (1 - giv7)
  giv8 = giv8 * is8 * (1 - giv8)

  timout 0, tim / 1000, label

  reinit next

label:

  rireturn

endin

instr 102

  tim:i = p3

  giFl@global:i = i(gkFl)
  giFr@global:i = i(gkFr)
  giRl@global:i = i(gkRl)
  giRr@global:i = i(gkRr)

  is5:i = p4
  is6:i = p5
  is7:i = p6
  is8:i = p7

next:

  giFl = giFl * is5 * (1 - giFl)
  giFr = giFr * is6 * (1 - giFr)
  giRl = giRl * is7 * (1 - giRl)
  giRr = giRr * is8 * (1 - giRr)

  timout 0, tim / 1000, label

  reinit next

label:

  rireturn

endin

instr 1
top:

  amp:i = exp(giv1) * p4

  mix:i = p18

  kbpf:k = 1000
  oc1:i = giv2 * p5
  oc2:i = giv3 * p6
  oc3:i = giv4 * p7

  fdbk:i = 0.8
  dltim:i = giv5
  const:i = p19

  alp:a init 0
  abp:a init 0
  ain:a init 0
  del:a init 0
  osc:a init 0

  if p13 == 1 goto time2
  goto time1
time2:
  tim:i = p3 / p14
time1:

  if p13 == 2 goto kaos
  goto nokaos
kaos:
  tim = giv6 * p14
nokaos:

  gtim = tim

  kpan:k = line:k(giFl, tim, giFr)

  kmpfac:k = linseg:k(0, 0.08, 1, tim - 0.08, 0.01)

  trem:k = linseg:k(giv1 * 5, tim / 2, giv7 * 5, tim / 2, giv8 * 5)

  iround:i = giv1 * 10

  inm:i = round(iround)

  if (iround < 1) then
  inm = 1

  endif

  dtm:a delayr 2

  if p10 == 1 goto atm1
  goto noatm1
atm1:
  time:a = linseg:a(1.2, tim / 5, 1, tim / 5, 0.8, tim / 5, 0.5, tim / 5, 0.3, tim / 5, 0.1)

  ampfac:a = 1 / time
noatm1:

  if p10 == 2 goto atm2
  goto noatm2
atm2:
  time = linseg:a(giv1, tim / 4, 0.09, tim / 4, giv7, tim / 4, 0.02, tim / 4, giv8)
  ampfac = 1 / time * 0.5
noatm2:

  if p10 == 3 goto atm3
  goto noatm3
atm3:
  time = 0.05 * giv1 + 0.03          // *2

  ampfac = 1 / time * 0.3

noatm3:

  if p10 == 4 goto atm4
  goto noatm4
atm4:
  time = linseg:a(0.1, tim / 2, 0.1, tim / 2, 0.1)
  ampfac = 1 / time * 0.5
noatm4:

  if p10 == 5 goto atm5
  goto noatm5
atm5:
  time = linseg:a(1, tim / 2, giv7, tim / 2, 1)
  ampfac = 1 / time                  // *.5
noatm5:

  if p10 == 6 goto atm6
  goto noatm6
atm6:
  // atime  linseg .1,itim/7,.3,itim/7,.5,itim/7,.8,itim/7,1.1,itim/7,1.4,itim/7,1.6,itim/7,1.9
  time = linseg:a(0.1, tim * 0.1, 0.3, tim * 0.2, 0.5, tim * 0.1, 0.8, tim * 0.2, 1.1, tim * 0.1, 1.4, tim * 0.2, 1.6, tim * 0.1, 1.9)

  ampfac = 1 / time * 0.5
noatm6:

  if p10 == 7 goto atm7
  goto noatm7
atm7:
  time = linseg:a(0.1, tim / 3, giv1, tim / 3, giv2, tim / 3, 0.01)
  ampfac = 1 / time * 0.5
noatm7:

  if p10 == 8 goto atm8
  goto noatm8
atm8:
  time = 0.5
  ampfac = 1 / time * 0.8
noatm8:

  if p10 == 9 goto atm9
  goto noatm9
atm9:

  time = oscil:a(0.5, tim / 2, inm)
  ampfac = 1

noatm9:

  if p9 == 1 goto bpgliss
  goto nobpgliss
bpgliss:

  igl:i = exp(giv1) * 1000
  gl2:i = giv1 * 1000

  kbpf = linseg:k(igl, tim, gl2)
nobpgliss:

  abuzz:a init 0
  del2:a init 0

  arnd:a = rand:a(amp / 2)
  btp:a = butterbp(arnd, kbpf, 100)  // kbpq
  abp = rezzy(btp, kbpf, 100)

  del = deltapi(time)

  alp = butterlp(del + alp + abp, p8)

  del2 = delay(alp + del2 * fdbk, dltim)
  osc = oscil:a(del2, oc1, 1)

  abuzz = buzz(alp, oc2, 1, 1)

  abl:a = balance(abuzz + osc, arnd * kmpfac)

  if p16 == 1 goto ringmod
  goto nringmod

ringmod:

  irm:i = oc3
  ring:a = oscil:a(abl + abp, irm, 1)

nringmod:

  if p16 == 2 goto vib
  goto nvib

vib:

  ring = oscil:a(abl + abp, trem, 1)

nvib:
  if p16 == 3 goto norm
  goto nnorm

norm:
  ring = abl

nnorm:

  if p11 == 1 goto env1
  goto nenv1
env1:
  env:a = linseg:a(0, tim * 0.01, giv1, tim * 0.33, 1, tim * 0.33, 0.3, tim * 0.33, 0)
nenv1:

  if p11 == 2 goto env2
  goto nenv2
env2:
  env = linseg:a(0, tim / 3, giv3, tim / 3, giv4, tim / 3, 0)
nenv2:

  if p11 == 3 goto env3
  goto nenv3
env3:
  env = oscil:a(1, 1 / tim, p12)
nenv3:

  sig:a = (ring * env) * mix

  delayw sig

  if p15 == 1 goto onrvb
  goto offrvb

onrvb:
  grvb = grvb + sig * 0.05

offrvb:

  if p17 == 1 goto dly_on
  goto dly_off

dly_on:

  gdsig = gdsig + sig * 0.1

dly_off:

  indx1:k init 0.5
  indx2:k init 0.5

  indx1 = line:k(giFl, tim / 2, giFr)
  indx2 = line:k(giRl, tim / 2, giRr)

  timout 0, tim, contin
  reinit top
contin:

  rireturn
  sig = linen:a(sig, 0.01, p3, 0.02)

  // a1,a2,a3,a4 pan asig, kindx1, kindx2, 16, 1, 0 ; sent in a circle (f2=1st quad sin)

  // outq a1, a2, a3, a4

  outs (sig * ampfac) * (kpan), (sig * ampfac) * (1 - kpan)
  // outs asig*kpan,asig*(1-kpan)

endin

instr 20

  rvrbt:k = p4

  alp:a = butlp(grvb / 2, 1000)

  ahp:a = buthp(alp, 150)

  ar:a = multitap(grvb / 2, 0.11, 1, 0.17, 0.7, 0.23, 0.5, 0.31, 0.3)
  al:a = multitap(grvb / 2, 0.07, 1, 0.11, 0.7, 0.19, 0.5, 0.27, 0.3)

  a1:a = comb(ahp, p4, 0.02971)
  a2:a = comb(ahp, p4, 0.03719)
  a3:a = comb(ahp, p4, 0.04111)
  a4:a = comb(ahp, p4, 0.04373)
  a5:a = comb(ahp, p4, 0.04583)
  a6:a = comb(ahp, p4, 0.04679)
  a7:a = comb(ahp, p4, 0.04793)
  a8:a = comb(ahp, p4, 0.04877)
  a9:a = comb(ahp, p4, 0.04933)
  a10:a = comb(ahp, p4, 0.05021)

  combsum:a = a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9 + a10

  p1l:a = alpass(combsum, 0.8971, 0.04003)
  p2l:a = alpass(p1l, 0.5701, 0.02719)
  p3l:a = alpass(p2l, 0.3511, 0.01709)
  p4l:a = alpass(p3l, 0.2753, 0.00719)
  p5l:a = alpass(p4l, 0.1997, 0.00617)

  p1r:a = alpass(combsum, 0.8971, 0.04007)
  p2r:a = alpass(p1r, 0.5701, 0.02803)
  p3r:a = alpass(p2r, 0.3511, 0.01823)
  p4r:a = alpass(p3r, 0.2753, 0.00821)
  p5r:a = alpass(p4r, 0.1997, 0.00743)

  grvb = 0

  outs p5l, p5r
  // outq ap5l,ap5r,ap5l,ap5r
endin

instr 14

  dur:i = p3

  timl:i = p4
  fdbkl:i = p5
  timr:i = p6
  fdbkr:i = p7

  dell:a init 0
  delr:a init 0

  amp:a = linseg:a(0, 0.002, 1, dur - 0.004, 1, 0.002, 0)

  dell = delay(gdsig + dell * fdbkl, timl)
  delr = delay(gdsig + delr * fdbkr, timr)

  gdsig = 0

  outs dell * amp, delr * amp
  // outq adell*aamp, adelr*aamp ,adell*aamp, adelr*aamp
endin
</CsInstruments>
<CsScore>
// i  s d  amp  ioc1  ioc2  ioc3  idlt  itim  env2  env3

i 101 0  20 3.924 3.23  3.2  3.46 3.97 3.12  3.95 3.96
i 101 20 20 3.924 3.923 3.92 3.46 3.97 3.912 3.95 3.96
i 101 40 20 3.924 3.23  3.2  3.46 3.97 3.12  3.95 3.96

i 102 0 60 3.94 3.93 3.92 3.95

i 20 0 60 2.1

//i  s d  d-L fd d-R  f
i 14 0 60 .5  .2 0.55 .2

t 0 35  // 30 60

// 1 2  3  4  5  6  7  8  9  10  11 12 13  14 15 16 17  18 19  20
//i s d  amp  bpf  bpq  os2  lp    gliss atm env ifn st/ka it rvb rm d/nd mix ic    rezQ
i 1 1 17 .385 1200 1000 2417 10000 2     3   1   2   2     3  1   3  2    .2  1.667 1300
e
i 1 6.213  12     .385 1200 1000 2531 10000 2 3 1 1 2 4   1 2 2 .3 1.5   1300
i 1 8.107  12.850 .385 1200 1000 2437 10000 2 9 3 8 2 6   1 3 2 .3 1.25  1300
i 1 10.957 8.5    .385 1200 1000 2411 10000 2 9 3 7 2 3.5 1 2 1 .3 1.8   1300
i 1 12.771 17.5   .385 1200 1000 2477 10000 2 9 3 8 2 2.5 1 3 2 .3 1.667 1300
i 1 18     15     .385 1200 1000 2309 10000 2 3 1 2 2 4   1 3 2 .3 1.778 1300
i 1 22.595 2.371  .385 1200 1000 2579 10000 2 9 3 8 2 1   1 2 2 .3 1.125 1300
i 1 23.966 4.185  .385 1200 1000 2549 10000 2 9 3 3 2 1   1 3 2 .3 1.667 1300
i 1 26     2.608  .385 1200 1000 2357 10000 2 9 3 7 2 1   1 3 2 .3 1.33  1300
i 1 28.151 3      .385 1200 1000 2297 10000 2 9 3 6 1 1   1 1 2 .3 1.875 1300
i 1 31     9      .385 1200 1000 1223 10000 2 9 3 2 1 1   1 3 2 .3 1.667 1300

e
</CsScore>
</CsoundSynthesizer>
