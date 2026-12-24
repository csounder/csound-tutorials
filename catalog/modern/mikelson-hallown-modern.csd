<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-hallown-modern.csd: A Csound Halloween
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, -7, 0, 256, 5000, 256, 2500, 256, 4000, 256, 0)
Tab3@global:i = ftgen(3, 0, 1024, -7, 800, 256, 5000, 256, 2000, 256, 800, 256, 1000)
Tab4@global:i = ftgen(4, 0, 1024, -7, 2000, 256, 1000, 256, 500, 256, 2000, 256, 1000)
Tab5@global:i = ftgen(5, 0, 1024, 7, 1, 512, 0, 512, 1)
Tab9@global:i = ftgen(9, 0, 1024, 7, 1, 512, 1, 0, -1, 512, -1)
Tab13@global:i = ftgen(13, 0, 2049, 7, 0, 200, 1, 200, .5, 1200, .5, 448, 0)
Tab14@global:i = ftgen(14, 0, 2048, 7, 0, 1024, 1, 1024, 0)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)
Tab6@global:i = ftgen(6, 0, 1024, -7, 580, 64, 600, 64, 750, 384, 650, 128, 415, 384, 360)
Tab7@global:i = ftgen(7, 0, 1024, -7, 740, 448, 720, 64, 460, 784, 326)
Tab8@global:i = ftgen(8, 0, 1024, -7, 820, 448, 780, 128, 740, 720, 720)
Tab20@global:i = ftgen(20, 0, 1024, -7, 492.3, 128, 492.2, 128, 518.8, 256, 518.8, 512, 475.5)
Tab21@global:i = ftgen(21, 0, 1024, -7, 5, 128, 4, 128, 1, 256, .9, 512, .8)
Tab22@global:i = ftgen(22, 0, 1024, -7, 700.2, 128, 735.4, 128, 735.7, 256, 706, 512, 806)
Tab23@global:i = ftgen(23, 0, 1024, -7, 11.2, 128, 20.4, 128, 44, 256, 75, 512, 85)
Tab24@global:i = ftgen(24, 0, 1024, -7, 1079, 128, 1052, 128, 1080, 256, 1095, 512, 1095)
Tab25@global:i = ftgen(25, 0, 1024, -7, 15.7, 128, 10, 128, 10, 256, 16.4, 512, 16.1)
Tab26@global:i = ftgen(26, 0, 1024, -7, 1457, 128, 1453, 128, 1426, 256, 1426, 512, 1412)
Tab27@global:i = ftgen(27, 0, 1024, -7, 5, 128, 8.7, 128, 8.3, 256, 40.6, 512, 30.7)
Tab28@global:i = ftgen(28, 0, 1024, -7, 1672, 128, 1729, 128, 1776, 256, 1640, 512, 1686)
Tab29@global:i = ftgen(29, 0, 1024, -7, 5.1, 128, 5, 128, 2.1, 256, 4.5, 512, 4.4)
Tab30@global:i = ftgen(30, 0, 1024, 7, 1, 128, 1, 128, .8, 128, .4, 256, .5, 128, .4, 256, .001)
Tab31@global:i = ftgen(31, 0, 1024, 7, 0, 256, 1, 128, -.2, 128, .5, 256, -1, 256, 0)
Tab32@global:i = ftgen(32, 0, 1024, 7, 0, 256, .2, 256, 0, 256, 1, 256, 1)
Tab40@global:i = ftgen(40, 0, 1024, 7, 0, 512, 1, 512, 1)
Tab50@global:i = ftgen(50, 0, 1024, 7, .8, 1024, .2)
Tab51@global:i = ftgen(51, 0, 1024, 7, .3, 1024, .01)

// a csound halloween part 1

// 1. wind
// 2. wolf howl
// 3. thunder
// 4. pipe organ
// 5. creaking door
// 6. church bell
// 7. moaning
// 8. bubbling cauldron
// 9. big metal door slam
// 10. electric zap (mandelbrot set)
// 11. ghosties 1
// 12. ghosties 2
// 13. electronic noises
// 14. scurrying rats
// 15. fluttering bats
// 16. ghosts
// 17. chains
// 18. thumping
// 19. screams
// not implemented yet
// suggested music (not implemented)
// bach's tocatta and fugue in dm (intro)
// mugorski's night on bald mountain
// dance macabre
// the cat came back

zakinit 30, 30

// these are for lyon's reverb

gfeed@global:i = 0.5
glp1@global:i = 1 / 10
glp2@global:i = 1 / 23
glp3@global:i = 1 / 41
groll@global:i = 3000

// wind
instr 1
  dur:i = p3
  amptab:i = p4
  fq1tab:i = p5
  fq2tab:i = p6
  pantab:i = p7

  amp:k = oscil:k(1, 1 / dur, amptab)
  fq1:k = oscil:k(1, 1 / dur, fq1tab)
  fq2:k = oscil:k(1, 1 / dur, fq2tab)
  kpan:k = oscil:k(1, 1 / dur, pantab)

  anoise:a = rand:a(amp)

  res1:a = reson(anoise, fq1, fq1 / 20)
  res2:a = reson(anoise, fq2, fq2 / 2)

  bal1:a = balance(res1, anoise)
  bal2:a = balance(res2, anoise)

  outs ((bal1 + bal2) * kpan) / 38551, ((bal1 + bal2) * (1 - kpan)) / 38551

endin

// wolf howl
instr 2
  dur:i = p3
  iamp:i = p4
  fqtab:i = p5
  frmtab:i = p6
  ipan:i = p7
  fco:i = p8

  // k2      linseg    .5, idur*.1, 0, idur*.9, 0  ; OCTAVIATION COEFFICIENT
  k2:k init 0
  fqci:k = oscil:k(1, 1 / dur, fqtab)
  fqc2:k = linseg:k(0, 0.1, 0.8, 0.1, 1, dur - 0.1, 1)
  kamp:k = linseg:k(0, 0.01, iamp, 0.05, iamp * 2, 0.1, iamp, dur - 0.17, iamp * 0.1, 0.01, 0)
  rnamp:k = linseg:k(0.05, 0.05, 3.5, 0.15, 0.05, 0.5, 0, 0.01, 0)

  krnd:k = randh:k(rnamp * fqci / 4, 5000)
  fqc:k = fqci * fqc2 + (krnd + rnamp * fqci / 8)

  fq1:k = oscil:k(1, 1 / dur, frmtab)
  fa1:k = oscil:k(1, 1 / dur, frmtab + 1)
  fq2:k = oscil:k(1, 1 / dur, frmtab + 2)
  fa2:k = oscil:k(1, 1 / dur, frmtab + 3)
  fq3:k = oscil:k(1, 1 / dur, frmtab + 4)
  fa3:k = oscil:k(1, 1 / dur, frmtab + 5)
  fq4:k = oscil:k(1, 1 / dur, frmtab + 6)
  fa4:k = oscil:k(1, 1 / dur, frmtab + 7)
  fq5:k = oscil:k(1, 1 / dur, frmtab + 8)
  fa5:k = oscil:k(1, 1 / dur, frmtab + 9)

  fqc3:k = fqc * 0.7

  // xamp  xfund     xform koct kband kris  kdur  kdec  iolaps ifna ifnb idur
  a1:a = fof(fa1, fqc3, fq1, k2, 400, 0.003, 0.017, 0.005, 20, 1, 19, dur, 0, 1)
  a2:a = fof(fa2, fqc, fq2, k2, 200, 0.003, 0.017, 0.005, 20, 1, 19, dur, 0, 1)
  a3:a = fof(fa3, fqc, fq3, k2, 200, 0.003, 0.017, 0.005, 20, 1, 19, dur, 0, 1)
  a4:a = fof(fa4, fqc, fq4, k2, 200, 0.003, 0.017, 0.005, 20, 1, 19, dur, 0, 1)
  a5:a = fof(fa5, fqc, fq5, k2, 200, 0.003, 0.017, 0.005, 20, 1, 19, dur, 0, 1)

  a6:a = (a1 / 3 + a2 + a3 + a4 + a5) * kamp

  a7:a = tone(a6, fco)
  outs (a7 * ipan) / 38551, (a7 * (1 - ipan)) / 38551
endin

// thunder
instr 3

  dur:i = p3
  iamp:i = p4
  ifqc:i = p5
  fco:i = p6
  atk:i = p7
  panl:i = p8
  panr:i = 1 - p8
  op4:a init 0

  kamp:k = linseg:k(0, 0.001, iamp, dur - 0.002, iamp, 0.001, 0)
  amp1:k = linseg:k(0, 0.01 * atk, 1, 0.2 * dur - 0.01 * atk, 0.8, 0.8 * dur, 0)
  amp2:k = linseg:k(0, 0.01 * atk, 1, 0.2 * dur - 0.01 * atk, 0.8, 0.8 * dur, 0)
  amp3:k = linseg:k(0, 0.01 * atk, 1, 0.2 * dur - 0.01 * atk, 0.8, 0.8 * dur, 0)
  amp4:k = linseg:k(0, 0.01 * atk, 1, 0.2 * dur - 0.01 * atk, 0.8, 0.8 * dur, 0)

  kfqc:k = randh:k(ifqc, 200)

  op4 = oscil:a(10 * amp4, 3 * (1 + 0.8 * op4) * kfqc, 1)
  op3:a = oscil:a(20 * amp3, 0.5 * (1 + op4) * kfqc, 1)
  op2:a = oscil:a(16 * amp2, 5.19 * kfqc, 1)
  op1:a = oscil:a(2 * amp1, 0.5 * (1 + op2 + op3) * kfqc, 1)

  filt:a = tone(op1, fco)
  aout:a = balance(filt, op1)

  outs (aout * kamp * panl) / 38551, (aout * kamp * panr) / 38551
  // gain1 = gain1+aout*kamp*ipanl
  // gain2 = gain2+aout*kamp*ipanr

endin

// pipe organ
instr 4

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  panl:i = p6
  panr:i = 1 - p6
  outch1:i = p7
  outch2:i = p8
  atk:i = 10
  op1f:i = fqc
  op2f:i = 2.01 * fqc
  op3f:i = 3.99 * fqc
  op4f:i = 8 * fqc
  op5f:i = 0.5 * fqc
  op7f:i = 16 * fqc

  dclick:k = linseg:k(0, 0.001, amp, dur - 0.002, amp, 0.001, 0)
  amp1:k = linseg:k(0, 0.01, 1, dur - 0.02, 1, 0.01, 0)
  amp2:k = linseg:k(0, 0.05, 1, 0.1, 0.7, dur - 0.16, 0.7, 0.01, 0)
  amp3:k = linseg:k(0, 0.03, 0.8, 0.05, 0, 0.01, 0)
  amp4:k = linseg:k(0, 0.1, 0.3, 0.1, 0.05, dur - 0.3, 0.1, 0.1, 0)

  op8:a = oscil:a(amp4, op5f, 1)
  ap1:a = op8 + 1
  op1:a = oscil:a(amp1, ap1 * op1f, 1)
  op2:a = oscil:a(amp2, ap1 * op2f, 1)
  op3:a = oscil:a(amp2, op3f, 1)
  op4:a = oscil:a(amp2, op4f, 1)
  op5:a = oscil:a(amp3, op5f * 5, 1)
  // aop6      oscil     kamp2,   iop5f+aop5*ifqc, 1
  op7:a = oscil:a(amp2, op7f, 1)

  aout:a = op1 + op2 + op3 + op4 + op5 + op7

  outs (aout * dclick * panl) / 38551, (aout * dclick * panr) / 38551
  zawm aout * dclick * panl, outch1
  zawm aout * dclick * panr, outch2

endin

// creaking door

instr 5
  dur:i = p3
  iamp:i = p4
  fqc:i = p5
  fqtab:i = p6
  wave:i = p7
  pantab:i = p8
  amptab:i = p9
  // ioutch1   =         p10
  // ioutch2   =         p11
  fq1:i = 2000

  oct:k = linseg:k(2, dur * 0.1, 0, dur * 0.4, 0, dur * 0.5, 2) // octaviation coefficient
  fqci:k = oscil:k(fqc, 1 / dur, fqtab)
  kpan:k = oscil:k(1, 1 / dur, pantab)
  kamp:k = oscil:k(1, 1 / dur, amptab)
  dclick:k = linseg:k(0, 0.01, iamp, dur - 0.02, iamp, 0.01, 0)

  // xamp  xfund     xform koct   kband kris  kdur  kdec  iolaps ifna   ifnb idur
  a1:a = fof(1, fqci, fq1, oct, 400, 0.003, 0.017, 0.005, 20, wave, 19, dur, 0, 1)

  // zawm      a1*kdclick*kpan*kamp, ioutch1
  // zawm      a1*kdclick*(1-kpan)*kamp, ioutch2
  outs (a1 * kpan * dclick * kamp) / 38551, (a1 * (1 - kpan) * dclick * kamp) / 38551
endin

// church bell

instr 6

  dur:i = p3
  iamp:i = p4
  ifqc:i = cpspch(p5)
  panl:i = p6
  panr:i = 1 - p6
  outch1:i = p7
  outch2:i = p8
  op4:a init 0

  kamp:k = linseg:k(0, 0.001, iamp, dur - 0.002, iamp, 0.001, 0)
  amp1:k = linseg:k(0, 0.01, 1, 0.3, 0.6, dur - 0.51, 0.4, 0.2, 0)
  amp2:k = linseg:k(0, 0.01, 1, 0.4, 0.3, 0.4, 0.1, dur - 0.81, 0)
  amp3:k = linseg:k(0, 0.01, 1, 0.1, 0.6, 0.4, 0.4, 0.4, 0.1, dur - 0.91, 0)

  klfo:k = oscil:k(1, 0.5, 1, 0.5)

  kfqc:k = ifqc + klfo

  // aop3    oscil      9*kamp3,              3.14*kfqc, 1
  op3:a = oscil:a(2 * amp3, 3.14 * kfqc, 1)
  op2:a = oscil:a(0.2 * amp2, 0.78 * kfqc, 1)
  op1:a = oscil:a(amp1, (1 + op2 + op3) * kfqc, 1)

  aout:a = op1

  outs (aout * kamp * panl) / 38551, (aout * kamp * panr) / 38551
  zawm aout * kamp * panl, outch1
  zawm aout * kamp * panr, outch2

endin

// moaning

instr 7
  dur:i = p3
  iamp:i = p4
  fqc:i = p5
  fqtab:i = p6
  wave:i = p7
  pantab:i = p8
  amptab:i = p9
  fq1:i = 400
  fq2:i = 770
  fq3:i = 1090
  fq4:i = 1440

  // koct     linseg    2, idur*.1, 0, idur*.4, 0, idur*.5, 2    ; OCTAVIATION COEFFICIENT
  oct:k = 0
  fqci:k = oscil:k(fqc, 1 / dur, fqtab)
  kpan:k = oscil:k(1, 1 / dur, pantab)
  kamp:k = oscil:k(1, 1 / dur, amptab)
  dclick:k = linseg:k(0, 0.01, iamp, dur - 0.02, iamp, 0.01, 0)

  // xamp  xfund     xform koct   kband kris  kdur  kdec  iolaps ifna   ifnb idur
  a1:a = fof(1, fqci, fq1, oct, 10, 0.025, 0.15, 0.005, 800, wave, 19, dur, 0, 1)
  a2:a = fof(0.9, fqci, fq2, oct, 200, 0.025, 0.17, 0.005, 10, wave, 19, dur, 0, 1)
  a3:a = fof(0.7, fqci, fq3, oct, 200, 0.025, 0.17, 0.005, 10, wave, 19, dur, 0, 1)
  a4:a = fof(0.8, fqci, fq4, oct, 200, 0.025, 0.17, 0.005, 10, wave, 19, dur, 0, 1)

  aout:a = a1 + a2 + a3 + a4

  outs (aout * kpan * dclick * kamp) / 38551, (aout * (1 - kpan) * dclick * kamp) / 38551
endin

// bubbling cauldron from cubewater , variation on kim cascone's water by eloy anzola

instr 8

  igain:i = p4
  freq:i = p5                                             // must be values < or close to 1, controls pitch
  krt:k = p6                                              // this is the frq of the randh output & clk osc
  pantab:i = p7

  ksh:k = randh:k(5000, krt)

  a2:a = oscil:a(2, 100, 1)                               // sine osc (F1) controlled by s&h

  ksh = ksh * freq                                        // * .5

  a4:a = reson(a2, ksh, 50)                               // filter with s&h controling the fco
  a3:a = oscil:a(a4, 1 / p3, 13)                          // a3 is the output f13 ADSR

  a3 = a3 * igain

  kpan:k = oscil:k(1, 0.14, pantab)

  outl:a = a3 * (1 - kpan)
  outr:a = a3 * kpan

  outs outl / 38551, outr / 38551

endin

// reverb & delay by eloy anzola
// bigdoor by hans mikelson

instr 9

  igain:i = p4
  rvt:i = p5
  frq:i = p6
  feedb:i = p7
  lenght:i = p8
  shfqc:i = p9
  ifco:i = p10
  atk:i = p11
  ipan:i = p12

  ampenv:k = linseg:k(0, atk, 10000, 0.05, 0, 0.01, 0)
  kfco:k = linseg:k(8000, p3, 200)
  dclick:k = linseg:k(0, 0.001, 1, p3 - 0.002, 1, 0.001, 0)

  insigl:a = randh:a(ampenv, shfqc)
  infl:a = tone(insigl, ifco)
  insigr:a = randh:a(ampenv, shfqc)
  infr:a = tone(insigr, ifco)

  a1l:a = alpass(infl, feedb, lenght * 1.5)               // different time settings for left and right
  a2l:a = reverb2(infl, rvt, frq)
  bkl:a = (a1l * 0.7 + a2l * 0.5) * igain

  a1r:a = alpass(infr, feedb, lenght)
  a2r:a = reverb2(infr, rvt * 1.2, frq)
  bkr:a = (a1r * 0.7 + a2r * 0.5) * igain

  fltl:a = butterhp(bkl, 10)
  sigl:a = butterlp(fltl, kfco)
  fltr:a = butterhp(bkr, 10)
  sigr:a = butterlp(fltr, kfco)

  outs (sigl * dclick * ipan) / 38551, (sigr * dclick * (1 - ipan)) / 38551

endin

// electric zap based on the mandelbrot set
instr 10

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  xtrace:k init p6
  ytrace:k init p7
  xstep:k init p8
  ystep:k init p9 * fqc / 55
  lpmax:i = p10
  ipan:i = p11
  clk:k init 1
  out2:a init 0
  cntold:k init 0
  kdy:k init 1

  fco:k = linseg:k(200, dur * 0.3, 5000, dur * 0.2, 300, dur * 0.2, 1000, dur * 0.3, 10000)
  clkold:k = clk
  clk = oscil:k(1, fqc, 9)
  dclick:k = linseg:k(0, 0.002, amp, dur - 0.002, amp, 0.002, 0)

  kcount:k = 0
  kx:k = 0
  ky:k = 0

mandloop:                                                 // iteration for calculating the mandelbrot set.

  kxx:k = kx * kx - ky * ky + xtrace
  kyy:k = 2 * kx * ky + ytrace
  kx = kxx
  ky = kyy
  kcount = kcount + 1

  if ((kx * kx + ky * ky < 4) && (kcount < lpmax)) goto mandloop

  // update the traces.

  ytrace = ytrace + ystep

  if (clkold == clk) goto endif1

  kdy = -kdy
  ystep = kdy * ystep
  xtrace = xtrace + xstep

endif1:

  out1:a = kcount * dclick
  out2 = tone(out1, fco)
  out2 = butterhp(out2, 10)
  cntold = kcount

  outs (out2 * ipan) / 38551, (out2 * (1 - ipan)) / 38551
endin

// ghosties 1

instr 11

  // initializations

  dlen:i = 0.2                                            // length of the delay line.
  phaz:i = 0.01                                           // phase difference between right and left ears.
  fqc:i = cpspch(p5)                                      // convert pitch to frequency.

  // envelopes

  panl:k = linseg:k(0, p3 / 3, 0.1, p3 / 3, 0.9, p3 / 3, 1) // pan left
  panr:k = 1 - panl                                       // pan right
  dopl:k = expseg:k(dlen / 3, p3 / 2, dlen / 10, p3 / 2, dlen / 3) // doppler envelope
  dist:k = linseg:k(0.1, p3 / 2 - dlen / 2, 1, p3 / 2 - dlen / 2, 0.1) // the sound is quieter
  // the farther away it is.

  // generate noise bands

  noize:a = rand:a(p4)                                    // take a noise
  af1:a = reson(noize, fqc, 10)                           // and generate some frequency
  af2:a = reson(noize, fqc * 2, 20)                       // bands to add together
  af3:a = reson(noize, fqc * 8, 100)                      // for input to the doppler effect.
  samp:a = af1 + af2 + af3

  // doppler effects

  del1:a delayr dlen                                      // there has to be enough room for
  tap1:a = deltapi(dlen / 2 + dopl)                       // an object coming from a long ways
  tap2:a = deltapi(dlen / 2 + dopl + phaz)                // away. take two taps for right and
  delayw samp * dist                                      // left ears.

  // scale and output

  outs (tap1 * panl) / 38551, (tap2 * panr) / 38551

endin

// ghosties 2
instr 12
  // initializations

  dlen:i = 0.2                                            // length of the delay line.
  phaz:i = 0.01                                           // phase difference between right and left ears.
  fqc:i = cpspch(p5)                                      // convert pitch to frequency.

  // envelopes

  panl:k = linseg:k(0, p3 / 3, 0.1, p3 / 3, 0.9, p3 / 3, 1) // pan left
  panr:k = 1 - panl                                       // pan right
  dopl:k = expseg:k(dlen / 3, p3 / 2, dlen / 10, p3 / 2, dlen / 3) // doppler envelope
  dist:k = linseg:k(0.1, p3 / 2 - dlen / 2, 1, p3 / 2 - dlen / 2, 0.1) // the sound is quieter
  // the farther away it is.

  // generate noise bands

  noize:a = rand:a(p4)                                    // take a noise
  af1:a = reson(noize, fqc, 10)                           // and generate some frequency
  af2:a = reson(noize, fqc * 2, 20)                       // bands to add together
  af3:a = reson(noize, fqc * 8, 100)                      // for input to the doppler effect.
  samp:a = af1 + af2 + af3

  // doppler effects

  del1:a delayr dlen                                      // there has to be enough room for
  tap1:a = deltapi(dlen / 2 + dopl)                       // an object coming from a long ways
  tap2:a = deltapi(dlen / 2 + dopl + phaz)                // away. take two taps for right and
  delayw samp * dist                                      // left ears.

  // scale and output

  outs (tap2 * panr) / 38551, (tap1 * panl) / 38551

endin

// reverb based on lyon's reverb
instr 46
  nputdur:i = p3
  atk:i = 0.01
  idk:i = 0.01
  decay:i = 0.01

  // data for output envelope
  outsust:i = p3 - decay
  dur:i = nputdur - (atk + idk)
  sust:i = p3 - (atk + dur + idk)
  zin1:i = p6
  zin2:i = p7
  igain:i = p6

  sweep:k = oscil:k(1, 1 / p3, p5)
  orig:k = 1 - sweep
  rev:k = sweep

  clean:k = linseg:k(0, atk, igain, dur, igain, idk, 0, sust, 0)
  kout:k = linseg:k(1, outsust, 1, decay, 0)
  in1:a = zar(zin1)
  in2:a = zar(zin2)
  in1 = in1 * clean
  in2 = in2 * clean
  junk:a = alpass(in1, 1.7, 0.1)
  left:a = alpass(junk, 1.01, 0.07)
  junk = alpass(in2, 1.5, 0.2)
  right:a = alpass(junk, 1.33, 0.05)
  del1:k = 0.01
  ddl1:a delayr 0.3
  feed1:a = deltapi(del1)
  feed1 = feed1 + gfeed * left
  delayw left

  del2:k = 0.012
  ddl2:a delayr 0.3
  feed2:a = deltapi(del2)
  feed2 = feed2 + gfeed * right
  delayw right

  // global reverb

  globin:a = (feed1 + feed2) * 0.05
  tap1:a = comb(globin, 3.3, glp1)
  tap2:a = comb(globin, 3.3, glp2)
  tap3:a = comb(globin, 3.3, glp3)
  globrev:a = alpass(tap1 + tap2 + tap3, 2.6, 0.085)
  globrev = tone(globrev, groll)

  del3:k = 0.05
  ddl3:a delayr 0.2
  gr1:a = deltapi(del3)
  delayw globrev

  del4:k = 0.06
  ddl4:a delayr 0.2
  gr2:a = deltapi(del4)
  delayw globrev

  revl:a = gr1 + feed1
  revr:a = gr2 + feed2
  outl:a = (in1 * orig) + (revl * rev)
  outr:a = (in2 * orig) + (revr * rev)

  outs (outl * kout) / 38551, (outr * kout) / 38551
  zacl 0, 30
endin
</CsInstruments>
<CsScore>
// A CSOUND HALLOWEEN PART 1

// 1. WIND
// 2. WOLF HOWL
// 3. THUNDER
// 4. PIPE ORGAN
// 5. CREAKING DOOR
// 6. CHURCH BELL
// 7. MOANING
// 8. BUBBLING CAULDRON
// 9. BIG METAL DOOR SLAM
// 10. JACOB'S LADDER (MANDELBROT SET)
// 11. GHOSTIES 1
// 12. GHOSTIES 2
// 13. ELECTRONIC NOISES
// 14. SCURRYING RATS
// 15. FLUTTERING BATS
// 16. GHOSTS
// 17. CHAINS
// 18. THUMPING
// 19. SCREAMS
// NOT IMPLEMENTED YET
// SUGGESTED MUSIC (NOT IMPLEMENTED)
// BACH'S TOCATTA AND FUGUE IN DM (INTRO)
// MUGORSKI'S NIGHT ON BALD MOUNTAIN
// DANCE MACABRE
// THE CAT CAME BACK

// WIND
//  Sta Dur AmpTab Fq1Tab Fq2Tab PanTab
i 1 0   8   2      3      4      5
i 1 6   8   2      4      3      5
i 1 12  8   2      3      4      5
i 1 16  8   2      4      3      5
i 1 22  8   2      3      4      5

// FORMANTS
// WOLF HOWL
//  Sta  Dur Amp FqcTab FrmTab Pan Fco
i 2 12   4   10  6      20     1   1000
i 2 13   2   25  8      20     .2  1500
i 2 15   4   150 7      20     .8  4000
i 2 18   .5  80  6      20     .7  2000
i 2 18.5 1   100 7      20     .6  3000
i 2 19   4   170 6      20     .2  6000

// THUNDER
//  Sta Dur Amp  Fqc Fco Atk Pan
i 3 14  4   6000 100 100 40  .5
i 3 17  4   6800 80  200 10  .7
i 3 18  4   6000 150 150 15  .8
i 3 19  1.5 5200 400 400 2   .3

// CREAKING DOOR
//  Sta Dur Amp  Fqc FqcTab Wave PanTab AmpTab
i 5 0   4   2000 80  30     31   5      32
i 5 2   6   7000 300 30     31   5      32
i 5 22  4   2000 80  30     31   5      32
i 5 24  6   7000 600 30     31   5      32

// BIG IRON DOOR SLAM
//  Sta Dur Gain RevTime RvFreq FeedBk Length SHFqc Fco Atk Pan
i 9 30  3   7    18      .8     3.25   .125   3000  100 .01 1

// Organ intro to bach's toccata & fugue in dminor
//  Sta  Dur Amp  Fqc  Pan OutCh1 OutCh2
i 4 26   .12 200  7.09 .9  1      2
i 4 +    .1  300  7.07 .8  1      2
i 4 .    .8  400  7.09 .7  1      2
i 4 27.2 .16 500  7.07 .6  1      2
i 4 +    .14 600  7.05 .5  1      2
i 4 .    .12 700  7.04 .4  1      2
i 4 .    .12 800  7.02 .3  1      2
i 4 .    .56 900  7.01 .4  1      2
i 4 .    1.2 1200 7.02 .5  1      2
i 4 29.8 .12 1600 6.09 .5
i 4 +    .1  .    6.07 .5
i 4 .    .8  .    6.09 .5
i 4 31   .3  .    6.05 .5
i 4 +    .3  .    6.07 .5
i 4 .    .3  .    6.01 .5
i 4 .    1.2 .    6.02 .5
i 4 33.2 .12 3000 5.09 .5
i 4 +    .1  .    5.07 .5
i 4 .    .8  .    5.09 .5
i 4 34.4 .16 .    5.07 .5
i 4 +    .14 .    5.05 .5
i 4 .    .12 .    5.04 .5
i 4 .    .12 .    5.02 .5
i 4 .    .56 .    5.01 .5
i 4 .    1.2 .    5.02 .5
i 4 36.5 2.0 .    5.01 .5
i 4 36.7 1.8 .    5.04 .5
i 4 36.9 1.6 .    5.07 .5
i 4 37.1 1.4 .    5.10 .5
i 4 37.3 1.2 .    6.01 .5
i 4 38.7 3.2 .    5.02 .5
i 4 38.7 3.2 .    6.02 .5
i 4 38.7 0.8 .    5.07 .5
i 4 +    0.8 .    5.09 .5
i 4 .    1.6 .    5.06 .5

// REVERB
//   Sta Dur Amp MixTab InCh1 InCh2
i 46 26  17  1   50     1     2

// CHURCH BELL
//  Sta Dur Amp  Fqc  Pan OutCh1 OutCh2
i 6 42  2.0 1000 8.02 1.0 3      4
i 6 +   .   <    8.02 <   .      .
i 6 .   .   <    8.02 <   .      .
i 6 .   .   <    8.02 <   .      .
i 6 .   .   <    8.02 <   .      .
i 6 .   .   <    8.02 <   .      .
i 6 .   .   <    8.02 <   .      .
i 6 .   .   <    8.02 <   .      .
i 6 .   .   <    8.02 <   .      .
i 6 .   .   <    8.02 <   .      .
i 6 .   .   <    8.02 <   .      .
i 6 .   .   5000 8.02 0.0 .      .
// REVERB
//   Sta Dur Amp MixTab InCh1 InCh2
i 46 42  26  1   51     3     4

// BIG IRON DOOR SLAM
//  Sta Dur Gain RevTime RvFreq FeedBk Length SHFqc Fco Atk Pan
i 9 66  3   12   18      .8     3.25   .125   2000  100 .01 .5

// BUBBLING BREW
//  Sta Dur Gain Fqc Krt PanTab
i 8 66  12  .8   .1  100 14
i 8 66  6   .8   .2  100 14
i 8 +   6   .01  .2  100 14
// i8    78   8     .8    .1   100  14

// ELECTRONIC ZAP FROM THE MANDELBROT SET.
//   Sta  Dur Amp Pitch XCorner YCorner XStep YStep MaxLoop Pan
i 10 70   1.0 60  7.00  -0.6    -0.8    .0002 .002  400     1.0
i 10 71.7 0.2 30  7.00  <       -0.8    .0002 .002  400     0.5
i 10 71.9 0.3 30  7.00  <       -0.8    .0002 .002  400     0.5
i 10 72.5 1.2 20  7.00  <       -0.8    .0002 .002  400     0.3
i 10 74.0 0.7 40  7.00  <       -0.8    .0002 .002  400     0.8
i 10 74.8 2.0 50  7.00  -0.5    -0.8    .0002 .002  400     0.1

// GHOSTIES
//   Start Dur Amp Frqc
i 11 44    6   5   7.00
i 12 48    3   7   8.00
i 11 50.4  0.8 12  7.06
i 11 50.7  0.8 8   7.02
i 12 51.0  0.8 14  7.06
i 12 51.3  0.8 9   7.02
i 12 51.0  4   15  9.00
i 11 54    5   17  6.10
i 12 58    2   25  8.02
i 11 60.4  1.2 22  7.04
i 11 60.7  1.2 13  8.05
i 12 61.0  1.0 22  7.03
i 12 61.3  1.0 13  7.02
i 12 61.0  4   18  8.07
</CsScore>
</CsoundSynthesizer>
