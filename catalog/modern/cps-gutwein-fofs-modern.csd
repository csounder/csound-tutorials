<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-gutwein-fofs-modern.csd: For FOFs
// Dan Gutwein. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)
Tab11@global:i = ftgen(11, 0, 16, -2, 360, 750, 2400, 2675, 2950, .05, .016, .018, .008)  // 11 oo (boot)
Tab12@global:i = ftgen(12, 0, 16, -2, 325, 700, 2550, 2850, 3100, .065, .032, .035, .015)  // 12 O (bow)
Tab13@global:i = ftgen(13, 0, 16, -2, 415, 1400, 2200, 2800, 3300, .08, .06, .04, .01)  // 13 u (foot)
Tab14@global:i = ftgen(14, 0, 16, -2, 400, 1050, 2200, 2650, 3100, .13, .10, .11, .05)  // 14 uh (but)
Tab15@global:i = ftgen(15, 0, 16, -2, 609, 1000, 2450, 2700, 3240, .12, .05, .04, .005)  // 15 ah (hot)
Tab16@global:i = ftgen(16, 0, 16, -2, 300, 1600, 2150, 2700, 3100, .23, .25, .22, .10)  // 16 er (bird)
Tab17@global:i = ftgen(17, 0, 16, -2, 400, 1700, 2300, 2900, 3400, .30, .40, .25, .18)  // 17 e (bet)
Tab18@global:i = ftgen(18, 0, 16, -2, 400, 1700, 2900, 2700, 3400, .09, .09, .05, .01)  // 18 iy (bee)
Tab31@global:i = ftgen(31, 0, 16, -2, 280, 650, 2200, 3450, 4500, .15, .05, .04, .03)  // 31 oo (boot)
Tab32@global:i = ftgen(32, 0, 16, -2, 400, 840, 2800, 3250, 4500, .20, .1, .13, .06)  // 32 O (bow)
Tab33@global:i = ftgen(33, 0, 16, -2, 330, 2000, 2800, 3650, 5000, .16, .10, .07, .017)  // 33 IY (bit)
Tab34@global:i = ftgen(34, 0, 16, -2, 500, 1750, 2450, 3350, 5000, .05, .04, .03, .02)  // 34 E (egg)
Tab35@global:i = ftgen(35, 0, 16, -2, 650, 1100, 2860, 3300, 4500, .07, .05, .038, .027)  // 35 A (egg)

// Gutwein FOF.ORC

gRvbL@global:a init 0               // GLOBAL...make zero at orch init time
gRvbR@global:a init 0
gRvbFeedBak@global:k init 0
gAmpMult@global:i = 1.3
// instr 1:        elaborate vocal instrument: 76 p-fields!
// male & female voiced, unvoiced, mixed, & chorused dipthongs
// You may use converted MIDI files since the orchestra ignores P4.
// Just cut/paste p6-p77 beneath each note-event in the score
// 8-point dipthong-stream p fields
// ____Expressive ctrl. over ea. vowel_____
// P1   P2   P3 P4     p5   p6 -13 (Vowel table nums, f11-f35)
// ontm idur ignore iamp p14-21 (pitch in oct. pchclass... 8.01)
// p22-29 (8pt. vowel amplitude env. = % iamp )
// p30-37 (vibrato intensity in integers 1-10)
// p38-45 (pan: 0-1.-  Use 2 decimal floats)
// p46-53 (Microtone shift:  microtones 0-.9999)
// p54-61 (Rvbgain: varies by type..delay & mix combined)
// P62-69 (Voiced/Unvoiced Mix, .5=equal, 0=voiced, 1=unvoiced)
// p70-76 (linseg durs. for above, USE ADDITIVE VALUES)
// p77 = Reverb feedback
// p78 = iFX = Chorus typesc
instr 1
  dur:i = p3
  iamp:i = (p5 * 550)
  iNamp:i = iamp * 0.000003         // noise amplitude mult. for whispers

  pch1:i = cpspch(p14)
  pch2:i = cpspch(p15)
  pch3:i = cpspch(p16)
  pch4:i = cpspch(p17)
  pch5:i = cpspch(p18)
  pch6:i = cpspch(p19)
  pch7:i = cpspch(p20)
  pch8:i = cpspch(p21)

  // Convert Additive Notation of linseg durations to % of idur
  subdiv:i = dur / (p70 + p71 + p72 + p73 + p74 + p75 + p76)
  dur1:i = subdiv * p70
  dur2:i = subdiv * p71
  dur3:i = subdiv * p72
  dur4:i = subdiv * p73
  dur5:i = subdiv * p74
  dur6:i = subdiv * p75
  dur7:i = subdiv * p76

  iFX:i = 0
  iFX = p78
  gRvbFeedBak = p77

  // Copy formant-table contents into variables (5 formants and 4 amplitudes)
  // index   tablenum
  fmnt0a:i = table:i(0, p6)
  fmnt0b:i = table:i(0, p7)         // frequencies
  fmnt0c:i = table:i(0, p8)
  fmnt0d:i = table:i(0, p9)
  fmnt0e:i = table:i(0, p10)
  fmnt0f:i = table:i(0, p11)
  fmnt0g:i = table:i(0, p12)
  fmnt0h:i = table:i(0, p13)
  fmnt1a:i = table:i(1, p6)
  fmnt1b:i = table:i(1, p7)
  fmnt1c:i = table:i(1, p8)
  fmnt1d:i = table:i(1, p9)
  fmnt1e:i = table:i(1, p10)
  fmnt1f:i = table:i(1, p11)
  fmnt1g:i = table:i(1, p12)
  fmnt1h:i = table:i(1, p13)
  fmnt2a:i = table:i(2, p6)
  fmnt2b:i = table:i(2, p7)
  fmnt2c:i = table:i(2, p8)
  fmnt2d:i = table:i(2, p9)
  fmnt2e:i = table:i(2, p10)
  fmnt2f:i = table:i(2, p11)
  fmnt2g:i = table:i(2, p12)
  fmnt2h:i = table:i(2, p13)
  fmnt3a:i = table:i(3, p6)
  fmnt3b:i = table:i(3, p7)
  fmnt3c:i = table:i(3, p8)
  fmnt3d:i = table:i(3, p9)
  fmnt3e:i = table:i(3, p10)
  fmnt3f:i = table:i(3, p11)
  fmnt3g:i = table:i(3, p12)
  fmnt3h:i = table:i(3, p13)
  fmnt4a:i = table:i(4, p6)
  fmnt4b:i = table:i(4, p7)
  fmnt4c:i = table:i(4, p8)
  fmnt4d:i = table:i(4, p9)
  fmnt4e:i = table:i(4, p10)
  fmnt4f:i = table:i(4, p11)
  fmnt4g:i = table:i(4, p12)
  fmnt4h:i = table:i(4, p13)

  famp1a:i = table:i(5, p6)         // amplitudes
  famp1b:i = table:i(5, p7)
  famp1c:i = table:i(5, p8)
  famp1d:i = table:i(5, p9)
  famp1e:i = table:i(5, p10)
  famp1f:i = table:i(5, p11)
  famp1g:i = table:i(5, p12)
  famp1h:i = table:i(5, p13)
  famp2a:i = table:i(6, p6)
  famp2b:i = table:i(6, p7)
  famp2c:i = table:i(6, p8)
  famp2d:i = table:i(6, p9)
  famp2e:i = table:i(6, p10)
  famp2f:i = table:i(6, p11)
  famp2g:i = table:i(6, p12)
  famp2h:i = table:i(6, p13)
  famp3a:i = table:i(7, p6)
  famp3b:i = table:i(7, p7)
  famp3c:i = table:i(7, p8)
  famp3d:i = table:i(7, p9)
  famp3e:i = table:i(7, p10)
  famp3f:i = table:i(7, p11)
  famp3g:i = table:i(7, p12)
  famp3h:i = table:i(7, p13)
  famp4a:i = table:i(8, p6)
  famp4b:i = table:i(8, p7)
  famp4c:i = table:i(8, p8)
  famp4d:i = table:i(8, p9)
  famp4e:i = table:i(8, p10)
  famp4f:i = table:i(8, p11)
  famp4g:i = table:i(8, p12)
  famp4h:i = table:i(8, p13)

  // 8-point linseg envelopes for transformation between combinations of 8 vowels
  // Amplitude Env. (percents of iamp)
  aamp:a = linseg:a(iamp * p22, dur1, iamp * p23, dur2, iamp * p24, dur3, iamp * p25, dur4, iamp * p26, dur5, iamp * p27, dur6, iamp * p28, dur7, iamp * p29)
  aNamp:a = linseg:a(iNamp * p22, dur1, iNamp * p23, dur2, iNamp * p24, dur3, iNamp * p25, dur4, iNamp * p26, dur5, iNamp * p27, dur6, iNamp * p28, dur7, iNamp * p29)

  // formant frequencies for noise filter
  kfmnt0:k = linseg:k(fmnt0a, dur1, fmnt0b, dur2, fmnt0c, dur3, fmnt0d, dur4, fmnt0e, dur5, fmnt0f, dur6, fmnt0g, dur7, fmnt0h)
  kfmnt1:k = linseg:k(fmnt1a, dur1, fmnt1b, dur2, fmnt1c, dur3, fmnt1d, dur4, fmnt1e, dur5, fmnt1f, dur6, fmnt1g, dur7, fmnt1h)
  kfmnt2:k = linseg:k(fmnt2a, dur1, fmnt2b, dur2, fmnt2c, dur3, fmnt2d, dur4, fmnt2e, dur5, fmnt2f, dur6, fmnt2g, dur7, fmnt2h)
  kfmnt3:k = linseg:k(fmnt3a, dur1, fmnt3b, dur2, fmnt3c, dur3, fmnt3d, dur4, fmnt3e, dur5, fmnt3f, dur6, fmnt3g, dur7, fmnt3h)
  kfmnt4:k = linseg:k(fmnt4a, dur1, fmnt4b, dur2, fmnt4c, dur3, fmnt4d, dur4, fmnt4e, dur5, fmnt4f, dur6, fmnt4g, dur7, fmnt4h)
  // formant frequencies for vowels
  afmnt0:a = linseg:a(fmnt0a, dur1, fmnt0b, dur2, fmnt0c, dur3, fmnt0d, dur4, fmnt0e, dur5, fmnt0f, dur6, fmnt0g, dur7, fmnt0h)
  afmnt1:a = linseg:a(fmnt1a, dur1, fmnt1b, dur2, fmnt1c, dur3, fmnt1d, dur4, fmnt1e, dur5, fmnt1f, dur6, fmnt1g, dur7, fmnt1h)
  afmnt2:a = linseg:a(fmnt2a, dur1, fmnt2b, dur2, fmnt2c, dur3, fmnt2d, dur4, fmnt2e, dur5, fmnt2f, dur6, fmnt2g, dur7, fmnt2h)
  afmnt3:a = linseg:a(fmnt3a, dur1, fmnt3b, dur2, fmnt3c, dur3, fmnt3d, dur4, fmnt3e, dur5, fmnt3f, dur6, fmnt3g, dur7, fmnt3h)
  afmnt4:a = linseg:a(fmnt4a, dur1, fmnt4b, dur2, fmnt4c, dur3, fmnt4d, dur4, fmnt4e, dur5, fmnt4f, dur6, fmnt4g, dur7, fmnt4h)
  // formant amplitudes (percents vowel amplitudes)
  famp1:a = linseg:a(famp1a, dur1, famp1b, dur2, famp1c, dur3, famp1d, dur4, famp1e, dur5, famp1f, dur6, famp1g, dur7, famp1h)
  famp2:a = linseg:a(famp2a, dur1, famp2b, dur2, famp2c, dur3, famp2d, dur4, famp2e, dur5, famp2f, dur6, famp2g, dur7, famp2h)
  famp3:a = linseg:a(famp3a, dur1, famp3b, dur2, famp3c, dur3, famp3d, dur4, famp3e, dur5, famp3f, dur6, famp3g, dur7, famp3h)
  famp4:a = linseg:a(famp4a, dur1, famp4b, dur2, famp4c, dur3, famp4d, dur4, famp4e, dur5, famp4f, dur6, famp4g, dur7, famp4h)

  // Vibrato w/depth = p22-29
  vibwth:k = linseg:k(p30, dur1, p31, dur2, p32, dur3, p33, dur4, p34, dur5, p35, dur6, p36, dur7, p37)
  vibave:i = (p14 + p15 + p16 + p17 + p18 + p19 + p20 + p21) / 8
  if vibave >= 8 igoto femalevib
  if vibave < 8 igoto malevib
femalevib:
  vibhz:i = vibave - 5
  goto resume
malevib:
  vibhz = vibave - 2
resume:
  avib:a = oscil:a(vibwth + 1.5, vibhz + (vibwth * 0.3), 1) // (ampl., hz, GEN)
  kvib:k = oscil:k(vibwth + 1.5, vibhz + (vibwth * 0.3), 1)

  // pitch-change between vowels of dipthong
  pch:a = linseg:a(pch1, dur1, pch2, dur2, pch3, dur3, pch4, dur4, pch5, dur5, pch6, dur6, pch7, dur7, pch8)

  // microtonal shift option
  // If FX-type (p45-52) < 1 then add/subtract microtones from apch
  // A semitone above apch = apch + (apch * (.08333333333)).
  // Multply .0833333 by  value stored in FX-type
  Mtone:k = linseg:k(p46, dur1, p47, dur2, p48, dur3, p49, dur4, p50, dur5, p51, dur6, p52, dur7, p53)
  if (Mtone < 1) goto Microtone
Microtone:
  pch = pch + (pch * (Mtone * 0.08333333333))

  // FILTERED NOISE = UNVOICED FORMANTS: center-frequencies=formants
  aNoise:a = rand:a(10000)          // seed=10000
  aN0:a = areson(aNoise, kfmnt0 + kvib, 40)
  aN1:a = areson(aNoise, kfmnt1 + kvib, 40)
  aN2:a = areson(aNoise, kfmnt2 + kvib, 40)
  aN3:a = areson(aNoise, kfmnt3 + kvib, 40)
  aN4:a = areson(aNoise, kfmnt4 + kvib, 40)
  Noise0:a = aN0 * aNamp * 0.05
  Noise1:a = aN1 * (aNamp * famp1)  // ea. band of noise has rel. formant amplitude
  Noise2:a = aN2 * (aNamp * famp2)
  Noise3:a = aN3 * (aNamp * famp3)
  Noise4:a = aN4 * (aNamp * famp4)

  // GET AMP VALUES FOR UNVOICES SOUNDS (kUnVcMix)
  UnVcMix:k = linseg:k(p62, dur1, p63, dur2, p64, dur3, p65, dur4, p66, dur5, p67, dur6, p68, dur7, p69)
  Unvoiced:a = (Noise0 + Noise1 + Noise2 + Noise3 + Noise4) * (UnVcMix)

  // FOF OPCODES: VOICED FORMANTS FOR SOLO VOICE or 1st IN CHORUS
  // (any rate: const. |                   |(must be given fixed val.|
  // (ctrl., or audio )|(only &ctrl. rates)|   at initialization)
  // ar  fof  xamp      xfund  xform koct kband kris  kdur kdec  iolaps ifna ifnb   ;totdur [iphs] [ifmode]
  aA0:a = fof(aamp, pch + avib, afmnt0, 0, 40, 0.001, 0.08, 0.002, 120, 1, 2, p3)
  aA1:a = fof(aamp * famp1, pch + avib, afmnt1, 0, 40, 0.001, 0.08, 0.002, 120, 1, 2, p3)
  aA2:a = fof(aamp * famp2, pch + avib, afmnt2, 0, 40, 0.001, 0.08, 0.002, 120, 1, 2, p3)
  aA3:a = fof(aamp * famp3, pch + avib, afmnt3, 0, 40, 0.001, 0.08, 0.002, 120, 1, 2, p3)
  aA4:a = fof(aamp * famp4, pch + avib, afmnt4, 0, 40, 0.001, 0.08, 0.002, 120, 1, 2, p3)

  // use ave. of p14-p21 to determine if you need oct. dbling.

  if iFX != 0 goto PchChorus        // pitch & vib. changes if chorused
  VoicedL:a = (aA0 + aA1 + aA2 + aA3 + aA4) * (1 - UnVcMix)
  VoicedR:a = VoicedL
  goto Pan_Switch

PchChorus:
  pchave:i = (p14 + p15 + p16 + p17 + p18 + p19 + p20 + p21) / 8
  if iFX >= 1 goto Compute_fofB
  if iFX == 3 goto Compute_fofCD

Compute_fofB:
  if pchave >= 9 goto B_1
  if pchave >= 7 goto B_2
  if pchave >= 1 goto B_3
B_1:
  pct:i = 0.002
  goto B_cont
B_2:
  pct = 0.008
  goto B_cont
B_3:
  pct = 0.025

B_cont:
  // subtle shift of pitch & rate of pitch-change between vowels of dipthong
  Bpch:a = linseg:a(pch1 + (pch1 * pct), dur1 + (dur1 * 0.1), pch2 + (pch2 * pct), dur2 - (dur2 * 0.1), pch3 + (pch3 * pct), dur3 + (dur3 * 0.1), pch4 + (pch4 * pct), dur4 - (dur4 * 0.1), pch5 + (pch5 * pct), dur5 + (dur5 * 0.1), pch6 + (pch6 * pct), dur6 - (dur6 * 0.1), pch7 + (pch7 * pct), dur7, pch8 + (pch8 * pct))
  Bvib:a = oscil:a(vibwth + 2, vibhz - 1, 1)
  aB0:a = fof(aamp, Bpch + Bvib, afmnt0, 0, 70, 0.011, 0.08, 0.052, 120, 1, 2, p3)
  aB1:a = fof(aamp * famp1, Bpch + Bvib, afmnt1, 0, 70, 0.011, 0.08, 0.052, 120, 1, 2, p3)
  aB2:a = fof(aamp * famp2, Bpch + Bvib, afmnt2, 0, 70, 0.011, 0.08, 0.052, 120, 1, 2, p3)
  aB3:a = fof(aamp * famp3, Bpch + Bvib, afmnt3, 0, 70, 0.011, 0.08, 0.052, 120, 1, 2, p3)
  aB4:a = fof(aamp * famp4, Bpch + Bvib, afmnt4, 0, 70, 0.011, 0.08, 0.052, 120, 1, 2, p3)

  if iFX >= 2 goto Compute_fofCD
  goto Compute_Chorus_Stereo

Compute_fofCD:

  if pchave >= 9 goto CD_1
  if pchave >= 7 goto CD_2
  if pchave >= 1 goto CD_3
CD_1:
  pct = 0.004
  goto CD_cont
CD_2:
  pct = 0.007
  goto CD_cont
CD_3:
  pct = 0.024

CD_cont:
  Cpch:a = linseg:a(pch1, dur1 + (dur1 * 0.1), pch2, dur2 - (dur2 * 0.1), pch3, dur3 + (dur3 * 0.1), pch4, dur4 - (dur4 * 0.1), pch5, dur5 + (dur5 * 0.1), pch6, dur6 - (dur6 * 0.1), pch7, dur7, pch8)
  Cvib:a = oscil:a(vibwth - 1, vibhz + 1, 1)
  aC0:a = fof(aamp, Cpch + Cvib, afmnt0, 0, 20, 0.001, 0.08, 0.002, 120, 1, 2, p3)
  aC1:a = fof(aamp * famp1, Cpch + Cvib, afmnt1, 0, 20, 0.001, 0.08, 0.002, 120, 1, 2, p3)
  aC2:a = fof(aamp * famp2, Cpch + Cvib, afmnt2, 0, 20, 0.001, 0.08, 0.002, 120, 1, 2, p3)
  aC3:a = fof(aamp * famp3, Cpch + Cvib, afmnt3, 0, 20, 0.001, 0.08, 0.002, 120, 1, 2, p3)
  aC4:a = fof(aamp * famp4, Cpch + Cvib, afmnt4, 0, 20, 0.001, 0.08, 0.002, 120, 1, 2, p3)

  Dpch:a = linseg:a(pch1 + (pch1 * pct), dur1 + (dur1 * 0.1), pch2 + (pch2 * pct), dur2 - (dur2 * 0.1), pch3 + (pch3 * pct), dur3 + (dur3 * 0.1), pch4 + (pch4 * pct), dur4 - (dur4 * 0.1), pch5 + (pch5 * pct), dur5 + (dur5 * 0.1), pch6 + (pch6 * pct), dur6 - (dur6 * 0.1), pch7 + (pch7 * pct), dur7, pch8 + (pch8 * pct))
  Dvib:a = oscil:a(vibwth - 2, vibhz + 0.5, 1)
  aD0:a = fof(aamp, Dpch + Dvib, afmnt0, 0, 10, 0.001, 0.08, 0.002, 120, 1, 2, p3)
  aD1:a = fof(aamp * famp1, Dpch + Dvib, afmnt1, 0, 10, 0.001, 0.08, 0.002, 120, 1, 2, p3)
  aD2:a = fof(aamp * famp2, Dpch + Dvib, afmnt2, 0, 10, 0.001, 0.08, 0.002, 120, 1, 2, p3)
  aD3:a = fof(aamp * famp3, Dpch + Dvib, afmnt3, 0, 10, 0.001, 0.08, 0.002, 120, 1, 2, p3)
  aD4:a = fof(aamp * famp4, Dpch + Dvib, afmnt4, 0, 10, 0.001, 0.08, 0.002, 120, 1, 2, p3)

  goto Compute_Chorus_Stereo

Compute_Chorus_Stereo:
  // Panned & fixed & combined outputs have final amps scaled to = eachother
  // P-fields in score for panning are ignored in chorused output
  if iFX == 1 goto Stereo1
  if iFX == 2 goto Stereo2
  if iFX >= 3 goto Stereo3

Stereo1:                            // fixed pair of voices
  aLa:a = ((aA0 + aA1 + aA2 + aA3 + aA4) * 0.80) * 1.37
  aLb:a = ((aB0 + aB1 + aB2 + aB3 + aB4) * 0.20) * 1.37
  aRa:a = ((aA0 + aA1 + aA2 + aA3 + aA4) * 0.80) * 1.37
  aRb:a = ((aB0 + aB1 + aB2 + aB3 + aB4) * 0.20) * 1.37
  VoicedL = ((aLa + aLb) * 0.446) * (1 - UnVcMix)
  VoicedR = ((aRa + aRb) * 0.446) * (1 - UnVcMix)
  goto Pan_Switch

Stereo2:                            // panned pair of voices
  panLc:k = oscil:k(1, 0.18, 1)     // amp, freq, GEN, phase
  panRc:k = oscil:k(1, 0.32, 1)
  panLd:k = oscil:k(1, 0.30, 1)
  panRd:k = oscil:k(1, 0.22, 1)
  aLc:a = (aC0 + aC1 + aC2 + aC3 + aC4) * panLc
  aRc:a = (aC0 + aC1 + aC2 + aC3 + aC4) * panRc
  aLd:a = (aD0 + aD1 + aD2 + aD3 + aD4) * panLd
  aRd:a = (aD0 + aD1 + aD2 + aD3 + aD4) * panRd
  VoicedL = ((aLc + aLd) * 0.2233) * (1 - UnVcMix)
  VoicedR = ((aRc + aRd) * 0.2233) * (1 - UnVcMix)
  goto Pan_Switch

Stereo3:                            // fixed & panned pairs combined
  aLa = ((aA0 + aA1 + aA2 + aA3 + aA4) * 0.80) * 1.37
  aLb = ((aB0 + aB1 + aB2 + aB3 + aB4) * 0.20) * 1.37
  aRa = ((aA0 + aA1 + aA2 + aA3 + aA4) * 0.80) * 1.37
  aRb = ((aB0 + aB1 + aB2 + aB3 + aB4) * 0.20) * 1.37
  panLc = oscil:k(1, 0.09, 1)
  panRc = oscil:k(1, 0.16, 1)
  panLd = oscil:k(1, 0.15, 1)
  panRd = oscil:k(1, 0.11, 1)
  aLc = (aC0 + aC1 + aC2 + aC3 + aC4) * panLc
  aRc = (aC0 + aC1 + aC2 + aC3 + aC4) * panRc
  aLd = (aD0 + aD1 + aD2 + aD3 + aD4) * panLd
  aRd = (aD0 + aD1 + aD2 + aD3 + aD4) * panRd
  VoicedL = ((aLa + aLb + aLc + aLd) * 0.2233) * (1 - UnVcMix)
  VoicedR = ((aRa + aRb + aRc + aRd) * 0.2233) * (1 - UnVcMix)

Pan_Switch:

  // COMBINE VOICED & UNVOICED SOUNDS, then...
  // IF NOT CHORUSED (LFOed - nopan), SET PANNING LEVELS
  if iFX != 0 goto NoPan
  kpan:k = linseg:k(p38, dur1, p39, dur2, p40, dur3, p41, dur4, p42, dur5, p43, dur6, p44, dur7, p45)
  DryL:a = (Unvoiced + VoicedL) * kpan
  DryR:a = (Unvoiced + VoicedR) * (1 - kpan)
  goto Reverb_Switch

NoPan:
  DryL = (Unvoiced + VoicedL)
  DryR = (Unvoiced + VoicedR)

Reverb_Switch:
  Rvbgain:k = linseg:k(p54, dur1, p55, dur2, p56, dur3, p57, dur4, p58, dur5, p59, dur6, p60, dur7, p61)
  if (Rvbgain == 0) goto Dry_Out
  if (Rvbgain > 0) goto Rev_Snd

Rev_Snd:
  gRvbL = DryL * Rvbgain            // Reverbed sig. is a % of the dry sig.
  gRvbR = DryR * Rvbgain
  DryL = (DryL * (1 - Rvbgain))     // The dry sig. is reduced by that percent
  DryR = (DryR * (1 - Rvbgain))     // to keep global amp constant, this still does
  // not control reverb-feedback-decay or polyphony
Dry_Out:                            // which ultimately are controlled by p4 (iamp)
  outs DryL / 364089, DryR / 364089
END:

endin

// stereo reverb
instr 98

  aL:a = reverb(gRvbL, gRvbFeedBak) // put global signal into reverb
  aR:a = reverb(gRvbR, gRvbFeedBak)
  outs aL / 364089, aR / 364089
  gRvbL = 0                         // reinit the global signal
  gRvbR = 0
endin
</CsInstruments>
<CsScore>
// GUTWEIN - FOF.ORC DEMO SCORE

// tabel   creation table type/ table
// number  time       size  GEN  values.....

// Male: Vowel Formants / direct-indexed tables (freqs. 0-4, amps. 6-9)

// Female: Vowel Formants

// 8-POINT DIPTHONG-STREAM P FIELDS
// Expressive ctrl. over ea. vowel
// 8-POINT DIPTHONG-STREAM P FIELDS
// Expressive ctrl. over ea. vowel
// P1   P2   P3 P4     p5   p6 -13 (Vowel table nums, f11-f18)
// ontm idur ignore iamp p14-21 (pitch in oct. pchclass... 8.01)
// p22-29 (8pt. vowel amplitude env. = % iamp )
// p30-37 (vibrato intensity in integers 1-10)
// p38-45 (pan: 0-1.- Use 2 decimal floats)
// p46-53 (Microtone shift: microtones 0-.9999)
// p54-61 (Rvbgain: varies by type..delay & mix combined)
// P62-69 (Voiced/Unvoiced Mix, .5=equal, 0=voiced, 1=unvoiced)
// p70-76 (linseg durs. for above, USE ADDITIVE VALUES)
// p77 = Reverb feedback
// p78 = iFX = Chorus types
t 0 45
i 98 0 24

// MALE SOLO * quarters=.25, 8ths=.125, 16ths=.0625
// oo_EE
i 1 .25 .25 0 150 11 11 11 11 18 18 18 18 7.04 7.04 7.04 7.04 7.00 7.00 7.00 7.00 0 .5 .5 .40 .3 .3
    .3 0 0 0 0 0 0 0 0 0 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 15
    15 10 15 10 15 15 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
// oo_ah * changes over entire course of event, best for pulse-length events
i 1 .5 .5 0 90 11 11 11 11 15 15 15 15 6.11 6.11 6.11 6.11 6.09 6.09 6.09 6.09 0 .7 .7 .6 .6 1 1 0 0
    0 0 0 0 4 6 6 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 15 15 10
    15 10 45 45 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
// Eah...
i 1 1.375 .75 0 100 18 17 15 15 15 15 15 15 6.04 6.04 6.10 7.04 5.09 5.09 5.09 5.09 0 .4 .6 .7 .6 .4
    .2 0 0 0 8 7 5 3 2 0 .25 .35 .4 .45 .5 .55 .6 .7 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    10 10 15 20 20 20 25 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur

// FEMALE BACKGROUND SINGERS
// MS. 1
// Wah  chord 1
i 1 0 0.600000000 8.750000000 13 31 35 35 35 35 35 35 35 9.04 9.04 9.04 9.04 9.04 9.04 9.10 10.04 0
    .6 .6 .70 .8 .8 .80 0 0 0 1 2 4 3 2 1 .25 .25 .25 .25 .25 .25 .25 .25 0 0 0 0 0 0 0 0 0 0 0 0 0
    0 0 0 0 0 0 0 0 0 0 0 18 10 10 10 10 20 54 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
i 1 0 0.600000000 8.750000000 15 31 35 35 35 35 35 35 35 8.04 8.04 8.04 8.04 8.04 8.04 8.11 9.09 0
    .6 .6 .70 .8 .8 .80 0 0 0 1 2 4 3 2 1 .5 .50 .55 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    0 0 0 0 0 0 0 0 18 10 10 10 10 20 54 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
i 1 0 0.600000000 8.750000000 17 31 35 35 35 35 35 35 35 7.09 7.09 7.09 7.09 7.09 7.09 8.05 9.04 0
    .6 .6 .70 .8 .8 .80 0 0 0 1 2 4 3 2 1 .75 .75 .75 .75 .75 .75 .75 .75 0 0 0 0 0 0 0 0 0 0 0 0 0
    0 0 0 0 0 0 0 0 0 0 0 18 10 10 10 10 20 54 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
// bar 1 (You)  chord 2
i 1 0.875000000 0.250000000 8.250000000 25 33 33 31 31 31 31 31 31 8.03 8.03 8.03 8.03 8.03 8.03
    8.03 8.03 0 .4 .4 .50 .4 .3 .2 0 0 0 1 2 4 3 2 1 .25 .25 .25 .252 .25 .25 .25 .25 0 0 0 0 0 0 0
    0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 6 14 17 17 11 15 10 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
i 1 0.873000000 0.250000000 8.250000000 25 33 33 31 31 31 31 31 31 8.07 8.07 8.07 8.07 8.07 8.07
    8.07 8.07 0 .4 .4 .50 .4 .3 .2 0 0 0 1 2 4 3 2 1 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 0 0 0 0
    0 0 0 0 0 0 0 0 0 0 0 0 6 14 17 17 11 15 10 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
i 1 0.878000000 0.250000000 8.250000000 25 33 33 31 31 31 31 31 31 8.00 8.00 8.00 8.00 8.00 8.00
    8.00 8.00 0 .4 .4 .50 .4 .3 .2 0 0 0 1 2 4 3 2 1 .75 .75 .75 .75 .75 .75 .75 .75 0 0 0 0 0 0 0 0
    0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 6 14 17 17 11 15 10 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
// Bar 1 chord 3-4
i 1 1.125000000 0.250000000 8.166666667 28.761904762 31 31 31 31 35 35 35 35 8.06 8.06 8.06 8.06
    8.04 8.04 8.04 8.04 0 .4 .4 .40 .5 .7 .7 0 0 0 1 2 4 3 2 1 .25 .25 .25 .25 .25 .25 .25 .25 0 0 0
    0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 15 15 10 15 10 15 15 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
i 1 1.123000000 0.250000000 8.166666667 28.761904762 31 31 31 31 35 35 35 35 8.00 8.00 8.00 8.00
    7.09 7.09 7.09 7.09 0 .4 .4 .40 .5 .7 .7 0 0 0 1 2 4 3 2 1 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0
    0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 15 15 10 15 10 15 15 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
i 1 1.127000000 0.250000000 8.166666667 28.761904762 31 31 31 31 35 35 35 35 8.02 8.02 8.02 8.02
    8.01 8.01 8.01 8.01 0 .4 .4 .40 .5 .7 .7 0 0 0 1 2 4 3 2 1 .75 .75 .75 .75 .75 .75 .75 .75 0 0 0
    0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 15 15 10 15 10 15 15 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
// We  Bar 1, chord 5
i 1 1.625000000 .4 9.000000000 18.761904762 31 33 33 33 33 33 33 33 9.00 9.00 9.00 9.00 9.00 9.00
    9.00 9.00 0 .6 1 .80 .6 .4 .20 0 0 0 1 2 4 3 2 1 .25 .25 .25 .25 .25 .25 .252 .25 0 0 0 0 0 0 0
    0 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 18 20 10 10 10 10 22 1 0  // table; table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
i 1 1.625000000 .4 9.000000000 18.761904762 31 33 33 33 33 33 33 33 8.07 8.07 8.07 8.07 8.07 8.07
    8.07 8.07 0 .6 1 .80 .6 .4 .20 0 0 0 1 2 4 3 2 1 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 .5 .5
    .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 18 20 10 10 10 10 22 1 0  // table; table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
i 1 1.625000000 .4 9.000000000 18.761904762 31 33 33 33 33 33 33 33 8.02 8.02 8.02 8.02 8.02 8.02
    8.02 8.02 0 .6 1 .80 .6 .4 .20 0 0 0 1 2 4 3 2 1 .75 .75 .75 .75 .75 .75 .75 .75 .5 .5 .5 .5 .5
    .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 18 20 10 10 10 10 22 1 0  // table; table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
// You  Bar 1 chord 6
i 1 1.875000000 0.50000000 8.750000000 18.761904762 33 33 31 31 31 31 31 31 8.09 8.09 8.09 8.09 8.09
    8.09 8.09 8.09 0 .4 .6 .60 .4 .3 .2 0 0 4 5 6 6 3 2 1 .25 .25 .25 .25 .25 .25 .25 .25 0 0 0 0 0
    0 0 0 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 6 14 17 17 11 15 10 1 0  // table; table; table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
i 1 1.875000000 0.750000000 8.750000000 18.761904762 33 33 31 31 31 31 31 31 8.09 8.09 8.09 8.09
    8.09 8.09 8.09 8.09 0 .4 .6 .60 .4 .3 .2 0 0 4 8 8 8 8 2 1 .5 .5 .5 .5 .5 .5 .5 .5 0.2 0.2 0.2
    0.2 .2 .2 .2 .2 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 6 14 17 17 11 15 10 1 0  // table; table; table | pch | amp | vib | pan | Rvbgain | Vcd/Unvcd | dur
i 1 1.875000000 0.50000000 8.750000000 18.761904762 33 33 31 31 31 31 31 31 8.04 8.04 8.04 8.04 8.04
    8.04 8.04 8.04 0 .4 .6 .60 .4 .3 .2 0 0 4 5 6 6 3 2 1 .75 .75 .75 .75 .75 .75 .75 .75 0 0 0 0 0
    0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 6 14 17 17 11 15 10 0 0  // table; table; table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
// MS. 2 chord 1
i 1 2.375000000 0.250000000 8.250000000 28.761904762 35 35 35 35 35 35 35 35 8.03 8.03 8.03 8.03
    8.03 8.03 8.03 8.03 0 .6 1 .80 .6 .4 .20 0 0 0 1 2 4 3 2 1 .25 .25 .25 .25 .25 .25 .25 .25 0 0 0
    0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 18 20 10 10 10 10 22 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
i 1 2.375000000 0.250000000 8.250000000 28.761904762 35 35 35 35 35 35 35 35 8.07 8.07 8.07 8.07
    8.07 8.07 8.07 8.07 0 .6 1 .80 .6 .4 .20 0 0 0 1 2 4 3 2 1 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0
    0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 18 20 10 10 10 10 22 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
i 1 2.375000000 0.250000000 8.250000000 28.761904762 35 35 35 35 35 35 35 35 8.09 8.09 8.09 8.09
    8.09 8.09 8.09 8.09 0 .6 1 .80 .6 .4 .20 0 0 0 1 2 4 3 2 1 .75 .75 .75 .75 .75 .75 .75 .75 0 0 0
    0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 18 20 10 10 10 10 22 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
// chord 2-3
i 1 2.625 .5 0 40 31 31 31 31 33 33 33 33 9.00 9.00 9.00 9.00 9.03 9.03 9.03 9.03 0 .4 .4 .40 .5 1 1
    0 0 0 1 2 4 3 2 1 .25 .25 .25 .25 .25 .25 .25 .25 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    0 15 15 10 15 10 15 15 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
i 1 2.625 .25 0 33 31 31 31 31 33 33 33 33 8.04 8.04 8.04 8.04 8.07 8.07 8.07 8.07 0 .4 .4 .40 .5 1
    1 0 0 0 1 2 4 3 2 1 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 15
    15 10 15 10 15 15 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
i 1 2.625 .25 0 33 31 31 31 31 33 33 33 33 8.07 8.07 8.07 8.07 9.00 9.00 9.00 9.00 0 .4 .4 .40 .5 1
    1 0 0 0 1 2 4 3 2 1 .75 .75 .75 .75 .75 .75 .75 .75 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    0 0 15 15 10 15 10 15 15 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
// I1 3.000000000 0.125000000 9.166666667 48.761904762
// I1 3.125000000 0.125000000 9.000000000 48.761904762
// I1 3.250000000 0.125000000 9.166666667 48.761904762
i 1 3.0000 .38 0 50.76000 35 35 35 31 31 35 35 35 9.02 9.02 9.02 9.00 9.00 9.02 9.02 9.02 0 .6 .5 .4
    .4 .5 .6 0 0 8 8 8 8 8 8 0 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    0 15 15 10 15 10 15 15 0 3  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
i 1 3.00 .38 0 48.76000 35 35 35 31 31 35 35 35 9.02 9.02 9.02 9.00 9.00 9.02 9.02 9.02 0 .6 .5 .4
    .4 .5 .6 0 0 8 8 8 8 8 8 0 .5 .5 .5 .5 .5 .5 .5 .5 .2 .3 .2 .1 .3 .2 .2 .2 0 0 0 0 0 0 0 0 0 0 0
    0 0 0 0 0 15 15 10 15 10 15 15 0 3  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
i 1 3.375 .25 0 48.76000 33 33 31 31 31 31 31 31 9.00 9.00 9.00 9.00 9.00 9.00 9.00 9.00 0 .6 .6 .60
    .6 .6 .6 0 6 8 8 8 8 6 4 2 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    0 6 14 17 17 11 15 10 0 3  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
i 1 3.378 .25 0 48.76000 33 33 31 31 31 31 31 31 9.00 9.00 9.00 9.00 9.00 9.00 9.00 9.00 0 .6 .6 .60
    .6 .6 .6 0 6 8 8 8 8 6 4 2 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
    0 6 14 17 17 11 15 10 0 2  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
// I1 3.750000000 0.125000000 8.583333333 48.761904762
i 1 3.6250000000 0.3750000000 8.750000000 12 33 34 34 34 34 34 34 34 8.07 8.07 8.07 8.07 8.07 8.07
    8.07 8.07 0 .6 1 .80 .6 .4 .20 0 0 0 1 2 4 3 2 1 .25 .25 .25 .25 .25 .25 .25 .25 0 0 0 0 0 0 0 0
    0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 18 20 10 10 10 10 22 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
i 1 3.6250000000 0.3750000000 8.750000000 12 33 34 34 34 34 34 34 34 8.01 8.01 8.01 8.01 8.02 8.02
    8.02 8.02 0 .6 1 .80 .6 .4 .20 0 0 0 1 2 4 3 2 1 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 0 0 0 0
    0 0 0 0 0 0 0 0 0 0 0 0 18 7 5 33 5 10 22 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
i 1 3.6250000000 0.3750000000 8.750000000 13 33 34 34 34 34 34 34 34 7.10 7.10 7.10 7.10 7.11 7.11
    7.11 7.11 0 .6 1 .80 .6 .4 .20 0 0 0 1 2 4 3 2 1 .75 .75 .75 .75 .75 .75 .75 .75 0 0 0 0 0 0 0 0
    0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 18 10 5 30 5 10 22 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur

// Male soloist w/in intro to middle section
// With last note leading into bass pedal of middle sec. pad
// oo_EE * changes over entire course of event, best for pulse-length events
i 1 4.0 .25 0 140 11 11 11 11 18 18 18 18 6.03 6.03 6.03 5.10 5.08 5.08 5.08 5.08 0 .7 .7 .50 .7 1 1
    0 0 0 0 0 0 0 0 0 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 0 0 .2 .30 .40 .60 .7 .7 0 0 .2 .4 .6
    .8 1 1 15 15 10 15 10 15 15 .25 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
// ooo
i 1 4.25 .3 0 140 11 11 11 11 11 11 11 11 5.11 5.11 5.11 5.11 5.11 5.11 5.11 5.11 0 .7 .7 .40 .3 .2
    .1 0 0 6 6 6 6 6 6 0 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 15
    15 10 15 10 15 15 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
// rest.unvcd..ooEE
i 1 4.5 .25 0 140 11 11 11 11 18 18 18 18 5.08 5.08 5.08 5.08 5.08 5.08 5.08 5.08 0 0 0 0 .6 1 1 0 0
    0 0 0 0 0 0 0 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 0 0 0 .71 .71 .71 .71 .71 0 0 0 1 1 1 1 1
    15 15 10 15 10 15 15 .25 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
// unvoiced EE-ah
i 1 4.875 .25 0 170 18 18 18 18 15 15 15 15 7.0 7.00 6.10 6.06 6.00 5.06 5.00 5.00 0 .4 .4 .4 .8 1 1
    0 0 0 0 0 0 0 0 0 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 0 .50 .50 .50 .50 .50 .50 .50 0 1 1 1
    1 1 1 1 15 15 10 15 10 15 15 .25 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
// ur_ee unvcd. (on downbeat)
i 1 5.5 .25 0 140 13 13 13 13 16 16 16 16 6.03 6.03 6.03 5.10 5.08 5.08 5.08 5.08 0 1 1 .50 .3 .3 .3
    0 0 0 0 0 0 0 0 0 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 .50 .5 .50 .50 .50 .3 .2 0 1 1 1 1 1 1
    1 1 15 15 10 15 10 15 15 .25 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur

// MALE SOLOIST ur_ee unvcd-vc transition. (on upbeat)
i 1 5.75 .6 0 120 13 13 13 13 16 16 16 16 6.03 6.03 6.03 5.10 5.06 5.03 5.00 4.10 0 .91 .91 .90 .4
    .3 .1 0 0 0 0 0 0 0 0 0 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 .50 .5 .50 .30 0.1 0 0 0 1 .8 .4
    0 0 0 0 0 15 15 10 10 15 15 15 .25 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
// EE-Ah.....long swoop down
i 1 5.875 2.45 0 106 16 15 15 15 15 11 11 11 5.08 4.10 4.10 4.10 4.10 4.10 4.10 4.10 0 .6 .6 .4 .4
    .4 .2 0 0 0 0 0 0 0 0 0 .5 .5 .8 .5 .2 .5 .8 .5 0 0 0 0 0 0 0 0 0 0 0.2 0.3 0.4 0.5 .6 .7 0 0 0
    0 0 0 0 0 5 10 10 12 15 38 25 .15 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
i 1 5.875 2.45 0 73 16 15 15 15 15 11 11 11 6.08 5.10 5.10 5.10 5.10 5.10 5.10 5.10 0 .5 .5 .4 .4 .4
    .2 0 0 0 0 0 0 0 0 0 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 0 0 0 0.1 0.3 0.5 .60 .70 0 0 0 0 0
    0 0 0 5 10 10 12 15 33 25 .25 2  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
// Male ooo sustaining to beg. of middle section
i 1 6.25 6 0 45 11 11 11 12 11 12 11 12 4.10 4.10 4.10 4.10 4.10 4.10 4.10 4.10 0 .4 .4 .4 .4 .3 .3
    0 0 0 0 0 0 0 0 0 .5 .5 .8 .5 .2 .5 .8 .5 0 0 0 0 0 0 0 0 0 0 0.2 0.3 0.4 0.5 .6 .7 0 0 0 0 0 0
    0 0 5 7 10 15 15 18 25 2 2  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
i 1 6.25 6 0 45 11 11 11 12 11 12 11 12 5.10 5.10 5.10 5.10 5.10 5.10 5.10 5.10 0 .4 .4 .4 .4 .3 .3
    0 0 0 0 0 0 0 0 0 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 0 0 0 0.1 0.3 0.5 .60 .70 0 0 0 0 0 0
    0 0 5 17 10 15 15 23 25 2 3  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
// Female soloist singing against middle section pad
// oo_ee
i 1 6.0 .6 0 60 31 31 31 31 34 34 34 34 7.11 8.00 8.00 8.00 8.01 8.01 8.01 8.01 0 .5 .6 .60 .6 .4 .2
    0 0 0 0 0 0 0 0 0 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0.1 .0 .1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 20
    5 3 10 10 10 40 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
// EEE sus
i 1 6.75 1.5 0 60 33 33 33 33 33 33 33 33 8.06 8.07 8.07 8.07 8.07 8.07 8.07 8.07 0 .3 .4 .5 .5 .4
    .2 0 0 0 0 2 4 5 3 1 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 8
    .5 .5 .5 1 1 25 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
// AH short * changes over entire course of event, best for pulse-length events
i 1 9.75 .3 0 45 35 35 35 35 35 35 35 35 8.04 8.05 8.05 8.05 8.05 8.05 8.05 8.05 0 .5 .5 .4 .3 .2 .1
    0 0 0 0 0 1 1 1 1 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 15 1 1
    1 1 1 8 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
// long oo_ou sweep up
i 1 10 6.25 0 70 31 31 31 32 31 32 31 31 8.06 8.06 9.04 9.04 9.04 9.03 9.03 9.03 0 .8 .3 .4 .5 .3 .2
    0 0 1 2 3 4 3 2 1 .5 .5 .5 .9 .4 0 .8 .2 0 0 0 0 0 0 0 0 0 0 .2 .10 0 0 0 0 0 0 0 0 0 0 0 0 1 1
    4 3 9 6 6 2 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
// short blues descent
i 1 16.25 .2 0 70 32 32 32 32 32 32 32 32 9.03 9.03 9.03 9.03 9.03 9.03 9.03 9.03 0 .5 .5 .4 .3 .2
    .1 0 0 0 0 0 1 1 1 1 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 5 1
    1 1 1 1 8 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
i 1 16.5 .35 0 100 35 35 35 35 35 35 35 35 9.00 9.00 9.01 9.01 9.01 9.01 9.01 9.01 0 .1 .5 .4 .3 .2
    .1 0 0 0 0 0 1 1 1 1 .5 .5 .5 .5 .5 .5 .5 .5 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 8
    1 1 1 1 8 0 0  // table | pch | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
// Blues note to tonic and long descent into "blah!"
i 1 16.75 2.5 0 70 31 31 32 32 32 33 34 35 8.09 8.09 8.10 8.10 8.07 8.07 7.06 6.08 0 .2 .3 .3 .3 .3
    .8 0 0 0 2 1 1 3 9 9 .5 .6 .1 .5 .6 .9 .5 .5 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 .3 0 0 0 0 0 0 0 .4 1
    3 3 2 4 2 1 4 0  // table | pchzfs | amp | vib | pan | Mtones | Rvbgain | Vcd/Unvcd | dur
e
</CsScore>
</CsoundSynthesizer>
