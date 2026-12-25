<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-awash-modern.csd: Awash
// Knorr, with voices by Hans Mikelson. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1)
Tab3@global:i = ftgen(3, 0, 65536, 10, 1)  // sine
Tab4@global:i = ftgen(4, 0, 65536, 19, .5, 1, 270, 1)  // sigmoid rise
Tab6@global:i = ftgen(6, 0, 4096, 10, 1, .5, .333, .25, .2, .166, .142, .125, .111, .1, .09, .083, .076, .071, .066, .062)
Tab7@global:i = ftgen(7, 0, 32, -2, 4.00, 4.07, 4.00, 4.07, 4.00, 5.07, 5.00, 5.00, 5.07, 5.07, 6.00, 6.00, 6.07, 6.07, 6.00, 7.00, 7.07, 7.00, 7.07, 7.00, 8.00, 8.00, 8.07, 8.07, 8.00, 9.00, 9.00, 9.00, 9.07, 9.00, 10.00, 10.07)
Tab9@global:i = ftgen(9, 0, 32, -2, 6.00, 6.07, 6.00, 6.07, 6.00, 6.07, 6.00, 6.07, 7.00, 7.07, 6.00, 6.07, 6.00, 6.07, 6.00, 6.07, 6.00, 6.07, 7.00, 7.07, 6.00, 6.07, 6.00, 6.07, 6.00, 6.07, 6.00, 6.07, 7.00, 7.07, 6.00, 6.02)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)

// voices
// synthesis:    FOF(45)
// Summed FOF generators(33)
// coded:        3/27/96 Hans Mikelson

gcmbl@global:a init 0
gcmbr@global:a init 0
grvbl@global:a init 0
grvbr@global:a init 0
gaosb@global:k init 0
gaosp@global:k init 0
gaost@global:k init 0
instr 1999                                  // the end
  event_i "e", 0, 30
endin

instr 175
  dur:i = p3
  gaost = randh:k(int(31), 10)              // random number generator for table lookup
  aos:k = randh:k(1, 10)
  gaosp = abs(aos)                          // random number generator for pan
  gaosb = randh:k(int(10), 10)              // Random number generator for bass table lookup
endin

instr 1
  // Male Aaaaah
  dur:i = p3
  ifq:i = cpspch(p4)
  amp:i = ampdb(p5)
  rvbsnd:i = p6
  cmbsnd:i = p7

  kpan:k = 0.1                              // pan lfo
  k1:k = oscil:k(1.1, 3, 1)                 // vibrato
  k2:k = linseg:k(0, dur * 0.9, 0, dur * 0.1, 1) // octaviation coefficient
  env:k = linseg:k(0, 0.2 * dur, 1, 0.3 * dur, 1, 0.4 * dur, 0, 0.1 * dur, 0) // overall amp env
  // koct                      iolaps  ifnb
  // xamp  xfund  xform    kband kris  kdur  kdec    ifna    idur
  // Base amplitude of 20000

  a1:a = fof(ampdb(96), ifq + k1, 600, k2, 200, 0.003, 0.017, 0.005, 10, 1, 19, dur, 0, 1)
  a2:a = fof(ampdb(89), ifq + k1, 1040, k2, 200, 0.003, 0.017, 0.005, 20, 1, 19, dur, 0, 1)
  a3:a = fof(ampdb(87), ifq + k1, 2250, k2, 200, 0.003, 0.017, 0.005, 20, 1, 19, dur, 0, 1)
  a4:a = fof(ampdb(84), ifq + k1, 2450, k2, 200, 0.003, 0.017, 0.005, 30, 1, 19, dur, 0, 1)
  a5:a = fof(ampdb(78), ifq + k1, 2750, k2, 200, 0.003, 0.017, 0.005, 30, 1, 19, dur, 0, 1)
  a6:a = oscil:a(ampdb(96), ifq, 1)
  sig:a = env * ((a1 + a2 + a3 + a4 + a5 + a6) * p5 / 10)

  outs ((sig * kpan * 0.4)) / 32768, ((sig * (1 - kpan) * 0.4)) / 32768

  grvbl = grvbl + (rvbsnd * sig * kpan)
  grvbr = grvbr + rvbsnd * (sig * (1 - kpan))
  gcmbl = gcmbl + (cmbsnd * sig * kpan)
  gcmbr = gcmbr + cmbsnd * (sig * (1 - kpan))
endin

instr 2
  // Male OOOOH
  dur:i = p3
  ifq:i = cpspch(p4)
  amp:i = ampdb(p5)
  rvbsnd:i = p6
  cmbsnd:i = p7
  kpan:k = 0.9
  k1:k = oscil:k(1.1, 3.5, 1)               // vibrato
  k2:k = linseg:k(0, dur * 0.9, 0, dur * 0.1, 1) // octaviation coefficient
  env:k = linseg:k(0, 0.2 * dur, 1, 0.3 * dur, 1, 0.49 * dur, 0, 0.01 * dur, 0) // overall amp env
  // koct                      iolaps  ifnb
  // xamp  xfund  xform    kband kris  kdur  kdec    ifna    idur
  // Base amplitude of 20000

  a1:a = fof(ampdb(96), ifq + k1, 350, k2, 200, 0.003, 0.017, 0.005, 10, 1, 19, dur, 0, 1)
  a2:a = fof(ampdb(76), ifq + k1, 600, k2, 200, 0.003, 0.017, 0.005, 20, 1, 19, dur, 0, 1)
  a3:a = fof(ampdb(77), ifq + k1, 2700, k2, 200, 0.003, 0.017, 0.005, 20, 1, 19, dur, 0, 1)
  a4:a = fof(ampdb(84), ifq + k1, 2900, k2, 200, 0.003, 0.017, 0.005, 30, 1, 19, dur, 0, 1)
  a5:a = fof(ampdb(70), ifq + k1, 3300, k2, 200, 0.003, 0.017, 0.005, 30, 1, 19, dur, 0, 1)
  // a6 fof      5833,ifq+k1,  428, k2, 200, .003, .017, .005, 10, 1,19, idur, 0, 1

  sig:a = env * ((a1 + a2 + a3 + a4 + a5) * p5 / 10)

  outs ((sig * kpan * 0.4)) / 32768, ((sig * (1 - kpan) * 0.4)) / 32768

  grvbl = grvbl + (rvbsnd * sig * kpan)
  grvbr = grvbr + rvbsnd * (sig * (1 - kpan))
  gcmbl = gcmbl + (cmbsnd * sig * kpan)
  gcmbr = gcmbr + cmbsnd * (sig * (1 - kpan))
endin

instr 3
  // alto oooo
  dur:i = p3
  ifq:i = cpspch(p4)
  amp:i = ampdb(p5)
  rvbsnd:i = p6 * 2
  cmbsnd:i = p7 * 2

  kpan:k = oscil:k(1, 0.3, 1)               // pan lfo
  k1:k = oscil:k(1.1, 3.1, 1)               // vibrato
  k2:k = linseg:k(0, dur * 0.9, 0, dur * 0.1, 1) // octaviation coefficient
  env:k = linseg:k(0, 0.2 * dur, 1, 0.3 * dur, 1, 0.4 * dur, 0, 0.1 * dur, 0) // overall amp env
  note:k = expseg:k(cpspch(p8), p9 * dur, cpspch(p8), 0.05 * dur, cpspch(p10), p11 * dur, cpspch(p10), 0.05 * dur, cpspch(p12), p13 * dur, cpspch(p12))
  // koct                      iolaps  ifnb
  // xamp  xfund  xform    kband kris  kdur  kdec    ifna    idur
  // Base amplitude of 20000

  a1:a = fof(ampdb(96), note + k1, 325, k2, 200, 0.003, 0.017, 0.005, 10, 1, 19, dur, 0, 1)
  a2:a = fof(ampdb(86), note + k1, 700, k2, 200, 0.003, 0.017, 0.005, 20, 1, 19, dur, 0, 1)
  a3:a = fof(ampdb(66), note + k1, 2350, k2, 200, 0.003, 0.017, 0.005, 20, 1, 19, dur, 0, 1)
  a4:a = fof(ampdb(56), note + k1, 3500, k2, 200, 0.003, 0.017, 0.005, 30, 1, 19, dur, 0, 1)
  a5:a = fof(ampdb(32), note + k1, 4950, k2, 200, 0.003, 0.017, 0.005, 30, 1, 19, dur, 0, 1)
  // a6 fof      5833,ifq+k1,  428, k2, 200, .003, .017, .005, 10, 1,19, idur, 0, 1

  sig:a = env * ((a1 + a2 + a3 + a4 + a5) * p5 / 10)

  outs ((sig * kpan * 0.4)) / 32768, ((sig * (1 - kpan) * 0.4)) / 32768

  grvbl = grvbl + (rvbsnd * sig * kpan)
  grvbr = grvbr + rvbsnd * (sig * (1 - kpan))
  gcmbl = gcmbl + (cmbsnd * sig * kpan)
  gcmbr = gcmbr + cmbsnd * (sig * (1 - kpan))
endin

instr 140                                   // same as instr3 + lfo
  // alto oooo
  dur:i = p3
  ifq:i = cpspch(p4)
  amp:i = ampdb(p5)
  rvbsnd:i = p6
  cmbsnd:i = p7
  ilfo:i = p14                              // lfo rate
  klfo:k = oscil:k(1, ilfo, 2)
  krand:k = rand:k(1, 1)
  hum:k = abs(1 / krand)
  kpan:k = oscil:k(1, 0.3, 1)               // pan lfo
  k1:k = oscil:k(1.5, 0.3 + hum, 1)         // vibrato with random speed variation
  k2:k = linseg:k(0, dur * 0.9, 0, dur * 0.1, 1) // octaviation coefficient
  env:k = linseg:k(0, 0.2 * dur, 1, 0.3 * dur, 1, 0.4 * dur, 0, 0.1 * dur, 0) // overall amp env
  note:k = linseg:k(cpspch(p8), p9 * dur, cpspch(p8), 0.05 * dur, cpspch(p10), p11 * dur, cpspch(p10), 0.05 * dur, cpspch(p12), p13 * dur, cpspch(p12))
  // koct                      iolaps  ifnb
  // xamp  xfund  xform    kband kris  kdur  kdec    ifna    idur
  // Base amplitude of 20000

  a1:a = fof(klfo * ampdb(96), note + k1, 325, k2, 200, 0.003, 0.017, 0.005, 10, 1, 19, dur, 0, 1)
  a2:a = fof(klfo * ampdb(86), note + k1, 700, k2, 200, 0.003, 0.017, 0.005, 20, 1, 19, dur, 0, 1)
  a3:a = fof(klfo * ampdb(66), note + k1, 2350, k2, 200, 0.003, 0.017, 0.005, 20, 1, 19, dur, 0, 1)
  a4:a = fof(klfo * ampdb(56), note + k1, 3500, k2, 200, 0.003, 0.017, 0.005, 30, 1, 19, dur, 0, 1)
  a5:a = fof(klfo * ampdb(32), note + k1, 4950, k2, 200, 0.003, 0.017, 0.005, 30, 1, 19, dur, 0, 1)
  // a6 fof      5833,ifq+k1,  428, k2, 200, .003, .017, .005, 10, 1,19, idur, 0, 1

  sig:a = env * ((a1 + a2 + a3 + a4 + a5) * p5 / 10)

  outs ((sig * kpan * 0.4)) / 32768, ((sig * (1 - kpan) * 0.4)) / 32768

  grvbl = grvbl + (rvbsnd * sig * kpan)
  grvbr = grvbr + rvbsnd * (sig * (1 - kpan))
  gcmbl = gcmbl + (cmbsnd * sig * kpan)
  gcmbr = gcmbr + cmbsnd * (sig * (1 - kpan))
endin

instr 5                                     // Based on the Volkov inst for Night from Csound Catalog:Internet
  amp:i = ampdb(p4) / 2
  note:i = cpspch(p5)
  ipan:i = p8
  if1:i = 0
  if2:i = 0
  nd1:i = 35
  nd2:i = 30
  rvbsnd:i = p9 * 0.5
  cmbsnd:i = p10 * 0.5
  k1:k = linseg:k(0, p3 / 2, amp, p3 / 2, 0)
  a3:a = pluck(k1, note * 0.997, nd1, if1, 3)
  a2:a = pluck(k1, note * 1.003, nd1, if1, 3)
  // a1            pluck   k1,inote,ind1,if1,3
  plk1:a = a2 + a3

  k2:k = linseg:k(0, p3 * 0.66, amp * 1.2, p3 / 3, 0)
  a6:a = pluck(k2, note * 0.995, nd2, if2, 3)
  a5:a = pluck(k2, note * 1.005, nd2, if2, 3)
  // a4            pluck   k2,inote,ind2,if2,1
  plk2:a = (a5 + a6) * 1.2
  apluck:a = plk1 + plk2
  outs ((apluck * ipan * 0.4)) / 32768, ((apluck * (1 - ipan) * 0.4)) / 32768

  grvbl = grvbl + (rvbsnd * apluck * ipan)
  grvbr = grvbr + rvbsnd * (apluck * (1 - ipan))
  gcmbl = gcmbl + (cmbsnd * apluck * ipan)
  gcmbr = gcmbr + cmbsnd * (apluck * (1 - ipan))
endin

instr 6
  // alto "i"
  dur:i = p3
  ifq:i = cpspch(p4)
  amp:i = ampdb(p5)
  rvbsnd:i = p6
  cmbsnd:i = p7
  kpan:k = 0.9
  k1:k = oscil:k(1.1, 3.5, 1)               // vibrato
  k2:k = linseg:k(0, dur * 0.9, 0, dur * 0.1, 1) // octaviation coefficient
  env:k = linseg:k(0, 0.2 * dur, 1, 0.3 * dur, 1, 0.49 * dur, 0, 0.01 * dur, 0) // overall amp env
  // koct                      iolaps  ifnb
  // xamp  xfund  xform    kband kris  kdur  kdec    ifna    idur
  // Base amplitude of 20000

  a1:a = fof(ampdb(96), ifq + k1, 350, k2, 200, 0.003, 0.017, 0.005, 10, 1, 19, dur, 0, 1)
  a2:a = fof(ampdb(76), ifq + k1, 1700, k2, 200, 0.003, 0.017, 0.005, 20, 1, 19, dur, 0, 1)
  a3:a = fof(ampdb(66), ifq + k1, 2700, k2, 200, 0.003, 0.017, 0.005, 20, 1, 19, dur, 0, 1)
  a4:a = fof(ampdb(60), ifq + k1, 3700, k2, 200, 0.003, 0.017, 0.005, 30, 1, 19, dur, 0, 1)
  a5:a = fof(ampdb(36), ifq + k1, 4950, k2, 200, 0.003, 0.017, 0.005, 30, 1, 19, dur, 0, 1)
  // a6 fof      5833,ifq+k1,  428, k2, 200, .003, .017, .005, 10, 1,19, idur, 0, 1

  sig:a = env * ((a1 + a2 + a3 + a4 + a5) * p5 / 10)

  outs ((sig * kpan * 0.4)) / 32768, ((sig * (1 - kpan) * 0.4)) / 32768
endin

instr 4                                     // plucked panning background inst #1
  dur:i = p3
  amp:i = ampdb(p4)
  itab:i = 2
  rvbsnd:i = p5
  cmbsnd:i = p6
  kpan:k = gaosp
  index:k = randh:k(int(31), 10)
  kpitch:k = table:k(abs(gaost), 7)
  sig:a = pluck(amp, cpspch(kpitch), 440, 6, 1)
  outs ((sig * kpan * 0.4)) / 32768, ((sig * (1 - kpan) * 0.4)) / 32768
  grvbl = grvbl + (rvbsnd * sig * kpan)
  grvbr = grvbr + rvbsnd * (sig * (1 - kpan))
  gcmbl = gcmbl + (cmbsnd * sig * kpan)
  gcmbr = gcmbr + cmbsnd * (sig * (1 - kpan))
endin

instr 11                                    // panning bass inst
  dur:i = p3
  amp:i = ampdb(p4)
  itab:i = 2
  rvbsnd:i = p5
  cmbsnd:i = p6
  ipan:i = 0.5
  env:k = linen:k(amp, 0.5, dur, 0.5)
  kpitch:k = table:k(abs(gaosb), 9)
  sig:a = oscil:a(env, cpspch(kpitch), 1)
  outs ((sig * ipan * 0.3)) / 32768, ((sig * (1 - ipan) * 0.3)) / 32768
  grvbl = grvbl + (rvbsnd * sig * ipan)
  grvbr = grvbr + rvbsnd * (sig * (1 - ipan))
  gcmbl = gcmbl + (cmbsnd * sig * ipan)
  gcmbr = gcmbr + cmbsnd * (sig * (1 - ipan))
endin

instr 20                                    // kick drum
  dur:i = p3
  namp:i = ampdb(p4)                        // noise amp
  ffrq:i = p5                               // ffrq = center frq or cutoff frq for butter filter
  natk:i = p6                               // attack time for env on filter
  ndec:i = p7                               // decay time for env on filter
  ndur:i = p8                               // dur for noise transient
  durt:i = p9                               // dur for oscil tone
  frqt:i = p10                              // frq for oscil tone
  ampt:i = ampdb(p11)                       // amp " " "
  atkt:i = p12                              // atk " "
  dect:i = p13                              // dec " "
  oamp:i = ampdb(p14)                       // overall amp
  env2:k = linen:k(ampt, atkt, durt, dect)
  kline:k = line:k(frqt, 0.5 * durt, 0.90 * frqt)
  ton:a = oscil:a(env2, kline, 1)
  env1:k = linen:k(ffrq, natk, ndur, ndec)
  sig:a = rand:a(10000)
  filt:a = butlp(sig, env1)
  mix1:a = filt + ton
  env:k = linen:k(oamp, 0, dur, dur)
  mix:a = mix1 * env * 0.2
  outs mix / 32768, mix / 32768
endin

instr 21                                    // snare drum
  dur:i = p3
  namp:i = ampdb(p4)                        // noise amp
  ffrq:i = p5                               // ffrq = center frq or cutoff frq for butter filter
  natk:i = p6                               // attack time for env on filter
  ndec:i = p7                               // decay time for env on filter
  ndur:i = p8                               // dur for snare sound
  durt:i = p9                               // dur for oscil tone
  frqt:i = p10                              // frq for oscil tone
  ampt:i = ampdb(p11)                       // amp " " "
  atkt:i = p12                              // atk " "
  dect:i = p13                              // dec " "
  oamp:i = ampdb(p14)                       // overall amp
  transamp:i = p15                          // amp for transient
  transfrq:i = p16                          // center frq or cutoff for butter filter
  transatk:i = p17                          // attack time for env on filter
  transdur:i = p18                          // decay time for env on filter
  transdec:i = p19                          // dur of transient

  env3:k = linen:k(ampt, atkt, durt, dect)
  kline:k = line:k(frqt, 0.2 * durt, 0.98 * frqt) // ramp for dur + frq change of tone
  ton:a = oscil:a(env3, kline, 1)

  env2:k = linen:k(ffrq, natk, ndur, ndec)
  sig2:a = rand:a(10000)
  filt:a = butlp(sig2, env2)

  env1:k = linen:k(transfrq, transatk, transdur, transdec)
  sig1:a = rand:a(10000)
  trans:a = butlp(sig1, env1)

  mix1:a = filt + ton + trans
  env:k = linen:k(oamp, 0, dur, dur)
  mix:a = mix1 * env * 0.2
  outs mix / 32768, mix / 32768
endin

instr 22                                    // hi-hat
  dur:i = p3
  namp:i = ampdb(p4)                        // noise amp
  ffrq:i = p5                               // ffrq = center frq or cutoff frq for butter filter
  natk:i = p6                               // attack time for env on filter
  ndec:i = p7                               // decay time for env on filter
  ndur:i = p8                               // dur for snare sound
  durt:i = p9                               // dur for oscil tone
  frqt:i = p10                              // frq for oscil tone
  ampt:i = ampdb(p11)                       // amp " " "
  atkt:i = p12                              // atk " "
  dect:i = p13                              // dec " "
  oamp:i = ampdb(p14)                       // overall amp
  transamp:i = p15                          // amp for transient
  transfrq:i = p16                          // center frq or cutoff for butter filter
  transatk:i = p17                          // attack time for env on filter
  transdur:i = p18                          // decay time for env on filter
  transdec:i = p19                          // dur of transient

  env3:k = linen:k(ampt, atkt, durt, dect)
  kline:k = line:k(frqt, 0.2 * durt, frqt)  // ramp for dur + frq change of tone
  ton:a = oscil:a(env3, kline, 1)

  env2:k = linen:k(ffrq, natk, ndur, ndec)
  sig2:a = rand:a(10000)
  filt:a = butbp(sig2, env2, ffrq / 2)

  // kenv1    linen     itransfrq, itransatk, itransdur, itransdec
  // asig1   rand      10000
  // atrans  butbp     asig1, kenv1, itransfrq/2

  mix1:a = ton + filt
  env:k = linen:k(oamp, 0, dur, dur)
  mix:a = (mix1 * env) * 0.2
  outs (0.75 * mix) / 32768, (0.75 * mix) / 32768
endin

instr 198                                   // global stereo reverb
  dur:i = p3
  rvbtim:i = p4
  hiatn:i = p5
  rvbl:a = nreverb(grvbl, rvbtim, hiatn)
  rvbr:a = nreverb(grvbl, rvbtim, hiatn)
  outs (rvbl * 0.4) / 32768, (rvbr * 0.4) / 32768
  grvbl = 0
  grvbr = 0
endin

instr 199                                   // global stereo echo
  dur:i = p3
  time:i = p4
  loop:i = p5
  rvbsnd:i = p6
  env:k = linen:k(1, 0.01, dur, 0.01)
  combl:a = comb(gcmbl, time, loop, 0)
  combr:a = comb(gcmbr, time, loop, 0)
  outs (combl * env * 0.4) / 32768, (combr * env * 0.4) / 32768
  gcmbl = 0
  gcmbr = 0
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
// ACCCI: 45_33_1.SC
// coded: jpg 3/94

// GEN functions

// TEMPO
// t 0 240

// ADVANCE
// a  0  0  99

// F-TABLES

// score

// REVERB
// instr strt dur  rvbtime  hi-roll off
i 198 0 99 10 .01

// DELAY
//instr strt dur itime looptime rvbsnd
i 199   0    99  10    .5       .01

// inst3 lengths must equal 0.7
//   istart idur  ifq  ivol (1-10)  irvb    icmb      note1  length   note2   length   note3  length  lfo rate(instr4)
// C
i 1 0 10 6.00 2   .05 .05
i 2 2 10 7.04 1.5 .05 .05
i 3 4 10 9.00 2   .05 .05 9.00 .2 8.07 .3 8.04 .2

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

i 5 9   10 84 6.07 8 5 .4 .05 .05
i . 9.1 10 84 6.09 . . .5 .05 .05
i . 9.2 10 84 7.04 . . .6 .05 .05

// G
i 1 9  10 5.07 2   .05 .05
i 2 11 10 6.11 1.5 .05 .05
// I4  13     10    8.02     1       .05       .05     8.02    .1      8.04     .3     8.02    .3       6
i 3 13 10 8.02 2 .05 .05 8.02 .1 8.04 .3 8.02 .3

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

i 5 18   10 84 6.05 8 5 .4 .05 .05
i . 18.1 10 84 6.07 . . .5 .05 .05
i . 18.2 10 84 7.00 . . .6 .05 .05

// F
i 1 18 10 6.05 2   .05 .05
i 2 20 10 7.09 1.5 .05 .05
i 3 22 10 8.09 2   .05 .05 8.04 .2 8.02 .2 8.00 .3

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

i 5 27   10 84 6.00 8 5 .4 .05 .05
i . 27.1 10 84 6.09 . . .5 .05 .05
i . 27.2 10 84 7.04 . . .6 .05 .05

// C
i 1 27 10 6.00 2   .05 .05
i 2 29 10 7.04 1.5 .05 .05
i 3 31 10 8.07 2   .05 .05 8.00 .2 8.02 .2 8.11 .3

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

i 5 36   10 84 6.00 8 5 .4 .05 .05
i . 36.1 10 84 6.02 . . .5 .05 .05
i . 36.2 10 84 6.04 . . .6 .05 .05

// Am
i 1 36 10 5.09 2   .05 .05
i 2 38 10 7.00 1.5 .05 .05
i 3 40 10 8.02 2   .05 .05 8.11 .2 9.00 .2 8.11 .3

// PLUCKED PAD
//               amp   pch
//   st     dur    p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

i 5 45   10 84 6.05 8 5 .4 .05 .05
i . 45.1 10 84 6.07 . . .5 .05 .05
i . 45.2 10 84 7.00 . . .6 .05 .05

// F
i 1 45 10 6.05 2   .05 .05
i 2 47 10 7.09 1.5 .05 .05
i 3 49 10 8.04 2   .05 .05 9.00 .2 8.09 .2 8.07 .3

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

i 5 54   10 84 6.09 8 5 .4 .05 .05
i . 54.1 10 84 7.02 . . .5 .05 .05
i . 54.2 10 84 7.04 . . .6 .05 .05

// Am
i 1 54 10 6.09 2   .05 .05
i 2 56 10 8.00 1.5 .05 .05
i 3 58 10 8.04 2   .05 .05 9.00 .3 8.11 .2 9.00 .3

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

i 5 63   10 84 6.07 8 5 .4 .05 .05
i . 63.1 10 84 6.09 . . .5 .05 .05
i . 63.2 10 84 7.04 . . .6 .05 .05

// G
i 1 63 10 5.07 2   .05 .05
i 2 65 10 7.05 1.5 .05 .05
i 3 67 10 8.04 2   .05 .05 8.09 .3 8.07 .1 8.09 .4

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

i 5 72   10 84 6.05 8 5 .4 .05 .05
i . 72.1 10 84 6.07 . . .5 .05 .05
i . 72.2 10 84 6.09 . . .6 .05 .05

// F
i 1 72 10 6.05 2   .05 .05
i 2 74 10 8.09 1.5 .05 .05
i 3 76 10 8.04 2   .05 .05 8.09 .3 8.02 .1 7.05 .3

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

i 5 81   10 84 6.00 8 5 .4 .05 .05
i . 81.1 10 84 6.02 . . .5 .05 .05
i . 81.2 10 84 6.04 . . .6 .05 .05

// C
i 1 81 17 6.00 2   .05 .05
i 2 83 15 8.04 1.5 .05 .05
i 3 85 14 8.04 2   .05 .05 8.09 .2 8.02 .1 9.00 .3
s

// Beginning of fast section++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// ADVANCE
// a  0  0  110

// TEMPO
t 0 150

// BEAT 1  BAR 1###################

// NOISE SIDE TONE SIDE Snare or Cymbal transient
//  instr  strt    dur  amp   frq    ATK   DEC   N-dur       T-dur  T-frq   T-amp  T-atk  T-dec   Oamp   amp     frq   atk  dur   dec

// LONG-KICK
i 20 0 2 40 1000 0 .01 .02 1 60 80 0 .1 20
// BEAT 1
// SHORT-KICK
// HI-HATS
i 22 0 .1 40 8000 0 .03 .5 .5 8500 70 0 .25 10 0 5000 0 .03 .03
// SNARE

// BEAT 2
// SHORT-KICK
// BEAT 1
// LONG-KICK
// HI-HATS
// SNARE

// BEAT 3
// LONG-KICK
// SHORT-KICK
// HI-HATS
// SNARE
// I 21      10      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

// BEAT 4
// SHORT-KICK
// BEAT 1
// LONG-KICK
// HI-HATS
// SNARE

// BEAT 1  BAR 2  ######################

// NOISE SIDE TONE SIDE Snare or Cymbal transient
//  instr  strt    dur  amp   frq    ATK   DEC   N-dur       T-dur  T-frq   T-amp  T-atk  T-dec   Oamp   amp     frq   atk  dur   dec

// LONG-KICK
// BEAT 1
// SHORT-KICK
// HI-HATS
// SNARE

// BEAT 2
// SHORT-KICK
// BEAT 1
// LONG-KICK
// HI-HATS
// SNARE

// BEAT 3
// LONG-KICK
// SHORT-KICK
// HI-HATS
// SNARE
// I 21      26      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

// BEAT 4
// SHORT-KICK
// BEAT 1
// LONG-KICK
// HI-HATS
// SNARE

// BEAT 1 BAR 3 ###################

// NOISE SIDE TONE SIDE Snare or Cymbal transient
//  instr  strt    dur  amp   frq    ATK   DEC   N-dur       T-dur  T-frq   T-amp  T-atk  T-dec   Oamp   amp     frq   atk  dur   dec

// LONG-KICK
// BEAT 1
// SHORT-KICK
// HI-HATS
// SNARE

// BEAT 2
// SHORT-KICK
// BEAT 1
// LONG-KICK
// HI-HATS
// SNARE

// BEAT 3
// LONG-KICK
// SHORT-KICK
// HI-HATS
// SNARE
// I 21      42      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

// BEAT 4
// SHORT-KICK
// BEAT 1
// LONG-KICK
// HI-HATS
// SNARE

// Beat 1  bar 4      ##################################

// NOISE SIDE TONE SIDE Snare or Cymbal transient
//  instr  strt    dur  amp   frq    ATK   DEC   N-dur       T-dur  T-frq   T-amp  T-atk  T-dec   Oamp   amp     frq   atk  dur   dec

// LONG-KICK
// BEAT 1
// SHORT-KICK
// HI-HATS
// SNARE

// BEAT 2
// SHORT-KICK
// BEAT 1
// LONG-KICK
// HI-HATS
// SNARE

// BEAT 3
// LONG-KICK
// SHORT-KICK
// HI-HATS
// SNARE
// I 21      58      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

// BEAT 4
// SHORT-KICK
// BEAT 1
// LONG-KICK
// HI-HATS
// SNARE

// BEAT 1 BAR 3 ###################

// NOISE SIDE TONE SIDE Snare or Cymbal transient
//  instr  strt    dur  amp   frq    ATK   DEC   N-dur       T-dur  T-frq   T-amp  T-atk  T-dec   Oamp   amp     frq   atk  dur   dec

// LONG-KICK
// BEAT 1
// SHORT-KICK
// HI-HATS
// SNARE

// BEAT 2
// SHORT-KICK
// BEAT 1
// LONG-KICK
// HI-HATS
// SNARE

// BEAT 3
// LONG-KICK
// SHORT-KICK
// HI-HATS
// SNARE
// I 21      74      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

// BEAT 4
// SHORT-KICK
// BEAT 1
// LONG-KICK
// HI-HATS
// SNARE

// Beat 1  bar 4      ##################################

// NOISE SIDE TONE SIDE Snare or Cymbal transient
//  instr  strt    dur  amp   frq    ATK   DEC   N-dur       T-dur  T-frq   T-amp  T-atk  T-dec   Oamp   amp     frq   atk  dur   dec

// LONG-KICK
// BEAT 1
// SHORT-KICK
// HI-HATS
// SNARE

// BEAT 2
// SHORT-KICK
// BEAT 1
// LONG-KICK
// HI-HATS
// SNARE

// BEAT 3
// LONG-KICK
// I 20     89       2   40    1000   0     .01    .02          1     60       80     0     .1      20
// SHORT-KICK
// I 20      90       1   40    1000   0     .01    .02          1     60        80     0      .1      20
// HI-HATS
// I 22      89      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
// I 22    90        .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
// I 22     91      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
// I 22     92      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
// SNARE
// I 21      92      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

// BEAT 4
// SHORT-KICK
// I 20      93       1   40    1000   0     .01    .02          1     60        80     0      .1      20
// BEAT 1
// LONG-KICK
// I 20      94       2   40    1000   0     .01    .02          1     60       80     0     .1      20
// HI-HATS
// I 22      93      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
// I 22     94    .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
// I 22      95      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
// I 22     96      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
// SNARE
// I 21      95     .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

// REVERB
// instr strt dur  rvbtime  hi-roll off
i 198 0 1 15 0

// DELAY
//instr strt dur itime looptime rvbsnd
i 199   0    1   15    .5       .01

// FOF              inst3 lengths must equal 0.7
//   istart idur  ifq  ivol (1-10)  irvb    icmb      note1  length   note2   length   note3  length  lfo rate(instr4)
// C
i 1 0 8 6.00 2   .05 .05
i 2 0 8 7.04 1.5 .05 .05
i 3 0 8 9.00 2   .05 .05 9.00 .2 8.07 .3 8.04 .2

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

// G
// I4 8     8    8.02     1       .05       .05     8.02    .1      8.04     .3     8.02    .3       6

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

// F

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

// C

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

// Am

// PLUCKED PAD
//               amp   pch
//   st     dur    p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

// F

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

// Am

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

// G

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

// F

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

// C

// Part ii of fast section++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// Advance
// a 0 0 60
// TEMPO

// RANDOM STRT    DUR

// plucked panning background inst
// INST STRT DUR  AMP  RVBSND  CMBSND

// BEAT 1  BAR 1###################

// NOISE SIDE TONE SIDE Snare or Cymbal transient
//  instr  strt    dur  amp   frq    ATK   DEC   N-dur       T-dur  T-frq   T-amp  T-atk  T-dec   Oamp   amp     frq   atk  dur   dec

// LONG-KICK
// BEAT 1
// SHORT-KICK
// HI-HATS
// SNARE

// BEAT 2
// SHORT-KICK
// BEAT 1
// LONG-KICK
// HI-HATS
// SNARE

// BEAT 3
// LONG-KICK
// SHORT-KICK
// HI-HATS
// SNARE
// I 21      10      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

// BEAT 4
// SHORT-KICK
// BEAT 1
// LONG-KICK
// HI-HATS
// SNARE

// BEAT 1  BAR 2  ######################

// NOISE SIDE TONE SIDE Snare or Cymbal transient
//  instr  strt    dur  amp   frq    ATK   DEC   N-dur       T-dur  T-frq   T-amp  T-atk  T-dec   Oamp   amp     frq   atk  dur   dec

// LONG-KICK
// BEAT 1
// SHORT-KICK
// HI-HATS
// SNARE

// BEAT 2
// SHORT-KICK
// BEAT 1
// LONG-KICK
// HI-HATS
// SNARE

// BEAT 3
// LONG-KICK
// SHORT-KICK
// HI-HATS
// SNARE
// I 21      26      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

// BEAT 4
// SHORT-KICK
// BEAT 1
// LONG-KICK
// HI-HATS
// SNARE

// BEAT 1 BAR 3 ###################

// NOISE SIDE TONE SIDE Snare or Cymbal transient
//  instr  strt    dur  amp   frq    ATK   DEC   N-dur       T-dur  T-frq   T-amp  T-atk  T-dec   Oamp   amp     frq   atk  dur   dec

// LONG-KICK
// BEAT 1
// SHORT-KICK
// HI-HATS
// SNARE

// BEAT 2
// SHORT-KICK
// BEAT 1
// LONG-KICK
// HI-HATS
// SNARE

// BEAT 3
// LONG-KICK
// SHORT-KICK
// HI-HATS
// SNARE
// I 21      42      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

// BEAT 4
// SHORT-KICK
// BEAT 1
// LONG-KICK
// HI-HATS
// SNARE

// Beat 1  bar 4      ##################################

// NOISE SIDE TONE SIDE Snare or Cymbal transient
//  instr  strt    dur  amp   frq    ATK   DEC   N-dur       T-dur  T-frq   T-amp  T-atk  T-dec   Oamp   amp     frq   atk  dur   dec

// LONG-KICK
// BEAT 1
// SHORT-KICK
// HI-HATS
// SNARE

// BEAT 2
// SHORT-KICK
// BEAT 1
// LONG-KICK
// HI-HATS
// SNARE

// BEAT 3
// LONG-KICK
// SHORT-KICK
// HI-HATS
// SNARE
// I 21      58      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

// BEAT 4
// SHORT-KICK
// BEAT 1
// LONG-KICK
// HI-HATS
// SNARE

// BEAT 1 BAR 3 ###################

// NOISE SIDE TONE SIDE Snare or Cymbal transient
//  instr  strt    dur  amp   frq    ATK   DEC   N-dur       T-dur  T-frq   T-amp  T-atk  T-dec   Oamp   amp     frq   atk  dur   dec

// LONG-KICK
// BEAT 1
// SHORT-KICK
// HI-HATS
// SNARE

// BEAT 2
// SHORT-KICK
// BEAT 1
// LONG-KICK
// HI-HATS
// SNARE

// BEAT 3
// LONG-KICK
// SHORT-KICK
// HI-HATS
// SNARE
// I 21      74      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

// BEAT 4
// SHORT-KICK
// BEAT 1
// LONG-KICK
// HI-HATS
// SNARE

// Beat 1  bar 4      ##################################

// NOISE SIDE TONE SIDE Snare or Cymbal transient
//  instr  strt    dur  amp   frq    ATK   DEC   N-dur       T-dur  T-frq   T-amp  T-atk  T-dec   Oamp   amp     frq   atk  dur   dec

// LONG-KICK
// I 20      48       2   40    1000   0     .01    .02          1     60       80     0     .1      20
// BEAT 1
// SHORT-KICK
// I 20      49      1   40    1000   0     .01    .02          1     60        80     0      .1      20
// HI-HATS
// I 22      48     .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
// I 22     49      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
// I 22     50     .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
// I 22     51      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
// SNARE
// I 21      50      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

// BEAT 2
// SHORT-KICK
// I 20      52       1   40    1000   0     .01    .02          1     60        80     0      .1      20
// BEAT 1
// LONG-KICK
// I 20      53      2   40    1000   0     .01    .02          1     60       80     0     .1      20
// HI-HATS
// I 22      52     .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
// I 22     53      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
// I 22    54    .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
// I 22     55     .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
// SNARE
// I 21      54      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

// BEAT 3
// LONG-KICK
// I 20     56       2   40    1000   0     .01    .02          1     60       80     0     .1      20
// SHORT-KICK
// I 20      57       1   40    1000   0     .01    .02          1     60        80     0      .1      20
// HI-HATS
// I 22      56      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
// I 22    57    .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
// I 22     58      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
// I 22     59     .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
// SNARE
// I 21      58      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

// BEAT 4
// SHORT-KICK
// I 20      60       1   40    1000   0     .01    .02          1     60        80     0      .1      20
// BEAT 1
// LONG-KICK
// I 20      61       2   40    1000   0     .01    .02          1     60       80     0     .1      20
// HI-HATS
// I 22      60      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
// I 22     61     .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
// I 22      62      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
// I 22     63      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
// SNARE
// I 21      63     .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

// REVERB
// instr strt dur  rvbtime  hi-roll off

// DELAY
// instr strt dur  itime  looptime     rvbsnd

// FOF              inst3 lengths must equal 0.7
//   istart idur  ifq  ivol (1-10)  irvb    icmb      note1  length   note2   length   note3  length  lfo rate(instr4)
// C

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

// G
// I4 8     8    8.02     1       .05       .05     8.02    .1      8.04     .3     8.02    .3       6

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

// F

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

// C

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

// Am

// PLUCKED PAD
//               amp   pch
//   st     dur    p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

// F

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

// Am

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

// G

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

// F

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

// C

// ENDING+++++++++++++++++

// t 0 60
// C

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

// G
// I4 8     8    8.02     1       .05       .05     8.02    .1      8.04     .3     8.02    .3       6

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

// F

// PLUCKED PAD
//               amp   pch
//   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

// C
</CsScore>
</CsoundSynthesizer>
