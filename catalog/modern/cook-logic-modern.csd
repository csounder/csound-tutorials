<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-logic-modern.csd: Logic Gates for Sound
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                       // AND/NAND gate - Complementary outputs

  levl:i = p4                 // Output level

  ain1:a = soundin("dl_break1.aif")
  ain2:a = soundin("hamlet.aif")

  kin1:k = downsamp(ain1)     // Convert to kr
  kin2:k = downsamp(ain2)     // Convert to kr
  k1:k = (kin1 > 0 ? 1 : 0)   // See if above zero crossing line
  k2:k = (kin2 > 0 ? 1 : 0)   // See if above zero crossing line
  if k1 + k2 == 2 goto step1  // If both above, goto step1
  goto step2
step1:
  aand:a = a(1)               // Set AND gate to 1...
  goto out                    // ...then goto out
step2:
  aand = 0                    // Set AND gate to 1
out:
  outs1 aand * (ain1 + ain2)  // AND gate signals and output L
  outs2 (1 - aand) * (ain1 + ain2) // NAND gate signals and output R

endin

instr 2                       // Exclusive OR gate - Complementary outputs

  levl:i = p4                 // Output level

  ain1:a = soundin("dl_break1.aif")
  ain2:a = soundin("hamlet.aif")

  kin1:k = downsamp(ain1)     // Convert to kr
  kin2:k = downsamp(ain2)     // Convert to kr
  k1:k = (kin1 > 0 ? 1 : 0)   // See if above zero crossing line
  k2:k = (kin2 > 0 ? 1 : 0)   // See if above zero crossing line
  if k1 + k2 == 0 goto step1  // If both below, goto step1
  if k1 + k2 == 1 goto step2  // If 1 below goto step2
step1:                        // If neither below, also go to 1
  exor:a = a(0)               // Set Exclusive OR gate to 0...
  goto out                    // ...then goto out
step2:
  exor = 1                    // Set Exclusive OR gate to 1
out:
  outs1 exor * ain1 + (1 - exor) * ain2 // Gate signals and output L
  outs2 (1 - exor) * ain1 + exor * ain2 // Gate signals and output R

endin
</CsInstruments>
<CsScore>
// AND/NAND
//  Strt Leng Levl
i 1 0.00 1.50 1.00

// Exclusive OR
//  Strt Leng Levl
i 2 2.00 1.50 1.00
e
</CsScore>
</CsoundSynthesizer>
