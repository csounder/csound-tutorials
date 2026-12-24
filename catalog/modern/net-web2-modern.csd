<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-web2-modern.csd: Webern Orchestra
// Howard Fredrics. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 7, 0, 512, 1)
Tab7@global:i = ftgen(7, 0, 512, 10, 1, .5, .3, .25, .2, .167, .14, .125, .111)
Tab8@global:i = ftgen(8, 0, 512, 10, 1, 0, .3, 0, .2, 0, .14, 0, .111)
Tab9@global:i = ftgen(9, 0, 512, 10, 1, 1, 1, 1, .7, .5, .3, .1)
Tab10@global:i = ftgen(10, 0, 513, 5, .1, 128, 1, 384, .01)
Tab12@global:i = ftgen(12, 0, 513, 7, 0, 1, .01, 1, 1, 254, 1, 1, .01, 2, 0)
Tab13@global:i = ftgen(13, 0, 513, 5, .001, 51, 1, 102, .2, 359, 1)
Tab14@global:i = ftgen(14, 0, 513, 5, .001, 102, 1, 102, .6, 308, 1)
Tab15@global:i = ftgen(15, 0, 513, 5, .001, 51, 1, 308, .2, 153, .05)
Tab16@global:i = ftgen(16, 0, 513, 5, .001, 25, 1, 77, .6, 210, .6, 100, .7, 100, .4)
Tab17@global:i = ftgen(17, 0, 513, 5, .001, 25, 1, 77, .4, 210, .4, 150, .5, 50, .2)

// Howard Fredrics
// 4:02PM  2/13/1989
// mus329J

// Webern Orchestra

// Simple Gating Instrument with Chorus
// p4=amp      p5=pch1       p6=pch2       p7=risefac      p8=decfac
// p9=ofn1    p10=ofn2      p11=gatefn    p12=beathz      p13=gatehz
instr 5, 6, 7, 8

  gatehz:i = (p13 == 0 ? 1 / p3 : p13)               // default to once per note
  halfamp:i = p4 / 2
  pitch1:i = cpspch(p5)
  pitch2:i = cpspch(p6)
  beatfreq:i = p12
  idetune2:i = pitch2 + beatfreq

  gate:k = oscili:k(1, gatehz, p11)                  // p11 has gating control fn#
  envlp:k = linen:k(1, p3 * p7, p3, p3 * p8)         // p7,p8 are rise, decay facs

  sig1:a = oscili:a(p4, pitch1, p9)                  // sound one
  straight2:a = oscili:a(halfamp, pitch2, p10)       // straight sound two
  adetune2:a = oscili:a(halfamp, idetune2, p10)      // detuned sound two
  sig2:a = straight2 + adetune2                      // sound two

  out1:a = sig1 * gate
  out2:a = sig2 * (1 - gate)
  outsig:a = (out1 + out2) * envlp                   // output the sum

  outs outsig, outsig
endin

// Basic FM Instrument with Variable Vibrato
// p4=amp       p5=pch(fund)    p6=vibdel       p7=vibrate      p8=vibwth
// p9=rise      p10=decay       p11=max index   p12=car fac     p13=modfac
// p14=index rise  p15=index decay  p16=left channl factor p17=original p3
// p18=vibfn       p20=irisefn      p21=inrisefn
instr 9, 10
  // ; initialization block:
  kpitch:k init cpspch(p5)

  itempo:i = p3 / p17                                // ratio seconds/beats
  idelay:i = p6 * itempo                             // convert beats to secs
  rise:i = p9 * itempo
  decay:i = p10 * itempo
  ndxris:i = (p14 == 0 ? rise : p14 * itempo)
  ndxdec:i = (p15 == 0 ? decay : p15 * itempo)
  vibfn:i = p18
  risefn:i = p20
  nrisefn:i = (p21 == 0 ? risefn : p21)
  if (p16 != 0) igoto panning                        // if a panfac, use it, else
  lfac:i = 0.707                                     // DEFAULT IS MONO (sqrt(.5))
  rfac:i = 0.707
  igoto perform
panning:
  lfac = sqrt(p16)
  rfac = sqrt(1 - p16)
  // ; performance block:
perform:
  if (p7 == 0 || p8 == 0) goto resume
  ontrol:k = oscil1(idelay, 1, 0.2, 2)               // vib control
  vib:k = oscili:k(p8 * ontrol, p7 * ontrol, vibfn)  // vibrato unit
  kpitch = cpsoct(octpch(p5) + vib)                  // varying fund pitch in Hz
resume:
  amp:k = envlpx:k(p4, rise, p3, decay, risefn, 1, 0.01) // irisefn FOR SHAPE OF CELLO
  index:k = envlpx:k(p11, ndxris, p3, ndxdec, nrisefn, 1, 0.01)

  sig:a = foscili(amp / 3, kpitch, p12, p13, index, 1) // p12=carfac,p13=modfac
  outs sig * lfac, sig * rfac
endin
</CsInstruments>
<CsScore>
// Webern Score
// Howard Fredrics
// MUS329J
// 5:42PM  3/06/1989
// Tempo = 25 beats/min
t00 25
// Tempo = 50 beats/min
//  t00     50
// Simple Sine Function
// Ramp
// Exponential rise
// F03     0       513     5       .001    512     1
// Quarter Sine Wave in 128 locs + extended guard point
// F04     0       129     9       .25     1       0
// Quarter Cosine
// F05     0       129     9       .25     1       90
// Triangular Wave
// F06     0       512     10      1   0 .111   0  .04    0  .02    0 .012
// Sawtooth Wave
// Square Wave
// Narrow Pulse
// Exponential rise and decay
// Reverse pyramid
// F11     0       513     7       1       256     .01       256     1
// Trill Square
// Cello Exponential Rise for Amp
// Cello Exponential Rise for Index
// Cello Inv Exponential Rise for Amp
// Bell Exponential Rise for Amp
// Bell Exponential Rise for Amp

// Basic FM Instrument with Variable Vibrato
//   p4=amp       p5=pch(fund)    p6=vibdel       p7=vibrate      p8=vibwth
//   p9=rise     p10=decay       p11=max index   p12=car fac     p13=mod fac
//  p14=index rise  p15=index decay  p16=left channel factor p17=original p3 p18=vibfn
// p20=irisefn p21=inrisefn
// P1     p2      p3   p4      p5   p6 p7 p8   p9  p10 p11 p12 p13 p14 p15 p16 p17  p18 p19  p20  p21

i 9 0    2.05 .549 6.03  .2 8 .083 1.9 .1  4   3 1 0   0   .8 np19 12 0   13 14
i 9 2    1.4  .763 8.00  .5 5 .005 .15 .2  1   . . .   .   .4 np19 1  pp3 2  2
i 9 3.34 .76  .549 6.11  .2 6 .02  .6  .1  3   1 1 .25 .3  .7 np19 .  .   13 14
i 9 4    1.5  .488 6.10  .5 5 .02  .4  .   .   . . .   .   .8 np19 .  .   .  .
i 9 9    3    .61  8.05  1  4 .015 1.5 1.5 5   3 1 .1  .1  .2 np19 .  .   2  14
i 9 15   .5   .366 8.09  .1 0 .    .4  .1  1   . . .45 .05 .4 np19 .  .   .  .
i 9 16.5 1    .412 9.02  .  . .    .4  .1  1.5 4 1 .   .   .3 np19 .  .   .  .
i 9 18   3    .366 10.01 1  5 .005 .08 .5  3   . . .1  2.1 .2 3    .  .   15 14
// Piano Soprano Voice
//p1 p2    p3   p4   p5   p6 p7 p8   p9  p10 p11 p12 p13 p14 p15 p16 p17  p18 p19 p20 p21
i 10 3.5   2.5  .275 7.02 .1 0  0    1.5 .5  6   1   1.4 .5  1   .2  np19 1   0   16  17
i 10 3.5   2.7  .305 6.01 .  .  .    .   .   .   .   .   .   .   .3  np19 .   pp3 .   .
i 10 .     2.9  .32  5.05 .  .  .    .   .   .   .   .   .   .   .   np19 .   .   .   .
i 10 8.66  3.33 .366 7.03 .  .  .    2   .3  9   .   .   .   .   .2  np19 .   pp3 .   .
i 10 8.66  3.5  .397 5.04 .  .  .    .   .   .   .   .   .   .   .3  np19 .   .   .   .
i 10 13.33 3.66 .275 6.11 .  2  .005 .5  .5  8   .   .   .   .   .2  np19 .   .   .   .
i 10 13.33 3.75 .29  6.06 .  .  .    .   .   .   .   .   .   .   .3
i 10 13.33 3.8  .305 6.00 .  .  .    .   .   .   .   .   .   .   .   .
i 10 13.33 3.9  .32  5.10 .  .  .    .   .   .   .   .   .   .   .   3.9  .   .   .   .
// Piano Lyric Voice
// Simple Gating Instrument with Chorus
//  p4=amp      p5=pch1       p6=pch2       p7=risefac      p8=decfac
//  p9=ofn1    p10=ofn2      p11=gatefn    p12=beathz      p13=gatehz
//p1 p2   p3  p4   p5   p6   p7  p8 p9 p10 p11 p12 p13
i 5  5.66 1.7 .488 7.06 7.06 .2  .3 8  9   10  1   .5
i 5  7.33 .7  .549 6.08 6.08 .1  .5 9  8   .   2   1.3
i 5  8    4   .58  7.07 7.07 .02 .5 8  7   .   4   .25
e
</CsScore>
</CsoundSynthesizer>
