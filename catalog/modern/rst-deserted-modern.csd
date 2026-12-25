<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-deserted-modern.csd: Deserted
// Jen Scaturro. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab3@global:i = ftgen(3, 0, 16384, 10, 1, 0, .9, 0, .8, 0, .7, 0, .6, 0, .5, 0, .4, 0, .3, 0, .2, 0, .1)
Tab4@global:i = ftgen(4, 0, 4096, 10, 1, 0, .5, 0, .3, 0, .1, 0, .01, 0, .001)
Tab5@global:i = ftgen(5, 0, 4096, 10, 1, .9, .8, .7, .6, .5, .4, .3, .2, .1)
Tab21@global:i = ftgen(21, 0, 512, 5, 1, 456, .0001)
Tab22@global:i = ftgen(22, 0, 512, 5, 1, 512, .004)
Tab31@global:i = ftgen(31, 0, 512, 7, 75, 80, 90, 20, 100, 20, 90, 60, 60, 76, 30, 128, 10, 256, 0)
Tab32@global:i = ftgen(32, 0, 512, 7, 100, 120, 0)
Tab44@global:i = ftgen(44, 0, 513, 9, 1, 1, 90)
Tab11@global:i = ftgen(11, 0, 512, 9, 10, 1, 0, 16, 1.5, 0, 22, 2, 0, 23, 1.5, 0)
Tab51@global:i = ftgen(51, 0, 513, 5, 256, 512, 1)
Tab52@global:i = ftgen(52, 0, 513, 5, 4096, 512, 1)

// DESERTED by Jen Scaturro
// created 5/97
// updated 9/97

// inits

gpansig1@global:a init 0
gpansig2@global:a init 0

// chowdrum 01
instr 30

  amp:i = ampdb(p4)               // p4=ampdb
  note:i = cpspch(p5)             // p5=oct.pitch
  onecycl:i = 1 / p3              // p6=mod freq
  amp2:i = p6 * p7                // p7=imax
  func1:i = p8                    // p8=func tables 31,32,33,34
  func2:i = p9                    // p9=same as p8

  k1:k = oscil:k(amp, onecycl, func1)
  k2:k = oscil:k(amp2, onecycl, func2)
  a1:a = oscil:a(k1, p6, 1)
  a2:a = oscil:a(k2, note + p6, 1)

  left:a = a1 * 0.5
  right:a = a1 * 0.5

  outs left / 32768, right / 32768

endin

// DRUM 01 (J. Fitch)
// instrument 4
// pitched drum
instr 4
  dur:i = p3                      // p4=amp
  amp7:i = p4                     // p5=pitch in CPS
  amp2:i = p4 * 0.8               // p6=pitch in CPS
  amp4:i = p4 * 0.3

  a5:a = randi:a(p4, 1500)
  a5 = oscili:a(a5, 1 / dur, 52)
  a5 = oscili:a(a5, p5 * 1.006, 1)

  a3:a = oscili:a(amp4, 1 / dur, 52)
  a3 = oscili:a(a3, 33.1, 11)

  a1:a = oscili:a(amp2, 1 / dur, 51)
  a1 = oscili:a(a1, p6 * 0.998, 1)
  right:a = (a1 + a3 + a5) * 0.5
  left:a = (a1 + a3 + a5) * 0.5

  outs left / 32768, right / 32768

  gpansig2 = (a1 + a3 + a5)

endin

// drum 02
// (spinoff of drum01 with no panning feature)

// instrument 44
// pitched drum
instr 44

  dur:i = p3                      // p4=amp
  amp7:i = p4                     // p5=pitch in CPS
  amp2:i = p4 * 0.8               // p6=pitch in CPS
  amp4:i = p4 * 0.3

  a5:a = randi:a(p4, 1500)
  a5 = oscili:a(a5, 1 / dur, 52)
  a5 = oscili:a(a5, p5 * 1.006, 1)

  a3:a = oscili:a(amp4, 1 / dur, 52)
  a3 = oscili:a(a3, 33.1, 11)

  a1:a = oscili:a(amp2, 1 / dur, 51)
  a1 = oscili:a(a1, p6 * 0.998, 1)
  right:a = ((a1 + a3 + a5) * 0.5) * p7
  left:a = ((a1 + a3 + a5) * 0.5) * (1 - p7)

  outs left / 32768, right / 32768
endin

// noiz 02
instr 2

  amp:i = ampdb(p4)               // p4=ampdb
  note:i = cpspch(p5)             // p5=oct.pitch

  k1:k = linseg:k(1, 0.05, 100, 0.2, 100, 2, 1, p3, 1)
  k2:k = rand:k(500, 1)
  a1:a = buzz(amp * 0.3, note, k1, 1)
  a2:a = buzz(amp, note * 0.5, k1, 1)
  a3:a = buzz(amp, note * 0.501, k1, 1)

  a4:a = oscil:a((a1 + a2 + a3) * 0.3, k2, 1)

  left:a = 0.5 * (a4)
  right:a = 0.5 * (a4)

  outs left / 32768, right / 32768

endin

// bass 01
instr 50

  amp:i = ampdb(p4)               // p4=ambdb
  note:i = cpspch(p5)             // p5=oct.pitch
  onecycl:i = 1 / p3

  k1:k = oscil:k(amp, onecycl, 21)
  a1:a = oscil:a(k1, note, 1)

  left:a = a1 * 0.5
  right:a = a1 * 0.5

  outs left / 32768, right / 32768
endin

// ring mod hi hat
instr 20

  amp:i = ampdb(p4)               // p4=ampdb
  note:i = cpspch(p5)             // p5=oct.pitch
  func1:i = p6                    // p6=f table (1, 4, 5)

  k1:k = linen:k(amp, 0, p3, 0)   // amp env
  k2:k = randi:k(k1, 1000)        // random number generator
  a1:a = oscil:a(k2, note, func1)

  left:a = a1 * 0.5
  right:a = a1 * 0.5

  outs left / 32768, right / 32768

endin

// pluck synth 01

instr 100

  amp:i = ampdb(p4)
  note:i = cpspch(p5)
  note2:i = cpspch(p6)
  dur:i = 1 / p3

  k1:k = oscil:k(amp, dur, 22)
  a1:a = pluck(k1, note2, note, 0, 3)
  left:a = a1 * 0.5
  right:a = a1 * 0.5

  outs left / 32768, right / 32768

endin

// wind
// instrument 2
// White noise at 333Hz with declicking

instr 21

  amp:i = ampdb(p4)
  winds:i = p10
  winde:i = 1 - p10
  valu1:i = 100
  valu2:i = 50

  freq:k = line:k(p7, p3, p8)
  band:k = line:k(p5, p3, p6)
  freq2:k = line:k(p7 - valu1, p3, p8 + valu2)
  band2:k = line:k(p5 + valu1, p3, p6 - valu2)

  env:a = linseg:a(0, p3 * (winds), 1, p3 * (winde), 0)
  a1:a = rand:a(amp)
  a2:a = butterbp(a1, freq, band)
  a3:a = butterbp(a2, freq2, band2)

  left:a = (a2 + a3) * env * p9
  right:a = (a2 + a3) * env * (1 - p9)

  outs left / 32768, right / 32768

endin

// CHIMES (J. Fitch)

instr 14                          // simple marimba
  // p5=PCH p4=amp p6=bias
  amp:i = ampdb(p4)

  i1:i = cpsoct(p5) * 1.2
  i2:i = log(i1) / 10.0 - p6
  k1:k = expseg:k(0.0001, 0.03, amp * 0.7, p3 - 0.03, 0.001) // env
  k25:k = linseg:k(1, 0.03, 1, p3 - 0.03, 3)
  k1 = k25 * k1
  k10:k = linseg:k(2.25, 0.03, 3, p3 - 0.03, 2) // power to partials
  a1:a = gbuzz(k1, i1, k10, 0, 35, 44)
  a2:a = reson(a1, 500, 50, 1)    // filt
  a3:a = reson(a2, 1500, 100, 1)  // filt
  a4:a = reson(a3, 2500, 150, 1)  // filt
  a5:a = reson(a4, 3500, 150, 1)  // filt
  a6:a = balance(a5, a1)
  i6:i = p6
  a7:a = a6 * i2
  a8:a = a6 * (1 - i2)

  outs (a7 * p7) / 32768, (a8 * (1 - p7)) / 32768

endin

// p1 = instr #
// p2 = start time
// p3 = duration
// p4 = amp
// p5 = pitch
// p6 = panning

// phasing synth

instr 77

  amp:i = ampdb(p4)
  note:i = cpspch(p5)

  k1:k = linen:k(amp, p6, p3, p7)

  a1:a = oscil:a(k1 * 0.18, note, 1)
  a2:a = oscil:a(k1 * 0.18, note * 1.008, 3, 0.02)
  a3:a = oscil:a(k1 * 0.18, note * 0.992, 1, 0.04)
  a4:a = oscil:a(k1 * 0.18, note * 2, 3, 0.06)
  a5:a = oscil:a(k1 * 0.18, note, 3, 0.08)
  a6:a = oscil:a(k1 * 0.18, note, 1, 0.1)

  osc1:k = oscil:k(10000, 1 / p3, 1)
  osc2:k = oscil:k(10000, 1 / p3, 1, 0.4)
  osc3:k = oscil:k(20000, 1 / p3, 1, 0.8)

  filt:a = butterbp((a1 + a2 + a3 + a4 + a5 + a6), osc1, 1000)
  filt2:a = butterbp((a1 + a2 + a3 + a4 + a5 + a6), osc2, 300)
  filt3:a = butterbp((a1 + a2 + a3 + a4 + a5 + a6), osc3, 20)

  left:a = ((filt + filt2 + filt3) + (a1 + a2 + a3 + a4 + a5 + a6) * 0.5) * p8
  right:a = ((filt + filt2 + filt3) + (a1 + a2 + a3 + a4 + a5 + a6) * 0.5) * (1 - p8)

  outs left / 32768, right / 32768

endin

// panning machine

instr 40

  beg:i = p4
  end:i = p5
  sus1:i = ((p3 - end) * (0.5)) - ((beg) * (0.5))
  place:i = p11

  kline:k = linseg:k(p6, beg, p7, sus1, p8, sus1, p9, end, p10) // pan trick control
  panb:k = oscil:k(1, kline, 1)   // pan oscil

  left1:a = ((1 - place) - panb) * gpansig1
  right1:a = (place + panb) * gpansig1

  outs left1 / 32768, right1 / 32768

  gpansig1 = 0

endin

// panning machine clone
instr 41

  beg:i = p4
  end:i = p5
  sus1:i = ((p3 - end) * (0.5)) - ((beg) * (0.5))
  place:i = p11

  kline:k = linseg:k(p6, beg, p7, sus1, p8, sus1, p9, end, p10)
  panb:k = oscil:k(1, kline, 1)   // pan oscil

  left2:a = ((1 - place) - panb) * gpansig2
  right2:a = (place + panb) * gpansig2

  outs left2 / 32768, right2 / 32768

  gpansig2 = 0

endin

// p1 = i#
// p2 = pan start
// p3 = pan dur
// p4 = sus time of note before pan trik
// p5 = sus time of note after pan trik
// p6 = starting panning freq
// p7 = mid 1 panning freq
// p8 = mid 2 panning freq
// p9 = mid 3 panning freq
// p10 = ending panning freq
// p11 = placement of pan start (0=L, .5=C, 1=R)

// end of orchestra file
</CsInstruments>
<CsScore>
// (chowdrum 01, drum 01, noiz 02, bass 01, ring mod hi hat, phasing synth)

// (PHASING SYNTH)

// (RING MOD HI HAT)

// (BASS 01)

// (PLUCK SYNTH 01)

// (CHOWDRUM 01)

// (CHIMES)

// (DRUM 01, DRUM 02, WIND)

// f7 0 512 7 0 96 1 224 1 92 0 ;(FM synth)

// f12 0 512 5 1 512 .0001
// (additive synth 01)

// f2 0 4096 7 0 500 1 500 .5 1500 1 2096 0 ;(fof synth 02, fof synth 01)

// f81 0 512 5 1 512 .004
// (ring mod kik 01)
// f82 0 512 5 1 512 .00012
// (ring mod kik 01)
// F83 0 4096 10 0 0 0 0 0 0 0 0 0 1 0 0 0 0 0 1.5 0 0 0 0 0 2 1.5
// (ring mod kik 01)

t 0 100 60 60 160 60 161 100

// WIND
//p1 p2  p3 p4 p5  p6 p7  p8  p9 p10
i 21 0   12 60 500 0  555 111 0  .2
i 21 4   8  70 400 .  444 .   .3 .6
i 21 6   8  75 300 .  333 .   .7 .7
i 21 8.5 7  77 .   .  222 .   .9 .9

i 21 12 12 70 500 0 666 444 .1 .4
i 21 15 15 76 600 . 333 333 .5 .7
i 21 17 7  73 500 . 444 .   .7 .7
i 21 18 .  70 400 . 333 333 .9 .8

i 21 20   12 72 500 0 555 333 .0 .4
i 21 24   8  74 600 . 444 .   .1 .6
i 21 28   6  71 500 . 333 .   .5 .7
i 21 28.5 7  70 .   . 666 .   .9 .9

i 21 32 12 76 500 0 666 222 .1 .6
i 21 35 15 72 500 . 333 333 .5 .7
i 21 37 7  74 600 . 444 .   .7 .7
i 21 38 .  72 300 . 333 333 .9 .8

i 21 40   15 70 500 0 555 111 0  .4
i 21 44   10 74 600 . 444 .   .5 .6
i 21 48   8  77 500 . 333 .   .7 .7
i 21 48.5 9  76 .   . 222 .   .9 .9

i 21 50 12 72 500 0 666 222 .1 .6
i 21 55 15 74 500 . 333 333 .5 .7
i 21 58 8  73 600 . 444 .   .7 .7
i 21 65 9  72 300 . 333 333 .9 .8

i 21 58 12 74 500 0 666 222 .1 .6
i 21 61 15 76 500 . 333 333 .5 .7
i 21 63 12 73 600 . 444 .   .7 .7
i 21 64 .  72 300 . 333 333 .9 .8

// end

// p1 = instr #
// p2 = start time
// p3 = duration
// p4 = rand amp (in db)
// p5 = line start amp
// p6 = line end amp
// p7 = line start freq
// p8 = line end freq
// p9 = left channel percentage
// p10 = wind time amount to get to max percentage

// CHIMES
// P1       p2        p3   p4        p5        p6   p7
//ins st   dur dB note  0   pan
i 14  10.6 20  10 10.25 .15 .97
i 14  11.9 .   15 9.72  .   1
i 14  13   .   25 9.65  .   1
i 14  14.3 .   25 10.69 .   .92
i 14  16   20  25 10    .   .96
i 14  16.8 .   30 10.25 .   .97
i 14  16.8 .   30 10.25 .   .97
i 14  17   .   35 9.68  .   1
i 14  17.5 .   45 10.64 .   .92
i 14  19   .   55 9.65  .   1
i 14  20   .   50 10.15 .   .97
i 14  20.5 20  65 10    .   .96
i 14  21.6 20  70 10.02 .15 .96
i 14  21.9 .   45 9.72  .   1
i 14  22.8 .   40 10.25 .   .97
i 14  23.4 .   80 10.60 .   .92
i 14  23.9 20  75 10.22 .15 .96
i 14  24.3 .   55 10.69 .   .92
i 14  25.5 20  80 10.28 .15 .96
i 14  26   20  75 10    .15 .96
i 14  26.8 .   60 10.25 .   .97
i 14  27.5 .   35 10.60 .   .92
i 14  29   .   45 9.65  .   1
i 14  30   .   50 10.15 .   .97
i 14  27   .   75 9.69  .   1
i 14  27.5 .   35 10.60 .   .92
i 14  29   .   45 9.65  .   1
i 14  30   .   50 10.15 .   .97
i 14  30.6 .   70 10.25 .   .97
i 14  31.9 .   45 9.78  .   1
i 14  33   .   80 9.68  .   1
i 14  33.7 .   75 10.60 .   .92
i 14  35.5 20  80 10.28 .15 .96
i 14  36   20  80 10.05 .15 .96
i 14  36.8 .   60 10.25 .   .97
i 14  43   .   80 9.65  .   1
i 14  25   20  80 10    .15 .96
i 14  25.2 20  75 10.02 .15 .96
i 14  26.2 .   40 10.29 .   .97
i 14  27   .   80 10.60 .   .92
i 14  28.2 20  75 10.22 .15 .96
i 14  29.7 .   80 10.61 .   .92
i 14  33.3 .   55 10.69 .   .92
i 14  34.5 20  80 10.28 .15 .96
i 14  35   20  80 10    .15 .96
i 14  36.8 .   60 10.25 .   .97

i 14 37   . 75 9.68  . 1
i 14 37.5 . 35 10.60 . .92
i 14 39   . 45 9.65  . 1

i 14 40   .       50 10.15 .   .97
i 14 40.6 .       70 10.25 .   .97
i 14 41.9 .       45 9.72  .   1
i 14 43.7 .       80 10.60 .   .92
i 14 44.3 .       55 10.69 .   .92
i 14 45.5 20      80 10.28 .15 .96
i 14 46   20      55 10    .15 .96
i 14 46.8 .       60 10.29 .   .97
i 14 46.8 .       60 10.25 .   .97
i 14 47   .       75 9.68  .   1
i 14 52.6 .       70 10.25 .   .97
i 14 53.9 .       65 10.62 .   1
i 14 54   .       60 9.68  .   1
i 14 55.5 .       55 10.60 .   .92
i 14 56   .       50 9.65  .   1
i 14 56   .       45 10.04 .   .97
i 14 57.6 9.06667 40 10.25 .   .97
i 14 58.9 7.76667 35 9.72  .   1
i 14 59   7.66667 30 9.65  .   1
i 14 60.7 5.96667 25 10.60 .   .92
i 14 61.3 5.36667 20 10.69 .   .92
i 14 62.5 4.16667 15 10.28 .15 .96
i 14 63   3.66667 10 10    .15 .96
i 14 64.8 1.86667 5  10.25 .   .97

i 14 10   20      35 10    .15 .96
i 14 11.2 20      65 10.02 .15 .96
i 14 12.2 .       30 10.25 .   .97
i 14 13   .       65 10.60 .   .92
i 14 13.2 20      65 10.22 .15 .96
i 14 13.7 .       70 10.60 .   .92
i 14 14.8 .       45 10.69 .   .92
i 14 16.5 20      70 10.28 .15 .96
i 14 16.9 20      70 10    .15 .96
i 14 17.8 .       50 10.25 .   .97
i 14 18   .       65 9.68  .   1
i 14 18.5 .       35 10.60 .   .92
i 14 19.4 .       45 9.65  .   1
i 14 20.2 .       50 10.15 .   .97
i 14 20.9 .       60 10.25 .   .97
i 14 22.9 .       45 9.72  .   1
i 14 23.2 .       70 9.65  .   1
i 14 23.9 .       70 10.60 .   .92
i 14 24.5 .       35 10.69 .   .92
i 14 25.7 .       25 10.28 .15 .96
i 14 26.9 .       60 10.25 .   .97
i 14 27   .       60 10.25 .   .97
i 14 29   .       75 9.68  .   1
i 14 29.5 .       55 10.64 .   .92
i 14 20   .       45 9.65  .   1
i 14 22.9 .       45 9.72  .   1
i 14 25   .       75 9.69  .   1
i 14 26.5 .       35 10.60 .   .92
i 14 28   .       45 9.65  .   1
i 14 22   .       50 10.15 .   .97
i 14 22.6 .       50 10.25 .   .97
i 14 22.9 .       45 9.78  .   1
i 14 33   .       75 9.68  .   1
i 14 33.7 .       75 10.60 .   .92
i 14 34.7 .       55 10.62 .   .92
i 14 35.8 20      80 10.28 .15 .96
i 14 36.5 20      80 10.05 .15 .96
i 14 38.9 .       60 10.25 .   .97
i 14 41   .       35 9.65  .   1
i 14 42.7 .       55 10.6  .   .92
i 14 43   20      80 10    .15 .96
i 14 44.2 20      35 10.02 .15 .96
i 14 45.2 .       40 10.29 .   .97
i 14 46   .       45 10.60 .   .92
i 14 47.2 20      75 10.22 .15 .96
i 14 48   .       80 10.41 .   .92
i 14 49.3 .       55 10.69 .   .92
i 14 50.5 20      80 10.28 .15 .96
i 14 51   20      80 10    .15 .96
i 14 52.8 .       60 10.25 .   .97
i 14 53   .       75 9.68  .   1
i 14 54.5 .       35 10.30 .   .92
i 14 55   .       45 9.22  .   1
i 14 56   .       50 10.48 .   .97
i 14 57.6 9.06667 70 10.78 .   .97
i 14 58.9 7.76667 45 9.72  .   1
i 14 59   7.66667 65 9.14  .   1
i 14 60.7 5.96667 45 10.90 .   .92
i 14 61.3 5.36667 80 10.12 .   .92
i 14 62.5 4.16667 70 10.47 .15 .96
i 14 63.8 2.86667 60 10.29 .   .97
i 14 64.8 1.86667 60 10.45 .   .97
i 14 65   1.66667 75 9.98  .   1

i 14 47.2 .  60 10.49 .   .97
i 14 48   .  65 10.32 .   .92
i 14 49.2 20 65 10.07 .15 .96

i 14 54   20      60 10    .15 .96
i 14 55.8 .       55 10.97 .   .97
i 14 56   .       50 9.44  .   1
i 14 57.5 9.16667 45 10.76 .   .92

i 14 58   8.66667 40 10.35 . .97
i 14 59.6 7.06667 35 10.24 . .97

i 14 60.8 5.86667 30 10.58 . .97
i 14 61.8 4.86667 25 10.25 . .97
i 14 62   4.66667 20 9.93  . 1
i 14 63.5 3.16667 15 10.73 . .92
i 14 64   2.66667 10 9.12  . 1
i 14 65   1.66667 10 10.63 . .97

// part 2

// end

// BASS 01
// p1       p2        p3   p4   p5
// ins st        dur  dB   note

// PHASING SYNTH
// ins st   dur  dB   note A    R    pan

// CHOW DRUM 01
// P1       p2   p3   p4   p5   p6   p7   p8   p9
// ins st   dur  dB   note modfq     IMAX F1   F2

// DRUM 02
// p1  p2   p3   p4   p5   p6   p7
// in       st        dur  amp       cps1 cps2 pan

// snares

// 2222222222222222222222222222222222222222222222222222

// PLUCK SNARE
// ins st   dur  amp  note

// WIND (USED WITH PLUCK SNARE)
// P1  p2   p3   p4   p5   p6   p7   p8   p9   p10
// i   st   dur  rand stA  endA stHz endHz     L%   t2max

// CHOWDRUM 01
// P1  p2   p3   p4   p5   p6   p7   p8   p9
// ins st   dur  dB   note modfq     IMAX F1   F2

// DRUM 01 - low snares
// p1  p2   p3   p4   p5   p6
// in  st   dur  amp  cps1 cps2

// DRUM 02 - more low snares
// P1  p2        p3   p4        p5        p6        p7
// in  st        dur  amp       cps1 cps2 pan

// NOIZ 02
// p1  p2   p3   p4   p5
// ins st   dur  dB   note

// fill:

// BASS 01
// p1  p2   p3   p4   p5
// ins st   dur  dB   note

// octave up
// p1  p2   p3   p4   p5
// ins st   dur  dB   note

// PHASING SYNTH
// ins st   dur  dB   note      A    R    pan

// ins st   dur  dB   note A    R    pan

// RING MOD HI HAT
// p1  p2   p3   p4   p5   p6
// ins st   dur  dB   note f (1,4,5)

// PANNING MACHINE

// P1  p2   p3   p4   p5   p6   p7   p8   p9   p10  p11
// i   p st p dur     susA susR Hz1  Hz2  Hz3  Hz4  Hz5  place

// p1 = i#
// p2 = pan start
// p3 = pan dur
// p4 = sus time of note before pan trik
// p5 = sus time of note after pan trik
// p6 = starting panning freq
// p7 = mid 1 panning freq
// p8 = mid 2 panning freq
// p9 = mid 3 panning freq
// p10 = ending panning freq
// p11 = placement of pan start (0=L, .5=C, 1=R)

// 3333333333333333333333333333333333333333333333333333

// PLUCK SNARE
// ins st   dur  amp  note

// WIND

// CHOWDRUM 01

// P1  p2   p3   p4   p5   p6   p7   p8   p9
// ins st   dur  dB   note modfq     IMAX F1   F2

// DRUM 01 - dull bells
// p1  p2   p3   p4   p5   p6
// in  st   dur  amp  cps1 cps2

// DRUM 02 - fast rumbling drums
// p1  p2        p3   p4   p5   p6   p7
// in  st        dur  amp  cps1 cps2 pan

// NOIZ 02
// p1  p2   p3   p4   p5
// ins st   dur  dB   note

// fill:

// BASS 01
// p1  p2   p3   p4   p5
// ins st   dur  dB   note

// octave up
// p1  p2   p3   p4   p5
// ins st   dur  dB   note

// RING MOD HI HAT
// p1  p2   p3   p4   p5   p6
// ins st   dur  dB   note f (1,4,5)

// PANNING MACHINE

// P1  p2   p3   p4   p5   p6   p7   p8   p9   p10  p11
// i   p st p dur     susA susR Hz1  Hz2  Hz3  Hz4  Hz5  place
i 40 4 3 .1 .1 10 5 3 1 0 1

i 41 12.7 15 .1 .1 .5 .3 .25 .1 0 .5

// p1 = i#
// p2 = pan start
// p3 = pan dur
// p4 = sus time of note before pan trik
// p5 = sus time of note after pan trik
// p6 = starting panning freq
// p7 = mid 1 panning freq
// p8 = mid 2 panning freq
// p9 = mid 3 panning freq
// p10 = ending panning freq
// p11 = placement of pan start (0=L, .5=C, 1=R)

e

// END OF ORCHESTRA FILE
</CsScore>
</CsoundSynthesizer>
