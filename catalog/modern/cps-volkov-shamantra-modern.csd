<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-volkov-shamantra-modern.csd: Shamantra (short version)
// Vladimir Volkov. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)
Tab51@global:i = ftgen(51, 0, 513, 7, 1, 513, 0)
Tab52@global:i = ftgen(52, 0, 513, 5, 1, 513, .1)

// SHAMANTRA ---            Short version

// by Vladimir Volkov

// ;----------------------------------------                       1

instr 1                                            // Timp_2

  dur:i = p3
  amp:i = ampdb(p4) / 2
  fq1:i = cpspch(p5 - 1) * 5
  if1:i = 1
  fq2:i = cpspch(p5 - 1) * 7
  if2:i = 1
  fmindex:i = p6
  imax:i = (0.5 * p4 / dur) / fmindex

  i1f1:i = fq1 * (p4 / 40)
  i1f2:i = fq1 * (60 / p4)
  fat1:i = 1 / p4                                  // idur*.4/p4
  fat2:i = 2 / p4                                  // idur*.8/p4
  dec1:i = 4 / p4                                  // idur/p4
  dec2:i = dur - fat1 - fat2 - dec1

  i2f1:i = fq2 * (p4 / 40)
  i2f2:i = fq2 * (60 / p4)

  iat:i = 0.1 / p4                                 // idur/p4
  rel1:i = p4 / 4000
  rel2:i = dur - iat - rel1                        // idur/p4
  // aenv  oscil  iamp, 1/idur, 51
  env:k = linseg:k(0, iat, amp, rel1, amp * 0.4, rel2, 0)

  kf2:k = expseg:k(i1f1 + 0.0001, fat1, fq2, fat2, i1f2, dec1, fq2, dec2, fq2 * 1.1)
  dyn:a = oscil:a(kf2 * imax, 1 / dur, 52)
  mod:a = oscil:a(dyn, fq2, if2)
  kf1:k = expseg:k(i2f1 + 0.0001, fat1, fq1, fat2, i2f2, dec1, fq1, dec2, fq1 * 1.1)
  a1:a = oscil:a(env, kf1 + mod, if1)

  i1rf1:i = fq1 * (40 / p4) + 0.0001
  i1rf2:i = fq1 * (p4 / 60) + 0.0001
  i1rf3:i = fq1 * (70 / p4)
  i2rf1:i = fq2 * (40 / p4)
  i2rf2:i = fq2 * (p4 / 60)
  i2rf3:i = fq2 * (60 / p4)
  rfat1:i = p4 / 2000                              // idur*(p4/8000)
  rfat2:i = p4 / 1000                              // idur*(p4/4000)
  rdec1:i = p4 / 500                               // idur*(p4/2000)
  rdec2:i = dur - rfat1 - rfat2 - rdec1

  afq1:k = expseg:k(i1rf1, rfat1, fq1, rfat2, i1rf2, rdec1, i1rf3, rdec2, fq1 * 1.1)
  afq2:k = expseg:k(i2rf1, rfat1, fq2, rfat2, i2rf2, rdec1, i2rf3, rdec2, fq2 * 1.2)
  fam:k = expseg:k(1, rfat1 * 2, p4 / 4, rfat2 * 4, p4 / 8, dur - rfat1 * 2 - rfat2 * 4, p4 / 32 * dur)
  fen:k = expseg:k(1, rfat1 * 2, p4 / 8, rfat2 * 4, p4 / 4, dur - rfat1 * 2 - rfat2 * 4, p4 / 2)
  kfq:k = oscil:k(fam, fen, 1)
  // ;kbw  expon 100, idur, 10
  kbw:k = expseg:k(160 / p4 * dur, rfat1 * dur / 2, p4 * 1.2, rfat2 * dur * 2, p4 / 2, dur - rfat1 * dur / 2 - rfat2 * dur * 2, p4 / 8 / dur)
  renv:k = linseg:k(0, iat, 1, rel1, 0.6, rel2 * 0.99, 0, rel2 * 0.01, 0)
  flt1:a = reson(a1 * renv, afq1 + kfq, kbw / 1, 2)
  flt2:a = reson(a1 * renv, afq2 + kfq, kbw / 1, 2)
  out1:i = p4 / 90
  out2:i = 70 / p4

  outs (flt1 * out1) / 45511, (flt2 * out2) / 45511
endin

// ;----------------------------------------                        2

instr 2                                            // Timp_4

  dur:i = p3
  amp:i = ampdb(p4) / 2
  fq1:i = cpspch(p5 - 1) * 5
  if1:i = 1
  fq2:i = cpspch(p5 - 1) * 7
  if2:i = 1
  fmindex:i = p6
  imax:i = (dur * p4 / 20) / fmindex               // (p4/idur)/ifmindex

  i1f1:i = (fq1 * (p4 / 40)) + 0.0001
  i1f2:i = (fq1 * (60 / p4)) + 0.0001
  fat1:i = 1 / p4
  fat2:i = 2 / p4
  dec1:i = 4 / p4
  dec2:i = dur - fat1 - fat2 - dec1

  i2f1:i = fq2 * (p4 / 40)
  i2f2:i = fq2 * (60 / p4)

  iat:i = 0.1 / p4                                 // .1/p4;idur/p4
  rel1:i = p4 / 4000                               // p4/4000
  rel2:i = dur - iat - rel1
  env:k = oscil:k(amp, 1 / dur, 51)

  kf2:k = expseg:k(i1f1 + 0.0001, fat1, fq2, fat2, i1f2, dec1, fq2, dec2, fq2 * 1.1)
  dyn:a = oscil:a(kf2 * imax, 1 / dur, 52)
  mod:a = oscil:a(dyn, fq2, if2)
  kf1:k = expseg:k(i2f1 + 0.0001, fat1, fq1, fat2, i2f2, dec1, fq1, dec2, fq1 * 1.1)
  a1:a = oscil:a(env, kf1 + mod, if1)

  kf4:k = expseg:k(i1f1 * 2 + 0.0001, fat1, fq2 * 2, fat2, i1f2 * 2, dec1, fq2 * 2, dec2, fq2 * 1.9)
  dyn = oscil:a(2 * kf2 * imax, 1 / dur, 52)
  mod = oscil:a(dyn, fq2 * 2, if2)
  kf3:k = expseg:k(i2f1 * 2 + 0.0001, fat1, fq1 * 2, fat2, i2f2 * 2, dec1, fq1 * 2, dec2, fq1 * 1.9)
  a2:a = oscil:a(env, 2 * kf1 + mod, if1)

  i1rf1:i = fq1 * (40 / p4)                        // ifq1*(40/p4)
  i1rf2:i = fq1 * (p4 / 60)                        // ifq1*(p4/60)
  i1rf3:i = fq1 * (70 / p4)                        // ifq1*(70/p4)
  i2rf1:i = fq2 * (40 / p4)                        // ifq2*(40/p4)
  i2rf2:i = fq2 * (p4 / 60)                        // ifq2*(p4/60)
  i2rf3:i = fq2 * (60 / p4)                        // ifq2*(60/p4)
  rfat1:i = p4 / 1000                              // idur*(p4/8000)
  rfat2:i = p4 / 500                               // idur*(p4/4000)
  rdec1:i = p4 / 250                               // idur*(p4/2000)
  rdec2:i = dur - rfat1 - rfat2 - rdec1

  afq1:k = expseg:k(i1rf1 * 2, rfat1, fq1 * 2, rfat2, i1rf2 * 2, rdec1, i1rf3 * 2, rdec2, fq1 * 2.5)
  afq2:k = expseg:k(i2rf1 * 2, rfat1, fq2 * 2, rfat2, i2rf2 * 2, rdec1, i2rf3 * 2, rdec2, fq2 * 1.5)
  fam:k = expseg:k(1, rfat1 * 2, p4 / 4, rfat2 * 4, p4 / 8, dur - rfat1 * 2 - rfat2 * 4, dur)
  fen:k = expseg:k(1, rfat1 * 2, p4 / 2, rfat2 * 4, p4 / 4, dur - rfat1 * 2 - rfat2 * 4, p4 / 16)
  lfq:k = oscil:k(fam, fen, 1)
  kbw:k = linseg:k(p4 / 20, 1 / p4, p4 * 1.2, rfat2 * 20, p4 / 2, dur - 1 / p4 - rfat2 * 20, p4 / 8 / dur)

  flt1:a = reson(a1, afq1 * 2 + lfq, kbw * (p4 / 20), 2) // kbw/4
  flt2:a = reson(a2, afq2 * 2 + lfq, kbw * (p4 / 40), 2) // kbw/8

  out1:i = p4 / 90
  out2:i = 70 / p4
  left:a = (flt1 * out1 + flt2 * out2) / 3
  right:a = (flt2 * out1 + flt1 * out2) / 3

  outs left / 45511, right / 45511
endin

// ;----------------------------------------                        3

instr 3                                            // Timp_5

  dur:i = p3
  amp:i = ampdb(p4) / 2
  fq1:i = cpspch(p5 - 1) * 5
  if1:i = 1
  fq2:i = cpspch(p5 - 1) * 7
  if2:i = 1
  fmindex:i = p6
  imax:i = (dur * p4 / 20) / fmindex

  i1f1:i = fq1 * (p4 / 40)
  i1f2:i = fq1 * (60 / p4)
  fat1:i = 1 / p4
  fat2:i = 2 / p4
  dec1:i = 4 / p4
  dec2:i = dur - fat1 - fat2 - dec1

  i2f1:i = fq2 * (p4 / 40)
  i2f2:i = fq2 * (60 / p4)

  iat:i = 0.1 / p4
  rel1:i = p4 / 8000
  rel2:i = dur - iat - rel1
  env:k = linseg:k(0, iat, amp, rel1, amp * 0.4, rel2, 0)

  kf2:k = expseg:k(i1f1, fat1, fq2, fat2, i1f2, dec1, fq2, dec2, fq2 * 1.1)
  dyn:a = oscil:a(kf2 * imax, 1 / dur, 52)
  mod:a = oscil:a(dyn, fq2, if2)
  kf1:k = expseg:k(i2f1, fat1, fq1, fat2, i2f2, dec1, fq1, dec2, fq1 * 1.1)
  a1:a = oscil:a(env, kf1 + mod, if1)

  kf4:k = expseg:k(i1f1 * 2, fat1, fq2 * 2, fat2, i1f2 * 2, dec1, fq2 * 2, dec2, fq2 * 1.9)
  dyn = oscil:a(2 * kf2 * imax, 1 / dur, 52)
  mod = oscil:a(dyn, fq2 * 2, if2)
  kf3:k = expseg:k(i2f1 * 2, fat1, fq1 * 2, fat2, i2f2 * 2, dec1, fq1 * 2, dec2, fq1 * 1.9)
  a2:a = oscil:a(env, 2 * kf1 + mod, if1)

  i1rf1:i = fq1 * (40 / p4)
  i1rf2:i = fq1 * (p4 / 60)
  i1rf3:i = fq1 * (70 / p4)
  i2rf1:i = fq2 * (40 / p4)
  i2rf2:i = fq2 * (p4 / 60)
  i2rf3:i = fq2 * (60 / p4)
  rfat1:i = p4 / 1000
  rfat2:i = p4 / 500
  rdec1:i = p4 / 250
  rdec2:i = dur - rfat1 - rfat2 - rdec1

  afq1:k = expseg:k(i1rf1 * 2, rfat1, fq1 * 2, rfat2, i1rf2 * 2, rdec1, i1rf3 * 2, rdec2, fq1 * 2.5)
  afq2:k = expseg:k(i2rf1 * 2, rfat1, fq2 * 2, rfat2, i2rf2 * 2, rdec1, i2rf3 * 2, rdec2, fq2 * 1.5)
  fam:k = expseg:k(1, rfat1 * 2, p4 / 4, rfat2 * 4, p4 / 8, dur - rfat1 * 2 - rfat2 * 4, dur)
  fen:k = expseg:k(1, rfat1 * 2, p4 / 2, rfat2 * 4, p4 / 4, dur - rfat1 * 2 - rfat2 * 4, p4 / 16)
  lfq:k = oscil:k(fam, fen, 1)
  kbw:k = linseg:k(p4 / 20, 1 / p4, p4 * 1.2, rfat2 * 20, p4 / 2, dur - 1 / p4 - rfat2 * 20, p4 / 8 / dur)

  flt1:a = reson(a1, afq1 * 2 + lfq, kbw * (p4 / 20), 2) // kbw/4
  flt2:a = reson(a2, afq2 * 2 + lfq, kbw * (p4 / 40), 2) // kbw/8
  fin:a = flt1 + flt2

  klp:k = expseg:k(p4 * 3, 8 * dur / p4, p4 * 160, 6 * dur / p4, 160000 / p4, dur - 8 * dur / p4 - 6 * dur / p4, p4 * 180)

  khp:k = expseg:k(32000 / p4, 4 * dur / p4, 8000 / p4, 8 * dur / p4, 12000 / p4, dur - 4 * dur / p4 - 8 * dur / p4, 24000 / p4)

  lpf:a = butterlp(fin, klp)                       // cutting above klp

  hpf:a = butterhp(lpf, khp)                       // cutting below khp

  outs hpf / 45511, hpf / 45511

endin

// ;----------------------------------------                         4

instr 4                                            // Timp_6

  dur:i = p3
  amp:i = ampdb(p4) / 2
  fq1:i = cpspch(p5 - 1) * 5
  if1:i = 1
  fq2:i = cpspch(p5 - 1) * 7
  if2:i = 1
  fmindex:i = p6
  imax:i = (dur * p4 / 20) / fmindex

  i1f1:i = fq1 * (p4 / 40)
  i1f2:i = fq1 * (60 / p4)
  fat1:i = 1 / p4
  fat2:i = 2 / p4
  dec1:i = 4 / p4
  dec2:i = dur - fat1 - fat2 - dec1

  i2f1:i = fq2 * (p4 / 40)
  i2f2:i = fq2 * (60 / p4)

  iat:i = 0.1 / p4
  rel1:i = p4 / 8000
  rel2:i = dur - iat - rel1

  env:k = linseg:k(0, iat, amp, rel1, amp * 0.4, rel2, 0)

  kf2:k = expseg:k(i1f1, fat1, fq2, fat2, i1f2, dec1, fq2, dec2, fq2 * 1.1)
  dyn:a = oscil:a(kf2 * imax, 1 / dur, 52)
  mod:a = oscil:a(dyn, fq2, if2)
  kf1:k = expseg:k(i2f1, fat1, fq1, fat2, i2f2, dec1, fq1, dec2, fq1 * 1.1)
  a1:a = oscil:a(env, kf1 + mod, if1)

  kf4:k = expseg:k(i1f1 * 2, fat1, fq2 * 2, fat2, i1f2 * 2, dec1, fq2 * 2, dec2, fq2 * 1.9)
  dyn = oscil:a(2 * kf2 * imax, 1 / dur, 52)
  mod = oscil:a(dyn, fq2 * 2, if2)
  kf3:k = expseg:k(i2f1 * 2, fat1, fq1 * 2, fat2, i2f2 * 2, dec1, fq1 * 2, dec2, fq1 * 1.9)
  a2:a = oscil:a(env, 2 * kf1 + mod, if1)

  i1rf1:i = fq1 * (40 / p4)
  i1rf2:i = fq1 * (p4 / 60)
  i1rf3:i = fq1 * (70 / p4)
  i2rf1:i = fq2 * (40 / p4)
  i2rf2:i = fq2 * (p4 / 60)
  i2rf3:i = fq2 * (60 / p4)
  rfat1:i = p4 / 1000
  rfat2:i = p4 / 500
  rdec1:i = p4 / 250
  rdec2:i = dur - rfat1 - rfat2 - rdec1

  afq1:k = expseg:k(i1rf1 * 2, rfat1, fq1 * 2, rfat2, i1rf2 * 2, rdec1, i1rf3 * 2, rdec2, fq1 * 2.5)
  afq2:k = expseg:k(i2rf1 * 2, rfat1, fq2 * 2, rfat2, i2rf2 * 2, rdec1, i2rf3 * 2, rdec2, fq2 * 1.5)
  fam:k = expseg:k(1, rfat1 * 2, p4 / 4, rfat2 * 4, p4 / 8, dur - rfat1 * 2 - rfat2 * 4, dur)
  fen:k = expseg:k(1, rfat1 * 2, p4 / 2, rfat2 * 4, p4 / 4, dur - rfat1 * 2 - rfat2 * 4, p4 / 16)
  lfq:k = oscil:k(fam, fen, 1)

  kbw:k = linseg:k(p4 / 20, 1 / p4, p4 * 1.2, rfat2 * 20, p4 / 2, dur - 1 / p4 - rfat2 * 20, p4 / 8 / dur)

  flt1:a = reson(a1, afq1 * 2 + lfq, kbw * (p4 / 20), 2) // kbw/4
  flt2:a = reson(a2, afq2 * 2 + lfq, kbw * (p4 / 40), 2) // kbw/8
  fin:a = flt1 + flt2

  lp1:k = expseg:k(p4 * 3, 7 * dur / p4, p4 * 160, 6 * dur / p4, 160000 / p4, dur - 7 * dur / p4 - 6 * dur / p4, p4 * 180)
  lp2:k = expseg:k(p4 * 2.4, 8 * dur / p4, p4 * 180, 7 * dur / p4, 180000 / p4, dur - 8 * dur / p4 - 7 * dur / p4, p4 * 90)
  lp3:k = expseg:k(p4 * 2, 9 * dur / p4, p4 * 200, 8 * dur / p4, 200000 / p4, dur - 9 * dur / p4 - 8 * dur / p4, p4 * 45)

  lpf:a = butterlp(fin, lp1)                       // cutting above klp
  lpf2:a = butterlp(fin, lp2)
  lpf3:a = butterlp(fin, lp3)

  hp1:k = expseg:k(32000 / p4, 4 * dur / p4, 16000 / p4, 8 * dur / p4, 24000 / p4, dur - 4 * dur / p4 - 8 * dur / p4, 36000 / p4)
  hp2:k = expseg:k(40000 / p4, 5 * dur / p4, 24000 / p4, 7 * dur / p4, 36000 / p4, dur - 5 * dur / p4 - 7 * dur / p4, 48000 / p4)
  hp3:k = expseg:k(48000 / p4, 6 * dur / p4, 32000 / p4, 6 * dur / p4, 48000 / p4, dur - 6 * dur / p4 - 6 * dur / p4, 64000 / p4)

  hpf:a = butterhp(lpf, hp1)                       // cutting below khp
  hpf2:a = butterhp(lpf2, hp2)
  hpf3:a = butterhp(lpf3, hp3)

  outs (hpf / 2 + hpf3 * 2) / 45511, (hpf / 2 + hpf2 * 1.5) / 45511

endin

// ;----------------------------------------                         5

instr 5                                            // Timp_7

  dur:i = p3
  amp:i = ampdb(p4) / 2
  fq1:i = cpspch(p5 - 1) * 5
  if1:i = 1
  fq2:i = cpspch(p5 - 1) * 7
  if2:i = 1
  fmindex:i = p6
  imax:i = (dur * p4 / 60) * fmindex

  i1f1:i = fq1 * (p4 / 40)
  i1f2:i = fq1 * (60 / p4)
  fat1:i = 1 / p4
  fat2:i = 2 / p4
  dec1:i = 4 / p4

  dec2:i = dur - fat1 - fat2 - dec1

  i2f1:i = fq2 * (p4 / 40)
  i2f2:i = fq2 * (60 / p4)

  iat:i = 0.1 / p4
  rel1:i = p4 / 8000
  rel2:i = dur - iat - rel1

  env:k = linseg:k(0, iat, amp, rel1, amp * 0.4, rel2, 0)

  kf2:k = expseg:k(i1f1, fat1, fq2, fat2, i1f2, dec1, fq2, dec2, fq2 * 1.1)
  dyn:a = oscil:a(kf2 * imax, 1 / dur, 52)
  mod:a = oscil:a(dyn, fq2, if2)
  kf1:k = expseg:k(i2f1, fat1, fq1, fat2, i2f2, dec1, fq1, dec2, fq1 * 1.1)
  a1:a = oscil:a(env, kf1 + mod, if1)

  kf4:k = expseg:k(i1f1 * 2, fat1, fq2 * 2, fat2, i1f2 * 2, dec1, fq2 * 2, dec2, fq2 * 1.9)
  dyn = oscil:a(2 * kf2 * imax, 1 / dur, 52)
  mod = oscil:a(dyn, fq2 * 2, if2)
  kf3:k = expseg:k(i2f1 * 2, fat1, fq1 * 2, fat2, i2f2 * 2, dec1, fq1 * 2, dec2, fq1 * 1.9)
  a2:a = oscil:a(env, 2 * kf1 + mod, if1)

  i1rf1:i = fq1 * (40 / p4)
  i1rf2:i = fq1 * (p4 / 60)
  i1rf3:i = fq1 * (70 / p4)
  i2rf1:i = fq2 * (40 / p4)
  i2rf2:i = fq2 * (p4 / 60)
  i2rf3:i = fq2 * (60 / p4)
  rfat1:i = p4 / 1000
  rfat2:i = p4 / 500
  rdec1:i = p4 / 250
  rdec2:i = dur - rfat1 - rfat2 - rdec1

  afq1:k = expseg:k(i1rf1 * 2, rfat1, fq1 * 2, rfat2, i1rf2 * 2, rdec1, i1rf3 * 2, rdec2, fq1 * 2.5)
  afq2:k = expseg:k(i2rf1 * 2, rfat1, fq2 * 2, rfat2, i2rf2 * 2, rdec1, i2rf3 * 2, rdec2, fq2 * 1.5)
  fam:k = expseg:k(1, rfat1 * 2, p4 / 4, rfat2 * 4, p4 / 8, dur - rfat1 * 2 - rfat2 * 4, dur)
  fen:k = expseg:k(1, rfat1 * 2, p4 / 2, rfat2 * 4, p4 / 4, dur - rfat1 * 2 - rfat2 * 4, p4 / 16)
  lfq:k = oscil:k(fam, fen, 1)

  kbw:k = linseg:k(p4 / 20, 1 / p4, p4 * 1.2, rfat2 * 20, p4 / 2, dur - 1 / p4 - rfat2 * 20, p4 / 8 / dur)

  flt1:a = reson(a1, afq1 * 2 + lfq, kbw * (p4 / 20), 2) // kbw/4
  flt2:a = reson(a2, afq2 * 2 + lfq, kbw * (p4 / 40), 2) // kbw/8

  bw1:k = oscil:k(1, p4 / 10, 1)
  bw1 = (bw1 + 1) / 2
  bw1 = bw1 * p4 * p6 / p7
  bw2:k = oscil:k(1, p4 / 10, 1)
  bw2 = (bw2 + 1) / 2
  bw2 = bw2 * p4 / p6 * p7

  flt3:a = reson(a1, afq1 * p6 * p7 + lfq, bw1, 2)
  flt4:a = reson(a1, afq2 * p6 * p7 + lfq, bw2, 2)

  left:a = flt1
  right:a = flt2
  fin:a = flt1 + flt2
  stip1:a = flt3
  stip2:a = flt4

  lp1:k = expseg:k(p4 * 3, 7 * dur / p4, p4 * 160, 6 * dur / p4, 160000 / p4, dur - 7 * dur / p4 - 6 * dur / p4, p4 * 180)
  lp2:k = expseg:k(p4 * 2.4, 8 * dur / p4, p4 * 180, 7 * dur / p4, 180000 / p4, dur - 8 * dur / p4 - 7 * dur / p4, p4 * 90)
  lp3:k = expseg:k(p4 * 2, 9 * dur / p4, p4 * 200, 8 * dur / p4, 200000 / p4, dur - 9 * dur / p4 - 8 * dur / p4, p4 * 45)

  lpf:a = butterlp(fin, lp1)                       // cutting above klp
  lpf2:a = butterlp(left, lp2)
  lpf3:a = butterlp(right, lp3)

  hp1:k = expseg:k(32000 / p4, 4 * dur / p4, 16000 / p4, 8 * dur / p4, 24000 / p4, dur - 4 * dur / p4 - 8 * dur / p4, 36000 / p4)
  hp2:k = expseg:k(40000 / p4, 5 * dur / p4, 24000 / p4, 7 * dur / p4, 36000 / p4, dur - 5 * dur / p4 - 7 * dur / p4, 48000 / p4)
  hp3:k = expseg:k(48000 / p4, 6 * dur / p4, 32000 / p4, 6 * dur / p4, 48000 / p4, dur - 6 * dur / p4 - 6 * dur / p4, 64000 / p4)

  hpf:a = butterhp(lpf, hp1)                       // cutting below khp
  hpf2:a = butterhp(lpf2, hp2)
  hpf3:a = butterhp(lpf3, hp3)

  bp1:k = oscil:k(1, p4 / 10, 1)
  bp1 = (bp1 + 0.1) / 2
  bp1 = bp1 * p4 * dur
  bp2:k = oscil:k(1, p4 / 10, 1)
  bp2 = (bp2 + 0.1) / 2
  bp2 = bp2 * p4 * dur
  ax1:k = expseg:k(p4 * 20, 12 * dur / p4, p4 * 40, 6 * dur / p4, 64000 / p4, dur - 12 * dur / p4 - 6 * dur / p4, p4 * 200)
  bp10:k = expseg:k(p4 * 2, 12 * dur / p4, p4 * 10, 6 * dur / p4, 8000 / p4, dur - 12 * dur / p4 - 6 * dur / p4, p4 * 2)

  bpf1:a = butterbp(lpf, ax1, bp10)

  ax2:k = expseg:k(p4 * 20, 14 * dur / p4, p4 * 40, 8 * dur / p4, 64000 / p4, dur - 14 * dur / p4 - 8 * dur / p4, p4 * 200)
  bp20:k = expseg:k(p4 * 2, 14 * dur / p4, p4 * 10, 8 * dur / p4, 8000 / p4, dur - 14 * dur / p4 - 8 * dur / p4, p4 * 2)

  bpf2:a = butterbp(lpf, ax2, bp20)

  outs (bpf1 * 6 + stip1 / 2) / 45511, (bpf2 * 6 + stip2 / 2) / 45511

endin

// ;--------- B - T O M

instr 11                                           // B-tom_1

  dur:i = p3
  amp:i = ampdb(p4) * 1.3
  fq1:i = cpspch(p5 - 1) * 5
  if1:i = 1
  fq2:i = cpspch(p5 - 1) * 7
  if2:i = 1
  fmindex:i = p6                                   // 1.0 - 3.0
  imax:i = p4 / 4 * fmindex

  i1f1:i = fq1 * (p4 / 40)
  i1f2:i = fq1 * (40 / p4)
  fat1:i = 0.4 / p4
  fat2:i = 0.8 / p4
  dec1:i = 1.6 / p4
  dec2:i = dur - fat1 - fat2 - dec1

  i2f1:i = fq2 * (p4 / 40)
  i2f2:i = fq2 * (40 / p4)

  iat:i = 0.4 / p4
  rel1:i = 0.8 / p4
  rel2:i = dur - iat - rel1

  env:k = linseg:k(0, iat, amp, rel1, amp * 0.2, rel2, 0)

  kmax:k = expon:k(imax * 0.8, dur, imax * 1.6)

  if (p7 == 1) kgoto rand1
  if (p7 >= 1.5) kgoto rand2
  if (p7 <= 0.5) kgoto short

rand1:
  krand1:k = randi:k(imax * (p6 / 8), p4 / 10)     // 8
  kmax = kmax - krand1
  // kf1 expseg ifq1,ifat1,i1f1,ifat2,i1f2,idec1,ifq1, idec2,ifq1*1.2
  kgoto cont
rand2:
  krand2:k = randi:k(imax * (p6 / 10), p4 / 6)     // 12
  kmax = kmax + krand2
  // kf1 expseg ifq1,ifat1,i1f1,ifat2,i1f2,idec1,ifq1, idec2,ifq1/1.2
  kgoto cont
short:
  // kf1 expseg ifq1,ifat1,i1f1,ifat2,i1f2,idec1,ifq1, idec2,ifq1*1.8
  kgoto cont

cont:
  kf2:k = expseg:k(fq2, fat1, i2f1, fat2, i2f2, dec1, fq2 * p3, dec2, fq2 / p3)
  dyn:a = oscil:a(kf2 * kmax, 1 / dur, 52)
  mod:a = oscil:a(dyn, fq2, if2)

  kf1:k = expseg:k(fq1, fat1, i1f1, fat2, i1f2, dec1, fq1 * p3, dec2, fq1 / p3)

  a1:a = oscil:a(env, kf1 + mod, if1)

  i1rf1:i = fq1 * (60 / p4)
  i1rf2:i = fq1 * (p4 / 60)
  i1rf3:i = fq1 * (70 / p4)
  i2rf1:i = fq2 * (60 / p4)
  i2rf2:i = fq2 * (p4 / 60)
  i2rf3:i = fq2 * (70 / p4)
  rfat1:i = p4 / 4000
  rfat2:i = p4 / 2000
  rdec1:i = p4 / 1000
  rdec2:i = dur - rfat1 - rfat2 - rdec1

  afq1:k = expseg:k(i1rf1, rfat1, fq1, rfat2, i1rf2, rdec1, i1rf3, rdec2, fq1 / p3)
  afq2:k = expseg:k(i2rf1, rfat1, fq2, rfat2, i2rf2, rdec1, i2rf3, rdec2, fq2 / p3)
  fam:k = expseg:k(1, rfat1, p4 / 4, rfat2, p4 / 8, dur - rfat1 - rfat2, p4 / 16)
  fen:k = expseg:k(p4, rfat1, p4 / 4, rfat2, p4 / 2, dur - rfat1 - rfat2, p4)
  kfq:k = oscil:k(fam, fen, 1)

  ibw:i = p4                                       // *ifmindex
  kbw:k = expseg:k(ibw / 20, rfat1, ibw, rfat2, ibw / 1.4, rdec1, ibw / 2, rdec2, ibw / 8)
  renv:k = linseg:k(0, iat, 1, rel1, 0.2, rel2 * 0.9, 0, rel2 * 0.1, 0)

  flt1:a = reson(a1 * renv, afq1 + kfq, kbw / 1, 2)
  flt2:a = reson(a1 * renv, afq2 + kfq, kbw / 1, 2)

  a2:a = rand:a(amp)
  ibw2:i = p4 * p3
  kbw2:k = expseg:k(ibw / 20, rfat1, ibw, rfat2, ibw / 1.4, rdec1, ibw / 2, rdec2, ibw / 8)
  flt3:a = reson(a2, afq1 * 60 / p4, kbw2, 2)
  flt4:a = reson(a2, afq2 * 40 / p4, kbw2, 2)
  renv2:k = linseg:k(0, iat, 1, rel1, 0.02, rel2 * 0.1, 0, rel2 * 0.9, 0)
  flt3 = flt3 * renv * p4 / 60
  flt4 = flt4 * renv * p4 / 60

  kpan:k = expseg:k(0.01, dur / 2, 0.1 * p6, dur / 2, 0.1)
  bal:k = randi:k(kpan, p4 / 12)
  bal = oscil:k(bal, 1 / dur, 1)
  bal = 0.5 + bal

  left:a = (flt1 + flt2 + flt3 / 2) * bal
  right:a = (flt2 + flt1 + flt4 / 2) * (1 - bal)

  outs left / 45511, right / 45511
endin

instr 21                                           // FM_1

  dur:i = p3
  amp:i = ampdb(p4) / 2
  fq1:i = cpspch(p5 - 1) * 5
  if1:i = 1
  fq2:i = cpspch(p5 - 1) * 7
  if2:i = 1
  fmindex:i = p6
  imax:i = (dur * p4 / 40) * fmindex

  i1f1:i = fq1 * (p4 / 40)
  i1f2:i = fq1 * (60 / p4)
  fat1:i = 1 / p4
  fat2:i = 2 / p4
  dec1:i = 4 / p4
  dec2:i = dur - fat1 - fat2 - dec1

  i2f1:i = fq2 * (p4 / 40)
  i2f2:i = fq2 * (60 / p4)

  iat:i = 4 / p4
  rel1:i = p4 / 2000                               // p4/4000
  rel2:i = dur - iat - rel1

  env:k = linseg:k(0, iat, amp, rel1, amp * 0.6, rel2, 0)

  kf2:k = expseg:k(i1f1, fat1, fq2, fat2, i1f2, dec1, fq2, dec2, fq2 * 1.1)

  kmax:k = randh:k(imax, 3.5 * p8)
  kmax = imax + kmax
  dyn:a = oscil:a(kf2 * kmax, 1 / dur, 52)
  mod:a = oscil:a(dyn, fq2, if2)
  kf1:k = expseg:k(i2f1, fat1, fq1, fat2, i2f2, dec1, fq1, dec2, fq1 * 1.1)
  a1:a = oscil:a(env, kf1 + mod, if1)

  kf4:k = expseg:k(i1f1 * 2, fat1, fq2 * 2, fat2, i1f2 * 2, dec1, fq2 * 2, dec2, fq2 * 1.9)
  dyn = oscil:a(2 * kf2 * imax, 1 / dur, 52)
  mod = oscil:a(dyn, fq2 * 2, if2)
  kf3:k = expseg:k(i2f1 * 2, fat1, fq1 * 2, fat2, i2f2 * 2, dec1, fq1 * 2, dec2, fq1 * 1.9)
  a2:a = oscil:a(env, 2 * kf1 + mod, if1)

  i1rf1:i = fq1 * (40 / p4)
  i1rf2:i = fq1 * (p4 / 60)
  i1rf3:i = fq1 * (70 / p4)
  i2rf1:i = fq2 * (40 / p4)
  i2rf2:i = fq2 * (p4 / 60)
  i2rf3:i = fq2 * (60 / p4)
  rfat1:i = p4 / 1000
  rfat2:i = p4 / 500
  rdec1:i = p4 / 250
  rdec2:i = dur - rfat1 - rfat2 - rdec1

  afq1:k = expseg:k(i1rf1 * 2, rfat1, fq1 * 2, rfat2, i1rf2 * 2, rdec1, i1rf3 * 2, rdec2, fq1 * 2.5)
  afq2:k = expseg:k(i2rf1 * 2, rfat1, fq2 * 2, rfat2, i2rf2 * 2, rdec1, i2rf3 * 2, rdec2, fq2 * 1.5)
  fam:k = expseg:k(1, rfat1 * 2, p4 / 4, rfat2 * 4, p4 / 8, dur - rfat1 * 2 - rfat2 * 4, dur)
  fen:k = expseg:k(1, rfat1 * 2, p4 / 2, rfat2 * 4, p4 / 4, dur - rfat1 * 2 - rfat2 * 4, p4 / 16)
  lfq:k = oscil:k(fam, fen, 1)

  kbw:k = linseg:k(p4 / 20, 1 / p4, p4 * 1.2, rfat2 * 20, p4 / 2, dur - 1 / p4 - rfat2 * 20, p4 / 8 / dur)

  flt1:a = reson(a1, afq1 + lfq, kbw * (p4 / 20), 2) // kbw/4
  flt2:a = reson(a2, afq2 + lfq, kbw * (p4 / 40), 2) // kbw/8

  bw1:k = oscil:k(1, p4 / 10, 1)                   // p4/10
  bw1 = (bw1 + 1) / 2
  bw1 = bw1 * p4 * p6 / p7
  bw2:k = oscil:k(1, p4 / 10, 1)                   // p4/10
  bw2 = (bw2 + 1) / 2
  bw2 = bw2 * p4 / p6 * p7

  flt3:a = reson(a1, afq1 * p6 * p7 + lfq, bw1, 2)
  flt4:a = reson(a1, afq2 * p6 * p7 + lfq, bw2, 2)

  left:a = flt1
  right:a = flt2
  fin:a = flt1 + flt2
  stip1:a = flt3
  stip2:a = flt4

  lp1:k = expseg:k(p4 * 3, 7 * dur / p4, p4 * 160, 6 * dur / p4, 160000 / p4, dur - 7 * dur / p4 - 6 * dur / p4, p4 * 180)
  lp2:k = expseg:k(p4 * 2.4, 8 * dur / p4, p4 * 180, 7 * dur / p4, 180000 / p4, dur - 8 * dur / p4 - 7 * dur / p4, p4 * 90)
  lp3:k = expseg:k(p4 * 2, 9 * dur / p4, p4 * 200, 8 * dur / p4, 200000 / p4, dur - 9 * dur / p4 - 8 * dur / p4, p4 * 45)

  lpf:a = butterlp(fin, lp1)
  lpf2:a = butterlp(left, lp2)
  lpf3:a = butterlp(right, lp3)

  hp1:k = expseg:k(32000 / p4, 4 * dur / p4, 16000 / p4, 8 * dur / p4, 24000 / p4, dur - 4 * dur / p4 - 8 * dur / p4, 36000 / p4)
  hp2:k = expseg:k(40000 / p4, 5 * dur / p4, 24000 / p4, 7 * dur / p4, 36000 / p4, dur - 5 * dur / p4 - 7 * dur / p4, 48000 / p4)
  hp3:k = expseg:k(48000 / p4, 6 * dur / p4, 32000 / p4, 6 * dur / p4, 48000 / p4, dur - 6 * dur / p4 - 6 * dur / p4, 64000 / p4)

  hpf:a = butterhp(lpf, hp1)
  hpf2:a = butterhp(lpf2, hp2)
  hpf3:a = butterhp(lpf3, hp3)

  bp1:k = oscil:k(1, p4 / 10, 1)
  bp1 = (bp1 + 0.1) / 2
  bp1 = bp1 * p4 * dur
  bp2:k = oscil:k(1, p4 / 10, 1)
  bp2 = (bp2 + 0.1) / 2
  bp2 = bp2 * p4 * dur
  ax1:k = expseg:k(p4 * 20, 12 * dur / p4, p4 * 40, 6 * dur / p4, 64000 / p4, dur - 12 * dur / p4 - 6 * dur / p4, p4 * 200)
  bp10:k = expseg:k(p4 * 2, 12 * dur / p4, p4 * 10, 6 * dur / p4, 8000 / p4, dur - 12 * dur / p4 - 6 * dur / p4, p4 * 2)

  bpf1:a = butterbp(lpf, ax1, bp10)

  ax2:k = expseg:k(p4 * 20, 14 * dur / p4, p4 * 40, 8 * dur / p4, 64000 / p4, dur - 14 * dur / p4 - 8 * dur / p4, p4 * 200)
  bp20:k = expseg:k(p4 * 2, 14 * dur / p4, p4 * 10, 8 * dur / p4, 8000 / p4, dur - 14 * dur / p4 - 8 * dur / p4, p4 * 2)

  bpf2:a = butterbp(lpf, ax2, bp20)

  outs hpf2 / 45511, hpf2 / 45511

endin

// ;----------------------------------                          6

instr 6                                            // Timp_92

  dur:i = p3
  amp:i = ampdb(p4) / 2
  fq1:i = cpspch(p5 - 1) * 5
  if1:i = 1
  fq2:i = cpspch(p5 - 1) * 7
  if2:i = 1
  fmindex:i = p6
  imax:i = (dur * p4 / 30) * fmindex

  i1f1:i = fq1 * (p4 / 40)
  i1f2:i = fq1 * (60 / p4)
  fat1:i = 1 / p4                                  // 1/p4
  fat2:i = 2 / p4                                  // 2/p4
  dec1:i = 4 / p4                                  // 4/p4
  dec2:i = dur - fat1 - fat2 - dec1

  i2f1:i = fq2 * (p4 / 40)
  i2f2:i = fq2 * (60 / p4)

  iat:i = 1.6 / p4
  rel1:i = p4 / 100
  rel2:i = dur - iat - rel1
  // aenv  oscil  iamp, 1/idur, 51
  env:k = linseg:k(0, iat, amp, rel1, amp * 0.8, rel2, 0)

  kf2:k = expseg:k(i1f1, fat1, fq2, fat2, i1f2, dec1, fq2, dec2, fq2 * 1.1)
  dyn:a = oscil:a(kf2 * imax, 1 / dur, 52)
  mod:a = oscil:a(dyn, fq2, if2)
  kf1:k = expseg:k(i2f1, fat1, fq1, fat2, i2f2, dec1, fq1, dec2, fq1 * 1.1)
  a1:a = oscil:a(env, kf1 + mod, if1)

  kf4:k = expseg:k(i1f1 * 2, fat1, fq2 * 2, fat2, i1f2 * 2, dec1, fq2 * 2, dec2, fq2 * 1.9)
  dyn = oscil:a(2 * kf2 * imax, 1 / dur, 52)
  mod = oscil:a(dyn, fq2 * 2, if2)
  kf3:k = expseg:k(i2f1 * 2, fat1, fq1 * 2, fat2, i2f2 * 2, dec1, fq1 * 2, dec2, fq1 * 1.9)
  a2:a = oscil:a(env, 2 * kf1 + mod, if1)

  i1rf1:i = fq1 * (40 / p4)
  i1rf2:i = fq1 * (p4 / 60)
  i1rf3:i = fq1 * (70 / p4)
  i2rf1:i = fq2 * (40 / p4)
  i2rf2:i = fq2 * (p4 / 60)
  i2rf3:i = fq2 * (60 / p4)
  rfat1:i = p4 / 500                               // p4/1000
  rfat2:i = p4 / 250                               // p4/500
  rdec1:i = p4 / 125                               // p4/250
  rdec2:i = dur - rfat1 - rfat2 - rdec1

  afq1:k = expseg:k(i1rf1 * 2, rfat1, fq1 * 2, rfat2, i1rf2 * 2, rdec1, i1rf3 * 2, rdec2, fq1 * 2.5)
  afq2:k = expseg:k(i2rf1 * 2, rfat1, fq2 * 2, rfat2, i2rf2 * 2, rdec1, i2rf3 * 2, rdec2, fq2 * 1.5)
  fam:k = expseg:k(1, rfat1 * 2, p4 / 4, rfat2 * 4, p4 / 8, dur - rfat1 * 2 - rfat2 * 4, dur)
  fen:k = expseg:k(1, rfat1 * 2, p4 / 2, rfat2 * 4, p4 / 4, dur - rfat1 * 2 - rfat2 * 4, p4 / 16)
  // ;klfq  oscil kfam,kfen, 1

  ren:k = line:k(1, dur, 0.4)
  lfq1:k = randh:k(p7 * afq1 * ren, p4 / 10 * p6)  // .8*idur*p6
  kbw:k = linseg:k(p4 / 20, 1 / p4, p4 * 1.2, rfat2 * 20, p4 / 2, dur - 1 / p4 - rfat2 * 20, p4 / 8 / dur)

  flt1:a = reson(a1, afq1 * 2 + lfq1, kbw * (p4 / 20), 2)
  flt2:a = reson(a2, afq2 * 2 + lfq1, kbw * (p4 / 40), 2)

  bw1:k = oscil:k(1, p4 / 9.6, 1)
  bw1 = (bw1 + 1) / 2
  bw1 = bw1 * p4 * p6 * p7
  bw2:k = oscil:k(1, p4 / 10.4, 1)
  bw2 = (bw2 + 1) / 2
  bw2 = bw2 * p4 * p6 * p7

  // ;kenv1 linseg .001, idur/p4,1, 8*idur/p4, ..8,10*idur/p4,1,idur-idur/p4-8*idur/p4-10*idur/p4, .001
  // ;kenv2 linseg .001, idur/p4,1, 12*idur/p4, ..6,8*idur/p4,1,idur-idur/p4-12*idur/p4-8*idur/p4, .001

  env22:k = linseg:k(0, iat * 1.6, 0.1, rel1, 1, dur - iat * 1.6 - rel1, 0)
  env1:k = oscil:k(1, 1 / dur, 1)
  env2:k = oscil:k(env22, 1 / dur, 1, 0.25)
  lfq3:k = randh:k(afq2 * p7, dur * p6)
  lfq4:k = randh:k(afq2 * p7 * env22, dur * p6)
  flt3:a = reson(a1 * env1, afq1 * 4 * p7 + lfq3, bw1, 2)
  flt4:a = reson(a2 * env2, afq2 * 4 * p7 + lfq4, bw2, 2)

  left:a = flt1
  right:a = flt2
  fin:a = flt1 + flt2
  stip1:a = flt3
  stip2:a = flt4

  lp1:k = expseg:k(p4 * 3, 7 * dur / p4, p4 * 160, 6 * dur / p4, 160000 / p4, dur - 7 * dur / p4 - 6 * dur / p4, p4 * 180)
  lp2:k = expseg:k(p4 * 2.4, 8 * dur / p4, p4 * 180, 7 * dur / p4, 180000 / p4, dur - 8 * dur / p4 - 7 * dur / p4, p4 * 90)
  lp3:k = expseg:k(p4 * 2, 9 * dur / p4, p4 * 200, 8 * dur / p4, 200000 / p4, dur - 9 * dur / p4 - 8 * dur / p4, p4 * 45)

  lpf:a = butterlp(fin, lp1)
  lpf2:a = butterlp(left, lp2)
  lpf3:a = butterlp(right, lp3)

  hp1:k = expseg:k(32000 / p4, 4 * dur / p4, 16000 / p4, 8 * dur / p4, 24000 / p4, dur - 4 * dur / p4 - 8 * dur / p4, 36000 / p4)
  hp2:k = expseg:k(40000 / p4, 5 * dur / p4, 24000 / p4, 7 * dur / p4, 36000 / p4, dur - 5 * dur / p4 - 7 * dur / p4, 48000 / p4)
  hp3:k = expseg:k(48000 / p4, 6 * dur / p4, 32000 / p4, 6 * dur / p4, 48000 / p4, dur - 6 * dur / p4 - 6 * dur / p4, 64000 / p4)

  hpf:a = butterhp(lpf, hp1)
  hpf2:a = butterhp(lpf2, hp2)
  hpf3:a = butterhp(lpf3, hp3)

  bp1:k = oscil:k(1, p4 / 5.1, 1)
  bp1 = (bp1 + 1) / 2
  bp1 = bp1 * p4 * dur * p7
  bp2:k = oscil:k(1, p4 / 4.9, 1)
  bp2 = (bp2 + 1) / 2
  bp2 = bp2 * p4 * dur * p6

  ren1:k = linseg:k(0.8, p7, 1, dur - p7, 0.5)
  ren2:k = linseg:k(1, p7, 0.8, dur - p7, 0.4)

  axr1:k = randh:k(ren1 * p4, 4 / p7)
  bpr1:k = randh:k(ren1 * p4 / 16, 4 / p7)

  axr2:k = randh:k(ren2 * p4, 2 * p7)
  bpr2:k = randh:k(ren2 * p4 / 32, 2 * p7)

  ax1:k = expseg:k(p4 * 8, 12 * dur / p4, p4 * 60, 8 * dur / p4, 64000 / p4, dur - 12 * dur / p4 - 8 * dur / p4, p4 * 20)
  bp10:k = expseg:k(p4, 12 * dur / p4, p4 * 20, 8 * dur / p4, 8000 / p4, dur - 12 * dur / p4 - 8 * dur / p4, p4 * 2)

  bpf1:a = butterbp(left, ax1 + axr1, bp10 + bpr1) // passing area ?Hz

  ax2:k = expseg:k(p4 * 6, 8 * dur / p4, p4 * 40, 8 * dur / p4, 56000 / p4, dur - 8 * dur / p4 - 8 * dur / p4, p4 * 10)
  bp20:k = expseg:k(p4 / 2, 8 * dur / p4, p4 * 10, 8 * dur / p4, 6000 / p4, dur - 8 * dur / p4 - 8 * dur / p4, p4)

  bpf2:a = butterbp(left, ax2 + axr2, bp20 + bpr2)

  outs (bpf1 * 3) / 45511, (bpf2 * 2) / 45511

endin

// ;---------------------------------                                7

instr 7                                            // Timp_93

  dur:i = p3
  amp:i = ampdb(p4) / 2
  fq1:i = cpspch(p5 - 1) * 5
  if1:i = 1
  fq2:i = cpspch(p5 - 1) * 7
  if2:i = 1
  fmindex:i = p6
  imax:i = (dur * p4 / 30) * fmindex

  i1f1:i = fq1 * (p4 / 20)
  i1f2:i = fq1 * (40 / p4)
  fat1:i = 4 / p4                                  // 1/p4
  fat2:i = 8 / p4                                  // 2/p4
  dec1:i = 16 / p4                                 // 4/p4
  dec2:i = dur - fat1 - fat2 - dec1

  i2f1:i = fq2 * (p4 / 20)
  i2f2:i = fq2 * (40 / p4)

  iat:i = 8 / p4
  rel1:i = p4 / 80
  rel2:i = dur - iat - rel1

  env:k = linseg:k(0, iat, amp, rel1, amp * 0.8, rel2, 0)

  kf2:k = expseg:k(i1f1, fat1, fq2, fat2, i1f2, dec1, fq2, dec2, fq2 * 2.4)
  dyn:a = oscil:a(kf2 * imax, 1 / dur, 52)
  mod:a = oscil:a(dyn, fq2, if2)
  kf1:k = expseg:k(i2f1, fat1, fq1, fat2, i2f2, dec1, fq1, dec2, fq1 * 1.6)
  a1:a = oscil:a(env, kf1 + mod, if1)

  kf4:k = expseg:k(i1f1 * 2, fat1, fq2 * 2, fat2, i1f2 * 2, dec1, fq2 * 2, dec2, fq2 * 1.8)
  dyn = oscil:a(2 * kf2 * imax, 1 / dur, 52)
  mod = oscil:a(dyn, fq2 * 2, if2)
  kf3:k = expseg:k(i2f1 * 2, fat1, fq1 * 2, fat2, i2f2 * 2, dec1, fq1 * 2, dec2, fq1 * 1.6)
  a2:a = oscil:a(env, 2 * kf1 + mod, if1)

  i1rf1:i = fq1 * (40 / p4)
  i1rf2:i = fq1 * (p4 / 60)
  i1rf3:i = fq1 * (70 / p4)
  i2rf1:i = fq2 * (40 / p4)
  i2rf2:i = fq2 * (p4 / 60)
  i2rf3:i = fq2 * (60 / p4)
  rfat1:i = p4 / 500
  rfat2:i = p4 / 250
  rdec1:i = p4 / 125
  rdec2:i = dur - rfat1 - rfat2 - rdec1

  afq1:k = expseg:k(i1rf1 * 2, rfat1, fq1 * 2, rfat2, i1rf2 * 2, rdec1, i1rf3 * 2, rdec2, fq1 * 2.5)
  afq2:k = expseg:k(i2rf1 * 2, rfat1, fq2 * 2, rfat2, i2rf2 * 2, rdec1, i2rf3 * 2, rdec2, fq2 * 1.5)
  fam:k = expseg:k(1, rfat1 * 2, p4 / 4, rfat2 * 4, p4 / 8, dur - rfat1 * 2 - rfat2 * 4, dur)
  fen:k = expseg:k(1, rfat1 * 2, p4 / 2, rfat2 * 4, p4 / 4, dur - rfat1 * 2 - rfat2 * 4, p4 / 16)
  // ;klfq  oscil kfam,kfen, 1

  ren:k = line:k(1, dur, 0.4)
  lfq1:k = randh:k(p7 * afq1 * ren, p4 / 10 * p6)  // .8*idur*p6
  kbw:k = linseg:k(p4 / 20, 1 / p4, p4 * 1.2, rfat2 * 20, p4 / 2, dur - 1 / p4 - rfat2 * 20, p4 / 8 / dur)

  flt1:a = reson(a1, afq1 * 2 + lfq1, kbw * (p4 / 20), 2)
  flt2:a = reson(a2, afq2 * 2 + lfq1, kbw * (p4 / 40), 2)

  bw1:k = oscil:k(1, p4 / 9.6, 1)
  bw1 = (bw1 + 1) / 2
  bw1 = bw1 * p4 * p6 * p7
  bw2:k = oscil:k(1, p4 / 10.4, 1)
  bw2 = (bw2 + 1) / 2
  bw2 = bw2 * p4 * p6 * p7

  // ;kenv1 linseg .001, idur/p4,1, 8*idur/p4, ..8,10*idur/p4,1,idur-idur/p4-8*idur/p4-10*idur/p4, .001
  // ;kenv2 linseg .001, idur/p4,1, 12*idur/p4, ..6,8*idur/p4,1,idur-idur/p4-12*idur/p4-8*idur/p4, .001

  env22:k = linseg:k(0, iat * 1.6, 0.1, rel1, 1, dur - iat * 1.6 - rel1, 0)
  env1:k = oscil:k(1, 1 / dur, 1)
  env2:k = oscil:k(env22, 1 / dur, 1, 0.25)
  lfq3:k = randh:k(afq2 * p7, dur * p6)
  lfq4:k = randh:k(afq2 * p7 * env22, dur * p6)
  flt3:a = reson(a1 * env1, afq1 * 4 * p7 + lfq3, bw1, 2)
  flt4:a = reson(a2 * env2, afq2 * 4 * p7 + lfq4, bw2, 2)

  left:a = flt1
  right:a = flt2
  fin:a = flt1 + flt2
  stip1:a = flt3
  stip2:a = flt4

  lp1:k = expseg:k(p4 * 3, 7 * dur / p4, p4 * 160, 6 * dur / p4, 160000 / p4, dur - 7 * dur / p4 - 6 * dur / p4, p4 * 180)
  lp2:k = expseg:k(p4 * 2.4, 8 * dur / p4, p4 * 180, 7 * dur / p4, 180000 / p4, dur - 8 * dur / p4 - 7 * dur / p4, p4 * 90)
  lp3:k = expseg:k(p4 * 2, 9 * dur / p4, p4 * 200, 8 * dur / p4, 200000 / p4, dur - 9 * dur / p4 - 8 * dur / p4, p4 * 45)

  lpf:a = butterlp(fin, lp1)                       // cutting above klp
  lpf2:a = butterlp(left, lp2)
  lpf3:a = butterlp(right, lp3)

  hp1:k = expseg:k(32000 / p4, 4 * dur / p4, 16000 / p4, 8 * dur / p4, 24000 / p4, dur - 4 * dur / p4 - 8 * dur / p4, 36000 / p4)
  hp2:k = expseg:k(40000 / p4, 5 * dur / p4, 24000 / p4, 7 * dur / p4, 36000 / p4, dur - 5 * dur / p4 - 7 * dur / p4, 48000 / p4)
  hp3:k = expseg:k(48000 / p4, 6 * dur / p4, 32000 / p4, 6 * dur / p4, 48000 / p4, dur - 6 * dur / p4 - 6 * dur / p4, 64000 / p4)

  hpf:a = butterhp(lpf, hp1)                       // cutting below khp
  hpf2:a = butterhp(lpf2, hp2)
  hpf3:a = butterhp(lpf3, hp3)

  bp1:k = oscil:k(0.8, p4 / 5.2, 1)
  bp1 = (bp1 + 1) / 2
  bp1 = bp1 * p4 * dur * p7
  bp2:k = oscil:k(0.6, p4 / 4.8, 1)
  bp2 = (bp2 + 1) / 2
  bp2 = bp2 * p4 * dur * p6

  ren1:k = linseg:k(0.8, p7 * 2, 1, dur - p7 * 2, 0.5)
  ren2:k = linseg:k(0.6, p7 / 2, 1, dur - p7 / 2, 0.4)

  axr1:k = randi:k(ren1 * p4, 4 * p7)
  bpr1:k = randi:k(ren1 * p4 / 32, 4 * p7)

  axr2:k = randi:k(ren2 * p4, 12 / p7)
  bpr2:k = randi:k(ren2 * p4 / 24, 12 / p7)

  ax1:k = expseg:k(p4 * 8, 24 * dur / p4, p4 * 48, 16 * dur / p4, 32000 / p4, dur - 24 * dur / p4 - 16 * dur / p4, p4 * 20)
  bp10:k = expseg:k(p4 / 2, 24 * dur / p4, p4 * 8, 16 * dur / p4, 16000 / p4, dur - 24 * dur / p4 - 16 * dur / p4, p4 * 2)

  bpf1:a = butterbp(right, ax1 + axr1, bp1 + bpr1)

  ax2:k = expseg:k(p4 * 6, 32 * dur / p4, p4 * 36, 12 * dur / p4, 48000 / p4, dur - 32 * dur / p4 - 12 * dur / p4, p4 * 10)
  bp20:k = expseg:k(p4 / 4, 32 * dur / p4, p4 * 12, 12 * dur / p4, 24000 / p4, dur - 32 * dur / p4 - 12 * dur / p4, p4)

  bpf2:a = butterbp(right, ax2 + axr2, bp2 + bpr2)

  outs bpf2 / 45511, bpf1 / 45511

endin

// ;--------- B - T O M ---2

instr 12                                           // B-tom_2

  dur:i = p3
  amp:i = ampdb(p4) * 1.3
  fq1:i = cpspch(p5 - 1) * 5
  if1:i = 1
  fq2:i = cpspch(p5 - 1) * 7
  if2:i = 1
  fmindex:i = p6
  imax:i = p4 / 4 * fmindex

  i1f1:i = fq1 * (p4 / 40)
  i1f2:i = fq1 * (40 / p4)
  fat1:i = 0.4 / p4
  fat2:i = 0.8 / p4
  dec1:i = 1.6 / p4
  dec2:i = dur - fat1 - fat2 - dec1

  i2f1:i = fq2 * (p4 / 40)
  i2f2:i = fq2 * (40 / p4)

  iat:i = 0.4 / p4
  rel1:i = 0.8 / p4
  rel2:i = dur - iat - rel1

  env:k = linseg:k(0, iat, amp, rel1, amp * 0.2, rel2, 0)

  kmax:k = expon:k(imax * 0.8, dur, imax * 1.6)

  if (p7 == 1) kgoto rand1
  if (p7 >= 1.5) kgoto rand2
  if (p7 <= 0.5) kgoto short

rand1:
  krand1:k = randi:k(imax * (p6 / 8), p4 / 10)     // 8
  kmax = kmax - krand1
  kgoto cont
rand2:
  krand2:k = randi:k(imax * (p6 / 10), p4 / 6)     // 12
  kmax = kmax + krand2

  kgoto cont
short:
  // kf1 expseg ifq1,ifat1,i1f1,ifat2,i1f2,idec1,ifq1, idec2,ifq1*1.8
  kgoto cont

cont:
  kf2:k = expseg:k(fq2, fat1, i2f1, fat2, i2f2, dec1, fq2 * p3, dec2, fq2 / p3)
  dyn:a = oscil:a(kf2 * kmax, 1 / dur, 52)
  mod:a = oscil:a(dyn, fq2, if2)

  kf1:k = expseg:k(fq1, fat1, i1f1, fat2, i1f2, dec1, fq1 * p3, dec2, fq1 / p3)

  a1:a = oscil:a(env, kf1 + mod, if1)

  i1rf1:i = fq1 * (60 / p4)
  i1rf2:i = fq1 * (p4 / 60)
  i1rf3:i = fq1 * (70 / p4)
  i2rf1:i = fq2 * (60 / p4)
  i2rf2:i = fq2 * (p4 / 60) * p3
  i2rf3:i = fq2 * (70 / p4) * p3
  rfat1:i = p4 / 4000
  rfat2:i = p4 / 2000
  rdec1:i = p4 / 1000
  rdec2:i = dur - rfat1 - rfat2 - rdec1

  afq1:k = expseg:k(i1rf1, rfat1, fq1, rfat2, i1rf2, rdec1, i1rf3, rdec2, fq1 / p3)
  afq2:k = expseg:k(i2rf1, rfat1, fq2, rfat2, i2rf2, rdec1, i2rf3, rdec2, fq2 / p3)
  fam:k = expseg:k(1, rfat1, p4 / 4, rfat2, p4 / 8, dur - rfat1 - rfat2, p4 / 16)
  fen:k = expseg:k(p4, rfat1, p4 / 4, rfat2, p4 / 2, dur - rfat1 - rfat2, p4)
  kfq:k = oscil:k(fam, fen, 1)

  ibw:i = p4 * p7
  kbw:k = expseg:k(ibw / 20, rfat1, ibw, rfat2, ibw / 1.4, rdec1, ibw / 2, rdec2, ibw / 8)
  renv:k = linseg:k(0, iat, 1, rel1, 0.2, rel2 * 0.9, 0, rel2 * 0.1, 0)

  flt1:a = reson(a1 * renv, afq1 + kfq, kbw / 1, 2)
  flt2:a = reson(a1 * renv, afq2 + kfq, kbw / 1, 2)

  a2:a = rand:a(amp)
  ibw2:i = p4 * p3
  kbw2:k = expseg:k(ibw / 20, rfat1, ibw, rfat2, ibw / 1.4, rdec1, ibw / 2, rdec2, ibw / 8)
  flt3:a = reson(a2, afq1 * 60 / p4, kbw2, 2)
  flt4:a = reson(a2, afq2 * 40 / p4, kbw2, 2)
  renv2:k = linseg:k(0, iat, 1, rel1, 0.02, rel2 * 0.1, 0, rel2 * 0.9, 0)
  flt3 = flt3 * renv * p4 / 60
  flt4 = flt4 * renv * p4 / 60

  kpan:k = expseg:k(0.01, dur / 2, 0.1 * p6, dur / 2, 0.1)
  bal:k = randi:k(kpan, p4 / 12)
  bal = oscil:k(bal, 1 / dur, 1)
  bal = 0.5 + bal

  left:a = (flt1 + flt2 + flt3 / 2) * bal
  right:a = (flt2 + flt1 + flt4 / 2) * (1 - bal)

  outs left / 45511, right / 45511
endin

// ;--------- B - T O M ---3

instr 13                                           // B-tom_3

  dur:i = p3
  amp:i = ampdb(p4) * 1.3

  fq1:i = cpspch(p5 - 1) * 5
  fq2:i = cpspch(p5 - 1) * 7
  if1:i = 1
  if2:i = 1
  fmindex:i = p6
  imax:i = p4 / 4 * fmindex

  i1f1:i = fq1 * (p4 / 60)
  i1f2:i = fq1 * (60 / p4)
  fat1:i = 0.4 / p4
  fat2:i = 0.8 / p4
  dec1:i = 1.6 / p4
  dec2:i = dur - fat1 - fat2 - dec1

  i2f1:i = fq2 * (p4 / 60)
  i2f2:i = fq2 * (60 / p4)

  iat:i = 0.4 / p4
  rel1:i = 0.8 / p4
  rel2:i = dur - iat - rel1

  env:k = linseg:k(0, iat, amp, rel1, amp * 0.2, rel2, 0)

  kmax:k = expon:k(imax * 0.8, dur, imax * 1.6)

  if (p7 == 1) kgoto rand1
  if (p7 >= 1.5) kgoto rand2
  if (p7 <= 0.5) kgoto short

rand1:
  krand1:k = randi:k(imax * (p6 / 8), p4 / 10)     // 8
  kmax = kmax - krand1
  kgoto cont
rand2:
  krand2:k = randi:k(imax * (p6 / 10), p4 / 6)     // 12
  kmax = kmax + krand2
  kgoto cont
short:
  // kf1 expseg ifq1,ifat1,i1f1,ifat2,i1f2,idec1,ifq1, idec2,ifq1*1.8
  kgoto cont

cont:
  kf2:k = expseg:k(fq2, fat1, i2f1, fat2, i2f2, dec1, fq2 * p3, dec2, fq2 / p3)
  dyn:a = oscil:a(kf2 * kmax, 1 / dur, 52)
  mod:a = oscil:a(dyn, fq2, if2)

  kf1:k = expseg:k(fq1, fat1, i1f1, fat2, i1f2, dec1, fq1 * p3, dec2, fq1 / p3)

  a1:a = oscil:a(env, kf1 + mod, if1)

  i1rf1:i = fq1 * (60 / p4)
  i1rf2:i = fq1 * (p4 / 60)
  i1rf3:i = fq1 * (70 / p4)
  i2rf1:i = fq2 * (60 / p4)
  i2rf2:i = fq2 * (p4 / 60) * p3
  i2rf3:i = fq2 * (70 / p4) * p3
  rfat1:i = p4 / 4000
  rfat2:i = p4 / 2000
  rdec1:i = p4 / 1000
  rdec2:i = dur - rfat1 - rfat2 - rdec1

  afq1:k = expseg:k(i1rf1, rfat1, fq1, rfat2, i1rf2, rdec1, i1rf3, rdec2, fq1 / p3)
  afq2:k = expseg:k(i2rf1, rfat1, fq2, rfat2, i2rf2, rdec1, i2rf3, rdec2, fq2 / p3)
  fam:k = expseg:k(1, rfat1, p4 / 4, rfat2, p4 / 8, dur - rfat1 - rfat2, p4 / 16)
  fen:k = expseg:k(p4, rfat1, p4 / 4, rfat2, p4 / 2, dur - rfat1 - rfat2, p4)
  kfq:k = oscil:k(fam, fen, 1)

  ibw:i = p4 * 2 * p7
  kbw:k = expseg:k(ibw / 20, rfat1, ibw, rfat2, ibw / 1.4, rdec1, ibw / 2, rdec2, ibw / 8)
  renv:k = linseg:k(0, iat, 1, rel1, 0.2, rel2 * 0.9, 0, rel2 * 0.1, 0)

  flt1:a = reson(a1 * renv, afq1 + kfq, kbw / 1, 2)
  flt2:a = reson(a1 * renv, afq2 + kfq, kbw / 1, 2)

  a2:a = rand:a(amp)
  ibw2:i = p4 * p7
  kbw2:k = expseg:k(ibw / 20, rfat1, ibw, rfat2, ibw / 1.4, rdec1, ibw / 2, rdec2, ibw / 8)
  flt3:a = reson(a2, afq1 * 60 / p4, kbw2, 2)
  flt4:a = reson(a2, afq2 * 60 / p4, kbw2, 2)
  renv2:k = linseg:k(0, iat, 1, rel1, 0.02, rel2 * 0.1, 0, rel2 * 0.9, 0)
  flt3 = flt3 * renv * p4 / 40
  flt4 = flt4 * renv * p4 / 40

  kpan:k = expseg:k(0.01, dur / 2, 0.1 * p6, dur / 2, 0.1)
  bal:k = randi:k(kpan, p4 / 12)
  bal = oscil:k(bal, 1 / dur, 1)
  bal = 0.5 + bal

  left:a = (flt1 + flt2 + flt3 / 2) * bal
  right:a = (flt2 + flt1 + flt4 / 2) * (1 - bal)

  outs left / 45511, right / 45511
endin

instr 22

  dur:i = p3
  amp:i = ampdb(p4) / 2
  fq1:i = cpspch(p5 - 1) * 5
  if1:i = 1
  ifq2:i = cpspch(p5 - 1) * 7
  if2:i = 1
  fmindex:i = p6
  imax:i = (dur * p4 / 30) * fmindex

  i1f1:i = fq1 * (p4 / 20)
  i1f2:i = fq1 * (40 / p4)
  fat1:i = 1 / p4
  fat2:i = 2 / p4
  dec1:i = 4 / p4
  dec2:i = dur - fat1 - fat2 - dec1

  i2f1:i = ifq2 * (p4 / 20)
  i2f2:i = ifq2 * (40 / p4)

  iat:i = 4 / p4
  rel1:i = p4 / 2000
  rel2:i = dur - iat - rel1

  env:k = linseg:k(0, iat, amp, rel1, amp * 0.6, rel2, 0)

  kf2:k = expseg:k(i1f1, fat1, ifq2, fat2, i1f2, dec1, ifq2, dec2, ifq2 * 1.6)

  max1:k = randh:k(imax, 3.55)
  max1 = imax + max1
  dyn:a = oscil:a(kf2 * max1, 1 / dur, 52)

  kfm:k = randh:k(7 * p6, 3.5)                     // FM_21:kfm randi 7*p6*p7, 8---
  // ;kfm oscil kfm*.8,1/idur,1
  kfm = oscil:k(kfm, 1 / dur, 1)
  kfq2:k = ifq2 + kfm
  mod:a = oscil:a(dyn, kfq2, if2)
  kf1:k = expseg:k(i2f1, fat1, fq1, fat2, i2f2, dec1, fq1, dec2, fq1 * 0.8)
  a1:a = oscil:a(env, kf1 + mod, if1)

  kf4:k = expseg:k(i1f1 * 2, fat1, ifq2 * 2, fat2, i1f2 * 2, dec1, ifq2 * 2, dec2, ifq2 * 1.9)

  max2:k = randh:k(imax, 7)                        // FM_21: kmax1 randi imax, 8 -------------
  max2 = imax + max2
  dyn = oscil:a(2 * kf2 * max2, 1 / dur, 52)
  mod = oscil:a(dyn, ifq2 * 2, if2)
  kf3:k = expseg:k(i2f1 * 2, fat1, fq1 * 2, fat2, i2f2 * 2, dec1, fq1 * 2, dec2, fq1 * 1.9)
  a2:a = oscil:a(env, 2 * kf1 + mod, if1)

  i1rf1:i = fq1 * (40 / p4)
  i1rf2:i = fq1 * (p4 / 60)
  i1rf3:i = fq1 * (70 / p4)
  i2rf1:i = ifq2 * (40 / p4)
  i2rf2:i = ifq2 * (p4 / 60)
  i2rf3:i = ifq2 * (60 / p4)
  rfat1:i = p4 / 1000
  rfat2:i = p4 / 500
  rdec1:i = p4 / 250
  rdec2:i = dur - rfat1 - rfat2 - rdec1

  afq1:k = expseg:k(i1rf1 * 2, rfat1, fq1 * 2, rfat2, i1rf2 * 2, rdec1, i1rf3 * 2, rdec2, fq1 * 2.5)
  afq2:k = expseg:k(i2rf1 * 2, rfat1, ifq2 * 2, rfat2, i2rf2 * 2, rdec1, i2rf3 * 2, rdec2, ifq2 * 1.5)
  fam:k = expseg:k(1, rfat1 * 2, p4 / 4, rfat2 * 4, p4 / 8, dur - rfat1 * 2 - rfat2 * 4, dur)
  fen:k = expseg:k(1, rfat1 * 2, p4 / 2, rfat2 * 4, p4 / 4, dur - rfat1 * 2 - rfat2 * 4, p4 / 16)
  lfq:k = oscil:k(fam, fen, 1)

  kbw:k = linseg:k(p4 / 20, 1 / p4, p4 * 1.2, rfat2 * 20, p4 / 2, dur - 1 / p4 - rfat2 * 20, p4 / 8 / dur)

  flt1:a = reson(a1, afq1 + lfq, kbw * (p4 / 20), 2) // kbw/4
  flt2:a = reson(a2, afq2 + lfq, kbw * (p4 / 40), 2) // kbw/8

  bw1:k = oscil:k(1, p4 / 10, 1)
  bw1 = (bw1 + 1) / 2
  bw1 = bw1 * p4 * p6 / p7
  bw2:k = oscil:k(1, p4 / 10, 1)
  bw2 = (bw2 + 1) / 2
  bw2 = bw2 * p4 / p6 * p7

  flt3:a = reson(a1, afq1 * p6 * p7 + lfq, bw1, 2)
  flt4:a = reson(a1, afq2 * p6 * p7 + lfq, bw2, 2)

  left:a = flt1
  right:a = flt2
  fin:a = flt1 + flt2
  stip1:a = flt3
  stip2:a = flt4

  lp1:k = expseg:k(p4 * 3, 7 * dur / p4, p4 * 160, 6 * dur / p4, 160000 / p4, dur - 7 * dur / p4 - 6 * dur / p4, p4 * 180)
  lp2:k = expseg:k(p4 * 2.4, 8 * dur / p4, p4 * 180, 7 * dur / p4, 180000 / p4, dur - 8 * dur / p4 - 7 * dur / p4, p4 * 90)
  lp3:k = expseg:k(p4 * 2, 9 * dur / p4, p4 * 200, 8 * dur / p4, 200000 / p4, dur - 9 * dur / p4 - 8 * dur / p4, p4 * 45)

  lpf:a = butterlp(fin, lp1)                       // cutting above klp
  lpf2:a = butterlp(left, lp2)
  lpf3:a = butterlp(right, lp3)

  hp1:k = expseg:k(32000 / p4, 4 * dur / p4, 16000 / p4, 8 * dur / p4, 24000 / p4, dur - 4 * dur / p4 - 8 * dur / p4, 36000 / p4)
  hp2:k = expseg:k(40000 / p4, 5 * dur / p4, 24000 / p4, 7 * dur / p4, 36000 / p4, dur - 5 * dur / p4 - 7 * dur / p4, 48000 / p4)
  hp3:k = expseg:k(48000 / p4, 6 * dur / p4, 32000 / p4, 6 * dur / p4, 48000 / p4, dur - 6 * dur / p4 - 6 * dur / p4, 64000 / p4)

  hpf:a = butterhp(lpf, hp1)                       // cutting below khp
  hpf2:a = butterhp(lpf2, hp2)
  hpf3:a = butterhp(lpf3, hp3)

  bp1:k = oscil:k(1, p4 / 10, 1)
  bp1 = (bp1 + 0.1) / 2
  bp1 = bp1 * p4 * dur
  bp2:k = oscil:k(1, p4 / 10, 1)
  bp2 = (bp2 + 0.1) / 2
  bp2 = bp2 * p4 * dur
  ax1:k = expseg:k(p4 * 20, 12 * dur / p4, p4 * 40, 6 * dur / p4, 64000 / p4, dur - 12 * dur / p4 - 6 * dur / p4, p4 * 200)
  bp10:k = expseg:k(p4 * 2, 12 * dur / p4, p4 * 10, 6 * dur / p4, 8000 / p4, dur - 12 * dur / p4 - 6 * dur / p4, p4 * 2)

  bpf1:a = butterbp(lpf, ax1, bp10)                // passing area ?Hz

  ax2:k = expseg:k(p4 * 20, 14 * dur / p4, p4 * 40, 8 * dur / p4, 64000 / p4, dur - 14 * dur / p4 - 8 * dur / p4, p4 * 200)
  bp20:k = expseg:k(p4 * 2, 14 * dur / p4, p4 * 10, 8 * dur / p4, 8000 / p4, dur - 14 * dur / p4 - 8 * dur / p4, p4 * 2)

  bpf2:a = butterbp(lpf, ax2, bp20)                // passing area ?Hz

  outs (hpf2 + hpf3) / 45511, (hpf2 * 0.6 + hpf3 * 1.6) / 45511

endin

instr 8                                            // Timp_10

  dur:i = p3
  amp:i = ampdb(p4) / 3
  fq1:i = cpspch(p5 - 1) * 5
  if1:i = 1
  fq2:i = cpspch(p5 - 1) * 7
  if2:i = 1
  fmindex:i = p6
  imax:i = (dur * p4 / 60) * fmindex

  i1f1:i = fq1 * (p4 / 40)
  i1f2:i = fq1 * (60 / p4)
  fat1:i = 1 / p4                                  // 1/p4
  fat2:i = 2 / p4                                  // 2/p4
  dec1:i = 4 / p4                                  // 4/p4
  dec2:i = dur - fat1 - fat2 - dec1

  i2f1:i = fq2 * (p4 / 40)
  i2f2:i = fq2 * (60 / p4)

  iat:i = 1.6 / p4
  rel1:i = p4 / 100
  rel2:i = dur - iat - rel1
  // aenv  oscil  iamp, 1/idur, 51
  env:k = linseg:k(0, iat, amp, rel1, amp * 0.6, rel2, 0)

  kf2:k = expseg:k(i1f1, fat1, fq2, fat2, i1f2, dec1, fq2, dec2, fq2 * 1.1)
  dyn:a = oscil:a(kf2 * imax, 1 / dur, 52)
  mod:a = oscil:a(dyn, fq2, if2)
  kf1:k = expseg:k(i2f1, fat1, fq1, fat2, i2f2, dec1, fq1, dec2, fq1 * 1.1)
  a1:a = oscil:a(env, kf1 + mod, if1)

  kf4:k = expseg:k(i1f1 * 2, fat1, fq2 * 2, fat2, i1f2 * 2, dec1, fq2 * 2, dec2, fq2 * 1.9)
  dyn = oscil:a(2 * kf2 * imax, 1 / dur, 52)
  mod = oscil:a(dyn, fq2 * 2, if2)
  kf3:k = expseg:k(i2f1 * 2, fat1, fq1 * 2, fat2, i2f2 * 2, dec1, fq1 * 2, dec2, fq1 * 1.9)
  a2:a = oscil:a(env, 2 * kf1 + mod, if1)

  i1rf1:i = fq1 * (40 / p4)
  i1rf2:i = fq1 * (p4 / 60)
  i1rf3:i = fq1 * (70 / p4)
  i2rf1:i = fq2 * (40 / p4)
  i2rf2:i = fq2 * (p4 / 60)
  i2rf3:i = fq2 * (60 / p4)
  rfat1:i = p4 / 500                               // p4/1000
  rfat2:i = p4 / 250                               // p4/500
  rdec1:i = p4 / 125                               // p4/250
  rdec2:i = dur - rfat1 - rfat2 - rdec1

  afq1:k = expseg:k(i1rf1 * 2, rfat1, fq1 * 2, rfat2, i1rf2 * 2, rdec1, i1rf3 * 2, rdec2, fq1 * 2.5)
  afq2:k = expseg:k(i2rf1 * 2, rfat1, fq2 * 2, rfat2, i2rf2 * 2, rdec1, i2rf3 * 2, rdec2, fq2 * 1.5)
  fam:k = expseg:k(1, rfat1 * 2, p4 / 4, rfat2 * 4, p4 / 8, dur - rfat1 * 2 - rfat2 * 4, dur)
  fen:k = expseg:k(1, rfat1 * 2, p4 / 2, rfat2 * 4, p4 / 4, dur - rfat1 * 2 - rfat2 * 4, p4 / 16)
  lfq:k = oscil:k(fam, fen, 1)

  kbw:k = linseg:k(p4 / 20, 1 / p4, p4 * 1.2, rfat2 * 20, p4 / 2, dur - 1 / p4 - rfat2 * 20, p4 / 8 / dur)

  flt1:a = reson(a1, afq1 * 2 + lfq, kbw * (p4 / 20), 2) // kbw/4
  flt2:a = reson(a2, afq2 * 2 + lfq, kbw * (p4 / 40), 2) // kbw/8

  bw1:k = oscil:k(1, 3.5, 1)
  bw1 = (bw1 + 1) / 2
  bw1 = bw1 * p4 * p6 * p7
  bw2:k = oscil:k(1, 3.5, 1)
  bw2 = (bw2 + 1) / 2
  bw2 = bw2 * p4 * p6 * p7
  env1:k = linseg:k(0.001, dur / p4, 1, 8 * dur / p4, 0.8, 10 * dur / p4, 1, dur - dur / p4 - 8 * dur / p4 - 10 * dur / p4, 0.001)
  env2:k = linseg:k(0.001, dur / p4, 1, 12 * dur / p4, 0.6, 8 * dur / p4, 1, dur - dur / p4 - 12 * dur / p4 - 8 * dur / p4, 0.001)

  flt3:a = reson(a1 * env1, afq1 * p7 + lfq, bw1, 2)
  flt4:a = reson(a2 * env2, afq2 * p7 + lfq, bw2, 2)

  left:a = flt1
  right:a = flt2
  fin:a = flt1 + flt2
  stip1:a = flt3
  stip2:a = flt4

  lp1:k = expseg:k(p4 * 3, 7 * dur / p4, p4 * 160, 6 * dur / p4, 160000 / p4, dur - 7 * dur / p4 - 6 * dur / p4, p4 * 180)
  lp2:k = expseg:k(p4 * 2.4, 8 * dur / p4, p4 * 180, 7 * dur / p4, 180000 / p4, dur - 8 * dur / p4 - 7 * dur / p4, p4 * 90)
  lp3:k = expseg:k(p4 * 2, 9 * dur / p4, p4 * 200, 8 * dur / p4, 200000 / p4, dur - 9 * dur / p4 - 8 * dur / p4, p4 * 45)

  lpf:a = butterlp(fin, lp1)                       // cutting above klp
  lpf2:a = butterlp(left, lp2)
  lpf3:a = butterlp(right, lp3)

  hp1:k = expseg:k(32000 / p4, 4 * dur / p4, 16000 / p4, 8 * dur / p4, 24000 / p4, dur - 4 * dur / p4 - 8 * dur / p4, 36000 / p4)
  hp2:k = expseg:k(40000 / p4, 5 * dur / p4, 24000 / p4, 7 * dur / p4, 36000 / p4, dur - 5 * dur / p4 - 7 * dur / p4, 48000 / p4)
  hp3:k = expseg:k(48000 / p4, 6 * dur / p4, 32000 / p4, 6 * dur / p4, 48000 / p4, dur - 6 * dur / p4 - 6 * dur / p4, 64000 / p4)

  hpf:a = butterhp(lpf, hp1)                       // cutting below khp
  hpf2:a = butterhp(lpf2, hp2)
  hpf3:a = butterhp(lpf3, hp3)

  bp1:k = oscil:k(1, p4 / 5, 1)
  bp1 = (bp1 + 1) / 2
  bp1 = bp1 * p4 * dur * 10 * p7
  bp2:k = oscil:k(1, p4 / 5, 1)
  bp2 = (bp2 + 1) / 2
  bp2 = bp2 * p4 * dur * 20 * p6

  ax1:k = expseg:k(p4 * 10, 12 * dur / p4, p4 * 60, 8 * dur / p4, 64000 / p4, dur - 12 * dur / p4 - 8 * dur / p4, p4 * 200)
  bp10:k = expseg:k(p4 / 2, 12 * dur / p4, p4 * 20, 8 * dur / p4, 8000 / p4, dur - 12 * dur / p4 - 6 * dur / p4, p4 * 2)

  bpf1:a = butterbp(hpf, ax1, bp10)

  ax2:k = expseg:k(p4 * 10, 8 * dur / p4, p4 * 40, 8 * dur / p4, 56000 / p4, dur - 8 * dur / p4 - 8 * dur / p4, p4 * 100)
  bp20:k = expseg:k(p4, 8 * dur / p4, p4 * 10, 8 * dur / p4, 6000 / p4, dur - 8 * dur / p4 - 8 * dur / p4, p4 * 2)

  bpf2:a = butterbp(hpf, ax2, bp20)

  outs ((bpf1 + stip1) * 0.6) / 45511, ((bpf2 + stip2) * 0.6) / 45511

endin

// ;--------- B - T O M ---4

instr 14                                           // B-tom_4

  dur:i = p3
  amp:i = ampdb(p4) * 1.1
  fq1:i = cpspch(p5 - 1) * 5
  fq2:i = cpspch(p5 - 1) * 7
  if1:i = 1
  if2:i = 1
  fmindex:i = p6
  imax:i = p4 / 6 * fmindex

  i1f1:i = fq1 * (p4 / 60)
  i1f2:i = fq1 * (60 / p4)
  fat1:i = 0.4 / p4
  fat2:i = 0.8 / p4
  dec1:i = 1.6 / p4
  dec2:i = dur - fat1 - fat2 - dec1

  i2f1:i = fq2 * (p4 / 60)
  i2f2:i = fq2 * (60 / p4)

  iat:i = 0.4 / p4
  rel1:i = 0.8 / p4
  rel2:i = dur - iat - rel1

  env:k = linseg:k(0, iat, amp, rel1, amp * 0.2, rel2, 0)

  kmax:k = expon:k(imax * 0.8, dur, imax * 1.6)

  if (p7 == 1) kgoto rand1
  if (p7 >= 1.5) kgoto rand2
  if (p7 <= 0.5) kgoto short

rand1:
  krand1:k = randi:k(imax * (p6 / 8), p4 / 10)     // 8
  kmax = kmax - krand1

  kgoto cont
rand2:
  krand2:k = randi:k(imax * (p6 / 10), p4 / 6)     // 12
  kmax = kmax + krand2

  kgoto cont
short:
  // kf1 expseg ifq1,ifat1,i1f1,ifat2,i1f2,idec1,ifq1, idec2,ifq1*1.8
  kgoto cont

cont:
  kf2:k = expseg:k(fq2, fat1, i2f1, fat2, i2f2, dec1, fq2 * p3 * p6, dec2, fq2 / p3 / p6)
  dyn:a = oscil:a(kf2 * kmax, 1 / dur, 52)
  mod:a = oscil:a(dyn, fq2, if2)

  kf1:k = expseg:k(fq1, fat1, i1f1, fat2, i1f2, dec1, fq1 * p3 * p6, dec2, fq1 / p3 / p6)

  a1:a = oscil:a(env, kf1 + mod, if1)

  i1rf1:i = fq1 * (60 / p4)
  i1rf2:i = fq1 * (p4 / 60)
  i1rf3:i = fq1 * (70 / p4)
  i2rf1:i = fq2 * (60 / p4)
  i2rf2:i = fq2 * (p4 / 60) * p3 * p6
  i2rf3:i = fq2 * (70 / p4) * p3 * p6
  rfat1:i = p4 / 4000
  rfat2:i = p4 / 2000
  rdec1:i = p4 / 1000
  rdec2:i = dur - rfat1 - rfat2 - rdec1

  afq1:k = expseg:k(i1rf1, rfat1, fq1, rfat2, i1rf2, rdec1, i1rf3, rdec2, fq1 / p3 / p6)
  afq2:k = expseg:k(i2rf1, rfat1, fq2, rfat2, i2rf2, rdec1, i2rf3, rdec2, fq2 / p3 / p6)
  fam:k = expseg:k(1, rfat1, p4 / 4, rfat2, p4 / 8, dur - rfat1 - rfat2, p4 / 16)
  fen:k = expseg:k(p4, rfat1, p4 / 4, rfat2, p4 / 2, dur - rfat1 - rfat2, p4)
  kfq:k = oscil:k(fam, fen, 1)

  ibw:i = p4 * 8 * p7 / p6
  kbw:k = expseg:k(ibw / 20, rfat1, ibw, rfat2, ibw / 1.4, rdec1, ibw / 2, rdec2, ibw / 8)
  renv:k = linseg:k(0, iat, 1, rel1, 0.2, rel2 * 0.9, 0, rel2 * 0.1, 0)

  flt1:a = reson(a1 * renv, afq1 + kfq, kbw / 1, 2)
  flt2:a = reson(a1 * renv, afq2 + kfq, kbw / 1, 2)

  a2:a = rand:a(amp)
  ibw2:i = p4 * p7 / p6
  kbw2:k = expseg:k(ibw / 20, rfat1, ibw, rfat2, ibw / 1.4, rdec1, ibw / 2, rdec2, ibw / 8)
  flt3:a = reson(a2, afq1 * 60 / p4 / p7, kbw2, 2)
  flt4:a = reson(a2, afq2 * 60 / p4 / p7, kbw2, 2)
  renv2:k = linseg:k(0, iat, 1, rel1, 0.02, rel2 * 0.1, 0, rel2 * 0.9, 0)
  flt3 = flt3 * renv * p4 / 80 * p6
  flt4 = flt4 * renv * p4 / 80 * p6

  kpan:k = expseg:k(0.01, dur / 2, 0.2 * p6, dur / 2, 0.1)
  bal:k = randi:k(kpan, p4 / 12)
  bal = oscil:k(bal, 1 / dur, 1)
  bal = 0.5 + bal

  left:a = (flt1 + flt2 + flt3 / 2) * bal
  right:a = (flt2 + flt1 + flt4 / 2) * (1 - bal)

  outs left / 45511, right / 45511
endin

instr 23                                           // FM_3

  dur:i = p3
  amp:i = ampdb(p4)
  fq1:i = cpspch(p5 - 1) * 5
  if1:i = 1
  fq2:i = cpspch(p5 - 1) * 7
  if2:i = 1
  fmindex:i = p6
  imax:i = dur * p4 / 20 * fmindex

  i1f1:i = fq1 * (p4 / 40)
  i1f2:i = fq1 * (60 / p4)
  fat1:i = 1 / p4
  fat2:i = 2 / p4
  dec1:i = 4 / p4
  dec2:i = dur - fat1 - fat2 - dec1

  i2f1:i = fq2 * (p4 / 40)
  i2f2:i = fq2 * (60 / p4)

  iat:i = 4 / p4
  rel1:i = p4 / 2000
  rel2:i = dur - iat - rel1

  env:k = linseg:k(0, iat, amp, rel1, amp * 0.8, rel2, 0)

  kf2:k = expseg:k(i1f1, fat1, fq2, fat2, i1f2, dec1, fq2 / p7, dec2, fq2 * 1.1)

  kmax:k = linseg:k(imax / 4, iat, imax * 2, dur - iat, imax * 20)
  kmax = randh:k(kmax, 7, 1)
  kmax = imax + kmax
  dyn:a = oscil:a(kf2 * kmax, 1 / dur, 52)
  mod:a = oscil:a(dyn, fq2, if2)
  kf1:k = expseg:k(i2f1, fat1, fq1, fat2, i2f2, dec1, fq1 / p7, dec2, fq1 * 1.1)
  a1:a = oscil:a(env, kf1 + mod, if1)

  kf4:k = expseg:k(i1f1 * 2, fat1, fq2 * 2, fat2, i1f2 * 2, dec1, fq2 * 2, dec2, fq2 * 1.9)
  dyn = oscil:a(2 * kf2 * kmax, 1 / dur, 52)
  mod = oscil:a(dyn, fq2 * 2, if2)
  kf3:k = expseg:k(i2f1 * 2, fat1, fq1 * 2, fat2, i2f2 * 2, dec1, fq1 * 2, dec2, fq1 * 1.9)
  a2:a = oscil:a(env, 2 * kf1 + mod, if1)

  i1rf1:i = fq1                                    // *(40/p4)
  i1rf2:i = fq1                                    // *(p4/60)
  i1rf3:i = fq1                                    // *(70/p4)
  i2rf1:i = fq2                                    // *(40/p4)
  i2rf2:i = fq2                                    // *(p4/60)
  i2rf3:i = fq2                                    // *(60/p4)
  rfat1:i = 4 / p4
  rfat2:i = 8 / p4
  rdec1:i = p4 / 250
  rdec2:i = dur - rfat1 - rfat2 - rdec1

  afq1:k = expseg:k(i1rf1 * 2, rfat1, fq1 * 2, rfat2, i1rf2 * 2, rdec1, i1rf3 * 2, rdec2, fq1 * 2.5)
  afq2:k = expseg:k(i2rf1 * 2, rfat1, fq2 * 2, rfat2, i2rf2 * 2, rdec1, i2rf3 * 2, rdec2, fq2 * 1.5)
  fam:k = expseg:k(1, rfat1 * 2, p4 / 4, rfat2 * 4, p4 / 8, dur - rfat1 * 2 - rfat2 * 4, dur)
  fen:k = expseg:k(1, rfat1 * 2, p4 / 2, rfat2 * 4, p4 / 4, dur - rfat1 * 2 - rfat2 * 4, p4 / 16)
  lfq:k = oscil:k(fam, fen, 1)

  kbw:k = linseg:k(p4 / 2, 1 / p4, p4 * 2, rfat2, p4 / 2, dur - 1 / p4 - rfat2, p4 / 4 / dur)
  // ;kbw  linseg p4/20, 1/p4, p4*1.2, irfat2*20, p4/2, idur-1/p4-irfat2*20, p4/8/idur
  flt1:a = reson(a1, afq1 + lfq, kbw * (p4 / 20), 2)
  flt2:a = reson(a2, afq2 + lfq, kbw, 2)
  envr:k = linseg:k(1, dur * 0.98, 1, dur * 0.01, 0, dur * 0.01, 0)
  flt1 = flt1 * envr
  flt2 = flt2 * envr
  bw1:k = oscil:k(1, p4 / 10, 1)
  bw1 = (bw1 + 1) / 2
  bw1 = bw1 * p4 * p6 / p7
  bw2:k = oscil:k(1, p4 / 10, 1)
  bw2 = (bw2 + 1) / 2
  bw2 = bw2 * p4 / p6 * p7

  flt3:a = reson(a1, afq1 * p6 * p7 + lfq, bw1, 2)
  flt4:a = reson(a1, afq2 * p6 * p7 + lfq, bw2, 2)

  left:a = flt1
  right:a = flt2
  fin:a = flt1 + flt2
  stip1:a = flt3
  stip2:a = flt4

  lp1:k = expseg:k(p4 * 3, 7 * dur / p4, p4 * 160, 6 * dur / p4, 160000 / p4, dur - 7 * dur / p4 - 6 * dur / p4, p4 * 180)

  lp2:k = expseg:k(p4 * 2.40, 32 / p4, p4 * 180, 7 * dur / p4, 180000 / p4, dur - 32 / p4 - 7 * dur / p4, p4 * 90)
  // ;klp2 expseg p4*2.4,8*idur/p4,p4*180,7*idur/p4,180000/p4, idur-8*idur/p4-7*idur/p4, p4*90

  lp3:k = expseg:k(p4 * 2, 9 * dur / p4, p4 * 200, 8 * dur / p4, 200000 / p4, dur - 9 * dur / p4 - 8 * dur / p4, p4 * 45)

  lpf:a = butterlp(fin, lp1)                       // cutting above klp
  lpf2:a = butterlp(left, lp2)
  lpf3:a = butterlp(right, lp3)

  hp1:k = expseg:k(32000 / p4, 4 * dur / p4, 16000 / p4, 8 * dur / p4, 24000 / p4, dur - 4 * dur / p4 - 8 * dur / p4, 36000 / p4)

  hp2:k = expseg:k(40000 / p4, 20 / p4, 24000 / p4, 7 * dur / p4, 36000 / p4, dur - 20 / p4 - 7 * dur / p4, 48000 / p4)

  hp3:k = expseg:k(48000 / p4, 6 * dur / p4, 32000 / p4, 6 * dur / p4, 48000 / p4, dur - 6 * dur / p4 - 6 * dur / p4, 64000 / p4)

  hpf:a = butterhp(lpf, hp1)                       // cutting below khp
  hpf2:a = butterhp(lpf2, hp2)
  hpf3:a = butterhp(lpf3, hp3)

  bp1:k = oscil:k(1, p4 / 10, 1)
  bp1 = (bp1 + 0.1) / 2
  bp1 = bp1 * p4 * dur
  bp2:k = oscil:k(1, p4 / 10, 1)
  bp2 = (bp2 + 0.1) / 2
  bp2 = bp2 * p4 * dur
  ax1:k = expseg:k(p4 * 20, 12 * dur / p4, p4 * 40, 6 * dur / p4, 64000 / p4, dur - 12 * dur / p4 - 6 * dur / p4, p4 * 200)
  bp10:k = expseg:k(p4 * 2, 12 * dur / p4, p4 * 10, 6 * dur / p4, 8000 / p4, dur - 12 * dur / p4 - 6 * dur / p4, p4 * 2)

  bpf1:a = butterbp(lpf, ax1, bp10)                // passing area ?Hz

  ax2:k = expseg:k(p4 * 20, 14 * dur / p4, p4 * 40, 8 * dur / p4, 64000 / p4, dur - 14 * dur / p4 - 8 * dur / p4, p4 * 200)
  bp20:k = expseg:k(p4 * 2, 14 * dur / p4, p4 * 10, 8 * dur / p4, 8000 / p4, dur - 14 * dur / p4 - 8 * dur / p4, p4 * 2)

  bpf2:a = butterbp(lpf, ax2, bp20)                // passing area ?Hz

  bal:k = line:k(0.01, dur, 0.2 * p7)
  bal = randi:k(bal, 7)
  bal = oscil:k(bal, 1 / dur, 1)
  bal = 0.5 + bal

  outs (hpf2 * bal) / 45511, (hpf2 * (1 - bal)) / 45511

endin

instr 9                                            // Timp_11

  dur:i = p3
  amp:i = ampdb(p4) / 2
  fq1:i = cpspch(p5 - 1) * 5
  if1:i = 1
  fq2:i = cpspch(p5 - 1) * 7
  if2:i = 1
  fmindex:i = p6
  imax:i = (dur * p4 / 40) * fmindex

  i1f1:i = fq1 * (p4 / 40)
  i1f2:i = fq1 * (60 / p4)
  fat1:i = 1 / p4                                  // 1/p4
  fat2:i = 2 / p4                                  // 2/p4
  dec1:i = 4 / p4                                  // 4/p4
  dec2:i = dur - fat1 - fat2 - dec1

  i2f1:i = fq2 * (p4 / 40)
  i2f2:i = fq2 * (60 / p4)

  iat:i = 1.6 / p4
  rel1:i = p4 / 100
  rel2:i = dur - iat - rel1
  // aenv  oscil  iamp, 1/idur, 51
  env:k = linseg:k(0, iat, amp, rel1, amp * 0.8, rel2, 0)

  kf2:k = expseg:k(i1f1, fat1, fq2, fat2, i1f2, dec1, fq2, dec2, fq2 * 1.1)
  dyn:a = oscil:a(kf2 * imax, 1 / dur, 52)
  mod:a = oscil:a(dyn, fq2, if2)
  kf1:k = expseg:k(i2f1, fat1, fq1, fat2, i2f2, dec1, fq1, dec2, fq1 * 1.1)
  a1:a = oscil:a(env, kf1 + mod, if1)

  kf4:k = expseg:k(i1f1 * 2, fat1, fq2 * 2, fat2, i1f2 * 2, dec1, fq2 * 2, dec2, fq2 * 1.9)
  dyn = oscil:a(2 * kf2 * imax, 1 / dur, 52)
  mod = oscil:a(dyn, fq2 * 2, if2)
  kf3:k = expseg:k(i2f1 * 2, fat1, fq1 * 2, fat2, i2f2 * 2, dec1, fq1 * 2, dec2, fq1 * 1.9)
  a2:a = oscil:a(env, 2 * kf1 + mod, if1)

  i1rf1:i = fq1 * (40 / p4)
  i1rf2:i = fq1 * (p4 / 60)
  i1rf3:i = fq1 * (70 / p4)
  i2rf1:i = fq2 * (40 / p4)
  i2rf2:i = fq2 * (p4 / 60)
  i2rf3:i = fq2 * (60 / p4)
  rfat1:i = p4 / 500                               // p4/1000
  rfat2:i = p4 / 250                               // p4/500
  rdec1:i = p4 / 125                               // p4/250
  rdec2:i = dur - rfat1 - rfat2 - rdec1

  afq1:k = expseg:k(i1rf1 * 2, rfat1, fq1 * 2, rfat2, i1rf2 * 2, rdec1, i1rf3 * 2, rdec2, fq1 * 2.5)
  afq2:k = expseg:k(i2rf1 * 2, rfat1, fq2 * 2, rfat2, i2rf2 * 2, rdec1, i2rf3 * 2, rdec2, fq2 * 1.5)
  fam:k = expseg:k(1, rfat1 * 2, p4 / 4, rfat2 * 4, p4 / 8, dur - rfat1 * 2 - rfat2 * 4, dur)
  fen:k = expseg:k(1, rfat1 * 2, p4 / 2, rfat2 * 4, p4 / 4, dur - rfat1 * 2 - rfat2 * 4, p4 / 16)
  lfq:k = oscil:k(fam, fen, 1)

  kbw:k = linseg:k(p4 / 20, 1 / p4, p4 * 1.2, rfat2 * 20, p4 / 2, dur - 1 / p4 - rfat2 * 20, p4 / 8 / dur)

  bw1:k = oscil:k(1, 3.5 * p8, 1)
  bw1 = (bw1 + 1) / 2
  bw1 = bw1 * p4 * p6 * p7
  bw2:k = oscil:k(1, 3.5 * p8, 1)
  bw2 = (bw2 + 1) / 2
  bw2 = bw2 * p4 * p6 * p7

  flt1:a = reson(a1, afq1 * p6 + lfq, bw1, 2)
  flt2:a = reson(a2, afq2 * p6 + lfq, bw2, 2)

  bw3:k = oscil:k(1, 3.5, 1)
  bw3 = (bw3 + 1) / 2
  bw3 = bw3 * p4 * p6                              // *p7
  bw4:k = oscil:k(1, 3.5, 1)
  bw4 = (bw4 + 1) / 2
  bw4 = bw4 * p4 * p6                              // *p7
  env1:k = linseg:k(0.001, dur / p4, 1, 8 * dur / p4, 0.8, 10 * dur / p4, 1, dur - dur / p4 - 8 * dur / p4 - 10 * dur / p4, 0.01)
  env2:k = linseg:k(0.001, dur / p4, 1, 12 * dur / p4, 0.6, 8 * dur / p4, 1, dur - dur / p4 - 12 * dur / p4 - 8 * dur / p4, 0.01)
  // ;aflt3  reson  a1*kenv1,kafq1*3*p7+klfq, kbw1, 2
  // ;aflt4  reson  a2*kenv2,kafq2*3*p7+klfq, kbw2, 2
  flt3:a = reson(a1 * env1, afq1 * p7 + lfq, bw3, 2)
  flt4:a = reson(a2 * env2, afq2 * p7 + lfq, bw4, 2)

  left:a = flt1
  right:a = flt2
  fin:a = flt1 + flt2
  stip1:a = flt3
  stip2:a = flt4

  lp1:k = expseg:k(p4 * 3, 7 * dur / p4, p4 * 160, 6 * dur / p4, 160000 / p4, dur - 7 * dur / p4 - 6 * dur / p4, p4 * 180)
  lp2:k = expseg:k(p4 * 2.4, 8 * dur / p4, p4 * 180, 7 * dur / p4, 180000 / p4, dur - 8 * dur / p4 - 7 * dur / p4, p4 * 90)
  lp3:k = expseg:k(p4 * 2, 9 * dur / p4, p4 * 200, 8 * dur / p4, 200000 / p4, dur - 9 * dur / p4 - 8 * dur / p4, p4 * 45)

  lpf:a = butterlp(fin, lp1)
  lpf2:a = butterlp(left, lp2)
  lpf3:a = butterlp(right, lp3)

  hp1:k = expseg:k(32000 / p4, 4 * dur / p4, 16000 / p4, 8 * dur / p4, 24000 / p4, dur - 4 * dur / p4 - 8 * dur / p4, 36000 / p4)
  hp2:k = expseg:k(40000 / p4, 5 * dur / p4, 24000 / p4, 7 * dur / p4, 36000 / p4, dur - 5 * dur / p4 - 7 * dur / p4, 48000 / p4)
  hp3:k = expseg:k(48000 / p4, 6 * dur / p4, 32000 / p4, 6 * dur / p4, 48000 / p4, dur - 6 * dur / p4 - 6 * dur / p4, 64000 / p4)

  hpf:a = butterhp(lpf, hp1)
  hpf2:a = butterhp(lpf2, hp2)
  hpf3:a = butterhp(lpf3, hp3)

  bp1:k = oscil:k(1, 3.5 * p8, 1)
  bp1 = (bp1 + 1) / 2
  bp1 = bp1 * p4 * dur * 8 * p7
  bp2:k = oscil:k(1, 3.5 * p8, 1)
  bp2 = (bp2 + 1) / 2 * p8
  bp2 = bp2 * p4 * dur * 4 * p6

  ax1:k = expseg:k(p4 * 10, 12 * dur / p4, p4 * 60, 8 * dur / p4, 64000 / p4, dur - 12 * dur / p4 - 8 * dur / p4, p4 * 200)
  bp10:k = expseg:k(p4 / 2, 12 * dur / p4, p4 * 20, 8 * dur / p4, 8000 / p4, dur - 12 * dur / p4 - 6 * dur / p4, p4 * 2)

  bpf1:a = butterbp(hpf, ax1, bp1)                 // passing area ?Hz

  ax2:k = expseg:k(p4 * 10, 8 * dur / p4, p4 * 40, 8 * dur / p4, 56000 / p4, dur - 8 * dur / p4 - 8 * dur / p4, p4 * 100)
  bp20:k = expseg:k(p4, 8 * dur / p4, p4 * 10, 8 * dur / p4, 6000 / p4, dur - 8 * dur / p4 - 8 * dur / p4, p4 * 2)

  bpf2:a = butterbp(hpf, ax2, bp2)                 // passing area ?Hz

  bal:k = line:k(0.01, dur, 0.1 * p7)
  bal = oscil:k(bal, 1 / dur, 1)
  bal = 0.5 + bal

  outs (bpf1 * bal) / 45511, (bpf2 * (1 - bal)) / 45511

endin

instr 10                                           // Timp_91

  dur:i = p3
  amp:i = ampdb(p4) / 2
  fq1:i = cpspch(p5 - 1) * 5
  if1:i = 1
  fq2:i = cpspch(p5 - 1) * 7
  if2:i = 1
  fmindex:i = p6
  imax:i = (dur * p4 / 30) * fmindex

  i1f1:i = fq1 * (p4 / 40)
  i1f2:i = fq1 * (60 / p4)
  fat1:i = 1 / p4                                  // 1/p4
  fat2:i = 2 / p4                                  // 2/p4
  dec1:i = 4 / p4                                  // 4/p4
  dec2:i = dur - fat1 - fat2 - dec1

  i2f1:i = fq2 * (p4 / 40)
  i2f2:i = fq2 * (60 / p4)

  iat:i = 1.6 / p4
  rel1:i = p4 / 100
  rel2:i = dur - iat - rel1
  // aenv  oscil  iamp, 1/idur, 51
  env:k = linseg:k(0, iat, amp, rel1, amp * 0.6, rel2, 0)

  kf2:k = expseg:k(i1f1, fat1, fq2, fat2, i1f2, dec1, fq2, dec2, fq2 * 1.1)
  dyn:a = oscil:a(kf2 * imax, 1 / dur, 52)
  mod:a = oscil:a(dyn, fq2, if2)
  kf1:k = expseg:k(i2f1, fat1, fq1, fat2, i2f2, dec1, fq1, dec2, fq1 * 1.1)
  a1:a = oscil:a(env, kf1 + mod, if1)

  kf4:k = expseg:k(i1f1 * 2, fat1, fq2 * 2, fat2, i1f2 * 2, dec1, fq2 * 2, dec2, fq2 * 1.9)
  dyn = oscil:a(2 * kf2 * imax, 1 / dur, 52)
  mod = oscil:a(dyn, fq2 * 2, if2)
  kf3:k = expseg:k(i2f1 * 2, fat1, fq1 * 2, fat2, i2f2 * 2, dec1, fq1 * 2, dec2, fq1 * 1.9)
  a2:a = oscil:a(env, 2 * kf1 + mod, if1)

  i1rf1:i = fq1 * (40 / p4)
  i1rf2:i = fq1 * (p4 / 60)
  i1rf3:i = fq1 * (70 / p4)
  i2rf1:i = fq2 * (40 / p4)
  i2rf2:i = fq2 * (p4 / 60)
  i2rf3:i = fq2 * (60 / p4)
  rfat1:i = p4 / 500                               // p4/1000
  rfat2:i = p4 / 250                               // p4/500
  rdec1:i = p4 / 125                               // p4/250
  rdec2:i = dur - rfat1 - rfat2 - rdec1

  afq1:k = expseg:k(i1rf1 * 2, rfat1, fq1 * 2, rfat2, i1rf2 * 2, rdec1, i1rf3 * 2, rdec2, fq1 * 2.5)
  afq2:k = expseg:k(i2rf1 * 2, rfat1, fq2 * 2, rfat2, i2rf2 * 2, rdec1, i2rf3 * 2, rdec2, fq2 * 1.5)
  fam:k = expseg:k(1, rfat1 * 2, p4 / 4, rfat2 * 4, p4 / 8, dur - rfat1 * 2 - rfat2 * 4, dur)
  fen:k = expseg:k(1, rfat1 * 2, p4 / 2, rfat2 * 4, p4 / 4, dur - rfat1 * 2 - rfat2 * 4, p4 / 16)
  // ;klfq  oscil kfam,kfen, 1

  ren:k = line:k(1, dur, 0.4)
  lfq1:k = randh:k(p7 * afq1 * ren, p4 / 10 * p6)  // .8*idur*p6
  kbw:k = linseg:k(p4 / 20, 1 / p4, p4 * 1.2, rfat2 * 20, p4 / 2, dur - 1 / p4 - rfat2 * 20, p4 / 8 / dur)

  flt1:a = reson(a1, afq1 * 2 + lfq1, kbw * (p4 / 20), 2) // kbw/4
  flt2:a = reson(a2, afq2 * 2 + lfq1, kbw * (p4 / 40), 2) // kbw/8

  bw1:k = oscil:k(1, p4 / 9.6, 1)
  bw1 = (bw1 + 1) / 2
  bw1 = bw1 * p4 * p6 * p7
  bw2:k = oscil:k(1, p4 / 10.4, 1)
  bw2 = (bw2 + 1) / 2
  bw2 = bw2 * p4 * p6 * p7

  // ;kenv1 linseg .001, idur/p4,1, 8*idur/p4, ..8,10*idur/p4,1,idur-idur/p4-8*idur/p4-10*idur/p4, .001
  // ;kenv2 linseg .001, idur/p4,1, 12*idur/p4, ..6,8*idur/p4,1,idur-idur/p4-12*idur/p4-8*idur/p4, .001

  env22:k = linseg:k(0, iat * 1.6, 0.1, rel1, 1, dur - iat * 1.6 - rel1, 0)
  env1:k = oscil:k(1, 1 / dur, 1)
  env2:k = oscil:k(env22, 1 / dur, 1, 0.25)
  lfq3:k = randh:k(afq2 * p7, dur * p6)
  lfq4:k = randh:k(afq2 * p7 * env22, dur * p6)
  flt3:a = reson(a1 * env1, afq1 * 4 * p7 + lfq3, bw1, 2)
  flt4:a = reson(a2 * env2, afq2 * 4 * p7 + lfq4, bw2, 2)

  left:a = flt1
  right:a = flt2
  fin:a = flt1 + flt2
  stip1:a = flt3
  stip2:a = flt4

  lp1:k = expseg:k(p4 * 3, 7 * dur / p4, p4 * 160, 6 * dur / p4, 160000 / p4, dur - 7 * dur / p4 - 6 * dur / p4, p4 * 180)
  lp2:k = expseg:k(p4 * 2.4, 8 * dur / p4, p4 * 180, 7 * dur / p4, 180000 / p4, dur - 8 * dur / p4 - 7 * dur / p4, p4 * 90)
  lp3:k = expseg:k(p4 * 2, 9 * dur / p4, p4 * 200, 8 * dur / p4, 200000 / p4, dur - 9 * dur / p4 - 8 * dur / p4, p4 * 45)

  lpf:a = butterlp(fin, lp1)
  lpf2:a = butterlp(left, lp2)
  lpf3:a = butterlp(right, lp3)

  hp1:k = expseg:k(32000 / p4, 4 * dur / p4, 16000 / p4, 8 * dur / p4, 24000 / p4, dur - 4 * dur / p4 - 8 * dur / p4, 36000 / p4)
  hp2:k = expseg:k(40000 / p4, 5 * dur / p4, 24000 / p4, 7 * dur / p4, 36000 / p4, dur - 5 * dur / p4 - 7 * dur / p4, 48000 / p4)
  hp3:k = expseg:k(48000 / p4, 6 * dur / p4, 32000 / p4, 6 * dur / p4, 48000 / p4, dur - 6 * dur / p4 - 6 * dur / p4, 64000 / p4)

  hpf:a = butterhp(lpf, hp1)
  hpf2:a = butterhp(lpf2, hp2)
  hpf3:a = butterhp(lpf3, hp3)

  bp1:k = oscil:k(1, p4 / 5.1, 1)
  bp1 = (bp1 + 1) / 2
  bp1 = bp1 * p4 * dur * p7
  bp2:k = oscil:k(1, p4 / 4.9, 1)
  bp2 = (bp2 + 1) / 2
  bp2 = bp2 * p4 * dur * p6

  ax1:k = expseg:k(p4 * 80, 12 * dur / p4, p4 * 60, 8 * dur / p4, 64000 / p4, dur - 12 * dur / p4 - 8 * dur / p4, p4 * 200)

  bpf1:a = butterbp(left, ax1, bp1)

  ax2:k = expseg:k(p4 * 60, 8 * dur / p4, p4 * 40, 8 * dur / p4, 56000 / p4, dur - 8 * dur / p4 - 8 * dur / p4, p4 * 100)

  bpf2:a = butterbp(right, ax2, bp2)

  outs (hpf2 + stip2 + bpf2) / 45511, (hpf3 + stip1 * 0.8 + bpf1) / 45511

endin

// ;--------- B - T O M ---5

instr 15                                           // B-tom_5

  dur:i = p3
  amp:i = ampdb(p4) * 1.1

  fq1:i = cpspch(p5) * 5
  fq2:i = cpspch(p5) * 7
  if1:i = 1
  if2:i = 1
  fmindex:i = p6                                   // 1.0 - 3.0
  imax:i = p4 / 6 * fmindex

  i1f1:i = fq1 * (p4 / 60)
  i1f2:i = fq1 * (60 / p4)
  fat1:i = 0.4 / p4
  fat2:i = 0.8 / p4
  dec1:i = 1.6 / p4
  dec2:i = dur - fat1 - fat2 - dec1

  i2f1:i = fq2 * (p4 / 60)
  i2f2:i = fq2 * (60 / p4)

  iat:i = 0.8 / p4
  rel1:i = 0.8 / p4
  rel2:i = dur - iat - rel1

  env:k = linseg:k(0, iat, amp, rel1, amp * 0.2, rel2, 0)

  kmax:k = expon:k(imax * 0.8, dur, imax * 1.6)

  if (p7 == 1) kgoto rand1
  if (p7 >= 1.5) kgoto rand2
  if (p7 <= 0.5) kgoto short

rand1:
  krand1:k = randi:k(imax * (p6 / 8), p4 / 10)     // 8
  kmax = kmax - krand1

  kgoto cont
rand2:
  krand2:k = randi:k(imax * (p6 / 10), p4 / 6)     // 12
  kmax = kmax + krand2
  kgoto cont
short:
  // kf1 expseg ifq1,ifat1,i1f1,ifat2,i1f2,idec1,ifq1, idec2,ifq1*1.8
  kgoto cont

cont:
  kf2:k = expseg:k(fq2 + 0.0001, fat1, i2f1, fat2, i2f2, dec1, fq2 * p3 * p6, dec2, fq2 / p3 / p6)
  dyn:a = oscil:a(kf2 * kmax, 1 / dur, 52)
  mod:a = oscil:a(dyn, fq2, if2)

  kf1:k = expseg:k(fq1 + 0.0001, fat1, i1f1, fat2, i1f2, dec1, fq1 * p3 * p6, dec2, fq1 / p3 / p6)

  a1:a = oscil:a(env, kf1 + mod, if1)

  i1rf1:i = fq1 * (60 / p4)
  i1rf2:i = fq1 * (p4 / 60)
  i1rf3:i = fq1 * (70 / p4)
  i2rf1:i = fq2 * (60 / p4)
  i2rf2:i = fq2 * (p4 / 60) * p3 * p6
  i2rf3:i = fq2 * (70 / p4) * p3 * p6
  rfat1:i = p4 / 4000
  rfat2:i = p4 / 2000
  rdec1:i = p4 / 1000
  rdec2:i = dur - rfat1 - rfat2 - rdec1

  afq1:k = expseg:k(i1rf1, rfat1, fq1, rfat2, i1rf2, rdec1, i1rf3, rdec2, fq1 / p3 / p6)
  afq2:k = expseg:k(i2rf1, rfat1, fq2, rfat2, i2rf2, rdec1, i2rf3, rdec2, fq2 / p3 / p6)
  fam:k = expseg:k(1, rfat1, p4 / 4, rfat2, p4 / 8, dur - rfat1 - rfat2, p4 / 16)
  fen:k = expseg:k(p4, rfat1, p4 / 4, rfat2, p4 / 2, dur - rfat1 - rfat2, p4)
  kfq:k = oscil:k(fam, fen, 1)

  ibw:i = p4 * 4 * p7 / p6
  kbw:k = expseg:k(ibw / 20, rfat1, ibw, rfat2, ibw / 1.4, rdec1, ibw / 2, rdec2, ibw / 8)
  renv:k = linseg:k(0, iat, 1, rel1, 0.2, rel2 * 0.9, 0, rel2 * 0.1, 0)

  flt1:a = reson(a1 * renv, afq1 + kfq, kbw / 1, 2)
  flt2:a = reson(a1 * renv, afq2 + kfq, kbw / 1, 2)

  a2:a = rand:a(amp)
  ibw2:i = p4 * p7 / p6
  kbw2:k = expseg:k(ibw / 20, rfat1, ibw, rfat2, ibw / 1.4, rdec1, ibw / 2, rdec2, ibw / 8)
  flt3:a = reson(a2, afq1 * 60 / p4 / p7, kbw2, 2)
  flt4:a = reson(a2, afq2 * 60 / p4 / p7, kbw2, 2)
  renv2:k = linseg:k(0, iat, 1, rel1, 0.02, rel2 * 0.1, 0, rel2 * 0.9, 0)
  flt3 = flt3 * renv * p4 / 80 * p6
  flt4 = flt4 * renv * p4 / 80 * p6

  kpan:k = expseg:k(0.01, dur / 2, 0.2 * p6, dur / 2, 0.1)
  bal:k = randi:k(kpan, p4 / 12)
  bal = oscil:k(bal, 1 / dur, 1)
  bal = 0.5 + bal

  left:a = (flt1 + flt2) * bal
  right:a = (flt2 + flt1) * (1 - bal)

  outs left / 45511, right / 45511
endin
</CsInstruments>
<CsScore>
// SHAMANTRA  Short version

// by Vladimir Volkov

t 0 112

i 2 0 6 60 5.03 1 0 0  // Timp_4

i 1 0   1.5 80 5.03 1     0 0  // Timp_2
i 1 1.5 1   75 5.03 1.016 0 0
i 1 2.5 .5  73 5.03 1.032 0 0
i 1 3   2   78 5.03 1.049 0 0
i 1 5   1   0  5.03 1.049 0 0

s

t 0 112

// >>>>>>> outline score section - timp_1.prj <<<<<<<

i 1 0    1.5  79    5.03 1     0 0
i 1 1.5  1    75    5.03 1.016 0 0
i 1 2.5  .5   73    5.03 1.032 0 0
i 1 3    1.5  78    5.03 1.049 0 0
i 1 4.5  1    74    5.03 1.066 0 0
i 1 5.5  .5   76    5.03 1.083 0 0
i 1 6    1    81    5.03 1.1   0 0
i 1 7    .6   72    5.03 1.118 0 0
i 1 7.5  .5   71    5.03 1.135 0 0
i 1 8    1.5  82    5.03 1.154 0 0
i 1 9.5  .5   79    5.03 1.172 0 0
i 1 10.5 .5   73    5.03 1.191 0 0
i 1 11   .8   75    5.03 1.21  0 0
i 1 11.5 2    78    5.03 1.229 0 0
i 1 13.5 .6   72    5.03 1.249 0 0
i 1 14   1.52 80.2  5.03 1.269 0 0
i 1 14.5 1.02 75.2  5.03 1.289 0 0
i 1 15.5 .51  73.2  5.03 1.31  0 0
i 1 16   1.52 78.2  5.03 1.331 0 0
i 1 17.5 1.02 74.2  5.03 1.352 0 0
i 1 19   .51  76.2  5.03 1.374 0 0
i 1 19.5 1.02 81.2  5.03 1.396 0 0
i 1 20   .61  72.2  5.03 1.418 0 0
i 1 20   .51  71.2  5.03 1.441 0 0
i 1 20.5 1.52 82.2  5.03 1.464 0 0
i 1 21.5 .51  79.2  5.03 1.487 0 0
i 1 22.5 .51  73.2  5.03 1.511 0 0
i 1 24.5 .81  75.2  5.03 1.535 0 0
i 1 25   2.03 78.2  5.03 1.56  0 0
i 1 26   .61  72.2  5.03 1.585 0 0
i 1 26.5 1.55 80.26 5.03 1.61  0 0
i 1 27   1.03 75.26 5.03 1.636 0 0
i 1 27.5 .52  73.26 5.03 1.662 0 0
i 1 29   1.55 78.26 5.03 1.689 0 0
i 1 31   1.03 74.26 5.03 1.716 0 0
i 1 31.5 .52  76.26 5.03 1.743 0 0
i 1 33   1.03 81.26 5.03 1.771 0 0
i 1 34   .62  72.26 5.03 1.799 0 0
i 1 34   .52  71.26 5.03 1.828 0 0
i 1 34.5 1.55 82.26 5.03 1.857 0 0
i 1 35.5 .52  79.26 5.03 1.887 0 0
i 1 36.5 .52  73.26 5.03 1.917 0 0
i 1 37.5 .83  75.26 5.03 1.948 0 0
i 1 38   2.06 78.26 5.03 1.979 0 0
i 1 38.5 .62  72.26 5.03 2.011 0 0
i 1 40   1.57 80.46 5.03 2.043 0 0
i 1 41   1.05 75.46 5.03 2.075 0 0
i 1 41.5 .52  73.46 5.03 2.109 0 0
i 1 43   1.57 78.46 5.03 2.142 0 0
i 1 44.5 1.05 74.46 5.03 2.177 0 0
i 1 45   .52  76.46 5.03 2.212 0 0
i 1 46   1.05 81.46 5.03 2.247 0 0
i 1 46.5 .63  72.46 5.03 2.283 0 0
i 1 47   .52  71.46 5.03 2.319 0 0
i 1 48   1.57 82.46 5.03 2.357 0 0
i 1 48.5 .52  79.46 5.03 2.394 0 0
i 1 48.5 .52  73.46 5.03 2.433 0 0
i 1 50.5 .84  75.46 5.03 2.471 0 0
i 1 52   2.1  78.46 5.03 2.511 0 0

i 3 52 12 60 5.03 1 0 0  // Timp_5

i 1 52.5 .63  72.46 5.03 2.551 0 0
i 1 53.5 1.6  80.52 5.03 2.592 0 0
i 1 54.5 1.07 75.52 5.03 2.633 0 0
i 1 55   .53  73.52 5.03 2.676 0 0
i 1 56.5 1.6  78.52 5.03 2.718 0 0
i 1 57   1.07 74.52 5.03 2.762 0 0
i 1 57.5 .53  76.52 5.03 2.806 0 0
i 1 58   1.07 81.52 5.03 2.851 0 0
i 1 58.5 .64  72.52 5.03 2.897 0 0
i 1 59   .53  71.52 5.03 2.943 0 0
i 1 60.5 1.6  82.52 5.03 2.99  0 0
i 1 61   .53  79.52 5.03 3.038 0 0
i 1 62   .53  73.52 5.03 3.086 0 0
i 1 63.5 .85  75.52 5.03 3.136 0 0

i 3 64 16 62 5.03 1 0 0  // Timp_5

i 1 65.5 2.13 78.52 5.03 3.186 0 0
i 1 65.5 .64  72.52 5.03 3.237 0 0
i 1 66.5 1.62 80.72 5.03 3.289 0 0
i 1 68   1.08 75.72 5.03 3.341 0 0
i 1 68.5 .54  73.72 5.03 3.395 0 0
i 1 70   1.62 78.72 5.03 3.449 0 0
i 1 70   1.08 74.72 5.03 3.504 0 0
i 1 70.5 .54  76.72 5.03 3.56  0 0
i 1 71   1.08 81.72 5.03 3.617 0 0
i 1 71.5 .65  72.72 5.03 3.675 0 0
i 1 72.5 .54  71.72 5.03 3.734 0 0
i 1 74   1.62 82.72 5.03 3.794 0 0
i 1 74.5 .54  79.72 5.03 3.855 0 0
i 1 75   .54  73.72 5.03 3.916 0 0
i 1 76   .87  75.72 5.03 3.979 0 0
i 1 78   2.17 78.72 5.03 4.043 0 0
i 1 78.5 .65  72.72 5.03 4.107 0 0
i 1 79.5 1.65 80.78 5.03 4.173 0 0
i 1 80   1.1  75.78 5.03 4.24  0 0

i 4 80 16 61 5.03 1 0 0  // Timp_6

i 1 80.5 .55  73.78 5.03 4.308 0 0
i 1 82   1.65 78.78 5.03 4.376 0 0
i 1 83   1.1  74.78 5.03 4.446 0 0
i 1 84   .55  76.78 5.03 4.518 0 0
i 1 84.5 1.1  81.78 5.03 4.59  0 0
i 1 85   .66  72.78 5.03 4.663 0 0
i 1 86   .55  71.78 5.03 4.738 0 0
i 1 86.5 1.65 82.78 5.03 4.814 0 0
i 1 88.5 .55  79.78 5.03 4.891 0 0
i 1 89.5 .55  73.78 5.03 4.969 0 0
i 1 90   .88  75.78 5.03 5.049 0 0
i 1 91.5 2.2  78.78 5.03 5.129 0 0
i 1 92   .66  72.78 5.03 5.211 0 0
i 1 92   1.68 80.98 5.03 5.295 0 0
i 1 92.5 1.12 75.98 5.03 5.379 0 0
i 1 93   .56  73.98 5.03 5.466 0 0
i 1 93.5 1.68 78.98 5.03 5.553 0 0
i 1 94   1.12 74.98 5.03 5.642 0 0
i 1 96   .56  76.98 5.03 5.732 0 0

i 4 96 20 64 5.03 .9 0 0  // Timp_6

i 1 97    1.12 81.98 5.03 5.824 0 0
i 1 98.5  .67  72.98 5.03 5.917 0 0
i 1 99    .56  71.98 5.03 6.012 0 0
i 1 100   1.68 82.98 5.03 6.108 0 0
i 1 101   .56  79.98 5.03 6.206 0 0
i 1 102   .56  73.98 5.03 6.305 0 0
i 1 103.5 .89  75.98 5.03 6.406 0 0
i 1 103.5 2.24 78.98 5.03 6.508 0 0
i 1 105   .67  72.98 5.03 6.612 0 0
i 1 105.5 1.7  81.04 5.03 6.718 0 0
i 1 107   1.14 76.04 5.03 6.826 0 0
i 1 107.5 .57  74.04 5.03 6.935 0 0
i 1 108   1.7  79.04 5.03 7.046 0 0
i 1 110   1.14 75.04 5.03 7.159 0 0
i 1 111   .57  77.04 5.03 7.273 0 0
i 1 111.5 2.5  82.04 5.03 7.389 0 0
i 1 112   .68  73.04 5.03 7.508 0 0

s

t 0 112

i 5 0  16 60 5.03 1   1  // Timp_7
i 5 16 20 65 5.03 1.5 1.2

// >>>>>>> outline score section - b-tom_1.prj <<<<<<<

i 11     0    1.5   80    5.03 1 1.5 0
i 11     1.5  .4    75    5.03 1 .4  0
i 11     2.5  .5    73    5.03 1 .5  0
i 11     3    1.5   78    5.03 1 1.5 0
i 11     4.5  1     74    5.03 1 1   0
i 11     5.5  .5    76    5.03 1 .5  0
i 11     6    1     81    5.03 1 1   0
i 11     7    .6    72    5.03 1 .6  0
i 11     7.5  .5    71    5.03 1 .5  0
i 11     8    1.5   82    5.03 1 1.5 0
i 11     9.5  .5    79    5.03 1 .5  0
i 11     10.5 .5    73    5.03 1 .5  0
i 11     11   .8    75    5.03 1 .8  0
i 11     11.5 2     81    5.03 1 2   0
i 11     13.5 .5    72    5.03 1 .5  0
i 11     14   1.5   80    5.03 1 1.5 0
i 11     15   .4    75.12 5.03 1 .4  0
i 11     15.5 .5    73.24 5.03 1 .5  0
i 11     16.5 1.5   78.35 5.03 1 1.5 0
i 11     18   1     74.47 5.03 1 1   0
i 11     18   .5    76.58 5.03 1 .5  0
i 1118.5 1    81.69 5.03  1    1 0
i 11     19   .6    72.8  5.03 1 .6  0
i 11     19.5 .5    71.91 5.03 1 .5  0
i 11     20.5 1.5   83.01 5.03 1 1.5 0
i 11     21.5 .5    80.11 5.03 1 .5  0
i 11     22   .5    74.21 5.03 1 .5  0
i 11     23.5 .8    76.3  5.03 1 .8  0

i 21 31.5 6  66 5.03 1.0 1   2  // FM_1
i 21 +    8  68 5.03 1.2 1.2 2
i 21 +    10 70 5.03 1.4 1.4 2

i 11 25.5 2   82.39 5.03 1 2   0
i 11 26   .5  73.47 5.03 1 .5  0
i 11 26.5 1.5 81.55 5.03 1 1.5 0
i 11 28.5 .4  76.62 5.03 1 .4  0
i 11 29   .5  74.68 5.03 1 .5  0
i 11 29.5 1.5 79.75 5.03 1 1.5 0
i 11 30.5 1   75.8  5.03 1 1   0
i 11 31   .5  77.85 5.03 1 .5  0
i 11 32   1   82.89 5.03 1 1   0
i 11 32.5 .6  73.93 5.03 1 .6  0
i 11 33   .5  72.95 5.03 1 .5  0
i 11 34.5 1.5 83.98 5.03 1 1.5 0
i 11 35   .5  80.99 5.03 1 .5  0
i 11 36   .5  75    5.03 1 .5  0
i 11 37.5 .8  77    5.03 1 .8  0
i 11 37.5 2   82.99 5.03 1 2   0
i 11 38   .5  73.98 5.03 1 .5  0
i 11 39.5 1.5 81.96 5.03 1 1.5 0
i 11 40.5 .4  76.94 5.03 1 .4  0
i 11 41   .5  74.9  5.03 1 .5  0
i 11 42.5 1.5 79.86 5.03 1 1.5 0
i 11 43   1   75.82 5.03 1 1   0
i 11 44.5 .5  77.76 5.03 1 .5  0
i 11 45.5 1   82.7  5.03 1 1   0
i 11 47   .6  73.64 5.03 1 .6  0
i 11 47.5 .5  72.57 5.03 1 .5  0
i 11 48   1.5 83.49 5.03 1 1.5 0
i 11 48   .5  80.41 5.03 1 .5  0
i 11 48.5 .5  74.33 5.03 1 .5  0
i 11 49.5 .8  76.24 5.03 1 .8  0
i 11 50   2   82.14 5.03 1 2   0
i 11 50.5 .5  73.04 5.03 1 .5  0
i 11 51.5 1.5 80.94 5.03 1 1.5 0
i 11 53   .4  75.84 5.03 1 .4  0
i 11 53.5 .5  73.73 5.03 1 .5  0
i 11 55.5 1.5 78.62 5.03 1 1.5 0

s

t 0 112

i 6 0  6  60 5.03 1   1  // Timp_92
i 6 6  8  62 5.03 1.5 1.2
i 6 14 10 64 5.03 2   1.4

i 6 24 7  62 5.03 1   1.4
i 6 31 10 64 5.03 1.5 1.6
i 6 41 12 66 5.03 2   2

i 7 39 6  63 5.03 1   1  // Timp_93
i 7 45 10 65 5.03 1.5 1.2

// >>>>>>> outline score section - b-tom_21.prj <<<<<<<
i 12 0     1.5 80    5.03 1 1.5 0
i 12 1.5   .4  75    5.03 1 .4  0
i 12 2.5   .5  73    5.03 1 .5  0
i 12 3     1.5 78    5.03 1 1.5 0
i 12 4.5   1   74    5.03 1 1   0
i 12 5.5   .5  76    5.03 1 .5  0
i 12 6     1   81    5.03 1 1   0
i 12 7     .6  72    5.03 1 .6  0
i 12 7.5   .5  71    5.03 1 .5  0
i 12 8     1.5 82    5.03 1 1.5 0
i 12 9.5   .5  79    5.03 1 .5  0
i 12 10.5  .3  75    5.03 1 .3  0
i 12 10.75 .3  69    5.03 1 .3  0
i 12 11    .5  77    5.03 1 .5  0
i 12 11.5  2.5 83    5.03 1 2.5 0
i 12 14    1.5 80    5.03 1 1.5 0
i 12 15.5  .4  74.69 5.03 1 .4  0
i 12 15.75 .5  72.38 5.03 1 .5  0
i 12 16.75 1.5 77.09 5.03 1 1.5 0
i 12 17.75 1   72.82 5.03 1 1   0
i 12 18.25 .5  74.59 5.03 1 .5  0
i 12 19.75 1   79.38 5.03 1 1   0
i 12 19.75 .6  70.22 5.03 1 .6  0
i 12 20.25 .5  69.1  5.03 1 .5  0
i 12 21.25 1.5 80.02 5.03 1 1.5 0
i 12 21.75 .5  77    5.03 1 .5  0
i 12 22.75 .3  73.02 5.03 1 .3  0
i 12 25.25 .3  67.1  5.03 1 .3  0
i 12 25.75 .5  75.22 5.03 1 .5  0
i 12 26    2.5 81.38 5.03 1 2.5 0
i 12 26.5  1.5 78.59 5.03 1 1.5 0
i 12 27.5  .4  73.83 5.03 1 .4  0
i 12 27.5  .5  72.09 5.03 1 .5  0
i 12 28.5  1.5 77.38 5.03 1 1.5 0
i 12 31    1   73.69 5.03 1 1   0
i 12 31.5  .5  76    5.03 1 .5  0
i 12 32    1   81.31 5.03 1 1   0
i 12 32.5  .6  72.62 5.03 1 .6  0
i 12 33.5  .5  71.91 5.03 1 .5  0
i 12 34.5  1.5 83.18 5.03 1 1.5 0
i 12 35    .5  80.42 5.03 1 .5  0
i 12 35.25 .3  76.62 5.03 1 .3  0
i 12 36.75 .3  70.78 5.03 1 .3  0
i 12 38.25 .5  78.9  5.03 1 .5  0
i 12 38.5  2.5 84.98 5.03 1 2.5 0
i 12 39    1.5 82    5.03 1 1.5 0
i 12 41.5  .4  76.98 5.03 1 .4  0
i 12 42.5  .5  74.9  5.03 1 .5  0
i 12 42.75 1.5 79.78 5.03 1 1.5 0
i 12 43.25 1   75.62 5.03 1 1   0
i 12 44.75 .5  77.41 5.03 1 .5  0
i 12 44.75 1   82.17 5.03 1 1   0
i 12 46.25 .6  72.91 5.03 1 .6  0
i 12 46.5  .5  71.62 5.03 1 .5  0
i 12 47    1.5 82.31 5.03 1 1.5 0
i 12 47.5  .5  79    5.03 1 .5  0
i 12 48.5  .3  74.68 5.03 1 .3  0
i 12 49    .3  68.38 5.03 1 .3  0
i 12 50.5  .5  76.09 5.03 1 .5  0
i 12 51.5  2.5 81.82 5.03 1 2.5 0
i 12 52    1.5 78.58 5.03 1 1.5 0
i 12 52    .4  73.38 5.03 1 .4  0
i 12 53    .5  71.22 5.03 1 .5  0
i 12 53.5  1.5 76.1  5.03 1 1.5 0

s

t 0 112

i 6 2  6  64 5.03 2 1.4  // Timp_92
i 6 8  8  66 5.03 3 1.6
i 6 16 10 68 5.03 4 1.8

i 7 0  10 68 5.03 2 1.4  // Timp_93
i 7 10 16 70 5.03 3 1.6

i 22 22.5 6  70 5.03 1.0 1
i 22 +    8  72 5.03 1.2 1.2
i 22 +    10 75 5.03 1.4 1.4

// >>>>>>> outline score section - b-tom_31.prj <<<<<<<

i 13 0     1.5 80    5.03 1 1.5 0
i 13 1.5   .4  75    5.03 1 .4  0
i 13 2.5   .5  73    5.03 1 .5  0
i 13 3     1.5 78    5.03 1 1.5 0
i 13 4.5   1   74    5.03 1 1   0
i 13 5.5   .5  76    5.03 1 .5  0
i 13 6     1   81    5.03 1 1   0
i 13 7     .3  72    5.03 1 .3  0
i 13 7.5   .5  70    5.03 1 .5  0
i 13 8     1.5 79    5.03 1 1.5 0
i 13 8.5   .2  70    5.03 1 .2  0
i 13 8.75  .25 66    5.03 1 .25 0
i 13 9     .3  74    5.03 1 .3  0
i 13 9.25  .4  71    5.03 1 .4  0
i 13 9.5   2.5 83    5.03 1 2.5 0
i 13 12    1.5 80    5.03 1 1.5 0
i 13 14.5  .4  75.16 5.03 1 .4  0
i 13 15    .5  73.31 5.03 1 .5  0
i 13 16    1.5 78.47 5.03 1 1.5 0
i 13 16.25 1   74.62 5.03 1 1   0
i 13 16.75 .5  76.77 5.03 1 .5  0
i 13 17.25 1   81.91 5.03 1 1   0
i 13 17.75 .3  73.05 5.03 1 .3  0
i 13 18    .5  71.18 5.03 1 .5  0
i 13 18.25 1.5 80.3  5.03 1 1.5 0
i 13 19.25 .2  71.41 5.03 1 .2  0
i 13 19.75 .25 67.52 5.03 1 .25 0
i 13 20    .3  75.62 5.03 1 .3  0
i 13 21.5  .4  72.71 5.03 1 .4  0
i 13 21.5  2.5 84.78 5.03 1 2.5 0
i 13 22.5  1.5 81.85 5.03 1 1.5 0
i 13 22.75 .4  76.9  5.03 1 .4  0
i 13 23    .5  74.94 5.03 1 .5  0
i 13 23.5  1.5 79.98 5.03 1 1.5 0
i 13 24.5  1   75.99 5.03 1 1   0
i 13 25    .5  78    5.03 1 .5  0
i 13 25.25 1   82.99 5.03 1 1   0
i 13 26.75 .3  73.98 5.03 1 .3  0
i 13 27.25 .5  71.94 5.03 1 .5  0
i 13 27.25 1.5 80.9  5.03 1 1.5 0
i 13 27.75 .2  71.85 5.03 1 .2  0
i 13 29.25 .25 67.78 5.03 1 .25 0
i 13 29.5  .3  75.7  5.03 1 .3  0
i 13 30.5  .4  72.62 5.03 1 .4  0
i 13 31.5  2.5 84.52 5.03 1 2.5 0
i 13 32    1.5 81.41 5.03 1 1.5 0
i 13 33    .4  76.3  5.03 1 .4  0
i 13 33.25 .5  74.17 5.03 1 .5  0
i 13 33.75 1.5 79.04 5.03 1 1.5 0
i 13 36.25 1   74.91 5.03 1 1   0
i 13 37.75 .5  76.76 5.03 1 .5  0
i 13 38.25 1   81.62 5.03 1 1   0
i 13 38.5  .3  72.47 5.03 1 .3  0
i 13 39    .5  70.31 5.03 1 .5  0
i 13 39.5  1.5 79.16 5.03 1 1.5 0
i 13 41    .2  70    5.03 1 .2  0
i 13 41.25 .25 65.84 5.03 1 .25 0
i 13 41.75 .3  73.69 5.03 1 .3  0
i 13 42.75 .4  70.53 5.03 1 .4  0
i 13 42.75 2.5 82.38 5.03 1 2.5 0
i 13 43.75 1.5 79.23 5.03 1 1.5 0
i 13 44.25 .4  74.09 5.03 1 .4  0
i 13 44.75 .5  71.95 5.03 1 .5  0
i 13 46.25 1.5 76.82 5.03 1 1.5 0

s

t 0 112

i 8 0  10 70 5.03 1 1.2  // Timp_10
i 8 10 12 72 5.03 2 1.6
i 8 22 14 73 5.03 3 1.8
i 8 36 12 75 5.03 4 2.0

// >>>>>>> outline score section - b-tom_4.prj <<<<<<<

i 14 0     1.5 80 5.03 1   1.5 0
i 14 1.5   .4  74 5.03 1.9 .4  0
i 14 2.5   .3  71 5.03 1.1 .3  0
i 14 3     1   76 5.03 .9  1   0
i 14 4.5   .6  73 5.03 2.1 .6  0
i 14 5.5   .5  75 5.03 1.9 .5  0
i 14 6     1   78 5.03 1.4 1   0
i 14 7     .3  72 5.03 1.9 .3  0
i 14 7.5   .5  70 5.03 1.6 .5  0
i 14 8     1.5 79 5.03 1.1 1.5 0
i 14 8.5   .2  70 5.03 1.1 .2  0
i 14 8.75  .25 66 5.03 1   .25 0
i 14 9     .3  74 5.03 .9  .3  0
i 14 9.25  .4  71 5.03 1.1 .4  0
i 14 9.5   2.5 81 5.03 .9  2.5 0
i 14 12    1.5 80 5.03 1.7 1.5 0
i 14 13.5  .4  74 5.03 .9  .4  0
i 14 14.5  .3  71 5.03 1.2 .3  0
i 14 15    1   76 5.03 1.8 1   0
i 14 16.5  .6  73 5.03 1.4 .6  0
i 14 17.5  .5  75 5.03 1.3 .5  0
i 14 18    1   78 5.03 2.1 1   0
i 14 19    .3  72 5.03 1.2 .3  0
i 14 19.5  .5  70 5.03 1.9 .5  0
i 14 20    1.5 79 5.03 1.7 1.5 0
i 14 20.5  .2  70 5.03 2.1 .2  0
i 14 20.75 .25 66 5.03 .9  .25 0
i 14 21    .3  74 5.03 1.9 .3  0
i 14 21.25 .4  71 5.03 1.7 .4  0
i 14 21.5  2.5 81 5.03 .9  2.5 0
i 14 24    1.5 80 5.03 1.6 1.5 0
i 14 25.5  .4  74 5.03 1.5 .4  0
i 14 26.5  .3  71 5.03 1.3 .3  0
i 14 27    1   76 5.03 1.3 1   0
i 14 28.5  .6  73 5.03 1.9 .6  0
i 14 29.5  .5  75 5.03 1.7 .5  0
i 14 30    1   78 5.03 1.2 1   0
i 14 31    .3  72 5.03 2   .3  0
i 14 31.5  .5  70 5.03 1.8 .5  0
i 14 32    1.5 79 5.03 1   1.5 0
i 14 32.5  .2  70 5.03 1.4 .2  0
i 14 32.75 .25 66 5.03 2.1 .25 0
i 14 33    .3  74 5.03 1.9 .3  0
i 14 33.25 .4  71 5.03 1.3 .4  0
i 14 33.5  2.5 81 5.03 1.5 2.5 0
i 14 36    1.5 80 5.03 2.1 1.5 0
i 14 37.5  .4  74 5.03 1.7 .4  0
i 14 38.5  .3  71 5.03 1   .3  0
i 14 39    1   76 5.03 1.4 1   0
i 14 40.5  .6  73 5.03 1.4 .6  0
i 14 41.5  .5  75 5.03 1.1 .5  0
i 14 42    1   78 5.03 1.8 1   0
i 14 43    .3  72 5.03 2.1 .3  0
i 14 43.5  .5  70 5.03 .9  .5  0
i 14 44    1.5 79 5.03 1.5 1.5 0
i 14 44.5  .2  70 5.03 1.5 .2  0
i 14 44.75 .25 66 5.03 1   .25 0
i 14 45    .3  74 5.03 1.7 .3  0
i 14 45.25 .4  71 5.03 1.1 .4  0
i 14 45.5  2.5 81 5.03 1.7 2.5 0

s

t 0 112

i 23 0 4 72 5.03 1.0 1   .1  // FM_3
i 23 4 6 73 5.03 1.0 1.1 .9

i 23 10 4 72 5.03 1.0 1   .1
i 23 14 6 73 5.03 1.1 1.2 .9
i 23 20 8 76 5.03 1.3 1.4 1

i 23 28 4  72 5.03 1.0 1   .1
i 23 32 6  73 5.03 1.2 1.2 .9
i 23 38 10 76 5.03 1.4 1.4 1

i 23 18 6  73 6.03 2 1  // FM_3a
i 23 22 8  75 6.03 3 1.2
i 23 28 10 76 6.03 4 1.4

i 23 30 6  73 7.03 1 1  // FM_3b
i 23 34 8  75 8.03 2 1.2
i 23 38 10 78 7.03 3 1.5

// >>>>>>> outline score section - b-tom_4.prj <<<<<<<

i 14 0     1.5 80 5.03 1   1.5 0
i 14 1.5   .4  74 5.03 1.9 .4  0
i 14 2.5   .3  71 5.03 1.1 .3  0
i 14 3     1   76 5.03 .9  1   0
i 14 4.5   .6  73 5.03 2.1 .6  0
i 14 5.5   .5  75 5.03 1.9 .5  0
i 14 6     1   78 5.03 1.4 1   0
i 14 7     .3  72 5.03 1.9 .3  0
i 14 7.5   .5  70 5.03 1.6 .5  0
i 14 8     1.5 79 5.03 1.1 1.5 0
i 14 8.5   .2  70 5.03 1.1 .2  0
i 14 8.75  .25 66 5.03 1   .25 0
i 14 9     .3  74 5.03 .9  .3  0
i 14 9.25  .4  71 5.03 1.1 .4  0
i 14 9.5   2.5 81 5.03 .9  2.5 0
i 14 12    1.5 80 5.03 1.7 1.5 0
i 14 13.5  .4  74 5.03 .9  .4  0
i 14 14.5  .3  71 5.03 1.2 .3  0
i 14 15    1   76 5.03 1.8 1   0
i 14 16.5  .6  73 5.03 1.4 .6  0
i 14 17.5  .5  75 5.03 1.3 .5  0
i 14 18    1   78 5.03 2.1 1   0
i 14 19    .3  72 5.03 1.2 .3  0
i 14 19.5  .5  70 5.03 1.9 .5  0
i 14 20    1.5 79 5.03 1.7 1.5 0
i 14 20.5  .2  70 5.03 2.1 .2  0
i 14 20.75 .25 66 5.03 .9  .25 0
i 14 21    .3  74 5.03 1.9 .3  0
i 14 21.25 .4  71 5.03 1.7 .4  0
i 14 21.5  2.5 81 5.03 .9  2.5 0
i 14 24    1.5 80 5.03 1.6 1.5 0
i 14 25.5  .4  74 5.03 1.5 .4  0
i 14 26.5  .3  71 5.03 1.3 .3  0
i 14 27    1   76 5.03 1.3 1   0
i 14 28.5  .6  73 5.03 1.9 .6  0
i 14 29.5  .5  75 5.03 1.7 .5  0
i 14 30    1   78 5.03 1.2 1   0
i 14 31    .3  72 5.03 2   .3  0
i 14 31.5  .5  70 5.03 1.8 .5  0
i 14 32    1.5 79 5.03 1   1.5 0
i 14 32.5  .2  70 5.03 1.4 .2  0
i 14 32.75 .25 66 5.03 2.1 .25 0
i 14 33    .3  74 5.03 1.9 .3  0
i 14 33.25 .4  71 5.03 1.3 .4  0
i 14 33.5  2.5 81 5.03 1.5 2.5 0
i 14 36    1.5 80 5.03 2.1 1.5 0
i 14 37.5  .4  74 5.03 1.7 .4  0
i 14 38.5  .3  71 5.03 1   .3  0
i 14 39    1   76 5.03 1.4 1   0
i 14 40.5  .6  73 5.03 1.4 .6  0
i 14 41.5  .5  75 5.03 1.1 .5  0
i 14 42    1   78 5.03 1.8 1   0
i 14 43    .3  72 5.03 2.1 .3  0
i 14 43.5  .5  70 5.03 .9  .5  0
i 14 44    1.5 79 5.03 1.5 1.5 0
i 14 44.5  .2  70 5.03 1.5 .2  0
i 14 44.75 .25 66 5.03 1   .25 0
i 14 45    .3  74 5.03 1.7 .3  0
i 14 45.25 .4  71 5.03 1.1 .4  0
i 14 45.5  2.5 81 5.03 1.7 2.5 0

s

t 0 112

i 9 0  10 72 5.03 1.5 1.2 1  // Timp_11
i 9 10 12 73 5.03 2   1.4 1
i 9 22 14 78 5.03 2.5 1.6 2

i 9 32 16 78 5.03 2.5 1.8 2

// >>>>>>> outline score section - b-tom_4.prj <<<<<<<

i 14 0     1.5 80 5.03 1   1.5 0
i 14 1.5   .4  74 5.03 1.9 .4  0
i 14 2.5   .3  71 5.03 1.1 .3  0
i 14 3     1   76 5.03 .9  1   0
i 14 4.5   .6  73 5.03 2.1 .6  0
i 14 5.5   .5  75 5.03 1.9 .5  0
i 14 6     1   78 5.03 1.4 1   0
i 14 7     .3  72 5.03 1.9 .3  0
i 14 7.5   .5  70 5.03 1.6 .5  0
i 14 8     1.5 79 5.03 1.1 1.5 0
i 14 8.5   .2  70 5.03 1.1 .2  0
i 14 8.75  .25 66 5.03 1   .25 0
i 14 9     .3  74 5.03 .9  .3  0
i 14 9.25  .4  71 5.03 1.1 .4  0
i 14 9.5   2.5 81 5.03 .9  2.5 0
i 14 12    1.5 80 5.03 1.7 1.5 0
i 14 13.5  .4  74 5.03 .9  .4  0
i 14 14.5  .3  71 5.03 1.2 .3  0
i 14 15    1   76 5.03 1.8 1   0
i 14 16.5  .6  73 5.03 1.4 .6  0
i 14 17.5  .5  75 5.03 1.3 .5  0
i 14 18    1   78 5.03 2.1 1   0
i 14 19    .3  72 5.03 1.2 .3  0
i 14 19.5  .5  70 5.03 1.9 .5  0
i 14 20    1.5 79 5.03 1.7 1.5 0
i 14 20.5  .2  70 5.03 2.1 .2  0
i 14 20.75 .25 66 5.03 .9  .25 0
i 14 21    .3  74 5.03 1.9 .3  0
i 14 21.25 .4  71 5.03 1.7 .4  0
i 14 21.5  2.5 81 5.03 .9  2.5 0
i 14 24    1.5 80 5.03 1.6 1.5 0
i 14 25.5  .4  74 5.03 1.5 .4  0
i 14 26.5  .3  71 5.03 1.3 .3  0
i 14 27    1   76 5.03 1.3 1   0
i 14 28.5  .6  73 5.03 1.9 .6  0
i 14 29.5  .5  75 5.03 1.7 .5  0
i 14 30    1   78 5.03 1.2 1   0
i 14 31    .3  72 5.03 2   .3  0
i 14 31.5  .5  70 5.03 1.8 .5  0
i 14 32    1.5 79 5.03 1   1.5 0
i 14 32.5  .2  70 5.03 1.4 .2  0
i 14 32.75 .25 66 5.03 2.1 .25 0
i 14 33    .3  74 5.03 1.9 .3  0
i 14 33.25 .4  71 5.03 1.3 .4  0
i 14 33.5  2.5 81 5.03 1.5 2.5 0
i 14 36    1.5 80 5.03 2.1 1.5 0
i 14 37.5  .4  74 5.03 1.7 .4  0
i 14 38.5  .3  71 5.03 1   .3  0
i 14 39    1   76 5.03 1.4 1   0
i 14 40.5  .6  73 5.03 1.4 .6  0
i 14 41.5  .5  75 5.03 1.1 .5  0
i 14 42    1   78 5.03 1.8 1   0
i 14 43    .3  72 5.03 2.1 .3  0
i 14 43.5  .5  70 5.03 .9  .5  0
i 14 44    1.5 79 5.03 1.5 1.5 0
i 14 44.5  .2  70 5.03 1.5 .2  0
i 14 44.75 .25 66 5.03 1   .25 0
i 14 45    .3  74 5.03 1.7 .3  0
i 14 45.25 .4  71 5.03 1.1 .4  0
i 14 45.5  2.5 81 5.03 1.7 2.5 0

// >>>>>>> outline score section - b-tom_5.prj <<<<<<<

i 15 .5    1.5 80 5.03 0   1.5 0
i 15 2     .4  74 5.03 1.7 .4  0
i 15 3     .3  71 5.03 1.3 .3  0
i 15 3.5   1   76 5.03 2.7 1   0
i 15 5     .6  73 5.03 1.1 .6  0
i 15 6     .5  75 5.03 2.4 .5  0
i 15 6.5   1   78 5.03 1.6 1   0
i 15 7.5   .3  72 5.03 2.3 .3  0
i 15 8     .5  70 5.03 2.5 .5  0
i 15 8.5   1.5 79 5.03 2.7 1.5 0
i 15 9     .2  70 5.03 1.1 .2  0
i 15 9.25  .25 66 5.03 1.3 .25 0
i 15 9.5   .3  74 5.03 1.6 .3  0
i 15 9.75  .4  71 5.03 2.4 .4  0
i 15 10    2.5 81 5.03 2.5 2.5 0
i 15 12.5  1.5 80 5.03 2.9 1.5 0
i 15 14    .4  74 5.03 2.3 .4  0
i 15 15    .3  71 5.03 2.3 .3  0
i 15 15.5  1   76 5.03 2.7 1   0
i 15 17    .6  73 5.03 1.7 .6  0
i 15 18    .5  75 5.03 3   .5  0
i 15 18.5  1   78 5.03 1.1 1   0
i 15 19.5  .3  72 5.03 2   .3  0
i 15 20    .5  70 5.03 1.2 .5  0
i 15 20.5  1.5 79 5.03 2   1.5 0
i 15 21    .2  70 5.03 1.2 .2  0
i 15 21.25 .25 66 5.03 1.2 .25 0
i 15 21.5  .3  74 5.03 2.4 .3  0
i 15 21.75 .4  71 5.03 2.9 .4  0
i 15 22    2.5 81 5.03 2.8 2.5 0
i 15 24.5  1.5 80 5.03 2.7 1.5 0
i 15 26    .4  74 5.03 3   .4  0
i 15 27    .3  71 5.03 2.9 .3  0
i 15 27.5  1   76 5.03 3   1   0
i 15 29    .6  73 5.03 2.9 .6  0
i 15 30    .5  75 5.03 2.3 .5  0
i 15 30.5  1   78 5.03 2.1 1   0
i 15 31.5  .3  72 5.03 1.6 .3  0
i 15 32    .5  70 5.03 1.8 .5  0
i 15 32.5  1.5 79 5.03 2.4 1.5 0
i 15 33    .2  70 5.03 2.7 .2  0
i 15 33.25 .25 66 5.03 1.3 .25 0
i 15 33.5  .3  74 5.03 1.9 .3  0
i 15 33.75 .4  71 5.03 2.9 .4  0
i 15 34    2.5 81 5.03 1.6 2.5 0
i 15 36.5  1.5 80 5.03 3   1.5 0
i 15 38    .4  74 5.03 3   .4  0
i 15 39    .3  71 5.03 2.1 .3  0
i 15 39.5  1   76 5.03 1.7 1   0
i 15 41    .6  73 5.03 2.5 .6  0
i 15 42    .5  75 5.03 1.1 .5  0
i 15 42.5  1   78 5.03 2.1 1   0
i 15 43.5  .3  72 5.03 2.8 .3  0
i 15 44    .5  70 5.03 2.2 .5  0
i 15 44.5  1.5 79 5.03 2.2 1.5 0
i 15 45    .2  70 5.03 1.4 .2  0
i 15 45.25 .25 66 5.03 2.7 .25 0
i 15 45.5  .3  74 5.03 1.4 .3  0
i 15 45.75 .4  71 5.03 2   .4  0
i 15 46    2.5 81 5.03 2.4 2.5 0

s

t 0 112

i 10 0  8  68 5.03 1.5 1
i 10 8  10 70 5.03 2   1.2
i 10 18 16 74 5.03 2.2 1.4

// >>>>>>> outline score section - b-tom_4.prj <<<<<<<

i 14 0     1.5 80 5.03 1   1.5 0
i 14 1.5   .4  74 5.03 1.9 .4  0
i 14 2.5   .3  71 5.03 1.1 .3  0
i 14 3     1   76 5.03 .9  1   0
i 14 4.5   .6  73 5.03 2.1 .6  0
i 14 5.5   .5  75 5.03 1.9 .5  0
i 14 6     1   78 5.03 1.4 1   0
i 14 7     .3  72 5.03 1.9 .3  0
i 14 7.5   .5  70 5.03 1.6 .5  0
i 14 8     1.5 79 5.03 1.1 1.5 0
i 14 8.5   .2  70 5.03 1.1 .2  0
i 14 8.75  .25 66 5.03 1   .25 0
i 14 9     .3  74 5.03 .9  .3  0
i 14 9.25  .4  71 5.03 1.1 .4  0
i 14 9.5   2.5 81 5.03 .9  2.5 0
i 14 12    1.5 80 5.03 1.7 1.5 0
i 14 13.5  .4  74 5.03 .9  .4  0
i 14 14.5  .3  71 5.03 1.2 .3  0
i 14 15    1   76 5.03 1.8 1   0
i 14 16.5  .6  73 5.03 1.4 .6  0
i 14 17.5  .5  75 5.03 1.3 .5  0
i 14 18    1   78 5.03 2.1 1   0
i 14 19    .3  72 5.03 1.2 .3  0
i 14 19.5  .5  70 5.03 1.9 .5  0
i 14 20    1.5 79 5.03 1.7 1.5 0
i 14 20.5  .2  70 5.03 2.1 .2  0
i 14 20.75 .25 66 5.03 .9  .25 0
i 14 21    .3  74 5.03 1.9 .3  0
i 14 21.25 .4  71 5.03 1.7 .4  0
i 14 21.5  2.5 81 5.03 .9  2.5 0
i 14 24    1.5 80 5.03 1.6 1.5 0
i 14 25.5  .4  74 5.03 1.5 .4  0
i 14 26.5  .3  71 5.03 1.3 .3  0
i 14 27    1   76 5.03 1.3 1   0
i 14 28.5  .6  73 5.03 1.9 .6  0
i 14 29.5  .5  75 5.03 1.7 .5  0
i 14 30    1   78 5.03 1.2 1   0
i 14 31    .3  72 5.03 2   .3  0
i 14 31.5  .5  70 5.03 1.8 .5  0
i 14 32    1.5 79 5.03 1   1.5 0
i 14 32.5  .2  70 5.03 1.4 .2  0
i 14 32.75 .25 66 5.03 2.1 .25 0
i 14 33    .3  74 5.03 1.9 .3  0
i 14 33.25 .4  71 5.03 1.3 .4  0
i 14 33.5  2.5 81 5.03 1.5 2.5 0
i 14 36    1.5 80 5.03 2.1 1.5 0
i 14 37.5  .4  74 5.03 1.7 .4  0
i 14 38.5  .3  71 5.03 1   .3  0
i 14 39    1   76 5.03 1.4 1   0
i 14 40.5  .6  73 5.03 1.4 .6  0
i 14 41.5  .5  75 5.03 1.1 .5  0
i 14 42    1   78 5.03 1.8 1   0
i 14 43    .3  72 5.03 2.1 .3  0
i 14 43.5  .5  70 5.03 .9  .5  0
i 14 44    1.5 79 5.03 1.5 1.5 0
i 14 44.5  .2  70 5.03 1.5 .2  0
i 14 44.75 .25 66 5.03 1   .25 0
i 14 45    .3  74 5.03 1.7 .3  0
i 14 45.25 .4  71 5.03 1.1 .4  0
i 14 45.5  2.5 81 5.03 1.7 2.5 0

s

t 0 112

i 2 0 6  0  5.03 1 0 0
i 2 6 30 70 5.03 1 0 0

e
</CsScore>
</CsoundSynthesizer>
