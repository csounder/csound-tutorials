<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-20_20_6-modern.csd: Chowning Soprano, ACCCI Version
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab31@global:i = ftgen(31, 0, 513, 7, -1, 200, 1, 100, 0, 212, 0)
Tab32@global:i = ftgen(32, 0, 513, 7, 1, 80, 1, 200, .9, 200, .6, 32)
Tab33@global:i = ftgen(33, 0, 513, 7, .4, 100, .2, 412, 1)
Tab41@global:i = ftgen(41, 0, 513, 7, 1, 100, 1, 112, .4, 300, .15)
Tab42@global:i = ftgen(42, 0, 513, 7, 1, 100, .5, 80, .25, 132, .5, 100)
Tab49@global:i = ftgen(49, 0, 513, 7, 0, 256, .2, 256, 1)

// accci:     20_20_6.orc
// synthesis: FM(20),
// double-carrier FM, dynamic spectral evolution (20)
// FM-soprano (5)
// source:    Chowning(1980)
// coded:     jpg 10/93, adapted rp's sopink.orc: MIT(1993)

instr 1                                     // *****************************************************************
  dur:i = p3
  ampfac:i = 0.5                            // range 0 < AMPFAC < 1
  fenv:i = 49                               // amp rise function
  fport:i = 31                              // port function
  fffq:i = 32                               // formant frequency lookup
  ffamp:i = 33                              // formant amp lookup
  ffimax:i = 42                             // formant imax lookup
  fcimax:i = 41                             // carrier imax lookup
  range:i = 3                               // max range of 3 octaves
  base:i = octpch(7.07)                     // lowest note = g3
  caroct:i = octpch(p5)                     // p5 in true decimal
  carhz:i = cpspch(p5)                      // p5 in Hz

  // ipoint points at p5-dependent location of a table with 512 locs
  point:i = (caroct - base) / range * 511.999

  fmthz:i = table:i(point, fffq)            // relative pos. of formant
  fmthz = fmthz * 3000                      // map onto frequency range
  fmthz = int(fmthz / carhz + 0.5) * carhz  // as nearest harmonic

  fmtfac:i = table:i(point, ffamp)          // relative amp. of formant
  fmtfac = fmtfac * 0.1                     // max value = .1
  fndfac:i = 1 - fmtfac                     // relative amp. of fund

  fmtndx:i = table:i(point, ffimax)         // relative index of formant
  fmtndx = fmtndx * 5                       // max value = 5

  fndndx:i = table:i(point, fcimax)         // relative index of fund
  fndndx = fndndx * 0.25                    // max value = .25

  fndamp:i = fndfac * sqrt(ampfac)          // ampfac**.5
  fmtamp:i = fmtfac * ampfac * sqrt(ampfac) // ampfac**1.5

  modhz:i = carhz                           // calculate modulator and
  pkdev1:i = fndndx * modhz                 // peak deviation

  // compute vibrato parameters:
  // change base of log:   log 2(hz) = log e(hz)/log e(2)
  log2pch:i = log(carhz) / log(2)
  ivibwth:i = 0.002 * log2pch               // relate width to fund pch
  vibhz:i = 5                               // from 5 to 6.5 hz average
  randhz:i = 125                            // same as Morril-trumpet
  portdev:i = 0.05                          // " " " "
  // performance
  // vibrato generator
  krand:k = randi:k(ivibwth, randhz)        // random contribution
  kvibwth:k = linen:k(ivibwth, 0.6, p3, 0.1) // gate vibrato width
  vib:k = oscili:k(kvibwth, vibhz, 1)
  kport:k = oscil1(0, portdev, 0.2, fport)  // initial portamento
  kv:k = 1 + vib + kport + krand            // vibrato factor ca. 1

  // modulating signal
  dyn:k = linseg:k(0, 0.03, 1, dur - 0.03 - 0.01, 0.9, 0.01, 0) // dynamic index
  dev1:a = oscili:a(pkdev1, modhz * kv, 1)  // modulator
  dev2:a = dev1 * fmtndx / fndndx           // rescale for formant

  // carrier signals
  fundhz:a = (carhz + dev1) * kv            // vib the modulated fund...
  formhz:a = (fmthz + dev2) * kv            // ...and modulated formant

  fund:a = linen:a(fndamp, 0.1, p3, 0.08)
  fund = oscili:a(fund, fundhz, 1)
  form:a = envlpx:a(fmtamp, 0.1, p3, 0.08, fenv, 1, 0.01)
  form = oscili:a(form, formhz, 1)

  sig:a = (fund + form) * p4                // scale to peak amp here
  outall sig
endin
</CsInstruments>
<CsScore>
// ACCCI: 20_20_6.SCO
// coded: jpg 10/93

// GEN functions

// carriers

// envelopes
// portamento function
// fmt freq lookup function
// fmt amplitude factor lookup function
// index 1 lookup function
// index 2 lookup function
// fmt amplitude rise function

// score
t 0 40

// p6 = 0 < ampfac < 1
//              idur      iamp    ipch
i 1 0   .5  .366 9.01
i 1 .4  .5  .214 8.09
i 1 .8  .4  .183 8.05
i 1 1.2 1.5 .366 8.08
i 1 3.0 .5  .244 8.07
i 1 3.4 1.0 .549 9.06
i 1 4.8 .5  .427 9.07
i 1 5.2 .45 .305 9.03
i 1 5.6 .5  .122 8.11
i 1 6.0 1.4 .244 9.02
i 1 7.4 .5  .366 8.10
i 1 7.8 2   .427 9.01

e
</CsScore>
</CsoundSynthesizer>
