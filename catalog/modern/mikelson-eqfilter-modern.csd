<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-eqfilter-modern.csd: Equalizer from a Paper
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// orchestra
// Biquadratic Equalizer Filter
// Coded by Hans Mikelson November 1998
// based on the following paper:
// The Equivalence of Various Methods of Computing Biquad Coefficients for
// Audio Parametric Equalizers by Robert Bristow-Johnson
// http://www.harmony-central.com/Effects/Articles/EQ_Coefficients/

// 1 band parametric equalizer
instr 1

  ifc:i = p4                                          // center frequency
  ibw:i = p5                                          // band width in octaves
  igain:i = p6                                        // gain/cut in db

  omega0:i = 2 * taninv(ifc * 6.5 / 2 / sr)           // i seem to have to multiply by 6.5 to get fc correct?
  gamma:i = sinh(log(2) / 2 * ibw * omega0 / sin(omega0)) * sin(omega0) // gamma as defined in the paper
  ik:i = ampdb(igain)                                 // convert db to amplitude

  grtk:i = gamma * sqrt(ik)                           // calculate in advance
  gortk:i = gamma / sqrt(ik)                          // to save time

  kb0:k = 1 + grtk                                    // compute the coefficients
  kb1:k = -2 * cos(omega0)
  kb2:k = 1 - grtk
  ka0:k = 1 + gortk
  ka1:k = kb1
  ka2:k = 1 - gortk

  sig:a = rand:a(0.305)                               // random number source for testing

  aout:a = biquad(sig, kb0, kb1, kb2, ka0, ka1, ka2)  // biquad filter

  outs aout, aout                                     // output the results

endin
</CsInstruments>
<CsScore>
// SCORE
//   Sta  Dur  Fcenter  BandWidth(Octaves)  Boost/Cut(dB)
i 1 0 1 1000 .5 12
i 1 + . 5000 .5 12
i 1 . . 5000 .2 12
i 1 . . 1000 .5 -12
i 1 . . 5000 .5 -12
i 1 . . 5000 1  -12
</CsScore>
</CsoundSynthesizer>
