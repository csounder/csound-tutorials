<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-rezfilt3-modern.csd: Filters from Difference Equations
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

// advanced resonant low-pass filter instruments
// 1. FM based rezzy synth
// 2. 4 pole rezzy
// 3. 6 pole formant filter

instr 1  // FM based rezzy synth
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
  outl:a = ayn * aenv
  outr:a = delay(outl, 0.01)
  outs outl / 59578, outr / 59578

endin

instr 2  // 4 pole filter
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
  fco1:k = linseg:k(0.1 * p6, 0.5 * p3, p6, 0.5 * p3, 0.1 * p6)
  fco2:k = linseg:k(0.1 * p8, 0.5 * p3, p8, 0.5 * p3, 0.1 * p8)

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
  outl:a = ayn * aenv
  outr:a = delay(outl, 0.01)
  outs outl / 59578, outr / 59578

endin

instr 3  // 6 pole formant filter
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
  fco2:k = linseg:k(0.1 * p8, 0.5 * p3, p8, 0.5 * p3, 0.1 * p8)
  fco3:k = linseg:k(0.1 * p10, 0.5 * p3, p10, 0.5 * p3, 0.1 * p10)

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
  outl:a = ayn * aenv
  outr:a = delay(outl, 0.01)
  outs outl / 59578, outr / 59578

endin

instr 4  // mandelbrot's snowflake 4 pole filter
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
  fco1:k = linseg:k(0.1 * p6, 0.5 * p3, p6, 0.5 * p3, 0.1 * p6)
  fco2:k = linseg:k(0.1 * p6, 0.5 * p3, p6, 0.5 * p3, 0.1 * p6)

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
  outl:a = ayn * aenv
  outr:a = axn * aenv
  outs outl / 59578, outr / 59578

endin

instr 5  // snowflake 4 pole filter
  setksmps 1

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  rez1:i = p7
  rez2:i = p7
  amp2:i = p8
  amp3:i = p9
  amp4:i = p10
  amp5:i = p11

  // amplitude envelope
  aenv:k = linseg:k(0, 0.01, 1, p3 - 0.03, 1, 0.01, 0, 0.01, 0)

  // frequency sweep
  fco1:k = linseg:k(0.1 * p6, 0.5 * p3, p6, 0.5 * p3, 0.1 * p6)
  fco2:k = linseg:k(0.1 * p6, 0.5 * p3, p6, 0.5 * p3, 0.1 * p6)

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
  ax3:a = oscil:a(amp3, fqc * 4, 4)
  ax4:a = oscil:a(amp3, fqc / 2, 4)
  ax5:a = oscil:a(amp3, fqc / 4, 4)
  axn:a = ax1 + ax2 + ax3 + ax4 + ax5

  // replace the differential EQ. with a difference EQ.
  yn1:a = ((ka1 + 2 * ka2) * yn1m1 - ka2 * yn1m2 + axn) / (1 + ka1 + ka2)

  yn1m2 = yn1m1
  yn1m1 = yn1

  ayn:a = ((kb1 + 2 * kb2) * yn2m1 - kb2 * yn2m2 + yn1) / (1 + kb1 + kb2)

  yn2m2 = yn2m1
  yn2m1 = ayn

  // amp envelope and output
  outl:a = ayn * aenv
  outr:a = axn * aenv
  outs outl / 59578, outr / 59578

endin

instr 6  // sample hold generator
  setksmps 1

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  rez1:i = p7
  rez2:i = p7
  amp2:i = p8
  amp3:i = p9
  amp4:i = p10
  amp5:i = p11

  // amplitude envelope
  aenv:k = linseg:k(0, 0.01, 1, p3 - 0.03, 1, 0.01, 0, 0.01, 0)

  // frequency sweep
  fco1:k = linseg:k(0.1 * p6, 0.5 * p3, p6, 0.5 * p3, 0.1 * p6)
  fco2:k = linseg:k(0.1 * p6, 0.5 * p3, p6, 0.5 * p3, 0.1 * p6)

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
  axn:a = randi:a(amp, fqc)

  // replace the differential EQ. with a difference EQ.
  yn1:a = ((ka1 + 2 * ka2) * yn1m1 - ka2 * yn1m2 + axn) / (1 + ka1 + ka2)

  yn1m2 = yn1m1
  yn1m1 = yn1

  ayn:a = ((kb1 + 2 * kb2) * yn2m1 - kb2 * yn2m2 + yn1) / (1 + kb1 + kb2)

  yn2m2 = yn2m1
  yn2m1 = ayn

  // amp envelope and output
  outl:a = ayn * aenv
  outr:a = ayn * aenv
  outs outl / 59578, outr / 59578

endin

instr 7  // saw/ramp /\ transformation
  setksmps 1

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  rez1:i = p7
  tabl1:i = p8

  // amplitude envelope
  aenv:k = linseg:k(0, 0.01, 1, p3 - 0.03, 1, 0.01, 0, 0.01, 0)

  // frequency sweep
  fco1:k = linseg:k(0.1 * p6, 0.5 * p3, p6, 0.5 * p3, 0.1 * p6)

  // this relationship attempts to separate freq from res.
  ka1:k = 100 / rez1 / sqrt(fco1) - 1
  ka2:k = 1000 / fco1

  // initialize yn-1 to yn-4 to zero
  ynm1:a init 0
  ynm2:a init 0
  adx:a init 20000 / sr * fqc
  kdx:k init 1

  // oscillator
start:
  timout 0, 1 / fqc, resume
  axn:a = a(-10000)
  kdx = -kdx
  slope:k = (kdx < 0 ? 10 : 1 / 10)

  reinit start

  // replace the differential EQ. with a difference EQ.
resume:
  axn = axn + kdx

  ayn:a = ((ka1 + 2 * ka2) * ynm1 - ka2 * ynm2 + axn) / (1 + ka1 + ka2)
  ynm2 = ynm1
  ynm1 = ayn

  // amp envelope and output
  outl:a = ayn * aenv
  outr:a = ayn * aenv
  outs outl / 59578, outr / 59578

endin
</CsInstruments>
<CsScore>
// Rezzy Synth
// coded: Hans Mikelson 2/7/97
// f1=Sine, f2=Square, f3=Sawtooth, f4=Triangle, f5=Sqare2, f6=Mandel

// Distortion Table

// SCORE

t 0 400

// FM 2 POLE FILTER
//  Start Dur Amp  Pitch Fco Rez Table Carrier Modulator
i 1 0     2   5000 7.05  50  50  1     1       2
s
// 4 POLE FILTER
//  Start Dur Amp  Pitch Fco1 Rez1 Fco2 Rez2 Table
i 2 0     2   4000 8.00  70   20   70   20   3
i 2 +     2   2000 8.03  60   25   60   25   2
s
// 6 POLE FILTER
//  Start Dur Amp  Pitch Fco1 Rez1 Fco2 Rez2 Fco3 Rez3 Table
i 3 0     8   1800 7.11  200  5    80   15   30   10   2
i 3 +     8   2000 6.05  100  8    40   12   22   10   3
s
// MANDELBROT SNOWFLAKE 4 POLE FILTER
//  Start Dur Amp  Pitch Fco1 Rez1 Amp2 Amp3
i 4 0     4   6000 8.00  100  8    0    0
i 4 +     4   3000 8.00  100  8    3000 0
i 4 .     4   2000 8.00  100  8    2000 2000
s
// KOCH'S SNOWFLAKE 4 POLE FILTER
//  Start Dur Amp  Pitch Fco1 Rez1 Amp2 Amp3 Amp4 Amp5
i 5 0     4   6000 7.00  100  10   0    0    0    0
i 5 +     4   4000 7.00  80   10   4000 0    0    0
i 5 .     4   2200 7.00  100  10   2200 2200 0    0
i 5 .     4   1800 7.00  80   10   1800 1800 1800 0
i 5 .     4   1500 7.00  100  8    1500 1500 1500 1500
s
//  Start Dur Amp  Pitch Fco1 Rez1 Table
i 7 0     2   4000 8.00  100  10   3
</CsScore>
</CsoundSynthesizer>
