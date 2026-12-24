<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-vocode-modern.csd: Vocoder with Sixteen Bands
// Scott Lindroth. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // SINE FUNCTION
Tab2@global:i = ftgen(2, 0, 8192, -19, 1, .5, 0, .5)  // SINE PAN FUNCTION

// scott lindroth                    duke university music department

instr 1                   // separate even and odd harmonics

  // take an input signal and pass it through a bank of bandpass filters.
  // use the amplitude envelopes of these filters to scale the amplitudes
  // of a bank of sinusoids.

  // place the odd harmonics in the left channel and the even harmonics
  // in the right channel.  apply independent pan motions.

  icpsin:i = cpspch(p4)   // input anlaysis fundamental freq.
  bndbeg:i = p5           // starting bandwidth of bandpass filter
  bndend:i = p6           // destination bandwidth of bandpass filter
  icpsout:i = cpspch(p7)  // output fundamental frequency
  vibfreq:i = p8
  vibdpth:i = p9
  del:i = p10             // delay multiplier for harmonics
  panleft:i = p11         // pan frequency for odd harmonics
  panright:i = p12        // pan frequency for even harmonics
  amp:i = p13
  skip:i = p14
  glissoffset:i = cpspch(p4 + p15)
  glisstime:i = p16

  // overall envelope

  env:k = linen:k(amp, 0.5, p3, 0.5)

  // input signals

  input:a = diskin:a("speech1.aiff", 1, skip)

  // bandwidth changes

  bnd:k = linseg:k(bndbeg, p3 * 0.7, bndend)

  // vibrato on cf

  vibcf:k = oscili:k(200, 1.4, 1)
  kcpsin:k = linseg:k(icpsin, p3 * 0.2, icpsin, p3 * glisstime, glissoffset)

  // band pass filter bank

  a1:a = butterbp(input, kcpsin + vibcf, bnd)
  a2:a = butterbp(input, kcpsin * 2 + vibcf, bnd)
  a3:a = butterbp(input, kcpsin * 3 + vibcf, bnd)
  a4:a = butterbp(input, kcpsin * 4 + vibcf, bnd)
  a5:a = butterbp(input, kcpsin * 5 + vibcf, bnd)
  a6:a = butterbp(input, kcpsin * 6 + vibcf, bnd)
  a7:a = butterbp(input, kcpsin * 7 + vibcf, bnd)
  a8:a = butterbp(input, kcpsin * 8 + vibcf, bnd)
  a9:a = butterbp(input, kcpsin * 9 + vibcf, bnd)
  a10:a = butterbp(input, kcpsin * 10 + vibcf, bnd)
  a11:a = butterbp(input, kcpsin * 11 + vibcf, bnd)
  a12:a = butterbp(input, kcpsin * 12 + vibcf, bnd)
  a13:a = butterbp(input, kcpsin * 13 + vibcf, bnd)
  a14:a = butterbp(input, kcpsin * 14 + vibcf, bnd)
  a15:a = butterbp(input, kcpsin * 15 + vibcf, bnd)
  a16:a = butterbp(input, kcpsin * 16 + vibcf, bnd)

  // get RMS power of each band

  rms1:k = rms(a1, 5)
  rms2:k = rms(a2, 5)
  rms3:k = rms(a3, 5)
  rms4:k = rms(a4, 5)
  rms5:k = rms(a5, 5)
  rms6:k = rms(a6, 5)
  rms7:k = rms(a7, 5)
  rms8:k = rms(a8, 5)
  rms9:k = rms(a9, 5)
  rms10:k = rms(a10, 5)
  rms11:k = rms(a11, 5)
  rms12:k = rms(a12, 5)
  rms13:k = rms(a13, 5)
  rms14:k = rms(a14, 5)
  rms15:k = rms(a15, 5)
  rms16:k = rms(a16, 5)

  // apply gliss to the carrier

  glis1:k = linseg:k(icpsout, p3 * 0.2, icpsout, p3 * glisstime, glissoffset)

  // apply vibrato to carrier

  vib1:k = oscil:k(vibdpth, vibfreq, 1) // f1 = sine vibrato
  kcpsout:k = glis1 + vib1
  // kcpsout  =         icpsout + kvib1

  car1:a = oscili:a(rms1, kcpsout, 1)
  car2:a = oscili:a(rms2, kcpsout * 2, 1)
  car3:a = oscili:a(rms3, kcpsout * 3, 1)
  car4:a = oscili:a(rms4, kcpsout * 4, 1)
  car5:a = oscili:a(rms5, kcpsout * 5, 1)
  car6:a = oscili:a(rms6, kcpsout * 6, 1)
  car7:a = oscili:a(rms7, kcpsout * 7, 1)
  car8:a = oscili:a(rms8, kcpsout * 8, 1)
  car9:a = oscili:a(rms9, kcpsout * 9, 1)
  car10:a = oscili:a(rms10, kcpsout * 10, 1)
  car11:a = oscili:a(rms11, kcpsout * 11, 1)
  car12:a = oscili:a(rms12, kcpsout * 12, 1)
  car13:a = oscili:a(rms13, kcpsout * 13, 1)
  car14:a = oscili:a(rms14, kcpsout * 14, 1)
  car15:a = oscili:a(rms15, kcpsout * 15, 1)
  car16:a = oscili:a(rms16, kcpsout * 16, 1)

  if (del == 0) goto output

  car2 = delay(car2, del)
  car3 = delay(car3, del * 2)
  car4 = delay(car4, del * 3)
  car5 = delay(car5, del * 4)
  car6 = delay(car6, del * 5)
  car7 = delay(car7, del * 6)
  car8 = delay(car8, del * 7)
  car9 = delay(car9, del * 8)
  car10 = delay(car10, del * 9)
  car11 = delay(car11, del * 10)
  car12 = delay(car12, del * 11)
  car13 = delay(car13, del * 12)
  car14 = delay(car14, del * 13)
  car15 = delay(car15, del * 14)
  car16 = delay(car16, del * 15)

output:

  // assemble output

  pan1:k = oscil:k(1, panleft, 2)
  kpan2:k = oscil:k(1, panright, 2)

  // bp audio signals

  // aleft1   =         a1+a3+a5+a7+a9+a11+a13+a15
  // aright1  =         a2+a4+a6+a8+a10+a12+a14+a16

  // sine tone carriers with either delayed or synchronized harmonics

  left1:a = car1 + car3 + car5 + car7 + car9 + car11 + car13 + car15
  right1:a = car2 + car4 + car6 + car8 + car10 + car12 + car14 + car16

  left:a = butterlp(left1, sr * 0.5)
  right:a = butterlp(right1, sr * 0.5)

  // odd harmonics start left and move right
  // even harmonics start right and move left

  outs1 (left * env * pan1) + (right * env * (1 - kpan2))
  outs2 (right * env * kpan2) + (left * env * (1 - pan1))

endin
</CsInstruments>
<CsScore>
// VOCODERRMS.SCO

// In str   dur pchin bndbeg bndend  pchout vibfrq vibdpt harmdel panl panr amp skip
// GLISSOFFSET GLISSTIME

i 1 0 48 7.10 1 1 7.10 3 3 .00 .7 .7 15 0 0 1
i 1 . .  8.00 . . 8.00 4 . .   .  .  .  . . .
i 1 . .  8.03 . . 8.03 5 . .   .  .  .  . . .
i 1 . .  8.05 . . 8.05 3 . .   .  .  .  . . .
i 1 . .  8.07 . . 8.07 4 . .   .  .  .  . . .
i 1 . .  8.08 . . 8.08 5 . .   .  .  .  . . .
i 1 . .  8.10 . . 8.10 3 . .   .  .  .  . . .
i 1 . .  9.02 . . 9.02 4 . .   .  .  .  . . .
e
</CsScore>
</CsoundSynthesizer>
