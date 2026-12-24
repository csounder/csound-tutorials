<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-rbj-eq-modern.csd: A Resonant Sweep with rbjeq
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

// Initialize the global variables.

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

instr 1

  a1:a = vco2(0.305, 155.6)                  // sawtooth wave
  fco:k = expon:k(8000, p3, 200)             // filter frequency
  a1 = rbjeq(a1, fco, 1, fco * 0.005, 1, 0)  // resonant lowpass
  outall a1

endin
</CsInstruments>
<CsScore>
i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
