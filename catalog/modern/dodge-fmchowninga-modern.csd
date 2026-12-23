<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-fmchowninga-modern.csd: Chowning FM Instrument A
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  // p4  = amplitude of output wave
  // p5  = carrier frequency in Hz
  // p6  = modulating frequency in Hz
  // p7  = modulation index 1
  // p8  = modulation index 2
  // p9  = carrier envelope function
  // p10 = modulator envelope function

  i1:i = 1 / p3                         // one cycle per duration of note
  i2:i = p7 * p6                        // calculates deviation for index 1
  i3:i = (p8 - p7) * p6                 // calculates deviation for index 2

  mpcar:a = oscil:a(p4, i1, p9)         // amp envelope for the carrier
  mpmod:a = oscil:a(i3, i1, p10)        // amp envelope for the modulator

  mod:a = oscili:a(mpmod + i2, p6, 1)   // modulating oscillator
  sig:a = oscili:a(mpcar, p5 + mod, 1)  // carrier oscillator
  outall sig
endin

// double carrier FM
instr 2
  // p4  = amplitude of output wave
  // p5  = carrier frequency specified in Hz
  // p6  = modulating frequency specified in Hz
  // p7  = modulation index 1
  // p8  = modulation index 2
  // p9  = carrier envelope function
  // p10 = modulator envelope function
  // p11 = amplitude scaler for second carrier
  // p12 = modulation index scaler for second carrier
  // p13 = frequency of second carrier specified in Hz

  i1:i = 1 / p3                         // one cycle per duration of note
  i2:i = p7 * p6                        // calculates deviation for index 1
  i3:i = (p8 - p7) * p6                 // calculates deviation for index 2

  mpcar:a = oscil:a(p4, i1, p9)         // amp env for the carrier
  mpmod:a = oscil:a(i3, i1, p10)        // amp env for the modulator

  mod:a = oscili:a(mpmod + i2, p6, 1)   // modulating osc
  sig1:a = oscili:a(mpcar, p5 + mod, 1) // carrier osc
  sig2:a = oscili:a(mpcar * p11, p13 + (mod * p12), 1) // second carrier
  outall sig1 + sig2
endin

// chowning's FM soprano instrument
instr 3
  // initialization...
  amp:i = p6                            // range 0 < amp < 1
  fenvfn:i = p7
  portfn:i = p8
  fmtfn1:i = p9
  fmtfn2:i = p10
  fmtfn3:i = p11
  fundfn:i = p12
  range:i = 3                           // max range of 3 octaves
  base:i = octpch(7.07)                 // lowest note = g3
  caroct:i = octpch(p5)
  carhz:i = cpspch(p5)
  point:i = (caroct - base) / range * 511.999

  fmthz:i = table:i(point, fmtfn1)      // relative pos. of formant
  fmthz = fmthz * 3000                  // map onto frequency range
  fmthz = int(fmthz / carhz + 0.5) * carhz // as nearest harmonic

  fmtfac:i = table:i(point, fmtfn2)     // relative amp. of formant
  fmtfac = fmtfac * 0.1                 // max value = .1
  fndfac:i = 1 - fmtfac                 // relative amp. of fund

  fmtndx:i = table:i(point, fmtfn3)     // relative index of formant
  fmtndx = fmtndx * 5                   // max value = 5

  fndndx:i = table:i(point, fundfn)     // relative index of fund
  fndndx = fndndx * 0.25                // max value = .25

  fndamp:i = fndfac * sqrt(amp)         // amp**.5
  fmtamp:i = fmtfac * amp * sqrt(amp)   // amp**1.5

  modhz:i = carhz                       // calculate modulator and
  pkdev1:i = fndndx * modhz             // peak deviation

  // compute vibrato parameters:
  log2pch:i = log(carhz) / log(2)
  ivibwth:i = 0.002 * log2pch           // relate width to fund PCH
  vibhz:i = 5                           // from 5 to 6.5 Hz average
  randhz:i = 125                        // from morrill trumpet design
  portdev:i = 0.05                      // " " " "

  // performance...
  // vibrato
  krand:k = randi:k(ivibwth, randhz)
  kvibwth:k = linen:k(ivibwth, 0.6, p3, 0.1) // gate vibrato width
  kport:k = oscil1(0, portdev, 0.2, portfn) // initial portamento
  vib:k = oscili:k(kvibwth, vibhz, 1)   // fn1 = SINE
  kv:k = 1 + vib + kport + krand        // vibrato factor always ca 1
  // FM
  dev1:a = oscili:a(pkdev1, modhz * kv, 1) // modulator
  dev2:a = dev1 * fmtndx / fndndx       // rescale for formant carrier
  fundhz:a = (carhz + dev1) * kv        // vib the modulated fund...
  formhz:a = (fmthz + dev2) * kv        // ...and modulated formant

  fund:a = linen:a(fndamp, 0.1, p3, 0.08)
  fund = oscili:a(fund, fundhz, 1)
  form:a = envlpx:a(fmtamp, 0.1, p3, 0.08, fenvfn, 1, 0.01)
  form = oscili:a(form, formhz, 1)

  sig:a = (fund + form) * p4            // scale to peak amp here
  outall sig
endin
</CsInstruments>
<CsScore>
// Sine Wave
f 1 0 1024 9 1 1 0

// ADSR Trumpet Envelope - fig 1.11
f 2 0 513 7 0 85.33 1 85.33 .75 85.33 .65 170.66 .50 85.33 0

// AR Woodwind Envelope for Carrier - fig 1.12
f 3 0 513 7 0 100 1 392 .9 20 0

// Gated Woodwind Envelope for Modulator - fig 1.13
f 4 0 513 7 0 100 1 412 1

// Exponential decaying envelope for bell-like timbres.
f 5 0 513 5 1 512 .001

// Modification of Exponential envelope for drumlike sounds
f 6 0 513 5 .7 16 .8 48 1 64 .8 128 .2 256 .001

// Modulator envelope for wood-drum sounds
f 7 0 513 7 0 12 1 52 0 460 0

// f0 statement is used to extend the section's duration
// empty pfields will carry the value from above
// the + symbol in p2 will give the value of p2+p3 from the
// previous note

//   st  dur  amp     carFreq modFreq Index1  Index2  CarEG   ModEg

// Brass Timbre
f 0 5
i 1 0 .6 .305 440 440 0 5 2 2
i . +
i 1 2 .  .    220 220
i . +
s
// Woodwind Timbre
f 0 5
i 1 0   .5 .305 900 300 0 2 3 4
i . +
i 1 1.5 .  .    300 100
i . +
s
// Bassoon Timbre
f 0 5
i 1 0   .5 .305 500  100 0 1.5 3 4
i . +
i 1 1.5 .  .    1000 200
i . +
s
// Reed Timbre
f 0 5
i 1 0   .5 .305 900 600 4 2 3 4
i . +
i 1 1.5 .  .    300 200
i . +
s
// Bell Timbre
f 0 12
i 1 0 10 .305 200 280 0 10 5 5
s
// Drum Timbre
f 0 4
i 1 0 .2 .305 80  55  0 25 6 6
i . +
i . +
i . +
i 1 1 .2 .305 160 110
i . +
i . +
i . +
s
// Wood-drum Timbre
f 0 4
i 1 0 .2 .305 80  55  0 25 6 7
i . +
i . +
i . +
i 1 1 .2 .305 160 110
i . +
i . +
i . +
s
// Double-carrier Instrument
// Amplitude of 2100Hz formant increases

// st dur C1amp C1frq Mfrq Indx1 Indx2 Cenv Menv C2amp C2indx C2frq

f 0 8
i 2 0 .6 .305 300 300 1 3 2 4 .2 .5 2100
i . +
i . + .  .    .   .   . . . . .4
i . +
i . + .  .    .   .   . . . . .6
i . +
i . + .  .    .   .   . . . . .8
i . +
i . + .  .    .   .   . . . . 1
i . +
s
// Double-carrier Instrument
// Bandwidth of 2100Hz formant increases

// st dur C1amp C1frq Mfrq Indx1 Indx2 Cenv Menv C2amp C2indx C2frq

f 0 8
i 2 0 .6 .305 300 300 1 3 2 4 .5 .2 2100
i . +
i . + .  .    .   .   . . . . .  .3
i . +
i . + .  .    .   .   . . . . .  .5
i . +
i . + .  .    .   .   . . . . .  .7
i . +
i . + .  .    .   .   . . . . .  .9
i . +
s
// Double-carrier Instrument
// Frequency of formant changes

// st dur C1amp C1frq Mfrq Indx1 Indx2 Cenv Menv C2amp C2indx C2frq

i 2 0 .6 .305 150 150 1 3 2 4 .5 .5 600
i . +
i . + .  .    .   .   . . . . .  .  1200
i . +
i . + .  .    .   .   . . . . .  .  1800
i . +
i . + .  .    .   .   . . . . .  .  2100
i . +
i . + .  .    .   .   . . . . .  .  2400
i . +
i . + .  .    .   .   . . . . .  .  2700
i . +
i . + .  .    .   .   . . . . .  .  3000
i . +
i . + .  .    .   .   . . . . .  .  3300
i . +
i . + .  .    .   .   . . . . .  .  3600
i . +
s

f 0 2

s

// test score for chowning soprano instrument

f 1 0 512 10 1
// fmt amplitude rise function
f 2 0 513 7 0 256 .2 256 1
// portamento function
f 3 0 513 7 -1 200 1 100 0 212 0
// fmt freq lookup function
f 4 0 513 7 1 80 1 200 .9 200 .6 32 .6
// fmt amplitude factor lookup function
f 5 0 513 7 .4 100 .2 412 1
// index 1 lookup function
f 6 0 513 7 1 100 1 112 .4 300 .15
// index 2 lookup function
f 7 0 513 7 1 100 .5 80 .25 132 .5 100 .7 100 .4

// play some notes
// p4 = amp; p5 = fund; p6 = 0 < ampfac < 1; p7 = fmt env func
// p8 = port func; p9 = fmt hz func; p10 = fmt amp func; p11, 12 = i1,i2 fns

i 3 0 1 .61 7.07  .5 2 3 4 5 6 7
i 3 1 . .   8.04
i 3 2 . .   9.01
i 3 3 . .   9.10
i 3 4 2 .   10.07
e
</CsScore>
</CsoundSynthesizer>
