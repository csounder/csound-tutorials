<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-dodsoprano-modern.csd: Chowning Soprano
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 7, 0, 256, .2, 256, 1)
Tab3@global:i = ftgen(3, 0, 513, 7, -1, 200, 1, 100, 0, 212, 0)
Tab4@global:i = ftgen(4, 0, 513, 7, 1, 80, 1, 200, .9, 200, .6, 32, .6)
Tab5@global:i = ftgen(5, 0, 513, 7, .4, 100, .2, 412, 1)
Tab6@global:i = ftgen(6, 0, 513, 7, 1, 100, 1, 112, .4, 300, .15)
Tab7@global:i = ftgen(7, 0, 513, 7, 1, 100, .5, 80, .25, 132, .5, 100, .7, 100, .4)

// chowning soprano instrument from dodge book, pp 120 - 121    rp

instr 1, 2, 3, 4
  // initialization...
  amp:i = p6                           // range 0 < amp < 1
  fenvfn:i = p7
  portfn:i = p8
  fmtfn1:i = p9
  fmtfn2:i = p10
  fmtfn3:i = p11
  fundfn:i = p12
  range:i = 3                          // max range of 3 octaves
  base:i = octpch(7.07)                // lowest note = G3
  caroct:i = octpch(p5)
  carhz:i = cpspch(p5)
  point:i = (caroct - base) / range * 511.999

  fmthz:i = table:i(point, fmtfn1)     // relative pos. of formant
  fmthz = fmthz * 3000                 // map onto frequency range
  fmthz = int(fmthz / carhz + 0.5) * carhz // as nearest harmonic

  fmtfac:i = table:i(point, fmtfn2)    // relative amp. of formant
  fmtfac = fmtfac * 0.1                // max value = .1
  fndfac:i = 1 - fmtfac                // relative amp. of fund

  fmtndx:i = table:i(point, fmtfn3)    // relative index of formant
  fmtndx = fmtndx * 5                  // max value = 5

  fndndx:i = table:i(point, fundfn)    // relative index of fund
  fndndx = fndndx * 0.25               // max value = .25

  fndamp:i = fndfac * sqrt(amp)        // amp**.5
  fmtamp:i = fmtfac * amp * sqrt(amp)  // amp**1.5

  modhz:i = carhz                      // calculate modulator and
  pkdev1:i = fndndx * modhz            // peak deviation

  // compute vibrato parameters:
  log2pch:i = log(carhz) / log(2)
  ivibwth:i = 0.002 * log2pch          // relate width to fund PCH
  vibhz:i = 5                          // from 5 to 6.5 Hz average
  randhz:i = 125                       // from morrill trumpet design
  portdev:i = 0.05                     // " " " "

  // performance...
  // vibrato
  krand:k = randi:k(ivibwth, randhz)
  kvibwth:k = linen:k(ivibwth, 0.6, p3, 0.1) // gate vibrato width
  kport:k = oscil1(0, portdev, 0.2, portfn) // initial portamento
  vib:k = oscili:k(kvibwth, vibhz, 1)  // Fn1 = sine
  kv:k = 1 + vib + kport + krand       // vibrato factor always ca 1
  // fm
  dev1:a = oscili:a(pkdev1, modhz * kv, 1) // modulator
  dev2:a = dev1 * fmtndx / fndndx      // rescale for formant carrier
  fundhz:a = (carhz + dev1) * kv       // vib the modulated fund...
  formhz:a = (fmthz + dev2) * kv       // ...and modulated formant

  fund:a = linen:a(fndamp, 0.1, p3, 0.08)
  fund = oscili:a(fund, fundhz, 1)
  form:a = envlpx:a(fmtamp, 0.1, p3, 0.08, fenvfn, 1, 0.01)
  form = oscili:a(form, formhz, 1)

  sig:a = (fund + form) * p4           // scale to peak amp here
  outall sig
endin
</CsInstruments>
<CsScore>
// test score for chowning soprano instrument
// fmt amplitude rise function
// portamento function
// fmt freq lookup function
// fmt amplitude factor lookup function
// index 1 lookup function
// index 2 lookup function
// play some notes
// p4 = amp; p5 = fund; p6 = 0 < ampfac < 1; p7 = fmt env func
// p8 = port func; p9 = fmt hz func; p10 = fmt amp func; p11, 12 = i1,i2 fns
i 1 0 1 .61 7.07  .5 2 3 4 5 6 7
i 1 1 . .   8.04
i 1 2 . .   9.01
i 1 3 . .   9.10
i 1 4 2 .   10.07
e
</CsScore>
</CsoundSynthesizer>
