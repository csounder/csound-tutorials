<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-qtest-modern.csd: How Sharp Is the Filter?
// Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 32768, 10, 1)

// f1 0 1 10 1 .5 .3333 0.25 0.25 0.1666 0.1428 0.125 0.1111 0.1 0.0909 0.0833 0.0769 0.071428 0.06666 0.0625 0.058823 0.055555 0.052631 0.05 0.047619 0.045454 0.043478 0.041666 0.04 0.038461 0.037037 0.035714 0.034482 0.033333 0.032258 0.03125 0.030303 0.029411 0.028571 0.027777 0.027027 0.026315 0.025641 0.025 0.024390 0.023809 0.023255 0.022727 0.022222 0.021739 0.021276 0.020833 0.020408 0.02

// p3           =         duration
// p4           =         noise amplitude
// p5           =         pitch class
// p6           =         filter cutoff

instr 1

  note:i = cpspch(p5)

  klinseg:k = linseg:k(0, 0.1, p4, 1.9, p4)

  saw1:a = oscili:a(klinseg * 0.6, note, 1)
  pole1a:a = reson(saw1, 0, p6, 1)
  pole2a:a = reson(pole1a, 0, p6, 1)

  bright:k = oscil:k(150, 3, 2)

  saw2:a = oscili:a(klinseg, note * 0.996, 1)
  pole1b:a = reson(saw2, 0, p6 + (150 - bright), 1)
  pole2b:a = reson(pole1b, 0, p6 + (150 - bright), 1)
  panb:a = oscili:a(0.5, 3.5, 2)
  panboff:a = panb + 0.5

  saw3:a = oscili:a(klinseg, note * 1.004, 1)
  pole1c:a = reson(saw3, 0, p6 + (150 - bright), 1)
  pole2c:a = reson(pole1c, 0, p6 + (150 - bright), 1)
  panc:a = oscili:a(0.5, 3.38, 2, -0.707106)
  pancoff:a = panc + 0.5

  outs (pole2b * panboff) + pole2a, (pole2c * pancoff) + pole2a
endin
</CsInstruments>
<CsScore>
// QTEST.SCO

// P3 = DURATION
// P4 = NOISE AMPLITUDE
// P5 = PITCH CLASS
// P6 = FILTER CUTOFF

f 1 0 32768 10 1 .5 .3333 0.25 0.25 0.1666 0.1428 0.125 0.1111 0.1 0.0909 0.0833 0.0769 0.071428
    0.06666 0.0625 0.058823 0.055555 0.052631 0.05 0.047619 0.045454 0.043478 0.041666 0.04 0.038461
    0.037037 0.035714 0.034482 0.033333 0.032258 0.03125 0.030303 0.029411 0.028571 0.027777
    0.027027 0.026315 0.025641 0.025 0.024390 0.023809 0.023255 0.022727 0.022222 0.021739 0.021276
    0.020833 0.020408 0.02

i 1 0 4 .61 7 1000
e
</CsScore>
</CsoundSynthesizer>
