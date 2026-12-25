<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-river-modern.csd: Now He Sits by the River
// Matthew J. Thies. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // SINE
Tab2@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)  // SIGMOID
Tab3@global:i = ftgen(3, 0, 4096, 8, 0.000000, 1274, 0.190000, 1456, -0.100000, 1366, 0.000000)  // 2 POINT LOW SINUSOID
Tab4@global:i = ftgen(4, 0, 4096, 8, 0.000000, 507, 0.300000, 1092, -0.080000, 2497, 0.000000)  // 2 POINT LEFT
Tab5@global:i = ftgen(5, 0, 4096, 8, 0.000000, 2769, -0.130000, 806, 0.270000, 521, 0.000000)  // 2 POINT RIGHT
Tab6@global:i = ftgen(6, 0, 4096, 8, 0.000000, 507, 1.000000, 2340, 0.110000, 1249, 0.000000)  // LEFT TO CENTER
Tab7@global:i = ftgen(7, 0, 4096, 8, 0.000000, 273, -1.000000, 2600, -0.140000, 1223, 0.000000)  // RIGHT TO CENTER
Tab8@global:i = ftgen(8, 0, 4096, 8, 0.000000, 1378, 0.570000, 2561, -0.990000, 157, 0.000000)  // FAKE OUT LEFT
Tab9@global:i = ftgen(9, 0, 4096, 8, 0.000000, 2743, 1.000000, 1353, 0.000000)  // ENVELOPE FOR PANNING OSCIL
Tab10@global:i = ftgen(10, 0, 131072, 1, "hamlet.aif", 0, 4, 0)  // 0.881 sec
Tab11@global:i = ftgen(11, 0, 16384, 9, .5, 1, 0)  // HALF SINE WINDOW
Tab12@global:i = ftgen(12, 0, 1025, 20, 2, 1)  // HANNING WINDOW
Tab13@global:i = ftgen(13, 0, 1024, 19, .5, .5, 270, .5)  // FOG GRAIN ENVELOPE

// Now he sits by the river...
// matthew j thies - November 2000

gcmb1@global:a init 0
gcmb2@global:a init 0
grvb1@global:a init 0
grvb2@global:a init 0

instr 1                                  // stereo granular sample processor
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
  gap:k = p14
  gapos:i = p15
  gsize:k = p16
  gsizeos:i = p17
  att:i = p18
  dec:i = p19
  iseed:i = p20
  pch1:i = p21
  pch2:i = p22
  pch3:i = p23
  pch4:i = p24
  fnenv:i = p25
  cmbsnd:i = p26
  gpstrt:i = p27
  gpend:i = p28
  fcost:i = p29
  fcoend:i = p30
  rvbsnd:i = p31
  sddif:i = p32
  gpenv:k = linseg:k(gpstrt, p3, gpend)  // gap envelope
  k1:k = linseg:k(0, 0.5 * p3, 1, 0.3 * p3, 1, 0.2 * p3, 0) // amplitude envelope
  fco:k = expseg:k(fcost, p3, fcoend)    // lowpass fc envelope
  res:k = linseg:k(3, p3, 1)             // resonance envelope

  // ar  granule xamp, ivoice, iratio, imode, ithd, ifn, ipshift, igskip, igskip_os, ilength,
  // kgap, igap_os, kgsize, igsize_os, iatt, idec [,iseed] [,ipitch1] [,ipitch2] [,ipitch3] [,ipitch4] [,ifnenv]

  a1:a = granule(amp * k1, ivoice, ratio, imode, thd, ifn, pshift, gskip, gskipos, length, gpenv, gapos, gsize, gsizeos, att, dec, iseed, pch1, pch2, pch3, pch4, fnenv)
  a2:a = granule(amp * k1, ivoice, ratio, imode, thd, ifn, pshift, gskip, gskipos, length, gpenv, gapos, gsize, gsizeos, att, dec, iseed + sddif, pch1, pch2, pch3, pch4, fnenv)

  a3:a = rezzy(a1, fco, res, 0)
  a4:a = rezzy(a2, fco, res, 0)

  outs a3, a4

  grvb1 = grvb1 + (a1 * rvbsnd)
  grvb2 = grvb2 + (a2 * rvbsnd)
  gcmb1 = gcmb1 + (a3 * cmbsnd)
  gcmb2 = gcmb2 + (a4 * cmbsnd)

endin

instr 2                                  // stereo soundwarp
  amp:i = ampdbfs(p4)
  windfun:i = 11
  sampfun:i = 10
  beg:i = 0
  windsize:i = 4410
  windrand:i = windsize * 0.2
  overlap:i = 15
  timemode:i = 1                         // if zero, then xtimewarp=scaling factor|if nonzero,then xtimewarp=time pointer
  warp:a = linseg:a(0.88, p3, 0)
  resamp:a = linseg:a(0.5, p3, 0.5)
  env:k = linseg:k(0, p3 * 0.1, 1, p3 * 0.8, 1, p3 * 0.1, 0)
  icmbsnd:i = 0
  kcmbsnd:k = expseg:k(0.01, p3, 0.1)
  // ar       sndwarp     xamp, xtimewarp, xresample, ifn1, ibeg, iwsize, irandw, ioverlap, ifn2, itimemode
  // [, ac]
  sig:a, acmp:a sndwarp amp, warp, resamp, sampfun, beg, windsize, windrand, overlap, windfun, timemode
  bal:a = balance(sig, acmp)
  aout:a = bal * env
  outs aout, aout
  gcmb1 = gcmb1 + (aout * kcmbsnd)
  gcmb2 = gcmb2 + (aout * kcmbsnd)
endin

instr 198                                // global comb
  dur:i = p3
  time:i = p4
  loop:i = p5
  env:k = linen:k(1, 0.01, dur, 0.1)
  comb1:a = comb(gcmb1, time, loop, 0)
  comb2:a = comb(gcmb2, time, loop, 0)
  outs comb2 * env, comb1 * env
  gcmb1 = 0
  gcmb2 = 0

endin

instr 199                                // global reverb
  rvbtim:i = p4
  hiatn:i = p5

  rvb1:a = nreverb(grvb1, rvbtim, hiatn)
  rvb2:a = nreverb(grvb2, rvbtim, hiatn)
  outs rvb1, rvb2
  grvb1 = 0
  grvb2 = 0
endin
</CsInstruments>
<CsScore>
// PAN FUNCTIONS

// GRANULE SAMPLE PROCESSING INSTRUMENT
// in st     dur  amp V  R       M  TH FN PS  GS  GSO L     GP  GPO SZ  SZO AT  DC  SD   PS1  PS2  PS3  PS4  FNENV CMB  GP1  GP2  FC1  FC2   RVB  SDF
// P1 p2     p3   p4  p5 p6      p7 p8 p9 p10 p11 p12 p13   p14 p15 p16 p17 p18 p19 p20  p21  p22  p23  p24  p25   p26  p27  p28  p29  p30   p31  p32

// SOUNDWARP
// p1  p2  p3      p4
//in st dur amp
i 2  0  40  -10

// GLOBAL COMB
// p1     p2      p3    p4     p5
//ins strt dur time loop
i 198 0    36  20   .5

// GLOBAL REVERB
// p1        p2   p3    p4      p5
//instr St Dur rvbtim hiatn
i 199   0  36  1      .5
e
</CsScore>
</CsoundSynthesizer>
