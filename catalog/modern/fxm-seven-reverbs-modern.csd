<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-seven-reverbs-modern.csd: Six Reverbs Compared
// Hans Mikelson. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 1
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

  ain:a = diskin2:a(sndin, rate)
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

  in1:a, in2:a diskin2 sndin, rate

  zaw in1, outch1
  zaw in2, outch2
  outs in1 * amp, in2 * amp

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

// hans reverb 1
instr 27

  dur:i = p3
  amp:i = p4
  iinch:i = p5
  fdbk1:i = p6
  fdbk2:i = p7
  fdbk3:i = p8
  fdbk4:i = p9
  fco1:i = p10
  fco2:i = p11
  fco3:i = p12
  fco4:i = p13
  tim1:i = p14 / 1000
  tim2:i = p15 / 1000
  tim3:i = p16 / 1000
  tim4:i = p17 / 1000
  ioutch:i = p18
  fchp:i = p19

  flt1:a init 0
  flt2:a init 0
  flt3:a init 0
  flt4:a init 0

  sig:a = zar(iinch)

  del1:a = delay(sig + fdbk1 * flt1 + fdbk2 * flt2 - fdbk3 * flt3 - fdbk4 * flt4, tim1) // loop 1
  del2:a = delay(sig - fdbk1 * flt1 + fdbk2 * flt2 - fdbk3 * flt3 + fdbk4 * flt4, tim2) // loop 2
  del3:a = delay(sig + fdbk1 * flt1 - fdbk2 * flt2 + fdbk3 * flt3 - fdbk4 * flt4, tim3) // loop 3
  del4:a = delay(sig - fdbk1 * flt1 - fdbk2 * flt2 + fdbk3 * flt3 + fdbk4 * flt4, tim4) // loop 4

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

// hans reverb 2
instr 28

  dur:i = p3
  amp:i = p4
  iinch:i = p5
  fdbk1:i = p6
  fdbk2:i = p7
  fdbk3:i = p8
  fco1:i = p9
  fco2:i = p10
  fco3:i = p11
  tim1:i = p12 / 1000
  tim2:i = p13 / 1000
  tim3:i = p14 / 1000
  ioutch:i = p15

  flt1:a init 0
  flt2:a init 0
  flt3:a init 0

  sig:a = zar(iinch)

  del1:a = delay(sig + fdbk1 * flt1 - fdbk2 * flt2 - fdbk3 * flt3, tim1) // loop 1
  del2:a = delay(sig - fdbk1 * flt1 + fdbk2 * flt2 - fdbk3 * flt3, tim2) // loop 2
  del3:a = delay(sig - fdbk1 * flt1 - fdbk2 * flt2 + fdbk3 * flt3, tim3) // loop 3

  flt1 = butterlp(del1, fco1)
  flt2 = butterlp(del2, fco2)
  flt3 = butterlp(del3, fco3)

  aout:a = flt1 + flt2 + flt3                             // combine outputs
  zaw aout, ioutch

endin

// hans reverb 3
instr 29

  dur:i = p3
  amp:i = p4
  iinch:i = p5
  fdbk1:i = p6
  fdbk2:i = p7
  fco1:i = p8
  fco2:i = p9
  tim1:i = p10 / 1000
  tim2:i = p11 / 1000
  ioutch:i = p12

  flt1:a init 0
  flt2:a init 0

  sig:a = zar(iinch)

  del1:a = delay(sig + flt1 * fdbk1 - flt2 * fdbk2, tim1)
  del2:a = delay(sig - flt1 * fdbk1 + flt2 * fdbk2, tim2)

  flt1 = butterlp(del1, fco1)
  flt2 = butterlp(del2, fco2)

  aout:a = flt1 + flt2
  zaw aout, ioutch

endin

// output for reverb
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

// output for reverb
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

// mono output for reverb
instr 92

  dur:i = p3
  igain:i = p4
  inch1:i = p5

  dclik:k = linseg:k(0, 0.002, igain, dur - 0.004, igain, 0.002, 0)

  in1:a = zar(inch1)
  outs in1 * dclik, in1 * dclik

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

// a0 0 47

// IMPULSE RESPONSE
//   Sta  Dur  Amp    OutCh  Fco
// i1 0    .1   30000  1      5000

// DRY SOUND
//  Sta Dur Amp Rate Soundin                 OutCh1 OutCh2
i 3 0   2.4 .8  1    "110 Kool Skool II.wav" 1      2

// ECHO REVERB
//  Sta Dur Amp Rate Soundin                 OutCh1 OutCh2
i 3 5   2.4 .8  1    "110 Kool Skool II.wav" 1      2
//   Sta Dur Amp InCh FdBack1 FdBack2 Fco1 Fco2 Time1 Time2 OutCh
i 29 5.0 5.0 1   1    .45     .45     8070 6303 259   453   5
i 29 5.0 5.0 1   2    .45     .45     8260 6703 241   451   6
//   Sta Dur Amp InCh1 InCh2
i 91 5.0 5.0 .5  5     6

// BATHROOM REVERB
//  Sta Dur Amp Rate Soundin                 OutCh1 OutCh2
i 3 10  2.4 .8  1    "110 Kool Skool II.wav" 1      2
//   Sta  Dur Amp InCh FdBack1 FdBack2 FdBack3 FdBack4 Fco1 Fco2 Fco3 Fco4 Time1 Time2 Time3 Time4 OutCh HPFco
i 27 10.0 5.0 1   1    .28     .28     .28     .28     8010 6500 5140 4200 25    45    58    73    3
    200
i 27 10.0 5.0 1   2    .28     .28     .28     .28     8200 6530 5100 4220 22    41    53    77    4
    200
//   Sta  Dur Amp InCh1 InCh2
i 91 10.0 5.0 .4  3     4

// LIVE ROOM REVERB
//  Sta Dur Amp Rate Soundin                 OutCh1 OutCh2
i 3 15  2.4 .8  1    "110 Kool Skool II.wav" 1      2
//   Sta  Dur Amp InCh FdBack1 FdBack2 FdBack3 FdBack4 Fco1 Fco2 Fco3 Fco4 Time1 Time2 Time3 Time4 OutCh HPFco
i 27 15.0 5.0 1   1    .28     .28     .28     .28     8010 6500 5140 4200 45    73    104   163   3
    200
i 27 15.0 5.0 1   2    .28     .28     .28     .28     8200 6530 5100 4220 42    74    103   154   4
    200
//   Sta  Dur Amp InCh1 InCh2
i 91 15.0 5.0 .4  3     4

// MEDIUM ROOM REVERB
//  Sta Dur Amp Rate Soundin                 OutCh1 OutCh2
i 3 20  2.4 .8  1    "110 Kool Skool II.wav" 1      2
//   Sta  Dur Amp InCh FdBack1 FdBack2 FdBack3 FdBack4 Fco1 Fco2 Fco3 Fco4 Time1 Time2 Time3 Time4 OutCh HPFco
i 27 20.0 5.0 1   1    .25     .25     .25     .25     4010 3500 2140 1200 45    73    104   163   3
    200
i 27 20.0 5.0 1   2    .25     .25     .25     .25     4200 3530 2100 1220 42    74    103   154   4
    200
//   Sta  Dur Amp InCh1 InCh2
i 91 20.0 5.0 .4  3     4

// DEAD ROOM REVERB
//  Sta Dur Amp Rate Soundin                 OutCh1 OutCh2
i 3 25  2.4 .8  1    "110 Kool Skool II.wav" 1      2
//   Sta  Dur Amp InCh FdBack1 FdBack2 FdBack3 FdBack4 Fco1 Fco2 Fco3 Fco4 Time1 Time2 Time3 Time4 OutCh HPFco
i 27 25.0 5.0 1   1    .25     .25     .25     .25     2010 1500 840  400  45    73    104   163   3
    100
i 27 25.0 5.0 1   2    .25     .25     .25     .25     2200 1530 800  420  42    74    103   154   4
    100
//   Sta  Dur Amp InCh1 InCh2
i 91 25.0 5.0 .4  3     4

// LIVE LARGE ROOM REVERB
//  Sta Dur Amp Rate Soundin                 OutCh1 OutCh2
i 3 30  2.4 .8  1    "110 Kool Skool II.wav" 1      2
//   Sta  Dur Amp InCh FdBack1 FdBack2 FdBack3 Fco1 Fco2 Fco3 Time1 Time2 Time3 OutCh
i 28 30.0 5.0 1   1    .4      .4      .4      8070 6303 4083 68    154   273   3
i 28 30.0 5.0 1   2    .4      .4      .4      8260 6703 4083 61    152   277   4
//   Sta  Dur Amp InCh1 InCh2
i 91 30.0 5.0 .2  3     4

// DEAD LARGE ROOM REVERB
//  Sta Dur Amp Rate Soundin                 OutCh1 OutCh2
i 3 35  2.4 .8  1    "110 Kool Skool II.wav" 1      2
//   Sta  Dur Amp InCh FdBack1 FdBack2 FdBack3 Fco1 Fco2 Fco3 Time1 Time2 Time3 OutCh
i 28 35.0 5.0 1   1    .4      .4      .4      4070 2303 1083 68    154   273   3
i 28 35.0 5.0 1   2    .4      .4      .4      4260 2703 1083 61    152   277   4
//   Sta  Dur Amp InCh1 InCh2
i 91 35.0 5.0 .2  3     4

// CATHEDRAL REVERB
//  Sta Dur Amp Rate Soundin                 OutCh1 OutCh2
i 3 40  2.4 .8  1    "110 Kool Skool II.wav" 1      2
//   Sta  Dur Amp InCh FdBack1 FdBack2 FdBack3 FdBack4 Fco1 Fco2 Fco3 Fco4 Time1 Time2 Time3 Time4 OutCh HPFco
i 27 40.0 7.0 1   1    .28     .28     .28     .28     8010 6500 4140 2200 75    163   294   493   3
    200
i 27 40.0 7.0 1   2    .28     .28     .28     .28     8200 6530 4100 2220 72    164   293   474   4
    200
//   Sta  Dur Amp InCh FdBack1 FdBack2 FdBack3 Fco1 Fco2 Fco3 Time1 Time2 Time3 OutCh
i 28 40.0 7.0 1   3    .45     .47     .48     6070 4303 2083 68    204   373   5
i 28 40.0 7.0 1   4    .45     .47     .48     6260 4703 2083 61    202   377   6
//   Sta  Dur Amp InCh1 InCh2
i 91 40.0 7.0 .1  3     4
i 91 40.0 7.0 .1  5     6

// SMOOTHIE
// IMPULSE RESPONSE
//   Sta  Dur  Amp    OutCh  Fco
// i1 47   .1   30000  1      8000
//     Sta  Dur  Amp  Rate  Soundin  OutCh1  OutCh2
//     Sta  Dur  Amp  InCh  FdBack1  FdBack2  FdBack3  FdBack4  Fco1  Fco2  Fco3  Fco4  Time1  Time2  Time3  Time4  OutCh  HPFco
//     Sta  Dur  Amp  InCh  FdBack1  FdBack2  FdBack3  Fco1  Fco2  Fco3  Time1  Time2  Time3  OutCh
//     Sta  Dur  Amp  InCh  FdBack1  FdBack2  FdBack3  Fco1  Fco2  Fco3  Time1  Time2  Time3  OutCh
//     Sta  Dur  Amp  InCh  FdBack1  FdBack2  Fco1  Fco2  Time1  Time2  OutCh
//     Sta  Dur  Amp  InCh1  InCh2
</CsScore>
</CsoundSynthesizer>
