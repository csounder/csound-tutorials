<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-eq1-modern.csd: Parametric Equalizer
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// biquadratic equalizer filter
// coded by hans mikelson november 1998

// parametric equalizer opcode
instr 15

  ifc:i = p4             // center / shelf
  iq:i = p5              // quality factor sqrt(.5) is maximum slope with no resonance peak for shelf
  iv:i = ampdb(p6)       // gain/cut in db
  imode:i = p7

  kfc:k = linseg:k(ifc * 2, p3, ifc / 2)

  sig:a = rand:a(0.153)  // random number source for testing

  aout:a = pareq(sig, kfc, iv, iq, imode)
  outs aout, aout        // output the results

endin
</CsInstruments>
<CsScore>
//    Sta  Dur  Fcenter  Q           Boost/Cut(dB)  Mode
i 15 0 1 10000 .2 12 1
// I15 +    .    5000    .2          12             1
// I15 .    .    1000    .707       -12             2
// I15 .    .    5000    .1         -12             0
</CsScore>
</CsoundSynthesizer>
