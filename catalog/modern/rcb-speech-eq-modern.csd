<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-speech-eq-modern.csd: Four Settings of a Parametric EQ
// Unknown author. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 15
  ifc:i = p4                     // Center / Shelf
  iq:i = p5                      // Quality factor sqrt(.5) is no resonance
  iv:i = ampdb(p6)               // Volume Boost/Cut
  imode:i = p7                   // Mode 0=Peaking EQ, 1=Low Shelf, 2=High Shelf
  kfc:k = linseg:k(ifc * 2, p3, ifc / 2)
  sig:a = soundin("hamlet.aif")  // Random number source for testing
  aout:a = pareq(sig, kfc, iv, iq, imode) // Parmetric equalization
  outs aout * 0.3, aout * 0.3    // Output the results
endin
</CsInstruments>
<CsScore>
// SCORE:
//    Sta  Dur  Fcenter  Q        Boost/Cut(dB)  Mode
i 15 0 5 10000 .2   12  1
i 15 + . 5000  .2   12  1
i 15 . . 1000  .707 -12 2
i 15 . . 5000  .1   -12 0
e
</CsScore>
</CsoundSynthesizer>
