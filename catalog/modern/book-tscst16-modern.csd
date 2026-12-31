<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-tscst16-modern.csd: Granular Engine
// Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 9, 0.5, 1, 0)
Tab3@global:i = ftgen(3, 0, 2048, 7, 1, 996, 0, 64, 0.3, 64, 0, 256, 0.3, 256, 0.7, 512, 0.52)
Tab4@global:i = ftgen(4, 0, 1024, 9, 0.5, 1, 0)
Tab5@global:i = ftgen(5, 0, 2048, 7, 1, 1024, 0.2, 256, 1, 512, 0, 256, 0.9)
Tab6@global:i = ftgen(6, 0, 2048, 7, 0, 1024, 0.8, 256, 0.5, 512, 1, 256, 0.8)
Tab7@global:i = ftgen(7, 0, 2048, 7, 0, 128, 1, 128, 0.16, 128, 0.637, 512, 0.23, 128, 0.24, 256, 0.8, 256, 0.3)
Tab8@global:i = ftgen(8, 0, 2048, 7, 0, 256, 0.1, 256, 0.25, 256, 0.55, 128, 0.42, 128, 0.8, 256, 1, 512, 0.4, 256, 0.7)
Tab9@global:i = ftgen(9, 0, 2048, 9, 0.5, 0.3, 90, 0.7, 0.5, 90, 1.6, 0.7, 90, 2.3, 0.9, 90, 7.8, 1, 90)
Tab10@global:i = ftgen(10, 0, 2048, 10, 1, 1)

// TSCST16.orc  granular synthesis engine
// (c) Rajmil Fischman, 1997

instr 16
  // ; parameter list
  // p4 : maximum overall amplitude
  // p5 : overall amplitude envelope function table
  // p6 : minimum grain duration
  // p7 : maximum grain duration
  // p8 : grain duration function
  // p9 : grain waveform function table
  // p10: grain envelope function table
  // p11: lower band limit minimum frequency
  // p12: lower band limit maximum frequency
  // p13: lower band limit shape function table
  // p14: upper band limit minimum frequency
  // p15: upper band limit maximum frequency
  // p16: lower band limit shape function table
  // p17: minimum c/m
  // p18: maximum c/m
  // p19: c/m function
  // p20: minimum FM index
  // p21: maximum FM index
  // p22: FM index function
  // p23: maximum pan values:
  // beyond left speaker < -1
  // left speaker = -1
  // between speakers <1 and > -1
  // right speaker = 1
  // beyond right speaker = -1
  // p24: pan function
  // p25: maximum scatter (1 covers full spread between speakers)
  // p26: scatter function
  // p27: seed for random number generators (0<p27<1)
  // ; general initialization
  dur:i = p3                                // duration
  iseed:i = p27                             // random number seed
  // ; overall amplitude
  maxamp:i = p4                             // maximum amplitude
  ampfunc:i = p5                            // amplitude function table
  env:k = oscil1(0, maxamp, dur, ampfunc)   // overall envelope
  // ; GRAIN DURATION and RATE
  mingd:i = p6 / 1000.0                     // minimum grain duration
  maxgd:i = p7 / 1000.0                     // maximum grain duration
  gddiff:i = maxgd - mingd                  // difference
  gdfunc:i = p8                             // grain duration function table
  gdur:k = oscil1(0, gddiff, dur, gdfunc)   // grain duration fluctuation
  gdur = mingd + gdur                       // grain duration
  grate:k = 1.0 / gdur                      // grain rate
  // ; frequency band lower limit
  lfbmin:i = p11                            // minimum frequency of limit
  lfbmax:i = p12                            // maximum frequency of limit
  lfbdiff:i = lfbmax - lfbmin               // difference
  lbffunc:i = p13                           // lower limit function
  lfb:k = oscil1(0, lfbdiff, dur, lbffunc)  // lower limit fluctuation
  lfb = lfbmin + lfb                        // lower limit
  // ; frequency band upper limit
  ufbmin:i = p14                            // minimum frequency of limit
  ufbmax:i = p15                            // maximum frequency of limit
  ufbdiff:i = ufbmax - ufbmin               // difference
  ubffunc:i = p16                           // upper limit function
  ufb:k = oscil1(0, ufbdiff, dur, ubffunc)  // upper limit fluctuation
  ufb = ufbmin + ufb                        // upper limit
  // ; carrier to modulator ratio
  cmrmin:i = p17                            // minimum c/m
  cmrmax:i = p18                            // maximum c/m
  cmrdiff:i = cmrmax - cmrmin               // c/m diff
  cmrfunc:i = p19                           // c/m fluctuation function
  cmr:k = oscil1(0, cmrdiff, dur, cmrfunc)  // carrier to modulator ratio fluctuation
  cmr = cmrmin + cmr                        // carrier to modulator ratio
  // ; index
  idxmin:i = p20                            // minimum index
  idxmax:i = p21                            // maximum index
  idxdiff:i = idxmax - idxmin               // index diff
  idxfunc:i = p22                           // index fluxtuation function
  idx:k = oscil1(0, idxdiff, dur, idxfunc)  // index fluctuation
  idx = idxmin + idx                        // carrier to modulator ratio
  // ; scatter
  maxscat:i = p25                           // maximum scatter
  sctfunc:i = p26                           // scatter function
  scat:k = oscil1(0, maxscat, dur, sctfunc) // current maximum scatter
  gscat:k = randh:k(scat, grate, iseed / 5) // grain random scatter
  // ; panning
  sr2:i = sqrt(2.0)                         // square root of 2
  sr2b2:i = sr2 / 2.0                       // half of square root of 2
  maxpan:i = p23                            // maximum possible pan
  panfunc:i = p24                           // pan function
  kpan:k = oscil1(0, maxpan, dur, panfunc)  // pan without scatter
  kpan = kpan + gscat                       // add grain scatter
  if kpan < -1 kgoto beyondl                // check for pan beyond left speaker
  if kpan > 1 kgoto beyondr                 // check for pan beyond right speaker
  // ; pan between speakers
  temp:k = sqrt(1 + kpan * kpan)
  pleft:k = sr2b2 * (1 - kpan) / temp
  pright:k = sr2b2 * (1 + kpan) / temp
  kgoto donepan
beyondl:                                    // pan beyond left speaker
  pleft = 2.0 / (1 + kpan * kpan)
  pright = 0
  kgoto donepan
beyondr:                                    // pan beyond right speaker
  pleft = 0
  pright = 2.0 / (1 + kpan * kpan)
donepan:
  // ; grain envelope
  gefunc:i = p10                            // grain envelope function table
  genvf:k = grate                           // grain envelope frequency
  genv:k = oscili:k(1.0, genvf, gefunc)     // envelope
  // ; grain frequency
  gband:k = ufb - lfb                       // current frequency band
  gfreq:k = randh:k(gband / 2, grate, iseed) // generate frequency
  gfreq = lfb + gfreq + gband / 2           // frequency
  // ; grain amplitude scaling factor
  // (between 0.5 and 1)
  hmaxfc:i = 0.25                           // half of maximum amplitude deviation
  gafact:k = randh:k(hmaxfc, gfreq, iseed / 3) // -ihmaxfc < RANDOM NUMBER < +ihmaxfc
  gafact = 1.00 - (hmaxfc + gafact)         // 2*ihmaxfc < SCALING FACTOR < 1.00
  // ; grain generator
  gfunc:i = p9                              // grain waveform function table
  agrain:a = foscili(genv, gfreq, 1, cmr, idx, gfunc) // FM generator
  // ; grain delay (up to its whole duration)
  gdel:k = randi:k(gdur / 2, grate, iseed / 2) // random sample delay
  gdel = gdel + gdur / 2                    // make it positive
  dump:a delayr maxgd                       // delay line
  delgr:a = deltapi(gdel)
  delayw gafact * agrain
  // ; doppler shift (from csound manual)
  hspeakd:i = 5.0                           // half of the distance between speakers (m)
  sndsp:i = 331.45                          // sound speed in air (m/sec)
  mpandel:i = (maxpan + maxscat) * hspeakd / sndsp // maximum pan delay
  pdel:k = kpan * hspeakd / sndsp           // find pan delay
  dump delayr mpandel                       // set maximum doppler delay
  gdop:a = deltapi(abs(pdel))               // tap delay according to pan value
  delayw delgr                              // delay signal
  // ; output
  aout:a = env * gdop
  outs ((pleft * aout) / 10570)*0.537, ((pright * aout) / 10570)*0.537
endin
</CsInstruments>
<CsScore>
// Tscst16.sco     creates a granular cloud
// (c) Rajmil Fischman, 1997
// GRAIN WAVEFORM: SINEWAVE
// OVERALL AMPLITUDE: HALF SINE
// GRAIN DURATION
// GRAIN ENVELOPE: HALF SINE
// LOWER BAND LIMIT
// UPPER BAND LIMIT
// C/M RATIO
// FM INDEX
// PAN
// SCATTER
//      p3  p4    p5  p6  p7  p8 p9  p10 p11  p12  p13 p14  p15  p16
// CLOUD |GRAIN |CLOUD frequency band |
//      dur max   env|duration   wfm env|lower limit  |upper limit  |
//      sec amp   fn | (msec)    fn  fn |min  max     |min  max     |
// |min max fn |freq freq fn |freq freq fn |
i 16 0 20 10000 2 10 30 3 1 4 1000 2500 5 2500 4670 6

// P17 p18 p19 p20 p21 p22 p23 p24 p25 p26 p27
// FM PARAMETERS |SPATIALIZATION
// C/M |Index |pan |scatter
//      min max fn |min max fn |max fn |max fn  seed
1 4 7 1 8 8 1.5 9 1 10 0.5
e
</CsScore>
</CsoundSynthesizer>
