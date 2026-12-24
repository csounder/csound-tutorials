<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-pno1-modern.csd: Koto and Piano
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
Tab6@global:i = ftgen(6, 0, 512, 10, 1, .5, .33, .25, .20, .167, .143)
Tab7@global:i = ftgen(7, 0, 513, 8, 0, 100, 0, 28, 0, 200, 1, 185, 1)

// basic koto orchestra file
// p3 = duration        p4 = amplitude
// p5 = pitch in PCH    p6 = pitch bend in oct.decimal

instr 1
  ihz:i = cpspch(p5)
  ihz2:i = ihz * 2.0006
  ihz3:i = ihz * 1.9999
  ihz4:i = ihz * 1.0005
  ihz5:i = ihz * 0.9998
  oct:k init octcps(ihz)
  oct2:k init octcps(ihz2)
  oct3:k init octcps(ihz3)
  oct4:k init octcps(ihz4)
  oct5:k init octcps(ihz5)
  bend:k = oscil1i(0.00, p6, p3, 4)  // ; p6 in oct.decimal
  khz:k = cpsoct(oct + bend)
  khz2:k = cpsoct(oct2 + bend)
  khz3:k = cpsoct(oct3 + bend)
  khz4:k = cpsoct(oct4 + bend)
  khz5:k = cpsoct(oct5 + bend)
  buf:i = (p5 < 7.00 ? ihz : ihz / 2)
  plk1:a = pluck((p4 * 0.62), khz, buf, 6, 4, 1, 1.003)
  timout 0.0, 0.002, resume
koto2:
  plk2:a = pluck((p4 * 0.52), khz2, buf, 6, 3, 1)
  timout 0.0, 0.004, resume
koto3:
  plk3:a = pluck((p4 * 0.52), khz3, buf, 6, 3, 1)
  timout 0.0, 0.005, resume
koto4:
  plk4:a = pluck((p4 * 0.62), khz4, buf, 6, 4, 1, 1.001)
  timout 0.0, 0.007, resume
koto5:
  plk5:a = pluck((p4 * 0.62), khz5, buf, 6, 4, 1, 1.001)
resume:
  signal:a = plk1 + plk2 + plk3 + plk4 + plk5
  sig:a = envlpx:a(signal, 0.06, p3, (p3 * 0.1), 7, 0.66, 0.008)
  outall sig
endin
</CsInstruments>
<CsScore>
// PIANO SCORE FILE
// SINE WAVE
// LINEAR RISE
// LINEAR FALL
// EXPONENTIAL RISE
// EXPONENTIAL RISE
// BUZZ-LIKE WAVE
// ATTACK FUNCTION
// INSTRUMENT CARDS
i 1 0.00 5.0 .549 6.109 0.00
s
f 0 1
s
i 1 0.02 5.0 .168  9.110  0.00
i 1 0.01 5.0 .168  10.080 0.00
i 1 0.09 5.0 .168  10.090 0.00
i 1 0.07 5.0 .168  11.010 0.00
i 1 0.06 5.0 .168  11.020 0.00
i 1 0.04 5.0 .168  11.060 0.00
i 1 0.02 5.0 .0763 10.110 0.00
i 1 0.01 5.0 .0763 11.080 0.00
i 1 0.09 5.0 .0763 11.090 0.00
i 1 0.07 5.0 .0763 12.010 0.00
i 1 0.06 5.0 .0763 12.020 0.00
i 1 0.04 5.0 .0763 12.060 0.00
s
e
</CsScore>
</CsoundSynthesizer>
