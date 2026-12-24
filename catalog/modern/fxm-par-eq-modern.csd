<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-par-eq-modern.csd: A Parametric Equalizer on Noise
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

instr 15

  ifc:i = p4             // Center / Shelf
  kq:k = p5              // Quality factor sqrt(.5) is no resonance
  kv:k = ampdb(p6)       // Volume Boost/Cut
  imode:i = p7           // Mode 0=Peaking EQ, 1=Low Shelf, 2=High Shelf
  kfc:k = linseg:k(ifc * 2, p3, ifc / 2)
  sig:a = rand:a(0.153)  // Random number source for testing
  aout:a = pareq(sig, kfc, kv, kq, imode) // Parmetric equalization
  outs aout, aout        // Output the results

endin
</CsInstruments>
<CsScore>
//    Sta  Dur  Fcenter  Q        Boost/Cut(dB)  Mode
i 15 0 1 10000 .2   12  1
i 15 + . 5000  .2   12  1
i 15 . . 1000  .707 -12 2
i 15 . . 5000  .1   -12 0
e
</CsScore>
</CsoundSynthesizer>
