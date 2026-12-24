<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-newanalog-modern.csd: Crunchy Synth
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)
Tab3@global:i = ftgen(3, 0, 1024, -7, 1, 1024, 8)
Tab4@global:i = ftgen(4, 0, 1024, -7, 8, 1024, 1)
Tab5@global:i = ftgen(5, 0, 1024, -7, 4, 256, 3, 256, 2, 256, 1, 256, 1)
Tab6@global:i = ftgen(6, 0, 1024, -7, 1, 1024, 1)
Tab7@global:i = ftgen(7, 0, 1024, -7, 1, 256, 1, 256, 2, 256, 2, 256, 2)
Tab8@global:i = ftgen(8, 0, 1024, -7, 1, 256, .5, 256, 2, 256, 8, 256, 2)
Tab10@global:i = ftgen(10, 0, 1024, -7, 1, 256, 1, 64, 2, 128, 2, 64, 1, 512, 1)

zakinit 50, 50

// Crunchy synth
instr 4

  dur:i = p3
  iamp:i = p4                    // Amplitude
  fqc:i = cpspch(p5)             // Frequency
  ipbnd:i = p6                   // Pitch bend
  ifco:i = p7                    // Fqc cut-off
  irez:i = p8                    // Resonance
  ovrd:i = p9                    // Overdrive
  panl:i = sqrt(p10)             // Pan left
  panr:i = sqrt(1 - p10)         // Pan right
  fqc1:i = p11
  fqc2:i = p12
  esnd:i = p13

  saw:a init 0
  saw2:a init 0
  saw3:a init 0

  kpbnd:k = oscil:k(1, 1 / dur, ipbnd) // Pitch bend table
  kfco:k = linseg:k(0.2, 0.1 * dur, 1, 0.2 * dur, 0.8, 0.6 * dur, 0.7, 0.1 * dur, 0.3)
  kamp:k = linseg:k(0, 0.01, 1, 0.2 * dur, 1, 0.8 * dur - 0.11, 1, 0.1, 0)
  dclk:k = linseg:k(0, 0.002, 1, dur - 0.004, 1, 0.002, 0)

  // Band-limited impulse train
  pls:a = buzz(1, fqc * kpbnd, sr / 4 / fqc / kpbnd, 1)
  saw = 0.999 * saw + pls

  pls2:a = buzz(1, fqc * kpbnd * 1.01, sr / 4 / fqc / kpbnd * fqc1, 1)
  saw2 = 0.999 * saw2 + pls2

  pls3:a = buzz(1, fqc * kpbnd * 0.99, sr / 4 / fqc / kpbnd * fqc2, 1)
  saw3 = 0.999 * saw3 + pls3

  arez:a = rezzy((saw + saw2 * 0.5) * 0.7, ifco * kfco * fqc * 0.1 / ovrd, 20)
  rezl1:a = rezzy((saw + saw2 * 0.5) * 0.7, ifco * kfco * fqc * 0.1 / ovrd, 1)
  rezl2:a = rezzy((saw + saw3 * 0.5) * 0.7, ifco * kfco * fqc * 0.1 / ovrd, 1)
  dif1:a = arez - rezl1
  dif2:a = arez - rezl2
  clp1:a = (rezl1 + 4 * tanh(ovrd * dif1)) * 0.5
  clp2:a = (rezl2 + 4 * tanh(ovrd * dif2)) * 0.5

  outl:a = butterlp(clp1, 10000)
  outr:a = butterlp(clp2, 10000)

  outs clp1 * iamp * kamp * panl * dclk, clp2 * iamp * kamp * panr * dclk
  zawm clp1 * iamp * kamp * panl * dclk * esnd, 1
  zawm clp2 * iamp * kamp * panr * dclk * esnd, 2

endin

// Stereo delay with feedback and cross-feedback & lp-filter
instr 16

  dur:i = p3                     // Duration
  iamp:i = p4                    // Amplitude
  timl:i = p5                    // Left delay time
  fdbkl:i = p6                   // Left feedback
  xfbl:i = p7                    // Left cross feedback
  timr:i = p8                    // Right delay time
  fdbkr:i = p9                   // Right feedback
  xfbr:i = p10                   // Right cross feedback
  nchl:i = p11                   // Left input
  nchr:i = p12                   // Right input
  fco:i = p13                    // Filter cut off

  fltl:a init 0                  // Initialize adel to zero
  fltr:a init 0                  // Initialize adel to zero

  kamp:k = linseg:k(0, 0.002, iamp, dur - 0.006, iamp, 0.002, 0, 0.002, 0) // Declick envelope

  sigl:a = zar(nchl)             // Read the left channel
  sigr:a = zar(nchr)             // Read the right channel

  dell:a = delay(sigl + fltl * fdbkl + fltr * xfbl, timl) // Delay the signal
  delr:a = delay(sigr + fltr * fdbkr + fltl * xfbr, timr) // Delay the signal

  fltl = butterlp(dell, fco)
  fltr = butterlp(delr, fco)

  outs fltl * kamp, fltr * kamp  // Output the delayed signal

endin

// Clear Zak
instr 99
  zacl 0, 50                     // Clear the audio channels
  zkcl 0, 50                     // Clear the control channels
endin
</CsInstruments>
<CsScore>
t0 70

//  Sta Dur  Amp  Pitch PBend Fco  Q  OD Pan Fqc1 Fqc2 Echo
i 4 0   .125 .305 7.00  4     600  20 4  1   1.51 1.49 1
i 4 +   .125 <    7.00  .     <    .  5  .5  .    .    .
i 4 .   .125 <    7.00  .     <    .  6  0   .    .    .
i 4 .   .125 .153 7.00  .     2000 .  7  .5  .    .    .

i 4 2 .125 .458 6.00 4 600  . 4 1  . . .
i 4 + .125 <    6.00 . <    . 5 .5 . . .
i 4 . .125 <    6.00 . <    . 6 0  . . .
i 4 . .125 .305 6.00 . 2000 . 7 .5 . . .

i 4 5 .125 .458 8.00 3 600  . 7  1  . . .
i 4 + .125 <    8.00 . <    . 8  .5 . . .
i 4 . .125 <    8.00 . <    . 9  0  . . .
i 4 . .125 .305 8.00 . 2000 . 10 .5 . . .

//  Sta Dur  Amp  Pitch PBend Fco Q  OD Pan Fqc1 Fqc2 Echo
i 4 8   .250 .702 6.02  6     150 20 1  .5  1.01 0.99 0
i 4 +   .250 .732 6.02  .     250 .  <  .   .    .    .
i 4 .   .250 .824 6.06  .     500 .  <  .   .    .    .
i 4 .   .125 .702 6.02  .     150 .  <  .   .    .    .
i 4 .   .250 .732 6.02  .     150 .  <  .   .    .    .
i 4 .   .125 .702 6.02  .     150 .  <  .   .    .    .
i 4 .   .250 .549 6.02  .     150 .  <  .   .    .    .
i 4 .   .250 .671 6.07  .     650 .  <  .   .    .    .
i 4 .   .250 .671 6.09  .     650 .  2  .   .    .    .

i 4 10 .250 .549 6.02 6 150 . 1 .5 . . .
i 4 +  .250 .58  6.02 . 250 . < .  . . .
i 4 .  .250 .671 6.06 . 500 . < .  . . .
i 4 .  .125 .519 6.02 . 150 . < .  . . .
i 4 .  .250 .519 6.02 . 150 . < .  . . .
i 4 .  .125 .488 6.02 . 150 . < .  . . .
i 4 .  .250 .519 6.02 . 150 . < .  . . .
i 4 .  .500 .641 6.00 . 650 . 2 .  . . .

i 4 12 .250 .397 6.02 6 150 . 2 .5 . . .
i 4 +  .250 .427 6.02 . 250 . < .  . . .
i 4 .  .250 .519 6.06 . 500 . < .  . . .
i 4 .  .125 .397 6.02 . 150 . < .  . . .
i 4 .  .250 .427 6.02 . 150 . < .  . . .
i 4 .  .125 .397 6.02 . 150 . < .  . . .
i 4 .  .250 .427 6.02 . 150 . < .  . . .
i 4 .  .250 .519 6.07 . 650 . < .  . . .
i 4 .  .250 .519 6.09 . 650 . 3 .  . . .

i 4 14 .250 .397 6.02 6 150 . 2 .5 . . .
i 4 +  .250 .427 6.02 . 250 . < .  . . .
i 4 .  .250 .519 6.06 . 500 . < .  . . .
i 4 .  .125 .397 6.02 . 150 . < .  . . .
i 4 .  .250 .427 6.02 . 150 . < .  . . .
i 4 .  .125 .397 6.02 . 150 . < .  . . .
i 4 .  .250 .427 6.02 . 150 . < .  . . .
i 4 .  .500 .549 6.00 . 650 . 3 .  . . .

i 4 16 .250 .397 6.02 6 150 . 3 .5 . . .
i 4 +  .250 .427 6.02 . 250 . < .  . . .
i 4 .  .250 .519 6.03 . 500 . < .  . . .
i 4 .  .125 .397 6.02 . 150 . < .  . . .
i 4 .  .250 .427 6.02 . 150 . < .  . . .
i 4 .  .125 .397 6.02 . 150 . < .  . . .
i 4 .  .250 .427 6.02 . 150 . < .  . . .
i 4 .  .250 .519 6.00 . 650 . < .  . . .
i 4 .  .250 .519 6.00 . 650 . 4 .  . . .

i 4 18 .250 .397 6.02 6 150 . 3 .5 . . .
i 4 +  .250 .427 6.02 . 250 . < .  . . .
i 4 .  .250 .519 6.03 . 500 . < .  . . .
i 4 .  .125 .397 6.02 . 150 . < .  . . .
i 4 .  .250 .427 6.02 . 150 . < .  . . .
i 4 .  .125 .397 6.02 . 150 . < .  . . .
i 4 .  .250 .427 6.02 . 150 . < .  . . .
i 4 .  .500 .549 6.00 . 650 . 4 .  . . .

i 4 20 .250 .397 6.02 6 150 . 4 .5 . . .
i 4 +  .250 .427 6.02 . 250 . < .  . . .
i 4 .  .250 .519 6.03 . 500 . < .  . . .
i 4 .  .125 .397 6.02 . 150 . < .  . . .
i 4 .  .250 .427 6.02 . 150 . < .  . . .
i 4 .  .125 .397 6.02 . 150 . < .  . . .
i 4 .  .250 .427 6.02 . 150 . < .  . . .
i 4 .  .250 .519 6.00 . 650 . < .  . . .
i 4 .  .250 .519 6.00 . 650 . 5 .  . . .

i 4 22 .250 .397 6.02 6 150 . 5 .5 . . .
i 4 +  .250 .427 6.02 . 250 . < .  . . .
i 4 .  .250 .519 6.03 . 500 . < .  . . .
i 4 .  .125 .397 6.02 . 150 . < .  . . .
i 4 .  .250 .427 6.02 . 150 . < .  . . .
i 4 .  .125 .397 6.02 . 150 . < .  . . .
i 4 .  .250 .427 6.02 . 150 . < .  . . .
i 4 .  .500 .549 6.00 . 650 . 6 .  . . .

//  Sta Dur Amp  Pitch PBend Fco  Q  OD Pan Fqc1 Fqc2 Echo
i 4 24  8   .122 8.02  10    2000 40 16 .5  1.51 1.49 1
i 4 +   8   .122 8.02  10    2000 40 16 .5  1.51 1.49 1

i 4 24 .250 .244 6.02 6 100 20 6 .5 1.01 0.99 0
i 4 +  .250 .214 6.02 . <   .  < .  .    .    .
i 4 .  .250 .305 6.06 . <   .  < .  .    .    .
i 4 .  .125 .244 6.02 . <   .  < .  .    .    .
i 4 .  .250 .214 6.02 . <   .  < .  .    .    .
i 4 .  .125 .244 6.02 . <   .  < .  .    .    .
i 4 .  .250 .214 6.02 . <   .  < .  .    .    .
i 4 .  .250 .305 6.07 . <   .  < .  .    .    .
i 4 .  .250 .305 6.09 . 150 .  5 .  .    .    .

i 4 26 .250 .244 6.02 6 150 . 4 .5 . . .
i 4 +  .250 .244 6.02 . 250 . < .  . . .
i 4 .  .250 .305 6.06 . 500 . < .  . . .
i 4 .  .125 .244 6.02 . 150 . < .  . . .
i 4 .  .250 .214 6.02 . 150 . < .  . . .
i 4 .  .125 .244 6.02 . 150 . < .  . . .
i 4 .  .250 .214 6.02 . 150 . < .  . . .
i 4 .  .500 .305 6.00 . 650 . 3 .  . . .

i 4 28 .250 .214 6.02 6 150 . 4 .5 . . .
i 4 +  .250 .244 6.02 . 250 . < .  . . .
i 4 .  .250 .305 6.06 . 500 . < .  . . .
i 4 .  .125 .214 6.02 . 150 . < .  . . .
i 4 .  .250 .244 6.02 . 150 . < .  . . .
i 4 .  .125 .214 6.02 . 150 . < .  . . .
i 4 .  .250 .244 6.02 . 150 . < .  . . .
i 4 .  .250 .305 6.07 . 650 . < .  . . .
i 4 .  .250 .305 6.09 . 650 . 3 .  . . .

i 4 30 .250 .214 6.02 6 150 . 4 .5 . . .
i 4 +  .250 .244 6.02 . 250 . < .  . . .
i 4 .  .250 .305 6.06 . 500 . < .  . . .
i 4 .  .125 .214 6.02 . 150 . < .  . . .
i 4 .  .250 .244 6.02 . 150 . < .  . . .
i 4 .  .125 .214 6.02 . 150 . < .  . . .
i 4 .  .250 .244 6.02 . 150 . < .  . . .
i 4 .  .500 .305 6.00 . 650 . 3 .  . . .

i 4 32 .250 .305 6.02 6 150 . 4 .5 . . .
i 4 +  .250 .305 6.02 . 250 . < .  . . .
i 4 .  .250 .397 6.03 . 500 . < .  . . .
i 4 .  .125 .305 6.02 . 150 . < .  . . .
i 4 .  .250 .305 6.02 . 150 . < .  . . .
i 4 .  .125 .305 6.02 . 150 . < .  . . .
i 4 .  .250 .305 6.02 . 150 . < .  . . .
i 4 .  .250 .397 6.00 . 650 . < .  . . .
i 4 .  .250 .397 6.00 . 650 . 3 .  . . .

i 4 34 .250 .336 6.02 6 150 . 4 .5 . . .
i 4 +  .250 .336 6.02 . 250 . < .  . . .
i 4 .  .250 .458 6.03 . 500 . < .  . . .
i 4 .  .125 .336 6.02 . 150 . < .  . . .
i 4 .  .250 .366 6.02 . 150 . < .  . . .
i 4 .  .125 .336 6.02 . 150 . < .  . . .
i 4 .  .250 .366 6.02 . 150 . < .  . . .
i 4 .  .500 .488 6.00 . 650 . 3 .  . . .

i 4 36 .250 .397 6.02 6 150 . 3 .5 . . .
i 4 +  .250 .427 6.02 . 250 . < .  . . .
i 4 .  .250 .519 6.03 . 500 . < .  . . .
i 4 .  .125 .397 6.02 . 150 . < .  . . .
i 4 .  .250 .427 6.02 . 150 . < .  . . .
i 4 .  .125 .397 6.02 . 150 . < .  . . .
i 4 .  .250 .427 6.02 . 150 . < .  . . .
i 4 .  .250 .519 6.00 . 650 . < .  . . .
i 4 .  .250 .519 6.00 . 650 . 2 .  . . .

i 4 38 .250 .397 6.02 6 150 . 3 .5 . . .
i 4 +  .250 .427 6.02 . 250 . < .  . . .
i 4 .  .250 .519 6.03 . 500 . < .  . . .
i 4 .  .125 .397 6.02 . 150 . < .  . . .
i 4 .  .250 .427 6.02 . 150 . < .  . . .
i 4 .  .125 .397 6.02 . 150 . < .  . . .
i 4 .  .250 .427 6.02 . 150 . < .  . . .
i 4 .  .500 .549 6.00 . 650 . 2 .  . . .

//   Sta Dur Amp TimL FdbkL XFdbkL TimR FdbkR XFdbkR InChL InChR Fco
i 16 0   42  .6  .499 .32   .21    .501 .31   .22    1     2     1000

// Clear Zak
//     Sta  Dur
i 99 0 42
</CsScore>
</CsoundSynthesizer>
