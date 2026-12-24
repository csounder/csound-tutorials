<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-kimecho2-modern.csd: Beesort
// Haeyon Kim. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 7, 0, 512, 1)
Tab3@global:i = ftgen(3, 0, 513, 5, 1, 512, .004)
Tab4@global:i = ftgen(4, 0, 513, 5, .001, 512, 1)
Tab5@global:i = ftgen(5, 0, 513, 9, 10, 1, 0, 16, 1.5, 0)
Tab11@global:i = ftgen(11, 0, 513, 7, 1, 256, 0, 256, 1)
Tab12@global:i = ftgen(12, 0, 512, 10, 1, 0, .111, 0, .04, 0, .02, 0, .012)
Tab13@global:i = ftgen(13, 0, 512, 10, 1, .9, .8, .7, .6, .5, .4, .3, .2, .1)
Tab14@global:i = ftgen(14, 0, 512, 10, 1, 0, .3, 0, .2, 0, .14, 0, .111)
Tab15@global:i = ftgen(15, 0, 512, 10, 1, 1, 1, 1, .7, .5, .3, .1)
Tab16@global:i = ftgen(16, 0, 513, 5, .1, 32, 1, 480, .01)
Tab17@global:i = ftgen(17, 0, 513, 5, .0001, 256, 1, 256, .0001)

// haeyon kim     5/15 1989
// beesort orchestra
// echo orchestra
// pluck+echo instrument
// p3=dur(sec),p4=pch,p5=amp,p6=pch bend(oct),p7=roughness factor
// p8=panning factor,p9=loop# per sec,p10=reverb  time

instr 1, 2, 3, 4, 5
  amp:i = (p5 * 0.595 / 127) + 0.0595  // ACTUAL540-5500/SCORE1-127
  rvt:i = p10
  lpt:i = 1 / p9
  ifreq:i = cpspch(p4)
  ishft1:i = ifreq * 0.9999
  ishft2:i = ifreq * 0.5555
  ishft3:i = ifreq * 1.0009
  octf:k init octcps(ifreq)
  octs1:k init octcps(ishft1)
  octs2:k init octcps(ishft2)
  octs3:k init octcps(ishft3)
  shape:k = oscil1(0.17, p6, p3, 4)
  kfreq:k = cpsoct(octf + shape)
  kshft1:k = cpsoct(octs1 + shape)
  kshft2:k = cpsoct(octs2 + shape)
  kshft3:k = cpsoct(octs3 + shape)

  if (p8 != 0) igoto panning

  lfac:i = 0.707
  rfac:i = 0.707

  igoto perform

panning:

  lfac = sqrt(p8)
  rfac = sqrt(1 - p8)

perform:

  ting:a = pluck(amp * 0.3, kfreq, ifreq, 5, 1)
  ting1:a = pluck(amp * 0.3, kshft1, ishft1, 13, 1)
  ting2:a = pluck(amp * 0.3, kshft2, ishft2, 5, 3, p7)
  ting3:a = pluck(amp * 0.3, kshft3, ishft3, 14, 3, p7)

resume:

  asum:a = ting + ting1 + ting2 + ting3
  acomb:a = comb(asum, rvt, lpt)
  sig:a = envlpx:a(acomb, 0.0001, p3, p3 * 0.1, 2, 0.888, 0.009)
  outs sig * lfac, sig * rfac
endin
</CsInstruments>
<CsScore>
// HAEYON KIM     5/15 1989
// BEESORT SCORE
// SINE WAVE
// RAMP
// EXPONENTIAL RISE
// GEN1 DRAW WAVES
// REVERSE PYRAMID
// TRIANGULAR WAVE
// SAWTOOTH WAVE
// SQUARE WAVE
// NARROW PULSE
// EXPONENTIAL RISE AND DECAY
// EXPONENTIAL RISE AND DECAY
// p3=dur(sec),p4=pch,p5=amp,p6=pch bend(oct),p7=roughness factor
// p8=panning,p9=loop# per second,p10=reverb  time
// SCORE (INSTR 1,2,3,4,5 )
// P1  p2   p3   p4   p5   p6   p7   p8   p9   p10

i 1 0.00 0.5 7.00 100 0.00  0.01 0.002 10 2
i 1 0.25 0.5 7.06
i 1 0.37 0.5 7.05
i 1 0.62 0.5 7.06
i 1 0.75 0.5 7.05 .   .     .    0.888 5  1
i 1 1.00 0.5 7.00
i 1 1.25 0.5 7.06
i 1 1.37 0.5 7.05
i 1 1.62 0.5 7.06 .   -0.22 0.03 0.002 .  .
i 1 1.75 0.5 7.05
i 1 2.00 0.5 7.02
i 1 2.25 0.5 7.09 50  0.10  0.05 0.888 5  2
i 1 2.50 0.5 7.08
i 1 2.75 0.5 7.07 .   .     .    0.002 .  1
i 1 3.00 0.5 7.06
e
</CsScore>
</CsoundSynthesizer>
