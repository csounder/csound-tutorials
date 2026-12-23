<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-decimator-modern.csd: Bit Crusher
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                         // Bit depth reducer - "Decimator"
  setksmps 1

  bit1:i = p4                   // Start bit depth (1 to 16)
  bit2:i = p5                   // End bit depth (1 to 16)

  ain:a = soundin("hamlet.aif")

  kin:k = downsamp(ain)         // Convert to kr
  kin = kin + 1                 // Add DC to avoid (-)
  bits:k = expon:k(bit1, p3, bit2) // Generate curve
  bits = 2^bits                 // Calc divide factor
  kin = kin * (bits / 2)        // Divide signal level
  kin = int(kin)                // Quantise
  aout:a = upsamp(kin)          // Convert to sr
  aout = aout * (2 / bits) - 1  // Scale and remove DC
  outall aout

endin
</CsInstruments>
<CsScore>
//  Strt Leng Bits1 Bits2
i 1 0.00 21   16    2
s
i 1 0.00 21 3 12
e
</CsScore>
</CsoundSynthesizer>
