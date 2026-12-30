<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-thies-second-impact-modern.csd: Second Impact
// Matthew Thies. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 524288, 1, "dog.aif", 0, 4, 0)  // 2.700 sec
Tab2@global:i = ftgen(2, 0, 1048576, 1, "flute.aif", 0, 4, 0)  // 9.828 sec
Tab5@global:i = ftgen(5, 0, 131072, 1, "violin.aif", 0, 4, 0)  // 1.210 sec
Tab6@global:i = ftgen(6, 0, 8192, 10, 1)  // SINE FUNCTION
Tab12@global:i = ftgen(12, 0, 2, -2, 2, 1.447)  // Stomping

// Second Impact
// matthew j thies - December 2000

gcmb1@global:a init 0
gcmb2@global:a init 0

// strset  1, "think"      ;2.70 sec
strset 2, "BT.cv"                       // 1.447 sec

instr 1                                 // stereo granular sample processor
  amp:k = ampdbfs(p4)
  ivoice:i = p5
  ratio:i = p6
  imode:i = p7
  thd:i = p8
  ifn:i = p9
  pshift:i = p10
  gskip:i = p11
  gskipos:i = p12
  length:i = p13
  gapos:i = p14
  gsize:k = p15
  gsizeos:i = p16
  att:i = p17
  dec:i = p18
  iseed:i = p19
  pch1:i = p20
  pch2:i = p21
  pch3:i = p22
  pch4:i = p23
  fnenv:i = p24
  cmbsnd:i = p25
  gap1:i = p26
  gap2:i = p27
  fcost:i = p28
  fcoend:i = p29
  iscale:i = p30
  lfoamp:i = iscale * fcoend
  lfofrq:i = p31

  gpenv:k = linseg:k(gap1, p3, gap2)
  k1:k = linseg:k(0, 0.3 * p3, 1, 0.5 * p3, 1, 0.2 * p3, 0)
  fco1:k = expseg:k(fcost, p3, fcoend)
  fco2:k = expseg:k(fcoend, p3, fcost)
  res:k = linseg:k(2, p3, 1)

  // ar  granule xamp, ivoice, iratio, imode, ithd, ifn, ipshift, igskip, igskip_os, ilength,
  // kgap, igap_os, kgsize, igsize_os, iatt, idec [,iseed] [,ipitch1] [,ipitch2] [,ipitch3] [,ipitch4] [,ifnenv]

  a1:a = granule(amp * k1, ivoice, ratio, imode, thd, ifn, pshift, gskip, gskipos, length, gpenv, gapos, gsize, gsizeos, att, dec, iseed, pch1, pch2, pch3, pch4, fnenv)
  a2:a = granule(amp * k1, ivoice, ratio, imode, thd, ifn, pshift, gskip, gskipos, length, gpenv, gapos, gsize, gsizeos, att, dec, iseed + 0.11, pch1, pch2, pch3, pch4, fnenv)

  klfo:k = oscili:k(lfoamp, lfofrq, 6)
  // ar     rezzy   asig, xfco, xres[, imode]
  a3:a = rezzy(a1, fco1 + klfo, res, 0)
  a4:a = rezzy(a2, fco2 + klfo, res, 0)

  outs a3, a4

  gcmb1 = gcmb1 + (a3 * cmbsnd)
  gcmb2 = gcmb2 + (a4 * cmbsnd)

endin

instr 5                                 // cauchy noise

  dur:i = p3                            // Duration
  amp:i = p4                            // Amplitude
  alpha:i = p5
  fco:k = 3500
  res:k = 2
  env:k = linseg:k(0, p3 * 0.2, 1, p3 * 0.6, 1, p3 * 0.2, 0)
  klfo:k = oscili:k(100, 0.25, 6)
  sig:a = cauchy:a(alpha)               // Random number generator -iamp to iamp
  aout:a = rezzy(sig, fco + klfo, res, 0)
  scl:a = aout * amp
  outs scl * env, scl * env

endin

// IRdur = impulse response duration
// duration = (sample frames)/(sample rate of soundfile)
// 1/kr=.000227

// Delay Calculation for 1/kr<= IRdur
// Delay = ceil(IRdur * kr) / kr

// Delay Calculation for 1/kr > IRdur
// Delay = IRdur * ceil(1/(kr*IRdur))

instr 10                                // convolution instr with variable wet/dry mix
  vol:i = p4
  excite:i = p5
  respond:i = table:i(0, p6)
  del:i = table:i(1, p6)
  mix1:i = p7
  mix2:i = p8
  atk:i = p9
  dec:i = p10
  sus:i = 1 - (atk + dec + 0.01)
  cmbsnd:i = p11
  kmix:k = expseg:k(mix1, p3, mix2)     // variable mix level
  env:k = expseg:k(0.001, p3 * atk, 0.001, 0.02, 1, p3 * sus, 1, p3 * dec, 0.001) // declick
  dry:a = soundin("BellDeep.aiff")      // dry
  wet:a = convolve(dry, respond, 1)     // wet
  wet = diff:a(wet)                     // emphasize highs
  drydel:a = delay((1 - kmix) * dry, del) // line up wet and dry signals
  amix:a = vol * (drydel + kmix * wet)  // mix wet and dry
  aout:a = amix * env
  outs aout * 6, aout * 6

  gcmb1 = gcmb1 + (aout * cmbsnd)
  gcmb2 = gcmb2 + (aout * cmbsnd)

endin

instr 198                               // global echo
  dur:i = p3
  time:i = p4
  loop:i = p5
  env:k = linen:k(1, 0.01, dur, 0.01)
  comb1:a = comb(gcmb1, time, loop, 0)
  comb2:a = comb(gcmb2, time, loop, 0)
  outs comb2 * env, comb1 * env
  gcmb1 = 0
  gcmb2 = 0

endin
</CsInstruments>
<CsScore>
// GRANULE SAMPLE PROCESSING INSTRUMENT
// P1 p2     p3    p4   p5 p6       p7 p8 p9 p10 p11 p12  p13  p14 p15 p16 p17 p18 p19  p20  p21  p22  p23 p24   p25  p26  p27  p28  p29    p30    p31
// in st     dur   amp  V  R        M  TH FN PS  GS  GSO  L    GPO SZ  SZO AT  DC  SD   PS1  PS2  PS3  PS4 FNENV CMB  GP1  GP2  FC1  FC2    LFOMOD LFOFRQ

// think
i 1 0   43 -20 12 .0625   1 0 1 2 0 0 2.70 25 .01 10 30 30 .43 1 .25 0  0 0 .2 0 0 500  5000 0 0
i 1 0   .  .   .  .       . . . . . . .    .  .   .  .  .  .   . .   .  . . .  . . 5000 500  . .
i 1 68  10 -22 6  .       . . . . . . .    .  .   .  .  .  .26 . .   .  . . .  . . 5000 500  . .
i 1 88  5  -21 12 .125    . . . . . . .    .  .   .  .  .  .36 . .   .  . . .  . . 5000 500  . .
i 1 88  10 -20 .  .       . . . . . . .    .  .   .  .  .  .49 . .   .  . . .  . . 5000 500  . .
i 1 98  20 -22 6  .0625   . . . 3 . . .    .  .   .  .  .  .26 . .   .9 . . .  . . 5000 500  . .
i 1 129 15 -21 12 .015625 . . . 2 . . .    .  .   .  .  .  .19 . .5  .  . . .  . . 500  5000 . .
i 1 169 20 -21 12 .03125  . . . 2 . . .    .  .   .  .  .  .37 . .5  .  . . .  . . 500  5000 . .
i 1 180 10 -22 .  .0625   . . . 3 . . .    .  .   .  .  .  .40 . .   .  . . .  . . 1000 100  . .
i 1 198 .  -22 .  .       . . . . . . .    .  .   .  .  .  .25 . .   .  . . .  . . 1000 100  . .

// violin
i 1 18     122 -25 12 .0078125 0 0 5 2 0 0 1.210 10 .1 10 30 30 .13 .5 .125 1  0   0 .8 0 0 500 1000
    .3 .5
i 1 143.28 70 -27 .  .        . . . 4 . . .     15 .  .  .  .  .34 .  .    .9 .25 . .  . . .   .
    .  .

// flute
i 1 50      96.28  -15 12 1 0 0 2 2 0 0 9.828 10 .01 10 30 30 .43 .5 .125  0 0 0 .2 0 0 500  1000 .1
    .5
i 1 143.28  9.2    -15 .  2 . . . . . . 2.300 .  .   .  .  .  .22 .  .0625 . . . .8 . . 5000 .    .
    .
i 1 153.28  19.656 -18 .  1 . . . . . . 9.828 .  .   .  .  .  .   .  .125  . . . .2 . . 500  100  .
    .
i 1 153.28  .      -15 .  4 . . . . . . .     .  .   .  .  .  .   .  .0625 . . . .8 . . 5000 1000 .
    .
i 1 172.936 .      -17 .  1 . . . . . . .     .  .   .  .  .  .   .  .125  . . . .5 . . 500  .    .2
    .

// CAUCHY NOISE
// p1 p2   p3   p4    p5
//  Sta Dur Amp  Alpha
i 5 30  60  .061 .01

// CONVOLUTION INSTRUMENT
// P1   p2  p3    p4  p5     p6  p7  p8  p9  p10  p11
//ins st  dur  vol excite fn mx1 mx2 atk dec cmb
i 10  51  3.53 .06 1      12 .6  .4  .10 .11 .3
i 10  195 5    .08 .      .  .5  .3  .30 .2  .2

// GLOBAL COMB
// p1  p2   p3    p4   p5
//ins strt dur time loop
i 198 0    220  10   .3
e
</CsScore>
</CsoundSynthesizer>
