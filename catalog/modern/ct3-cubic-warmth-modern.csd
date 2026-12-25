<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-cubic-warmth-modern.csd: Distortion with a Cubic
// Perry Cook. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                           // Polynominal function distortion

  ain:a = soundin("sp_hamlet.aif")
  ain = ain                       // Scale input to +/-1
  poly:a = ain - ain * ain * ain  // Polynominal function

  outall poly * 2.25              // Scale output

endin
</CsInstruments>
<CsScore>
//    Strt  Leng
i 1 0.00 6
e
</CsScore>
</CsoundSynthesizer>
