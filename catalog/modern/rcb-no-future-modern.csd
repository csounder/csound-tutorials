<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-no-future-modern.csd: No Future
// Matthew J. Thies. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 1, "hamlet.aif", 0, 4, 0)  // .603 sec
Tab2@global:i = ftgen(2, 0, 16384, 1, "hamlet.aif", 0, 4, 0)  // .163 sec
Tab3@global:i = ftgen(3, 0, 8192, 1, "hamlet.aif", 0, 4, 0)  // .076 sec
Tab4@global:i = ftgen(4, 0, 1048576, 1, "hamlet.aif", 0, 4, 0)  // 5.216 sec
Tab5@global:i = ftgen(5, 0, 8192, 10, 1)  // SINE FUNCTION
Tab23@global:i = ftgen(23, 0, 2, -2, 53, 1.366)  // nofuture
Tab24@global:i = ftgen(24, 0, 2, -2, 54, 1.064)  // nofuture1
Tab25@global:i = ftgen(25, 0, 2, -2, 55, 1.135)  // nosuch
Tab36@global:i = ftgen(36, 0, 2, -2, 66, 1.447)  // Stomping
Tab37@global:i = ftgen(37, 0, 2, -2, 67, 1.485)  // fiveEchos

// No Future
// matthew j thies - December 2000

gcmb1@global:a init 0
gcmb2@global:a init 0
grvb@global:a init 0

strset 1, "hamlet.aif"               // .905 sec
strset 2, "hamlet.aif"               // 1.183 sec
strset 3, "hamlet.aif"               // 1.048 sec
strset 7, "hamlet.aif"               // .603 sec
strset 13, "hamlet.aif"              // 1.366 sec
strset 14, "hamlet.aif"              // 1.064 sec
strset 15, "hamlet.aif"              // 1.135 sec

strset 53, "hamlet.con"              // 1.366 sec
strset 54, "hamlet.con"              // 1.064 sec
strset 55, "hamlet.con"              // 1.135 sec
strset 66, "hamlet.con"              // 1.447 sec
strset 67, "hamlet.con"              // 1.485 sec
instr 1                              // granular sample processing instrument
  amp:k = ampdb(p4)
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
  k1:k = linseg:k(0, 0.15 * p3, 1, 0.65 * p3, 1, 0.2 * p3, 0)
  fco1:k = expseg:k(fcost, p3, fcoend)
  fco2:k = expseg:k(fcoend, p3, fcost)
  res:k = linseg:k(3, p3, 1)

  // ar  granule xamp, ivoice, iratio, imode, ithd, ifn, ipshift, igskip, igskip_os, ilength,
  // kgap, igap_os, kgsize, igsize_os, iatt, idec [,iseed] [,ipitch1] [,ipitch2] [,ipitch3] [,ipitch4] [,ifnenv]

  a1:a = granule(amp * k1, ivoice, ratio, imode, thd, ifn, pshift, gskip, gskipos, length, gpenv, gapos, gsize, gsizeos, att, dec, iseed, pch1, pch2, pch3, pch4, fnenv)
  a2:a = granule(amp * k1, ivoice, ratio, imode, thd, ifn, pshift, gskip, gskipos, length, gpenv, gapos, gsize, gsizeos, att, dec, iseed + 0.11, pch1, pch2, pch3, pch4, fnenv)

  klfo:k = oscili:k(lfoamp, lfofrq, 5)
  // ar     rezzy   asig, xfco, xres[, imode]
  a3:a = rezzy(a1, fco1 + klfo, res, 0)
  a4:a = rezzy(a2, fco2 + (klfo - 50), res, 0)

  outs a3 / 13653, a4 / 13653

  gcmb1 = gcmb1 + (a3 * cmbsnd)
  gcmb2 = gcmb2 + (a4 * cmbsnd)

endin

// IRdur = impulse response duration
// duration = (sample frames)/(sample rate of soundfile)
// 1/kr=.000227

// Delay Calculation for 1/kr<= IRdur
// Delay = ceil(IRdur * kr) / kr

// Delay Calculation for 1/kr > IRdur
// Delay = IRdur * ceil(1/(kr*IRdur))

instr 10                             // convolution instr with variable wet/dry mix
  vol:i = p4
  excite:i = p5
  respond:i = table:i(0, p6)
  del:i = table:i(1, p6)
  mix1:i = p7
  mix2:i = p8
  atk:i = p9
  dec:i = p10
  sus:i = 1 - (atk + dec + 0.01)
  rvbsnd:i = p11
  kmix:k = expseg:k(mix1, p3, mix2)  // variable mix level
  env:k = expseg:k(0.001, p3 * atk, 0.001, 0.05, 1, p3 * sus, 1, p3 * dec, 0.001) // declick
  dry:a = soundin(excite)            // dry
  dry = dry * 32768
  wet:a = convolve(dry, respond, 1)  // wet
  wet = diff:a(wet)                  // emphasize highs
  drydel:a = delay((1 - kmix) * dry, del) // line up wet and dry signals
  amix:a = vol * (drydel + kmix * wet) // mix wet and dry
  aout:a = amix * env
  outs aout / 13653, aout / 13653
  grvb = grvb + (aout * rvbsnd)

endin

instr 198                            // global echo
  dur:i = p3
  time:i = p4
  loop:i = p5
  env:k = linen:k(1, 0.01, dur, 0.01)
  comb1:a = comb(gcmb1, time, loop, 0)
  comb2:a = comb(gcmb2, time, loop, 0)
  outs (comb2 * env) / 13653, (comb1 * env) / 13653
  gcmb1 = 0
  gcmb2 = 0

endin

instr 199                            // global reverb
  rvbtim:i = p4
  hiatn:i = p5
  rvb:a = nreverb(grvb, rvbtim, hiatn)
  outs rvb / 13653, rvb / 13653
  grvb = 0
endin
</CsInstruments>
<CsScore>
//          st   del

// GRANULE SAMPLE PROCESSING INSTRUMENT
// P1 p2  p3   p4   p5 p6       p7 p8 p9 p10 p11 p12  p13  p14 p15 p17 p18 p18 p19  p20  p21  p22  p23 p24   p25  p26  p27  p28  p29    p30   p31
//in st dur amp V  R     M TH FN PS GS GSO L     GPO SZ  SZO AT DC SD  PS1 PS2 PS3 PS4 FNENV CMB GP1 GP2 FC1 FC2  SCALE LFOFRQ
i 1  0  40  75  6  .0625 1 0  4  2  0  0   5.216 0   .10 10  30 30 .03 .5  .25 0   0   0     .8  0
    0   500 1000 .2    .5
i 1  20 20  77  12 .     . .  .  .  .  .   .     25  .50 >   .  .  .04 1   .5  .   .   .     >   .5
    .5  >   >    >     >

// CONVOLUTION INSTRUMENT
// P1   p2  p3  p4    p5     p6  p7  p8  p9  p10  p11
//ins st dur vol  excite fn mx1 mx2 atk dec rvbsnd
i 10  11 4   .075 14     37 .9  .5  .2  .1  .1
i 10  21 .   .085 15     .  .   .   .   .   .

// GLOBAL COMB
// p1  p2   p3    p4   p5
//ins strt dur time loop
i 198 0    36  5    .7

// GLOBAL REVERB
// p1  p2  p3   p4      p5
//ins St Dur rvbtim hiatn
i 199 0  36  1      .5
e
</CsScore>
</CsoundSynthesizer>
