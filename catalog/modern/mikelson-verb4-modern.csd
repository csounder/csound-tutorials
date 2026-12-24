<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-verb4-modern.csd: Feedback Reverb on Drums
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 2
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

zakinit 30, 30

// noise click for testing the decay curve of the reverb.
instr 1

  dur:i = p3
  iamp:i = p4
  ioutch:i = p5
  fco:i = p6

  kamp:k = linseg:k(0, 0.002, iamp, 0.002, 0, dur - 0.004, 0)
  aout:a = rand:a(kamp)

  filt:a = butterlp(aout, fco)
  zaw filt, ioutch
  outs aout, aout

endin

// disk input mono
instr 2

  amp:i = p4
  rate:i = p5
  sndin:i = p6
  ioutch:i = p7

  ain:a = diskin:a("dl_break1.aif", rate)
  zaw ain, ioutch
  outs ain * amp, ain * amp

endin

// disk input stereo
instr 3

  amp:i = p4
  rate:i = p5
  sndin:i = p6
  outch1:i = p7
  outch2:i = p8

  in1:a = diskin:a("dl_break1.aif", rate)

  in2:a = in1

  zaw in1, outch1
  zaw in2, outch2
  outs in1 * amp, in2 * amp

endin

// noise click for testing the decay curve of the reverb.
instr 4

  dur:i = p3
  iamp:i = p4
  ioutch:i = p5
  fco:i = p6

  kamp:k = linseg:k(0, 0.002, iamp, 0.002, 0, dur - 0.004, 0)
  aout:a = rand:a(kamp)

  zaw aout, ioutch
  outs aout, aout

endin

// band-limited impulse
instr 5

  amp:i = p4
  fqc:i = cpspch(p5)
  ioutch:i = p6

  pulse:a = buzz(1, fqc, sr / 2 / fqc, 1)                 // avoid aliasing

  zaw pulse * amp, ioutch
  outs pulse * amp, pulse * amp

endin

// 4 delay multiple feedback reverb
instr 27

  dur:i = p3
  amp:i = p4
  iinch:i = p5
  fdbk:i = p6 / 4
  fco1:i = p7
  fco2:i = p7 * p9 / (p9 + p10 * (1 - p8))
  fco3:i = p7 * p9 / (p9 + p11 * (1 - p8))
  fco4:i = p7 * p9 / (p9 + p12 * (1 - p8))
  tim1:i = p9 / 1000
  tim2:i = p10 / 1000
  tim3:i = p11 / 1000
  tim4:i = p12 / 1000
  ioutch:i = p13
  fchp:i = p14

  flt1:a init 0
  flt2:a init 0
  flt3:a init 0
  flt4:a init 0

  sig:a = zar(iinch)

  del1:a = delay(sig + (flt1 + flt2 - flt3 - flt4) * fdbk, tim1) // Loop 1
  del2:a = delay(sig + (-flt1 + flt2 - flt3 + flt4) * fdbk, tim2) // Loop 2
  del3:a = delay(sig + (flt1 - flt2 + flt3 - flt4) * fdbk, tim3) // Loop 3
  del4:a = delay(sig + (-flt1 - flt2 + flt3 + flt4) * fdbk, tim4) // Loop 4

  flt11:a = butterlp(del1, fco1)
  flt21:a = butterlp(del2, fco2)
  flt31:a = butterlp(del3, fco3)
  flt41:a = butterlp(del4, fco4)
  flt1 = butterhp(flt11, fchp)
  flt2 = butterhp(flt21, fchp)
  flt3 = butterhp(flt31, fchp)
  flt4 = butterhp(flt41, fchp)

  aout:a = flt1 + flt2 + flt3 + flt4                      // combine outputs

  zaw aout, ioutch

endin

// 3 delay multiple feedback reverb
instr 28

  dur:i = p3
  amp:i = p4
  iinch:i = p5
  fdbk:i = p6 / 3
  fco1:i = p7
  fco2:i = p7 * p9 / (p9 + p10 * (1 - p8))
  fco3:i = p7 * p9 / (p9 + p11 * (1 - p8))
  tim1:i = p9 / 1000
  tim2:i = p10 / 1000
  tim3:i = p11 / 1000
  ioutch:i = p12

  flt1:a init 0
  flt2:a init 0
  flt3:a init 0

  sig:a = zar(iinch)

  del1:a = delay(sig + (flt1 - flt2 - flt3) * fdbk, tim1) // Loop 1
  del2:a = delay(sig + (-flt1 + flt2 - flt3) * fdbk, tim2) // Loop 2
  del3:a = delay(sig + (-flt1 - flt2 + flt3) * fdbk, tim3) // Loop 3

  flt1 = butterlp(del1, fco1)
  flt2 = butterlp(del2, fco2)
  flt3 = butterlp(del3, fco3)

  aout:a = flt1 + flt2 + flt3                             // combine outputs
  zaw aout, ioutch

endin

// 2 delay multiple feedback reverb
instr 29

  dur:i = p3
  amp:i = p4
  iinch:i = p5
  fdbk:i = p6 / 2
  fco1:i = p7
  fco2:i = p7 * p9 / (p9 + p10 * (1 - p8))
  tim1:i = p9 / 1000
  tim2:i = p10 / 1000
  ioutch:i = p11

  flt1:a init 0
  flt2:a init 0

  sig:a = zar(iinch)

  del1:a = delay(sig + (flt1 - flt2) * fdbk, tim1)
  del2:a = delay(sig + (flt2 - flt1) * fdbk, tim2)

  flt1 = butterlp(del1, fco1)
  flt2 = butterlp(del2, fco2)

  aout:a = flt1 + flt2
  zaw aout, ioutch

endin

// 3 delay multiple feedback reverb
instr 34

  dur:i = p3
  amp:i = p4
  iinch:i = p5
  fdbk:i = p6 / 3
  fco1:i = p7
  fco2:i = p7 * p9 / (p9 + p10 * (1 - p8))
  fco3:i = p7 * p9 / (p9 + p11 * (1 - p8))
  tim1:i = p9 / 1000
  tim2:i = p10 / 1000
  tim3:i = p11 / 1000
  ioutch:i = p12
  fchp:i = p13

  flt1:a init 0
  flt2:a init 0
  flt3:a init 0

  sig:a = zar(iinch)

  del1:a = delay(sig + (flt1 - flt2 - flt3) * fdbk, tim1) // Loop 1
  del2:a = delay(sig + (-flt1 + flt2 - flt3) * fdbk, tim2) // Loop 2
  del3:a = delay(sig + (-flt1 - flt2 + flt3) * fdbk, tim3) // Loop 3

  flt11:a = butterlp(del1, fco1)
  flt21:a = butterlp(del2, fco2)
  flt31:a = butterlp(del3, fco3)
  flt1 = butterlp(flt11, fchp)
  flt2 = butterlp(flt21, fchp)
  flt3 = butterlp(flt31, fchp)

  aout:a = flt1 + flt2 + flt3                             // combine outputs
  zaw aout, ioutch

endin

// 2 delay multiple feedback reverb
instr 35

  dur:i = p3
  amp:i = p4
  iinch:i = p5
  fdbk:i = p6 / 2
  fco1:i = p7
  fco2:i = p7 * p9 / (p9 + p10 * (1 - p8))
  tim1:i = p9 / 1000
  tim2:i = p10 / 1000
  ioutch:i = p11
  fchp:i = p12

  flt1:a init 0
  flt2:a init 0

  sig:a = zar(iinch)

  del1:a = delay(sig + (flt1 - flt2) * fdbk, tim1)
  del2:a = delay(sig + (flt2 - flt1) * fdbk, tim2)

  flt11:a = butterlp(del1, fco1)
  flt21:a = butterlp(del2, fco2)
  flt1 = butterhp(flt11, fchp)
  flt2 = butterhp(flt21, fchp)

  aout:a = flt1 + flt2
  zaw aout, ioutch

endin

// 4 delay multiple feedback reverb
instr 36

  dur:i = p3
  amp:i = p4
  iinch:i = p5
  fdbk:i = p6 / 4
  fco1:i = p7
  fco2:i = p7 * p9 / (p9 + p10 * (1 - p8))
  fco3:i = p7 * p9 / (p9 + p11 * (1 - p8))
  fco4:i = p7 * p9 / (p9 + p12 * (1 - p8))
  tim1:i = p9 / 1000
  tim2:i = p10 / 1000
  tim3:i = p11 / 1000
  tim4:i = p12 / 1000
  ioutch:i = p13
  fchp:i = p14

  flt1:a init 0
  flt2:a init 0
  flt3:a init 0
  flt4:a init 0

  // asig     zar       iinch
  sig1:a = zar(iinch)
  sig:a = reverb2(sig1, 0.5, 1)

  del1:a = delay(sig + (flt1 + flt2 - flt3 - flt4) * fdbk, tim1) // Loop 1
  del2:a = delay(sig + (-flt1 + flt2 - flt3 + flt4) * fdbk, tim2) // Loop 2
  del3:a = delay(sig + (flt1 - flt2 + flt3 - flt4) * fdbk, tim3) // Loop 3
  del4:a = delay(sig + (-flt1 - flt2 + flt3 + flt4) * fdbk, tim4) // Loop 4

  // fc, vol, q
  flt1 = pareq(del1, fco1, 0.5, 0.4, 2)
  flt2 = pareq(del2, fco2, 0.5, 0.4, 2)
  flt3 = pareq(del3, fco3, 0.5, 0.4, 2)
  flt4 = pareq(del4, fco4, 0.5, 0.4, 2)

  // arvb     reverb2   aflt1+aflt2+aflt3+aflt4, .5, .5
  // aout     butterhp  arvb, 140 ; Combine outputs
  aout:a = butterhp(flt1 + flt2 + flt3 + flt4, 140)       // combine outputs

  zaw aout, ioutch

endin

// 3 delay multiple feedback reverb
instr 37

  dur:i = p3
  amp:i = p4
  iinch:i = p5
  fdbk:i = p6 / 3
  fco1:i = p7
  fco2:i = p7 * p9 / (p9 + p10 * (1 - p8))
  fco3:i = p7 * p9 / (p9 + p11 * (1 - p8))
  tim1:i = p9 / 1000
  tim2:i = p10 / 1000
  tim3:i = p11 / 1000
  ioutch:i = p12

  flt1:a init 0
  flt2:a init 0
  flt3:a init 0

  sig1:a = zar(iinch)
  sig:a = reverb2(sig1, 0.5, 1)
  // asig     zar       iinch

  del1:a = delay(sig + (flt1 - flt2 - flt3) * fdbk, tim1) // Loop 1
  del2:a = delay(sig + (-flt1 + flt2 - flt3) * fdbk, tim2) // Loop 2
  del3:a = delay(sig + (-flt1 - flt2 + flt3) * fdbk, tim3) // Loop 3

  flt1 = pareq(del1, fco1, 0.5, 0.4, 2)
  flt2 = pareq(del2, fco2, 0.5, 0.4, 2)
  flt3 = pareq(del3, fco3, 0.5, 0.4, 2)

  // arvb     reverb2   aflt1+aflt2+aflt3, .5, .5
  aout:a = butterhp(flt1 + flt2 + flt3, 140)              // combine outputs
  zaw aout, ioutch

endin

// 2 delay multiple feedback reverb
instr 38

  dur:i = p3
  amp:i = p4
  iinch:i = p5
  fdbk:i = p6 / 2
  fco1:i = p7
  fco2:i = p7 * p9 / (p9 + p10 * (1 - p8))
  tim1:i = p9 / 1000
  tim2:i = p10 / 1000
  ioutch:i = p11

  flt1:a init 0
  flt2:a init 0

  sig1:a = zar(iinch)
  sig:a = reverb2(sig1, 0.5, 1)
  // asig     zar       iinch

  del1:a = delay(sig + (flt1 - flt2) * fdbk, tim1)
  del2:a = delay(sig + (flt2 - flt1) * fdbk, tim2)

  flt1 = pareq(del1, fco1, 0.5, 0.4, 2)
  flt2 = pareq(del2, fco2, 0.5, 0.4, 2)

  // aout     butterhp  arvb, 140       ; COMBINE OUTPUTS
  aout:a = butterhp(flt1 + flt2, 140)
  zaw aout, ioutch

endin

// Output For Mono Reverb
instr 90

  dur:i = p3
  igain:i = p4
  iinch:i = p5

  dclik:k = linseg:k(0, 0.002, igain, dur - 0.004, igain, 0.002, 0)

  ain:a = zar(iinch)
  outs ain * dclik, -ain * dclik                          // inverting one side makes the sound
endin                                                     // seem to come from all around you.

// this may cause some problems with certain
// surround sound systems

// output for stereo reverb
instr 91

  dur:i = p3
  igain:i = p4
  inch1:i = p5
  inch2:i = p6

  dclik:k = linseg:k(0, 0.002, igain, dur - 0.004, igain, 0.002, 0)

  in1:a = zar(inch1)
  in2:a = zar(inch2)
  outs in1 * dclik, in2 * dclik

endin

// clear ZAK
instr 99
  zacl 0, 30
endin
</CsInstruments>
<CsScore>
// MULTI-FEEDBACK REVERBS
// CODED SEPTEMBER 1998
// BY HANS MIKELSON

a0 0 47

// IMPULSE RESPONSE
//   Sta  Dur  Amp    OutCh  Fco
// i1 0    .1   30000  1      5000

// DRY SOUND
//  Sta Dur Amp Rate Soundin OutCh1 OutCh2
i 3 0   2.4 .8  1    11      1      2

// ECHO REVERB
//  Sta Dur Amp Rate Soundin OutCh1 OutCh2
i 3 5   2.4 .8  1    11      1      2
//   Sta Dur Amp InCh FdBack Fco  Fadj Time1 Time2 OutCh
i 38 5.0 5.0 1   1    .45    8070 .8   259   453   5
i 38 5.0 5.0 1   2    .45    8070 .8   241   451   6
//   Sta Dur Amp InCh1 InCh2
i 91 5.0 5.0 .5  5     6

// BATHROOM REVERB
//  Sta Dur Amp Rate Soundin OutCh1 OutCh2
i 3 10  2.4 .8  1    11      1      2
//   Sta  Dur Amp InCh FdBack Fco  Fadj Time1 Time2 Time3 Time4 OutCh HPFco
i 36 10.0 5.0 1   1    1.1    8000 .8   25    45    58    73    3     200
i 36 10.0 5.0 1   2    1.1    8000 .8   22    41    53    77    4     200
//   Sta  Dur Amp InCh1 InCh2
i 91 10.0 5.0 .4  3     4

// LIVE ROOM REVERB
// Impulse Response
//   Sta  Dur  Amp    OutCh  Fco
// i1 15   .1   15000  1      5000
// i1 15   .1   15000  2      5000
//  Sta Dur Amp Rate Soundin OutCh1 OutCh2
i 3 15  2.4 .8  1    11      1      2
//   Sta  Dur Amp InCh FdBack Fco  Fadj Time1 Time2 Time3 Time4 OutCh HPFco
i 36 15.0 4.0 1   1    1.1    8010 .8   45    73    104   163   3     200
i 36 15.0 4.0 1   2    1.1    8200 .8   42    74    103   154   4     200
//   Sta  Dur Amp InCh1 InCh2
i 91 15.0 4.0 2   3     4

// MEDIUM ROOM REVERB
//   Sta  Dur  Amp  Rate  Soundin  OutCh1  OutCh2
// I3 20   2.4  .8   1     11       1       2
//     Sta  Dur  Amp  InCh  FdBack   Fco1  Fadj  Time1  Time2  Time3  Time4  OutCh  HPFco
// I27 20.0  5.0  1    1     1.0      4010  .8    45     73     104    163    3      200
// I27 20.0  5.0  1    2     1.0      4200  .8    42     74     103    154    4      200
//     Sta  Dur   Amp  InCh1  InCh2
// i91 20.0  5.0   .4   3      4

// DEAD ROOM REVERB
//   Sta  Dur  Amp  Rate  Soundin  OutCh1  OutCh2
// I3 25   2.4  .8   1     11       1       2
//     Sta  Dur  Amp  InCh  FdBack   Fco   Fadj  Time1  Time2  Time3  Time4  OutCh  HPFco
// I27 25.0  5.0  1    1     .25      2010  .8    45     73     104    163    3      100
// I27 25.0  5.0  1    2     .25      2200  .8    42     74     103    154    4      100
//     Sta  Dur   Amp  InCh1  InCh2
// i91 25.0  5.0   .4   3      4

// LIVE LARGE ROOM REVERB
//   Sta  Dur  Amp    OutCh  Fco
// i1 30   .1   15000  1      5000
// i1 30   .1   15000  2      5000
//  Sta Dur Amp Rate Soundin OutCh1 OutCh2
i 3 30  2.4 .8  1    11      1      2
//   Sta  Dur Amp InCh FdBack Fco  Fadj Time1 Time2 Time3 OutCh
i 37 30.0 4.0 1   1    1.2    4070 .9   68    151   273   3
i 37 30.0 4.0 1   2    1.2    4260 .9   62    133   231   4
//   Sta  Dur Amp InCh1 InCh2
i 91 30.0 4.0 .5  3     4

// DEAD LARGE ROOM REVERB
//  Sta Dur Amp Rate Soundin OutCh1 OutCh2
i 3 35  2.4 .8  1    11      1      2
//   Sta  Dur Amp InCh FdBack Fco  Fadj Time1 Time2 Time3 OutCh
i 37 35.0 5.0 1   1    1.2    1070 .8   68    154   273   3
i 37 35.0 5.0 1   2    1.2    1260 .8   61    152   277   4
//   Sta  Dur Amp InCh1 InCh2
i 91 35.0 5.0 .2  3     4

// CATHEDRAL REVERB
//  Sta Dur Amp Rate Soundin OutCh1 OutCh2
i 3 40  2.4 .8  1    11      1      2
//   Sta  Dur Amp InCh FdBack Fco1 Fadj Time1 Time2 Time3 Time4 OutCh HPFco
i 36 40.0 7.0 1   1    1.1    8010 .8   75    163   294   493   3     200
i 36 40.0 7.0 1   2    1.1    8200 .8   72    164   293   474   4     200
//   Sta  Dur Amp InCh FdBack1 Fco  Fadj Time1 Time2 Time3 OutCh
i 37 40.0 7.0 1   3    1.2     6070 .8   68    204   373   5
i 37 40.0 7.0 1   4    1.2     6260 .8   61    202   377   6
//   Sta  Dur Amp InCh1 InCh2
i 91 40.0 7.0 .5  3     4
i 91 40.0 7.0 .5  5     6

// CAVEMAN
// IMPULSE RESPONSE
//  Sta Dur Amp  OutCh Fco
i 1 47  .1  .504 1     8000
i 1 47  .1  .504 2     8000
//     Sta  Dur  Amp  Rate  Soundin  OutCh1  OutCh2
// I3   47   2.5  .8   1     11       1       2
//   Sta  Dur Amp InCh FdBack Fco  Fadj Time1 Time2 Time3 Time4 OutCh HPFco
i 36 47.0 2.0 1   1    1.5    3000 .8   5     18    24    30    3     400
i 36 47.0 2.0 1   2    1.5    3000 .8   7     11    29    34    4     400
//Sta Dur  Amp InCh FdBack Fco Fadj Time1 Time2 Time3 OutCh FcHP
i 37  47.0 2.0 1    3      1.0 2000 .7    48    57    83    5  // 1000
i 37  47.0 2.0 1    4      1.0 2000 .7    52    62    87    6  // 1000
//     Sta  Dur  Amp  InCh  FdBack  Fco   Fadj Time1  Time2  Time3  OutCh  FcHP
// I37  47.0 2.0  1    3     1.1     2200  .9   90     134    253    7      ;1300
// I37  47.0 2.0  1    4     1.1     2200  .9   95     132    217    8      ;1300
//     Sta  Dur  Amp  InCh  FdBack  Fco   Fadj  Time1  Time2  OutCh  FcHP
// I38  47.0 2.0  1    5     0.8     1000  .8    183    353    9      ;1800
// I38  47.0 2.0  1    6     0.8     1000  .8    181    321    10     ;1800
//   Sta  Dur Amp InCh1 InCh2
i 91 47.0 2.0 .75 3     4
i 91 47.0 2.0 .76 5     6
// i91  47.0 2.0  .72  7      8
// i91  47.0 2.0  .85  9      10
</CsScore>
</CsoundSynthesizer>
