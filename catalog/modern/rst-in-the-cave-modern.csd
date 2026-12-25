<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-in-the-cave-modern.csd: In the Cave
// Yong-Jin Jeong. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab4@global:i = ftgen(4, 0, 8193, 13, 1, 1, 0, 0, 0, 0, 0, 5, -1, -7, 3, 0, 0, 0, 0, 0, 0, 0, 0)
Tab5@global:i = ftgen(5, 0, 8193, 13, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, -5, -6, 2, 4, -1, -2, 1)
Tab6@global:i = ftgen(6, 0, 4097, 20, 6, 1)
Tab8@global:i = ftgen(8, 0, 1024, 5, .01, 32, 1, 288, .8, 512, .7, 192, .01)
Tab9@global:i = ftgen(9, 0, 513, 5, .001, 128, .8, 128, .6, 256, 1)
Tab10@global:i = ftgen(10, 0, 513, 5, .01, 64, 1, 64, .5, 64, .99, 64, .6, 64, .98, 64, .7, 64, .97, 32, .8, 32, 1)

// Yong-Jin Jeong "in the Cave"  May.2000

grvb@global:a init 0

instr 1

  aout:a init 0
  declick:k = linen:k(1, 0.01, p3, 0.01)

  iamp:i = p5
  fdbk:i = 1
  ipor:i = cpspch(p4)
  ipor2:i = cpspch(p5)
  imod1:i = 7 * ipor
  white:i = 50
  indx1:i = 7
  imod2:i = 1.77 * ipor
  indx2:i = 7
  panfrq:i = p6
  rvbsnd:i = p7
  // kndx1     linseg    0,p3/3,indx1,p3/2,indx1
  // kndx1      expseg  p4, p3/2, p5, p3/2, p4
  kndx1:k = expseg:k(ipor, p3 / 2, ipor2, p3 / 2, ipor)
  // kndx2     linseg    0,p3/2,indx2,p3/3,indx2
  kndx2:k = expseg:k(p4, p3 / 2, p5, p3 / 2, p4)
  // kndx2      expseg  ipor, p3/2, ipor2, p3/2, ipor
  kpan:k = oscil:k(0.5, panfrq, 1)
  amod1:a = oscil3:a(imod1 * kndx1, imod1 / 10, 1)
  // amod2     oscil3    imod2*kndx2,(imod2+amod1)/10,1
  amod2:a = rand:a(white)
  apor:a = oscil3:a(iamp / 5, (ipor + amod2) / 2, 1)
  // apor      oscil3    iamp, iwhite, 1
  // apor      oscil3    iamp,  (kndx1+ipor)/kndx2-(amod1/amod2)+(ipor*kndx2)+kndx1, 1
  apor2:a = grain(iamp / 5, amod2, kndx2 / 2, kndx1, kndx1, 0.05, 1, 1.5, 1)
  por3:a = oscil3:a(iamp / 5, ipor + amod2, 1)
  // apor3     rand      iwhite
  kamp:k = linen:k(1, p3 / 3, p3, p3 / 3)
  panlfo:k = kpan + 0.5
  aout = apor * apor2 * por3 / 28
  outs ((aout * declick * apor2 * por3) * (1 - panlfo)) / 25206154, ((aout * declick * apor2 * por3) * panlfo) / 25206154
  grvb = grvb + (aout * declick * apor2 * por3) * rvbsnd
endin

instr 3
  dur:i = p3
  rvbtim:i = p4
  hiatn:i = p5
  rvb:a = nreverb(grvb, rvbtim, hiatn)
  outs rvb / 25206154, rvb / 25206154
  grvb = 0
endin

instr 126
  dur:i = p3
  amp:i = ampdb(p4)
  frq:i = cpspch(p5)
  atk:i = p6
  rel:i = p7
  vibdel:i = p8
  moddpt:i = p9
  modfrq:i = p10
  harm:i = p11
  panfrq:i = p12
  rvbsnd:i = p13
  env:k = linen:k(amp, atk, dur, rel)
  kpan:k = oscil:k(0.5, panfrq, 1)
  vibenv:k = linseg:k(0, vibdel, 1, dur - vibdel, 0.3)
  klfo:k = oscil:k(vibenv * moddpt, modfrq, 1)
  sig:a = buzz(env, harm * klfo * 10, vibenv, 1)
  a1:a = grain(klfo + 100, (klfo + kpan) * 1.6, (kpan * klfo) + p9, p4, p9, 0.05, 1, 1.5, 1)
  a2:a = linen:a(a1, i(klfo) * 2, p3, i(klfo) * 2)
  panlfo:k = kpan + 0.5
  outs (3 * a2 * sig * panlfo) / 25206154, (3 * a2 * sig * (1 - panlfo)) / 25206154
  grvb = grvb + (sig * rvbsnd)
endin

instr 199
  dur:i = p3
  rvbtim:i = p4
  hiatn:i = p5
  rvb:a = nreverb(grvb, rvbtim, hiatn)
  outs rvb / 25206154, rvb / 25206154
  grvb = 0
endin
</CsInstruments>
<CsScore>
// Yong-Jin Jeong "In the Cave" May. 2000

// SINE WAVE
f 1 0 8192 10 1
// TR.FT
f 2 0 8193 13 1 1 0 6 -2 0 0 0 0 0 0 0 0 0 0 0 0 0 0
f 3 0 8193 13 1 1 0 0 0 -2 4 0 0 0 0 0 0 0 0 0 0 0 0

i 1 0  40 3.11 13.03 .2 .4
i 1 5  35 3.07 13.00 .2 .4
i 1 10 30 3.00 12.07 .2 .4

i 3 0 36 5 .1

f 1 0 4096 10 1
f 2 0 4096 10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062
f 3 0 4097 20 6 1

// Ins    st  dur amp frq  atk rel lfodel  lfodpth lfofrq  harm1   panlfofrq rvbsnd
//                    p3   p4  p5      p6  p7   p8      p9      p10    p11     p12     p13

//    ST DUR RVBTIM HFROLL
i 199 30 10  10     .5
</CsScore>
</CsoundSynthesizer>
