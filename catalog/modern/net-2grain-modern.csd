<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-2grain-modern.csd: Two Granular Voices
// Howard Fredrics. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables
Tab21@global:i = ftgen(21, 0, 512, -7, 10, 256, 100, 256, 10)
Tab12@global:i = ftgen(12, 0, 512, -7, 10, 256, 10, 256, 10)
Tab22@global:i = ftgen(22, 0, 512, -7, 50, 256, 10, 256, 50)
Tab13@global:i = ftgen(13, 0, 512, -7, 10, 512, 5)
Tab23@global:i = ftgen(23, 0, 512, -7, 50, 512, 1)
Tab14@global:i = ftgen(14, 0, 512, -7, 2, 512, 2)  // [see p7]
Tab24@global:i = ftgen(24, 0, 512, -7, 5, 512, 5)
Tab15@global:i = ftgen(15, 0, 512, -7, 50, 256, 100, 256, 150)  // [see p8]
Tab25@global:i = ftgen(25, 0, 512, -7, 30, 256, 100, 256, 30)
Tab16@global:i = ftgen(16, 0, 512, -7, 100, 256, 200, 256, 400)  // [see p9]
Tab26@global:i = ftgen(26, 0, 512, -7, 50, 100, 100, 412, 50)
Tab17@global:i = ftgen(17, 0, 512, -7, 0, 512, 0)  // [see p10]
Tab27@global:i = ftgen(27, 0, 512, -7, 180, 512, 180)
Tab18@global:i = ftgen(18, 0, 512, 7, 0, 64, 1, 384, 1, 64, 0)  // [see p11]
Tab28@global:i = ftgen(28, 0, 512, 7, 0, 128, .5, 256, 1, 128, 0)
Tab19@global:i = ftgen(19, 0, 1025, 8, 0, 256, 0.1, 256, 0.5, 256, 0.9, 257, 1)  // CAN BE USED IN BOTH TRIPLETS
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // the usual
Tab2@global:i = ftgen(2, 0, 1024, 10, .7, .353, .54, .22, 0)  // 30% OF THE WAY BETWEEN SINE2/SINE3

// 2grain.orc
// orch for 2 truly independent voices of granular synthesis (1-2, 11-12, 21-22)
// mono
// note: .orc does not need to be changed, except if smoothing function
// F19 differs between instruments [see end of INSTR1,2,3,....]
// all crucial changes happen in .sco

// init global variables
gdur1@global:k init 0            // grain center duration
grdd1@global:k init 0            // grain randomic duration range
gprt1@global:k init 0            // grain rise time
gamp1@global:k init 0            // global event overall amplitude
grd1@global:k init 0             // grain randomic frequency range
gfreq1@global:k init 0           // grain center frequency
gdel1@global:k init 0            // grain center delay
gph1@global:k init 0             // function table init phase
gran1@global:k init 0            // randomic frequency
grnd1@global:k init 0            // randomic duration

instr 1
  dur:i = p4 / 1000              // init deterministic trapezoid duration in secs
  del:i = p5 / 1000              // init trapezoid delay in secs
  rdd:i = p6 / 1000              // init randomic duration in secs
  prt:i = p7 + 0.1               // init rise (decay) factor ( plus a magic.. )
  ird:i = p8                     // init random frequency deviation
  freq:i = p9                    // init grain center frequency
  iph:i = p10                    // init table phase
  fun:i = p11                    // init audio function table
  rise:i = (dur + rdd) / prt     // rise time is a fraction of the trapezoid (fig.1)
  // duration.  example : idur = 40 msec
  // irdd = 5 msec
  // iprt = 4
  // irise = (40 + 5 ) / 4 = 11.25 msec
  sus:i = (dur + rdd) - (2 * rise) // compute sustain trapezoid time
  ggrain@global:i = dur + rdd + del // compute total grain duration
  goto start                     // jump to switch on timer activity
loop:
  dur = i(gdur1)                 // the actual idur value is "i-rated" from the free-
  // running function generator that works inside an
  // indipendent instrument (instr 11 for instr 1) and
  dur = dur / 1000               // converted from msec into secs.
  rdd = i(grnd1)                 // the same for irdd
  rdd = rdd / 1000
  del = i(gdel1)                 // the same for idel
  del = del / 1000
  prt = i(gprt1) + 0.1           // the same for iprt
  ird = i(gran1)                 // the same for ird
  freq = i(gfreq1)               // the same for ifreq
  iph = i(gph1)                  // the same for iph
  rise = (dur + rdd) / prt
  sus = dur + rdd - (2 * rise)
  ggrain = dur + rdd + del
  // print    gigrain,idur,irdd,idel                  ;PRINT VALUES IF YOU WANT...
  // icount   not defined
start:
  timout 0, ggrain, cont         // if timer value is not zero
  // goto     cont
  reinit loop                    // else jump to a reinit section
cont:
  k1:k = linseg:k(0, rise, 1, sus, 1, rise, 0, del, 0) // generate linear grain
  // envelope (scaled to 1 )
  k2:k = tablei:k(1023 * k1, 19) // smooth envelope
  ga1@global:a = oscil:a(k2, ird + freq, fun, iph) // generate sound
endin

instr 11
  gdur1 = oscil1(0, 1, p3, p4)   // control function generator for idur
  gdel1 = oscil1(0, 1, p3, p5)   // idel
  grdd1 = oscil1(0, 1, p3, p6)   // irdd
  gprt1 = oscil1(0, 1, p3, p7)   // iprt
  grd1 = oscil1(0, 1, p3, p8)    // ird
  gfreq1 = oscil1(0, 1, p3, p9)  // ifreq
  gph1 = oscil1(0, 1, p3, p10)   // iph
  gamp1 = oscil1(0, 1, p3, p11)  // iamp
  gran1 = rand:k(grd1 / 2)       // frequency random generator
  grnd1 = rand:k(grdd1 / 2)      // duration random generator
endin

instr 21
  iscale:i = p4                  // read amplitude scale factor
  a1:a = ga1
  a2:a = delay(a1, 0.003)        // 3ms DELAY --
  a3:a = delay(a1, 0.007)        // 7ms |
  a4:a = delay(a1, 0.011)        // 11ms |
  a5:a = delay(a1, 0.015)        // 15ms > ADJUST VALUES....
  a6:a = delay(a1, 0.017)        // 17ms |
  a7:a = delay(a1, 0.023)        // 23ms |
  a8:a = delay(a1, 0.025)        // 25ms --
  as1:a = (a1 + a2 + a3 + a4) / 4 // premix and rescale first four pseudo voices
  as2:a = (a5 + a6 + a7 + a8) / 4 // premix and rescale last four pseudo voices
  outall (as1 + as2) * iscale * gamp1 // mixdown, final rescale ,overall adjust
  // and output sound samples.
  // out      a1 * iscale *  gkamp1
endin

// begin of second instrument triplet

instr 2                          // actual sound generator using values from instr 12
  dur:i = p4 / 1000              // init deterministic trapezoid duration in secs
  del:i = p5 / 1000              // init trapezoid delay in secs
  rdd:i = p6 / 1000              // init randomic duration in secs
  prt:i = p7 + 0.1               // init rise (decay) factor ( plus a magic.. )
  ird:i = p8                     // init random frequency deviation
  freq:i = p9                    // init grain center frequency
  iph:i = p10                    // init table phase
  fun:i = p11                    // init audio function table
  rise:i = (dur + rdd) / prt     // rise time is a fraction of the trapezoid (fig.1)
  // duration.  example : idur = 40 msec
  // irdd = 5 msec
  // iprt = 4
  // irise = (40 + 5 ) / 4 = 11.25 msec
  sus:i = (dur + rdd) - (2 * rise) // compute sustain trapezoid time
  ggrain = dur + rdd + del       // compute total grain duration
  goto start                     // jump to switch on timer activity
loop:
  dur = i(gdur1)                 // the actual idur value is "i-rated" from the free-
  // running function generator that works inside an
  // indipendent instrument (instr 11 for instr 1) and
  dur = dur / 1000               // converted from msec into secs.
  rdd = i(grnd1)                 // the same for irdd
  rdd = rdd / 1000
  del = i(gdel1)                 // the same for idel
  del = del / 1000
  prt = i(gprt1) + 0.1           // the same for iprt
  ird = i(gran1)                 // the same for ird
  freq = i(gfreq1)               // the same for ifreq
  iph = i(gph1)                  // the same for iph
  rise = (dur + rdd) / prt
  sus = dur + rdd - (2 * rise)
  ggrain = dur + rdd + del
  // print    icount,gigrain,idur,irdd,idel           ;PRINT VALUES IF YOU WANT...

  // ++++++++++++ timer section
start:
  timout 0, ggrain, cont         // if timer value is not zero
  // goto cont
  reinit loop                    // else jump to a reinit section
cont:
  k1:k = linseg:k(0, rise, 1, sus, 1, rise, 0, del, 0) // generate linear grain
  // envelope (scaled to 1 )
  k2:k = tablei:k(1023 * k1, 19) // smooth envelope
  // anything but F19 is a change
  ga1 = oscil:a(k2, ird + freq, fun, iph) // generate sound
  // +++++++++++
endin

instr 12                         // control function generator
  gdur1 = oscil1(0, 1, p3, p4)   // control function generator for idur
  gdel1 = oscil1(0, 1, p3, p5)   // idel
  grdd1 = oscil1(0, 1, p3, p6)   // irdd
  gprt1 = oscil1(0, 1, p3, p7)   // iprt
  grd1 = oscil1(0, 1, p3, p8)    // ird
  gfreq1 = oscil1(0, 1, p3, p9)  // ifreq
  gph1 = oscil1(0, 1, p3, p10)   // iph
  gamp1 = oscil1(0, 1, p3, p11)  // iamp
  gran1 = rand:k(grd1 / 2)       // frequency random generator
  grnd1 = rand:k(grdd1 / 2)      // duration random generator
endin

instr 22                         // mix-delay-rescale-out
  iscale:i = p4                  // read amplitude scale factor
  a1:a = ga1
  a2:a = delay(a1, 0.003)        // 3ms DELAY --
  a3:a = delay(a1, 0.007)        // 7ms |
  a4:a = delay(a1, 0.011)        // 11ms |
  a5:a = delay(a1, 0.015)        // 15ms > ADJUST VALUES....
  a6:a = delay(a1, 0.017)        // 17ms |
  a7:a = delay(a1, 0.023)        // 23ms |
  a8:a = delay(a1, 0.025)        // 25ms --
  as1:a = (a1 + a2 + a3 + a4) / 4 // premix and rescale first four pseudo voices
  as2:a = (a5 + a6 + a7 + a8) / 4 // premix and rescale last four pseudo voices
  outall (as1 + as2) * iscale * gamp1 // mixdown, final rescale ,overall adjust
  // and output sound samples.
  // out      a1 * iscale *  gkamp1
endin
</CsInstruments>
<CsScore>
// 2GRAIN.SCO
// For 2 truly independent voices of granular synthesis
// P3=3 SEC.
// Note: orch need not be changed, except if smoothing function (f19)
// For tablei (instr1,2,3,.....) is different for additional triplets
// All crucial changes between triplets [except for f19]
// Take place in the main instrument [instr1,2,3] for each triplet.

// CONTROL FUNCTIONS
// Each triplet has 1 set of functions corresponding to the p-fields
// Of the corresponding instrument: f11-18 [#1], 21-28 [#2],....
// There will be an finit error if they are not aligned
// Duration (the larger, the more sparse, e.g. >50 msec.)
f 11 0 512 -7 20 256 50 256 20 «  // [see p4 of instr1]
// f11 0 512 -7 10 256 100 256 10
// Delay (the smaller, the more fused, detached when >50 msec.)
// f12 0 512 -7 10  256 10 256 10                   ;[see p5]
// DURATION DEVIATION (durational irregularity)
// f13 0 512 -7 10 512 5 ;[see p6]
// f13 0 512 -7 20 512 1
// f13 0 512 -7 100 256 1 256 100
// f13 0 512 -7 100 256 200 50
// RISE/DECAY time
// CENTER FREQUENCY
// f15 0 512 -7 30 256 300 256 50 ;p8=30
// f25 0 512 -7 30 256 300 256 50
// DEVIATION FROM CENTER FREQUENCY
// F26 0 512 -7 50 100 100 412 400 ;quickly to 100 hz, then more slowly to 400 hz
// PHASE
// GLOBAL ENVELOPE
// SMOOTHING FUNCTION
// Not a success when combined with f19 ...
// F29 0 1025 8  1 256 .75 256 .9 256 .45 257 .1
// WAVEFORMS DETERMINE SOUND COLOR!
// f1 0 1024  10 0 1
// F1 0 1024 10 1 .5 .3 .1 ;"sine2". a little dull
// F2 0 1024 10 0 .01 1 0 5 0 ;"sine3", [strong 3rd & 5th partial], silvery
// F2 0 1024 9 .25 1 90 ;cosine, interesting dense sound; reduce ampscale

// Score for 2 triplets (1-2, 11-12, 21-22)
// Different waveforms under p11, same smoothing f19
// P1 p2  p3   p4     p5     p6     p7     p8     p9     p10    p11
//             dur    del    rndd   prt    rndf   freq   phas   ifun
//             dur    del    durdev rise   cf     cfdev         waveform
i 1 0 3 50 10 10 2 50 100 0 1  // ALTERED SINE
// I2 is more sparse, more detached, has a larger duration deviation,
// A lower frequency bottom, a different freq. deviation, and different phase,
// AS WELL AS A DIFFERENT WAVEFORM
i 2 0 3 100 50 50 2 30 50 180 2  // HYBRID SINE2/3
// functions 11-18 belong to i1 (first triplet), 21-28 to i2 (second triplet)
//          dur_f  del_f  rndd_f prt_f    rndf_f    freq_f phas_f amp_f
//             dur_f  del_f  dev_f  ris_f cf_f    dev_f  phas_f amp_f
i 11 0 3 11 12 13 14 15 16 17 18
i 12 0 3 21 22 23 24 25 26 27 28
// AMPSCALE [DEPENDS ON WAVEFORM
// May exceed 24k for all triplets,--experiment!]

// FIRST TRIPLET
i 21 0 3 .488
// Cosine  uses lower ampscale to avoid samples out of range
// i21 0   3    16000
//   SECOND TRIPLET [COSINE]
i 22 0      3       .488
e
</CsScore>
</CsoundSynthesizer>
