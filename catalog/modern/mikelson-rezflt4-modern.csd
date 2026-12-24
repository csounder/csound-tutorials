<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-rezflt4-modern.csd: Resonant Filters on Five Sources
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 256, 7, -1, 128, -1, 0, 1, 128, 1)
Tab3@global:i = ftgen(3, 0, 256, 7, 1, 256, -1)
Tab4@global:i = ftgen(4, 0, 256, 7, -1, 128, 1, 128, -1)
Tab5@global:i = ftgen(5, 0, 256, 7, 1, 64, 1, 0, -1, 192, -1)
Tab6@global:i = ftgen(6, 0, 8192, 7, 0, 2048, 0, 0, -1, 2048, -1, 0, 1, 2048, 1, 0, 0, 2048, 0)
Tab7@global:i = ftgen(7, 0, 1024, 8, -.8, 42, -.78, 400, -.7, 140, .7, 400, .78, 42, .8)

// resonant low-pass filter instruments
// 1. table based rezzy synth
// 2. table based pwm rezzy synth
// 3. table based rezzy synth with distortion
// 4. noise based rezzy synth
// 5. buzz  based rezzy synth
// 6. FM based rezzy synth
// 7. 4 pole rezzy
// 8. 6 pole filter
// 9. mandelbrots snowflake waveform with 4 pole filter
// 10. flowsnake waveform with 4 pole filter
// 11. saw ramp transform
// 12. oscillator sync

instr 1                                         // table based rezzy synth
  setksmps 1

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  rez:i = p7
  tabl1:i = p8

  // amplitude envelope
  aenv:k = linseg:k(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)

  // frequency sweep
  fco:k = linseg:k(0.1 * p6, 0.5 * p3, p6, 0.5 * p3, 0.1 * p6)

  // this relationship attempts to separate freq from res.
  ka1:k = 100 / rez / sqrt(fco) - 1
  ka2:k = 1000 / fco

  // initialize yn-1 & yn-2 to zero
  ynm1:a init 0
  ynm2:a init 0

  // oscillator
  axn:a = oscil:a(amp, fqc, tabl1)

  // replace the differential EQ. with a difference EQ.
  ayn:a = ((ka1 + 2 * ka2) * ynm1 - ka2 * ynm2 + axn) / (1 + ka1 + ka2)
  ynm2 = ynm1
  ynm1 = ayn

  // amp envelope and output
  aout:a = ayn * aenv
  outall aout / 32768

endin

instr 2                                         // table based pwm rezzy synth
  setksmps 1

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  rez:i = p7
  tabl1:i = p8

  // amplitude envelope
  aenv:k = linseg:k(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)

  // frequency sweep
  fco:k = linseg:k(0.1 * p6, 0.5 * p3, p6, 0.5 * p3, 0.1 * p6)

  // this relationship attempts to separate freq from res.
  ka1:k = 100 / rez / sqrt(fco) - 1
  ka2:k = 1000 / fco

  // initialize yn-1 & yn-2 to zero
  ynm1:a init 0
  ynm2:a init 0

  // pwm oscillator
  sine:k = oscil:k(1.5, fqc / 440, 1)
  square:k = oscil:k(fqc * sine, fqc, 2)
  axn:a = oscil:a(amp, fqc + square, tabl1)

  // replace the differential EQ. with a difference EQ.
  ayn:a = ((ka1 + 2 * ka2) * ynm1 - ka2 * ynm2 + axn) / (1 + ka1 + ka2)
  ynm2 = ynm1
  ynm1 = ayn

  // amp envelope and output
  aout:a = ayn * aenv
  outall aout / 32768

endin

instr 3                                         // table based rezzy synth with distortion
  setksmps 1

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  rez:i = p7
  tabl1:i = p8

  // amplitude envelope
  aenv:k = linseg:k(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)

  // frequency sweep
  fco:k = linseg:k(p6, 0.5 * p3, 0.2 * p6, 0.5 * p3, 0.1 * p6)

  // this relationship attempts to separate freq from res.
  ka1:k = 100 / rez / sqrt(fco) - 1
  ka2:k = 1000 / fco

  // initialize yn-1 & yn-2 to zero
  ynm1:a init 0
  ynm2:a init 0

  // oscillator
  axn:a = oscil:a(amp, fqc, tabl1)

  // replace the differential EQ. with a difference EQ.
  ayn:a = ((ka1 + 2 * ka2) * ynm1 - ka2 * ynm2 + axn) / (1 + ka1 + ka2)

  temp:a = tone(axn, fco)
  clip1:a = (ayn - temp) / 100000
  aclip:a = tablei:a(clip1, 7, 1, 0.5)
  aout:a = aclip * 20000 + temp

  ynm2 = ynm1
  ynm1 = ayn

  // amp envelope and output
  outall (aenv * aout) / 32768

endin

instr 4                                         // noise based rezzy synth
  setksmps 1

  amp:i = p4
  rez:i = p6

  // amplitude envelope
  aenv:k = linseg:k(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)

  // frequency sweep
  fco:k = linseg:k(0.1 * p5, 0.5 * p3, p5, 0.5 * p3, 0.1 * p5)

  // this relationship attempts to separate freq from res.
  ka1:k = 100 / rez / sqrt(fco) - 1
  ka2:k = 1000 / fco

  // initialize yn-1 & yn-2 to zero
  ynm1:a init 0
  ynm2:a init 0

  // noise source
  axn:a = rand:a(amp)

  // replace the differential EQ. with a difference EQ.
  ayn:a = ((ka1 + 2 * ka2) * ynm1 - ka2 * ynm2 + axn) / (1 + ka1 + ka2)
  ynm2 = ynm1
  ynm1 = ayn

  // amp envelope and output
  aout:a = ayn * aenv
  outall aout / 32768

endin

instr 5                                         // buzz based rezzy synth
  setksmps 1

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  rez:i = p7
  tabl1:i = p8

  // amplitude envelope
  aenv:k = linseg:k(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)

  // frequency sweep
  fco:k = linseg:k(0.1 * p6, 0.5 * p3, p6, 0.5 * p3, 0.1 * p6)

  // this relationship attempts to separate freq from res.
  ka1:k = 100 / rez / sqrt(fco) - 1
  ka2:k = 1000 / fco

  // initialize yn-1 & yn-2 to zero
  ynm1:a init 0
  ynm2:a init 0

  // buzz source
  // pitch,  amp, #partials, function
  axn:a = buzz(amp, fqc, tabl1, 1)

  // replace the differential EQ. with a difference EQ.
  ayn:a = ((ka1 + 2 * ka2) * ynm1 - ka2 * ynm2 + axn) / (1 + ka1 + ka2)
  ynm2 = ynm1
  ynm1 = ayn

  // amp envelope and output
  aout:a = ayn * aenv
  outall aout / 32768

endin

instr 6                                         // FM based rezzy synth
  setksmps 1

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  rez:i = p7
  tabl1:i = p8

  // amplitude envelope
  aenv:k = linseg:k(0, 0.01, 1, p3 - 0.03, 1, 0.01, 0, 0.01, 0)
  fmenv:k = linseg:k(0.2, 0.2 * p3, 2, 0.6 * p3, 0.5, 0.2 * p3, 0.2)

  // frequency sweep
  fco:k = linseg:k(0.1 * p6, 0.5 * p3, p6, 0.5 * p3, 0.1 * p6)

  // this relationship attempts to separate freq from res.
  ka1:k = 100 / rez / sqrt(fco) - 1
  ka2:k = 1000 / fco

  // initialize yn-1 & yn-2 to zero
  ynm1:a init 0
  ynm2:a init 0

  // oscillator
  axn:a = foscil(amp, fqc, p9, p10, fmenv, tabl1)

  // replace the differential EQ. with a difference EQ.
  ayn:a = ((ka1 + 2 * ka2) * ynm1 - ka2 * ynm2 + axn) / (1 + ka1 + ka2)
  ynm2 = ynm1
  ynm1 = ayn

  // amp envelope and output
  aout:a = ayn * aenv
  outall aout / 32768

endin

instr 7                                         // 4 pole filter
  setksmps 1

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  rez1:i = p7
  rez2:i = p9
  tabl1:i = p10

  // amplitude envelope
  aenv:k = linseg:k(0, 0.01, 1, p3 - 0.03, 1, 0.01, 0, 0.01, 0)

  // frequency sweep
  fco1:k = linseg:k(0.1 * p6, 0.3 * p3, p6, 0.7 * p3, 0.1 * p6)
  fco2:k = linseg:k(0.1 * p8, 0.3 * p3, p8, 0.7 * p3, 0.1 * p8)

  // this relationship attempts to separate freq from res.
  ka1:k = 100 / rez1 / sqrt(fco1) - 1
  ka2:k = 1000 / fco1
  kb1:k = 100 / rez2 / sqrt(fco2) - 1
  kb2:k = 1000 / fco2

  // initialize yn-1 to yn-4 to zero
  yn1m1:a init 0
  yn1m2:a init 0
  yn2m1:a init 0
  yn2m2:a init 0

  // oscillator
  axn:a = oscil:a(amp, fqc, tabl1)

  // replace the differential EQ. with a difference EQ.
  yn1:a = ((ka1 + 2 * ka2) * yn1m1 - ka2 * yn1m2 + axn) / (1 + ka1 + ka2)

  yn1m2 = yn1m1
  yn1m1 = yn1

  ayn:a = ((kb1 + 2 * kb2) * yn2m1 - kb2 * yn2m2 + yn1) / (1 + kb1 + kb2)

  yn2m2 = yn2m1
  yn2m1 = ayn

  // amp envelope and output
  aout:a = ayn * aenv
  outall aout / 32768

endin

instr 8                                         // 6 pole filter
  setksmps 1

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  rez1:i = p7
  rez2:i = p9
  rez3:i = p11
  tabl1:i = p12

  // amplitude envelope
  aenv:k = linseg:k(0, 0.01, 1, p3 - 0.03, 1, 0.01, 0, 0.01, 0)

  // frequency sweep
  fco1:k = linseg:k(0.1 * p6, 0.5 * p3, p6, 0.5 * p3, 0.1 * p6)
  fco2:k = linseg:k(0.1 * p8, 0.2 * p3, p8, 0.8 * p3, 0.1 * p8)
  fco3:k = linseg:k(0.1 * p10, 0.8 * p3, p10, 0.2 * p3, 0.1 * p10)

  // this relationship attempts to separate freq from res.
  ka1:k = 100 / rez1 / sqrt(fco1) - 1
  ka2:k = 1000 / fco1
  kb1:k = 100 / rez2 / sqrt(fco2) - 1
  kb2:k = 1000 / fco2
  kc1:k = 100 / rez3 / sqrt(fco3) - 1
  kc2:k = 1000 / fco3

  // initialize yn-1 to yn-2 to zero
  yn1m1:a init 0
  yn1m2:a init 0
  yn2m1:a init 0
  yn2m2:a init 0
  yn3m1:a init 0
  yn3m2:a init 0

  // oscillator
  axn:a = oscil:a(amp, fqc, tabl1)

  // replace the differential EQ. with a difference EQ.
  yn1:a = ((ka1 + 2 * ka2) * yn1m1 - ka2 * yn1m2 + axn) / (1 + ka1 + ka2)

  yn1m2 = yn1m1
  yn1m1 = yn1

  yn2:a = ((kb1 + 2 * kb2) * yn2m1 - kb2 * yn2m2 + yn1) / (1 + kb1 + kb2)

  yn2m2 = yn2m1
  yn2m1 = yn2

  ayn:a = ((kc1 + 2 * kc2) * yn3m1 - kc2 * yn3m2 + yn2) / (1 + kc1 + kc2)

  yn3m2 = yn3m1
  yn3m1 = ayn

  // amp envelope and output
  aout:a = ayn * aenv
  outall aout / 32768

endin

instr 9                                         // mandelbrots snowflake 4 pole filter
  setksmps 1

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  rez1:i = p7
  rez2:i = p7
  amp2:i = p8
  amp3:i = p9

  // amplitude envelope
  aenv:k = linseg:k(0, 0.01, 1, p3 - 0.03, 1, 0.01, 0, 0.01, 0)

  // frequency sweep
  fcoe:k = expseg:k(0.1 * p6, 0.1 * p3, p6, 0.9 * p3, 0.01 * p6)
  fcoo:k = oscil:k(1, 6, 1)

  fco1:k = fcoe + (fcoo + 1) * fcoe * 0.6
  fco2:k = fco1

  // this relationship attempts to separate freq from res.
  ka1:k = 100 / rez1 / sqrt(fco1) - 1
  ka2:k = 1000 / fco1
  kb1:k = 100 / rez2 / sqrt(fco2) - 1
  kb2:k = 1000 / fco2

  // initialize yn-1 to yn-4 to zero
  yn1m1:a init 0
  yn1m2:a init 0
  yn2m1:a init 0
  yn2m2:a init 0

  // oscillator
  ax1:a = oscil:a(amp, fqc, 6)
  ax2:a = oscil:a(amp2, fqc * 4, 6)
  ax3:a = oscil:a(amp3, fqc / 4, 6)
  axn:a = ax1 + ax2 + ax3

  // replace the differential EQ. with a difference EQ.
  yn1:a = ((ka1 + 2 * ka2) * yn1m1 - ka2 * yn1m2 + axn) / (1 + ka1 + ka2)

  yn1m2 = yn1m1
  yn1m1 = yn1

  ayn:a = ((kb1 + 2 * kb2) * yn2m1 - kb2 * yn2m2 + yn1) / (1 + kb1 + kb2)

  yn2m2 = yn2m1
  yn2m1 = ayn

  // amp envelope and output
  aout:a = ayn * aenv
  outall aout / 32768

endin

instr 10                                        // flowsnake 4 pole filter
  setksmps 1

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  rez1:i = p7
  rez2:i = p7
  amp2:i = p8
  amp3:i = p9

  // amplitude envelope
  aenv:k = linseg:k(0, 0.01, 1, p3 - 0.03, 1, 0.01, 0, 0.01, 0)

  // frequency sweep
  fco1:k = linseg:k(0.1 * p6, 0.1 * p3, p6, 0.9 * p3, 0.1 * p6)
  fco2:k = linseg:k(0.1 * p6, 0.1 * p3, p6, 0.9 * p3, 0.1 * p6)

  // this relationship attempts to separate freq from res.
  ka1:k = 100 / rez1 / sqrt(fco1) - 1
  ka2:k = 1000 / fco1
  kb1:k = 100 / rez2 / sqrt(fco2) - 1
  kb2:k = 1000 / fco2

  // initialize yn-1 to yn-4 to zero
  yn1m1:a init 0
  yn1m2:a init 0
  yn2m1:a init 0
  yn2m2:a init 0

  // oscillator
  ax1:a = oscil:a(amp, fqc, 4)
  ax2:a = oscil:a(amp2, fqc * 2, 4)
  ax3:a = oscil:a(amp3, fqc / 2, 4)
  axn:a = ax1 + ax2 + ax3

  // replace the differential EQ. with a difference EQ.
  yn1:a = ((ka1 + 2 * ka2) * yn1m1 - ka2 * yn1m2 + axn) / (1 + ka1 + ka2)

  yn1m2 = yn1m1
  yn1m1 = yn1

  ayn:a = ((kb1 + 2 * kb2) * yn2m1 - kb2 * yn2m2 + yn1) / (1 + kb1 + kb2)

  yn2m2 = yn2m1
  yn2m1 = ayn

  // amp envelope and output
  aout:a = ayn * aenv
  outall aout / 32768

endin

// saw-ramp transform rezzy synth
instr 11
  setksmps 1

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)                            // convert to cycles/second
  rez:i = p7
  ynm1:a init 0                                 // initialize yn-1
  ynm2:a init 0                                 // & yn-2 to zero.
  kx:k init -p4
  kdx:k init p4 * 4 * fqc / sr
  kmax:k init p4

  klfo:k = oscil:k(0.9, 1, 1)                   // low frequency oscillator
  klfo = klfo + 1                               // for triangle ramp transform.
  dx1:k = 4 * p4 * fqc / sr / klfo
  dx2:k = 2 * p4 * fqc / (sr - sr / 2 * klfo)

  aenv:k = linseg:k(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0) // amplitude envelope
  fco:k = expseg:k(10, 0.2 * p3, p6, 0.4 * p3, 0.5 * p6, 0.4 * p3, 0.1 * p6) // frequency sweep

  ka1:k = 100 / rez / sqrt(fco) - 1             // adjust q and fco for
  ka2:k = 1000 / fco                            // coefficients A1 & A2.

  // bouncing ball algorithm-a ball bouncing between two parallel walls ie:pong
  newx:k = kx + kdx                             // find next position

  if (newx <= kmax) goto next1                  // if next is beyond the top wall
  newx = kmax - dx2 * (dx1 - kmax + kx) / dx1   // then find the bounce position
  kdx = -dx2                                    // and downward slope.

next1:
  if (newx >= -kmax) goto next2                 // if next is beyond the bottom wall
  newx = -kmax + dx1 * (dx2 - kmax - kx) / dx2  // then find the bounce position
  kdx = dx1                                     // and upward slope.

next2:
  kx = newx

  axn:a = kx

  ayn:a = ((ka1 + 2 * ka2) * ynm1 - ka2 * ynm2 + axn) / (1 + ka1 + ka2) // difference EQ. app.
  ynm2 = ynm1                                   // of differential EQ.
  ynm1 = ayn                                    // save yn-1 & yn-2.

  aout:a = ayn * aenv                           // scale and output
  outall aout / 32768

endin

// oscillator sync rezzy synth
instr 12
  setksmps 1

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)                            // convert to cycles/second
  fqcs:i = cpspch(p5) * p8
  rez:i = p7
  ynm1:a init 0                                 // initialize yn-1
  ynm2:a init 0                                 // & yn-2 to zero.
  kxn:k init -p4
  kdx:k init p4 * 8 * fqc / sr
  kmax:k init p4
  syncm:k init -1
  syncs:k init -1

  aenv:k = linseg:k(0, 0.001, 1, p3 - 0.002, 1, 0.001, 0) // amplitude envelope
  fco:k = expseg:k(10, 0.2 * p3, p6, 0.4 * p3, 0.5 * p6, 0.4 * p3, 0.1 * p6) // frequency sweep

  ka1:k = 100 / rez / sqrt(fco) - 1             // adjust q and fco for
  ka2:k = 1000 / fco                            // coefficients A1 & A2.

  kxn = kxn + kdx                               // find next position

  smprev:k = syncm                              // watch master for transition
  syncm = oscil:k(1, fqc, 2)                    // from -1 to 1 then reset axn.
  kxn = ((smprev=-1) && (syncm=1) ? -kmax : kxn)

  ssprev:k = syncs                              // watch slave for transition
  syncs = oscil:k(1, fqcs, 2)                   // from -1 to 1 then reset axn.
  kxn = ((ssprev=-1) && (syncs=1) ? -kmax : kxn)

  axn:a = kxn
  ayn:a = ((ka1 + 2 * ka2) * ynm1 - ka2 * ynm2 + axn) / (1 + ka1 + ka2) // difference EQ. app.
  ynm2 = ynm1                                   // of differential EQ.
  ynm1 = ayn                                    // save yn-1 & yn-2.

  aout:a = ayn * aenv                           // scale and output
  outall aout / 32768

endin
</CsInstruments>
<CsScore>
// REZZY SYNTH
// CODED: HANS MIKELSON 2/7/97
// 1. TABLE BASED REZZY SYNTH
// 2. TABLE BASED PWM REZZY SYNTH
// 3. table based rezzy synth with distortion
// 4. NOISE BASED REZZY SYNTH
//  5. BUZZ  BASED REZZY SYNTH
// 6. FM BASED REZZY SYNTH
// 7. 4 POLE REZZY
// 8. 6 POLE FORMANT FILTER
// 9. mandelbrots snowflake waveform with 4 pole filter
// 10. flowsnake waveform with 4 pole filter
// 11. SAW RAMP TRANSFORM
// 12. OSCILLATOR SYNC
// f1=Sine, f2=Square, f3=Sawtooth, f4=Triangle, f5=Sqare2

// DISTORTION TABLE

// SCORE

t 0 400

// PWM FILTER
//         Dur    Amp     Pitch       Filter      cut-off     Resonance   Table
// I2      0      8       5000        8.05        100         20          2

// TABLE FILTER
//  Dur Amp Pitch Filter cut-off Resonance Table
i 1 8   1   5000  8.02   90      30        3
i 1 +   .   .     8.03   80      35        3
i 1 .   .   .     8.00   70      40        3
i 1 .   .   .     7.10   60      45        3

// DISTORTION FILTER
//  Dur Amp Pitch Filter cut-off Resonance Table
i 3 12  1   5000  6.05   5       50        3
i 3 +   .   <     6.02   <       .         3
i 3 .   .   <     7.03   <       .         3
i 3 .   .   <     6.05   <       .         3
i 3 .   .   <     6.03   <       .         3
i 3 .   .   <     6.03   <       .         3
i 3 .   .   <     6.02   <       .         3
i 3 .   .   8000  6.00   100     20        3

// FILTERED NOISE
i 4 20 8 5000 100 100

// FILTERED BUZZ
i 5 28 4 10000 8.03 100 20 10

// 4 POLE FILTER
//  Start Dur Amp  Pitch Fco1 Rez1 Fco2 Rez2 Table
i 7 40    2   3000 8.00  70   20   50   10   3
i 7 +     4   1800 8.03  60   22   60   12   2
</CsScore>
</CsoundSynthesizer>
