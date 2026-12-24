<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-peakfilt-modern.csd: Shelves and Peaks
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// orchestra
// Biquadratic Equalizer Filters
// Coded by Hans Mikelson November 1998

// Low Shelf by Chris Townsend converted to Csound by Hans Mikelson
instr 11

  ifc:i = p4                                    // center / shelf
  iq:i = p5                                     // quality factor sqrt(.5) is no resonance
  igain:i = p6                                  // gain/cut in db
  i2pi:i = 2 * 3.14159265

  omega0:i = i2pi * ifc / sr
  ik:i = tan(omega0 / 2)
  iv:i = ampdb(igain)                           // convert db to amplitude

  kb0:k = 1 + sqrt(2 * iv) * ik + iv * ik * ik  // compute the coefficients
  kb1:k = 2 * (iv * ik * ik - 1)
  kb2:k = 1 - sqrt(2 * iv) * ik + iv * ik * ik
  ka0:k = 1 + ik / iq + ik * ik
  ka1:k = 2 * (ik * ik - 1)
  ka2:k = 1 - ik / iq + ik * ik

  sig:a = rand:a(0.153)                         // random number source for testing

  aout:a = biquad(sig, kb0, kb1, kb2, ka0, ka1, ka2) // biquad filter

  outs aout, aout                               // output the results

endin

// High Shelf by Hans Mikelson derived from low shelf by Chris Townsend
instr 12

  ifc:i = p4                                    // center / shelf
  iq:i = p5                                     // quality factor sqrt(.5) is no resonance
  igain:i = p6                                  // gain/cut in db
  ipi:i = 3.14159265
  i2pi:i = 2 * ipi

  omega0:i = i2pi * ifc / sr
  ik:i = tan((ipi - omega0) / 2)
  iv:i = ampdb(igain)                           // convert db to amplitude

  kb0:k = 1 + sqrt(2 * iv) * ik + iv * ik * ik  // compute the coefficients
  kb1:k = -2 * (iv * ik * ik - 1)
  kb2:k = 1 - sqrt(2 * iv) * ik + iv * ik * ik
  ka0:k = 1 + ik / iq + ik * ik
  ka1:k = -2 * (ik * ik - 1)
  ka2:k = 1 - ik / iq + ik * ik

  sig:a = rand:a(0.153)                         // random number source for testing

  aout:a = biquad(sig, kb0, kb1, kb2, ka0, ka1, ka2) // biquad filter

  outs aout, aout                               // output the results

endin

// Peaking EQ by Chris Townsend converted to Csound by Hans Mikelson
instr 13

  ifc:i = p4                                    // center / shelf
  iq:i = p5                                     // quality factor
  igain:i = p6                                  // gain/cut in db
  ipi:i = 3.14159265
  i2pi:i = 2 * ipi

  omega0:i = i2pi * ifc / sr
  ik:i = tan(omega0 / 2)
  iv:i = ampdb(igain)                           // convert db to amplitude

  kb0:k = 1 + iv * ik / iq + ik * ik            // compute the coefficients
  kb1:k = 2 * (ik * ik - 1)
  kb2:k = 1 - iv * ik / iq + ik * ik
  ka0:k = 1 + ik / iq + ik * ik
  ka1:k = 2 * (ik * ik - 1)
  ka2:k = 1 - ik / iq + ik * ik

  sig:a = rand:a(0.153)                         // random number source for testing

  aout:a = biquad(sig, kb0, kb1, kb2, ka0, ka1, ka2) // biquad filter

  outs aout, aout                               // output the results

endin
</CsInstruments>
<CsScore>
// SCORE
// Low shelf
//    Sta  Dur  Fcenter  BandWidth(Octaves)  Boost/Cut(dB)
i 11 0 1 1000 .707 12
i 11 + . 5000 .707 12
i 11 . . 1000 .707 -12
i 11 . . 5000 .707 -12
// High Shelf
i 12 4 1 1000 .707 12
i 12 + . 5000 .707 12
i 12 . . 1000 .707 -12
i 12 . . 5000 .707 -12
// EQ
i 13 8 1 1000 .707 12
i 13 + . 5000 .707 12
i 13 . . 1000 .707 -12
i 13 . . 5000 .707 -12
</CsScore>
</CsoundSynthesizer>
