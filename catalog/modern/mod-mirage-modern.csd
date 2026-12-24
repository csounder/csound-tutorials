<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-mirage-modern.csd: Mirage
// Quetzel Herzig. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 9, 1, 1, 0)  // sine lo-res
Tab2@global:i = ftgen(2, 0, 2048, 10, 1)  // SINE WAVE hi-res
Tab3@global:i = ftgen(3, 0, 16384, 10, 1)  // hecka hi-res
Tab11@global:i = ftgen(11, 0, 512, 7, 0, .01, 1, .25, .5, 2, 0)  // ADSR (for amplitude)
Tab12@global:i = ftgen(12, 0, 512, 7, 0, .01, 1, .25, .1, .1, 0)  // ADSR (for pitch spike)
Tab18@global:i = ftgen(18, 0, 512, 5, 1, 512, 256)  // reverse exp env
Tab21@global:i = ftgen(21, 0, 512, 5, 1, 456, .0001)  // bass envelope
Tab36@global:i = ftgen(36, 0, 4096, 10, 1, .5, .333, .25, .2, .167, .1428, .125, .111, .1, .0909, .0833, .0769, .0714, .0667, .0625)  // saw wave
Tab37@global:i = ftgen(37, 0, 4096, 8, 0.020000, 208, 0.780000, 3302, 0.660000, 481, 0.220000, 105, 0.01)  // envelope for saw instrument

// reverb init
grvbsig@global:a init 0

// <><><><><><><><><><><><><><><><><><><><><><><><><>
// chorus saw w/ delay \\ based on mariano intrument
// <><><><><><><><><><><><><><><><><><><><><><><><><>
instr 1

  amp:i = ampdbfs(p4)
  ptch:i = cpspch(p5)
  kpan:k = p6
  rvb:k = p7
  env:k = oscil:k(1, 1 / p3, 37)
  rtl:k = sqrt(2) / 2 * cos(kpan) + sin(kpan)  // constant power panning
  rtr:k = sqrt(2) / 2 * cos(kpan) - sin(kpan)
  a1:a = oscil:a(amp * env, ptch, 36)
  k1:k = line:k(p8, p3, p9)                    // filter envelope
  mod:a = oscil:a(1, p10, 3)                   // important stage
  del:a = vdelay(a1, mod, 20)
  del2:a = vdelay(del, mod, 20)
  del3:a = vdelay(del2, mod, 20)
  del4:a = vdelay(del3, mod, 20)
  del5:a = vdelay(del4, mod, 20)
  a1 = (del3 + del2 + del + del4 + del5 + a1) / 6
  aout:a = reson(a1, k1, 100, 2)               // filter
  bal:a = balance(aout, a1)
  ball:a = bal * rtl
  balr:a = bal * rtr
  outs ball, balr
  grvbsig = grvbsig + (bal * rvb)
endin

// i 1
// p1 p2 p3 p4 p5 p6 p7 p8 p9 p10
// inst strt dur dB ptch pan rvb fstr fend modr

// <><><><><><><><>
// sine instrument
// <><><><><><><><>
instr 2
  amp:i = ampdbfs(p4)
  ptch:i = cpspch(p5)
  kpan:k = p6                                  // -0.5 to 0.5
  rvb:k = p7
  env:k = oscil:k(amp, 1 / p3, 21)
  a1:a = oscil:a(env, ptch, 3)
  a2:a = butterhp(a1, 50)                      // cut unneeded low
  rtl:k = sqrt(2) / 2 * cos(kpan) + sin(kpan)  // constant power panning
  rtr:k = sqrt(2) / 2 * cos(kpan) - sin(kpan)
  left:a = dcblock2(a2 * rtl)                  // dcblock to tame sound a little (mostly for low notes)
  right:a = dcblock2(a2 * rtr)
  outs left, right
  grvbsig = grvbsig + (a2 * rvb)
endin

// i 2
// p1 p2 p3 p4 p5 p6 p7
// inst strt dur dB ptch pan rvb

// <><><><><><><><><><><><><><><><><><><><><><><><><><><><><>
// modified reverse FM instrument from kim cascone's blue cube
// <><><><><><><><><><><><><><><><><><><><><><><><><><><><><>
instr 3
  cps:k = p4
  amp:k = ampdbfs(p5)
  car:k = p6
  mod:k = p7
  ndx:k = p8
  pani:k = p9                                  // -0.5 to 0.5
  pand:k = p10
  rvb:k = p11
  sweep:k = transeg:k(0, 0.85 * p3, 0, 1)      // linear envelope that spans the duration of the note
  panenv:k = ((1 - sweep) * pani) + (sweep * pand) // scales between initial pan value and final pan value over the duration
  afm:a = foscili(amp, cps, car, mod, ndx, 2)  // f2 = sine wave
  fm1:a = oscil:a(afm, 1 / p3, 18)             // f18 = reverse envelope
  fm2:a = linen:a(fm1, 0.01, p3, 0.01)         // master volume envelope to avoid clicks
  aout:a = butterhp(fm2, 750)                  // hi-pass to thin out the sound
  rtl:k = sqrt(2) / 2 * cos(panenv) + sin(panenv) // constant power panning
  rtr:k = sqrt(2) / 2 * cos(panenv) - sin(panenv)
  al:a = aout * rtl
  ar:a = aout * rtr
  outs al, ar
  grvbsig = grvbsig + (fm1 * rvb)
endin

// i 3
// p1 p2 p3    p4    p5    p6    p7    p8    p9    p10 p11
// inst strt dur   frq   dB car   mod kndx pani  pand rvb

// effectseffectseffectseffectseffectseffectseffectseffectseffectseffects

// <><><>
// reverb
// <><><>
instr 198
  a1:a, a2:a freeverb grvbsig, grvbsig, p4, p5
  outs a1, a2
  grvbsig = 0
endin

// i 198
// p1 p2 p3    p4 p5
// inst strt  dur time  hfdif

// <><><>
// delay
// <><><>

// i 199
// p1 p2   p3 p4
// inst strt dur  time
</CsInstruments>
<CsScore>
// F-TABLESÂ«
// f# t size GEN stufff

// FIRING UP THE GLOBAL EFFECTS

// i 198
// p1 p2 p3    p4 p5
//inst strt dur size damp
i 198  0    36  1    0

// i 199
// p1 p2   p3 p4
// inst strt dur  time
// i 199 0 100 .5

// p1 p2 p3 ;advance statement. Use to jump around the score.
// n/a start dest
// a 0 0 69

// i 1
// p1 p2 p3 p4 p5 p6 p7 p8 p9 p10
//inst strt dur dB  ptch pan  rvb fstr fend modr
i 1    0    20  -15 8.00 .5   .5  75   250  .01  // chord changes
i 1    0.2  .   -15 8.04 0    .   .    .    .
i 1    0.4  .   -15 8.11 -.5  .   .    .    .
i 1    0    20  -25 7.00 -.35 .5  75   250  .012
i 1    0.2  .   -25 7.04 0    .   .    .    .
i 1    0.4  .   -25 7.11 .35  .   .    .    .

i 1 19    21 -15 8.04 -.5  .55 100 300 .015
i 1 19.25 .  -15 8.07 0    .   .   .   .
i 1 19.5  .  -15 9.02 .5   .   .   .   .
i 1 19    21 -25 7.04 .45  .55 100 300 .0152
i 1 19.25 .  -25 7.07 0    .   .   .   .
i 1 19.5  .  -25 8.02 -.45 .   .   .   .

i 1 39   21 -15 8.00 .5   .75 125 500 .02
i 1 39.2 .  -15 8.04 .25  .   .   .   .
i 1 39.4 .  -15 8.11 -.25 .   .   .   .
i 1 39.6 .  -15 9.02 -.5  .   .   .   .
i 1 39   21 -25 7.00 -.45 .75 125 500 .022
i 1 39.2 .  -25 7.04 -.15 .   .   .   .
i 1 39.4 .  -25 7.11 .15  .   .   .   .
i 1 39.6 .  -25 7.02 .45  .   .   .   .

i 1 59    1 -15 8.05 -.5  .1 150 1000 .025
i 1 59.25 1 -15 8.09 -.25 .  .   .    .
i 1 59    1 -25 7.05 .45  .1 150 1000 .0252
i 1 59.25 1 -25 7.09 .15  .  .   .    .

// i 2
// p1 p2 p3 p4 p5 p6 p7
//inst strt dur dB  ptch pan rvb
i 2    10   5   -10 8.09 .25 .75

i 2 15   5 -15 8.02 .45 .5
i 2 15.5 5 -12 8.04 .35 .5

i 2 19 20 -2 5.04 0 1

i 2 23   5 -10 8.02 .45 .5
i 2 23.5 5 -12 8.04 .35 .5
i 2 24   5 -15 8.07 .25 .5

i 2 28    5 -13 8.02 .45 .5
i 2 28.65 5 -17 8.04 .35 .5
i 2 29.25 5 -20 8.07 .25 .5

i 2 32 5 -10 8.09 .15 .85

i 2 41 20 -2 5.00 0 1

i 2 42    .5 -30 9.07 -.5  .5
i 2 42.5  .5 -30 9.00 -.45 .5
i 2 42.75 .5 -30 9.04 -.35 1

i 2 45   5 -13 8.02 .45  .5
i 2 45   5 -20 8.07 -.25 .5
i 2 45.5 5 -17 8.04 .35  1

i 2 47    .5 -30 9.07 .5  .5
i 2 47.5  .5 -30 9.00 .45 .5
i 2 47.75 .5 -30 9.04 .35 1

i 2 49    5 -13 8.02 .45 .5
i 2 49.75 5 -17 8.04 .35 .5
i 2 50    5 -20 8.07 .25 .5

i 2 50.15 5 -17 8.09 .15  1
i 2 50.15 5 -17 9.00 -.15 1

i 2 55    5 -20 9.07 .25  .75
i 2 55.5  5 -20 9.04 .05  .55
i 2 55.95 5 -20 9.02 0    .6
i 2 56.25 5 -20 9.00 -.05 .65
i 2 56.55 5 -20 8.09 -.25 .7
i 2 56.9  5 -20 8.07 -.35 .75

i 2 58    5 -17 8.02 .45 .5
i 2 58.35 5 -20 8.04 .35 1

// i 3
// P1 p2 p3    p4    p5    p6    p7    p8    p9    p10 p11
//inst strt dur frq  dB  car  mod  kndx pani pand rvb
i 3    5    5   3520 -15 3.25 1.10 9.7  -.5  .25  .25
i 3    14.5 .5  587  -25 5.1  1.15 9.3  0    .45  .25
i 3    15   .5  2637 -25 4.5  1.06 9    -.5  .35  .25

i 3 0 19 75 -60 3 1.5  10 0 -.5 .25
i 3 0 19 76 -60 2 1.25 10 0 .5  .25

i 3 22.75 .25 587  -25 5.1  1.15 9.3 -.5 .45 .25
i 3 23.25 .25 2637 -25 4.5  1.06 9   -.5 .35 .25
i 3 23.75 .25 6274 -25 7.17 1.15 9   -.5 .25 .25

i 3 27.25 .75 587  -25 5.1  1.15 9.3 .5 .45 .25
i 3 27.95 .75 2637 -25 4.5  1.06 9   .5 .35 .25
i 3 28.5  .75 6274 -25 7.17 1.15 9   .5 .25 .25

i 3 27 5 3520 -15 3.25 1.10 9.7 .5 .15 .5

i 3 44.5  .5  2349 -20 8 1.3  7 0 .45  .25
i 3 44.75 .25 3136 -25 7 1.07 6 0 -.25 .25

i 3 48.25 .75 2349 -35 4 2 9 .5 .45 .25

i 3 49.8 .2  3520 -35 4.3 1.5  5 .5  .25  .25
i 3 50   .15 2093 -45 7.1 1.23 9 -.5 -.15 .5

i 3 57.5 .5  2349 -35 1 1.8 7.04 0 .45 .15
i 3 58   .35 2637 -35 1 1.6 7.3  0 .35 .15

i 3 58.35 1.65 3136 -30 9 1.5 8 -.25 .35 .25
</CsScore>
</CsoundSynthesizer>
