<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-fof2-vowels-modern.csd: Fof with Glides inside the Grains
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 7, 0, 4096, 1)
Tab101@global:i = ftgen(101, 0, 16, -2, 800, 1150, 2900, 3900, 4950, 0.001, -6, -32, -20, -50, 80, 90, 120, 130, 140)
Tab102@global:i = ftgen(102, 0, 16, -2, 350, 2000, 2800, 3600, 4950, 0.001, -20, -15, -40, -56, 60, 100, 120, 150, 200)
Tab103@global:i = ftgen(103, 0, 16, -2, 270, 2140, 2950, 3900, 4950, 0.001, -12, -26, -26, -44, 60, 90, 100, 120, 120)
Tab104@global:i = ftgen(104, 0, 16, -2, 450, 800, 2830, 3800, 4950, 0.001, -11, -22, -22, -50, 40, 80, 100, 120, 120)
Tab105@global:i = ftgen(105, 0, 16, -2, 325, 700, 2700, 3800, 4950, 0.001, -16, -35, -40, -60, 50, 60, 170, 180, 200)
Tab201@global:i = ftgen(201, 0, 16, -2, 800, 1150, 2800, 3500, 4950, 0.001, -4, -20, -36, -60, 80, 90, 120, 130, 140)
Tab202@global:i = ftgen(202, 0, 16, -2, 400, 1600, 2700, 3300, 4950, 0.001, -24, -30, -35, -60, 60, 80, 120, 150, 200)
Tab203@global:i = ftgen(203, 0, 16, -2, 350, 1700, 2700, 3700, 4950, 0.001, -20, -30, -36, -60, 50, 100, 120, 150, 200)
Tab204@global:i = ftgen(204, 0, 16, -2, 450, 800, 2830, 3500, 4950, 0.001, -9, -16, -28, -55, 70, 80, 100, 130, 135)
Tab205@global:i = ftgen(205, 0, 16, -2, 325, 700, 2530, 3500, 4950, 0.001, -12, -30, -40, -64, 50, 60, 170, 180, 200)
Tab301@global:i = ftgen(301, 0, 16, -2, 660, 1120, 2750, 3000, 3350, 0.001, -6, -23, -24, -38, 80, 90, 120, 130, 140)
Tab302@global:i = ftgen(302, 0, 16, -2, 440, 1800, 2700, 3000, 3300, 0.001, -14, -18, -20, -20, 70, 80, 100, 120, 120)
Tab303@global:i = ftgen(303, 0, 16, -2, 270, 1850, 2900, 3350, 3590, 0.001, -24, -24, -36, -36, 40, 90, 100, 120, 120)
Tab304@global:i = ftgen(304, 0, 16, -2, 430, 820, 2700, 3000, 3300, 0.001, -10, -26, -22, -34, 40, 80, 100, 120, 120)
Tab305@global:i = ftgen(305, 0, 16, -2, 370, 630, 2750, 3000, 3400, 0.001, -20, -23, -30, -34, 40, 60, 100, 120, 120)
Tab401@global:i = ftgen(401, 0, 16, -2, 650, 1080, 2650, 2900, 3250, 0.001, -6, -7, -8, -22, 80, 90, 120, 130, 140)
Tab402@global:i = ftgen(402, 0, 16, -2, 400, 1700, 2600, 3200, 3580, 0.001, -14, -12, -14, -20, 70, 80, 100, 120, 120)
Tab403@global:i = ftgen(403, 0, 16, -2, 290, 1870, 2800, 3250, 3540, 0.001, -15, -18, -20, -30, 40, 90, 100, 120, 120)
Tab404@global:i = ftgen(404, 0, 16, -2, 400, 800, 2600, 2800, 3000, 0.001, -10, -12, -12, -26, 70, 80, 100, 130, 135)
Tab405@global:i = ftgen(405, 0, 16, -2, 350, 600, 2700, 2900, 3300, 0.001, -20, -17, -14, -26, 40, 60, 100, 120, 120)
Tab501@global:i = ftgen(501, 0, 16, -2, 600, 1040, 2250, 2450, 2750, 0.001, -7, -9, -9, -20, 60, 70, 110, 120, 130)
Tab502@global:i = ftgen(502, 0, 16, -2, 400, 1620, 2400, 2800, 3100, 0.001, -12, -9, -12, -18, 40, 80, 100, 120, 120)
Tab503@global:i = ftgen(503, 0, 16, -2, 250, 1750, 2600, 3050, 3340, 0.001, -30, -16, -22, -28, 60, 90, 100, 120, 120)
Tab504@global:i = ftgen(504, 0, 16, -2, 400, 750, 2400, 2600, 2900, 0.001, -11, -21, -20, -40, 40, 80, 100, 120, 120)
Tab505@global:i = ftgen(505, 0, 16, -2, 350, 600, 2400, 2675, 2950, 0.001, -20, -32, -28, -36, 40, 80, 100, 120, 120)

// Example by Chuckk Hubbard 2007

instr 1                                     // table-lookup vocal synthesis

  olaps:i = 120
  fna:i = 1                                 // f1 - sine wave
  fnb:i = 2                                 // f2 - linear rise shape
  totdur:i = p3
  iamp:i = p4 * 0dbfs
  freq1:i = p5                              // starting frequency
  freq2:i = p6                              // ending frequency

  kamp:k = linseg:k(0, 0.003, iamp, totdur - 0.007, iamp, 0.003, 0, 0.001, 0)
  fund:k = expseg:k(freq1, totdur, freq2)
  oct:k init 0
  ris:k init 0.003
  dur:k init 0.02
  dec:k init 0.007
  kphs:k init 0
  gliss:k init 0

  forma:i = p7                              // starting spectrum
  formb:i = p8                              // ending spectrum

  form1a:i = tab_i(0, forma)                // read values of 5 formants for 1st spectrum
  form2a:i = tab_i(1, forma)
  form3a:i = tab_i(2, forma)
  form4a:i = tab_i(3, forma)
  form5a:i = tab_i(4, forma)
  db1a:i = tab_i(5, forma)                  // read decibel levels for same 5 formants
  db2a:i = tab_i(6, forma)
  db3a:i = tab_i(7, forma)
  db4a:i = tab_i(8, forma)
  db5a:i = tab_i(9, forma)
  band1a:i = tab_i(10, forma)               // read bandwidths for same 5 formants
  band2a:i = tab_i(11, forma)
  band3a:i = tab_i(12, forma)
  band4a:i = tab_i(13, forma)
  band5a:i = tab_i(14, forma)
  amp1a:i = ampdb(db1a)                     // convert db to linear multipliers
  amp2a:i = ampdb(db2a)
  amp3a:i = ampdb(db3a)
  amp4a:i = ampdb(db4a)
  amp5a:i = ampdb(db5a)

  form1b:i = tab_i(0, formb)                // values of 5 formants for 2nd spectrum
  form2b:i = tab_i(1, formb)
  form3b:i = tab_i(2, formb)
  form4b:i = tab_i(3, formb)
  form5b:i = tab_i(4, formb)
  db1b:i = tab_i(5, formb)                  // decibel levels for 2nd set of formants
  db2b:i = tab_i(6, formb)
  db3b:i = tab_i(7, formb)
  db4b:i = tab_i(8, formb)
  db5b:i = tab_i(9, formb)
  band1b:i = tab_i(10, formb)               // bandwidths for 2nd set of formants
  band2b:i = tab_i(11, formb)
  band3b:i = tab_i(12, formb)
  band4b:i = tab_i(13, formb)
  band5b:i = tab_i(14, formb)
  amp1b:i = ampdb(db1b)                     // convert db to linear multipliers
  amp2b:i = ampdb(db2b)
  amp3b:i = ampdb(db3b)
  amp4b:i = ampdb(db4b)
  amp5b:i = ampdb(db5b)

  form1:k = line:k(form1a, totdur, form1b)  // transition between formants
  form2:k = line:k(form2a, totdur, form2b)
  form3:k = line:k(form3a, totdur, form3b)
  form4:k = line:k(form4a, totdur, form4b)
  form5:k = line:k(form5a, totdur, form5b)
  band1:k = line:k(band1a, totdur, band1b)  // transition of bandwidths
  band2:k = line:k(band2a, totdur, band2b)
  band3:k = line:k(band3a, totdur, band3b)
  band4:k = line:k(band4a, totdur, band4b)
  band5:k = line:k(band5a, totdur, band5b)
  amp1:k = line:k(amp1a, totdur, amp1b)     // transition of amplitudes of formants
  amp2:k = line:k(amp2a, totdur, amp2b)
  amp3:k = line:k(amp3a, totdur, amp3b)
  amp4:k = line:k(amp4a, totdur, amp4b)
  amp5:k = line:k(amp5a, totdur, amp5b)

  // 5 formants for each spectrum
  a1:a = fof2(amp1, fund, form1, oct, band1, ris, dur, dec, olaps, fna, fnb, totdur, kphs, gliss)
  a2:a = fof2(amp2, fund, form2, oct, band2, ris, dur, dec, olaps, fna, fnb, totdur, kphs, gliss)
  a3:a = fof2(amp3, fund, form3, oct, band3, ris, dur, dec, olaps, fna, fnb, totdur, kphs, gliss)
  a4:a = fof2(amp4, fund, form4, oct, band4, ris, dur, dec, olaps, fna, fnb, totdur, kphs, gliss)
  a5:a = fof2(amp5, fund, form5, oct, band5, ris, dur, dec, olaps, fna, fnb, totdur, kphs, gliss)

  aout:a = (a1 + a2 + a3 + a4 + a5) * kamp / 5 // sum and scale

  env:a = linen:a(1, 0.05, p3, 0.05)        // to avoid clicking

  outs aout * env, aout * env
endin
</CsInstruments>
<CsScore>
// tables of formant values adapted from MiscFormants.html
//  100's: soprano    200's: alto    300's: countertenor        400's: tenor    500's: bass
// 01: "a" sound -02: "e" sound -03: "i" sound -04: "o" sound -05: "u" sound
// p-5 through p-9: frequencies of 5 formants
// p-10 through p-14: decibel levels of 5 formants
// p-15 through p-19: bandwidths of 5 formants

//         formant frequencies            decibel levels                bandwidths
// soprano
// alto
// countertenor
// tenor
// bass

//     start dur  amp    start freq    end freq    start formant   end formant
i 1 0 1 .8 440   412.5 201 203
i 1 + . .8 412.5 550   201 204
i 1 + . .8 495   330   202 205

i 1 + . .8 110     103.125 501 503
i 1 + . .8 103.125 137.5   501 504
i 1 + . .8 123.75  82.5    502 505

i 1 7 . .4 440     412.5   201 203
i 1 8 . .4 412.5   550     201 204
i 1 9 . .4 495     330     202 205
i 1 7 . .4 110     103.125 501 503
i 1 8 . .4 103.125 137.5   501 504
i 1 9 . .4 123.75  82.5    502 505
i 1 + . .4 440     412.5   101 103
i 1 + . .4 412.5   550     101 104
i 1 + . .4 495     330     102 105
e
</CsScore>
</CsoundSynthesizer>
