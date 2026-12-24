<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-kr1-modern.csd: Trills in the Manner of Kreiger
// Garth Molyneux. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 7, 0, 513, 1)
Tab3@global:i = ftgen(3, 0, 513, 7, 1, 513, 0)
Tab4@global:i = ftgen(4, 0, 513, 5, .001, 513, 1)
Tab5@global:i = ftgen(5, 0, 513, 5, 1, 513, .001)
Tab6@global:i = ftgen(6, 0, 513, 7, 0, 26, 1, 260, 1, 26, 0, 261, 0)
Tab7@global:i = ftgen(7, 0, 513, 5, .05, 256, .87, 128, .23, 129, 1)

// kreigeresque orchestra no. 1
// p3  =  overall duration
// p4  =  amplitude
// p5  =  base frequency in PCH
// p6  =  base trill rate
// p7  =  fastest trill rate
// p8  =  function number for  rate of trill change
// p9  =   modulator ratio
// p10 =  max index
// p11 = function number for index shape
// p12 = stretch factor for pluck
// p13 = decay time factor fo overall envelope

instr 1

  base:i = p6
  change:i = p7 - p6
  chg:k = oscil1i(0.00, change, p3, p8)
  rate:k = base + chg
  oct:i = octpch(p5)
  dist:k = oscil:k(1 / 12, rate, 6)  // function 6 = angled square wave
  cps:k = cpsoct(oct + dist)
  snd:a = pluck(p4, cps, (cpspch(p5)), 0, 2, (p12 + 1.00))
  env:a = envlpx:a(snd, 0.3, p3, (p3 * p13), 2, 0.7, 0.01)
  ndx:k = oscil1i(0.00, p10, p3, p11)
  snd2:a = foscili((p4 * 0.23), cps, 1, p9, ndx, 1)
  env2:a = envlpx:a(snd2, (p3 * (1 - p13)), p3, (p3 * p13), 2, 0.7, 0.01)
  outall env + env2
endin
</CsInstruments>
<CsScore>
// SCORE FOR KREIGERESQUE ORCHESTRA NO. 1
// P3 = OVERALL DURATION
// P4 = AMPLITUDE
// P5 = BASE FREQUENCY IN PCH
// P6 = BASE TRILL RATE
// P7 = FASTEST TRILL RATE
//     p8  =  function number for  rate of trill change
// P9 = MODULATOR RATIO
// P10 = MAX INDEX
// P11 = FUNCTION NUMBER FOR INDEX SHAPE
// P12 = STRETCH FACTOR FOR PLUCK
// P13 = decay time factor of overall envelope
// SINE WAVE
// LINEAR RISE
// LINEAR FALL
// EXPONENTIAL RISE
// EXPONENTIAL FALL
// ANGLED SQUARE WAVE
// FUNCTION FOR INDEX CHANGE
// INSTRUMENT CARDS
i 1 0.00 5.70 1.13 12.07 6.0 18.0  2 1.001 4 2 0.001 .04
i 1 2.50 6.50 .851 11.01 7.9 32.0  4 3.444 9 7 0.001 .04
i 1 4.50 5.70 .901 11.09 6.5 8.0   2 1.325 4 2 0.001 .04
i 1 5.30 6.50 .851 9.03  7.5 108.0 4 3.720 9 7 2.111 .04
i 1 6.13 4.20 .876 9.05  6.5 32.0  3 1.098 6 4 0.080 .04
i 1 6.50 6.00 .851 13.04 4.1 49.0  4 9.737 9 3 8.791 .04
i 1 9.00 9.00 1.1  12.11 6.5 9.0   2 1.000 3 2 0.001 .60
e
</CsScore>
</CsoundSynthesizer>
