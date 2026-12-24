<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-cook-decimate-modern.csd: Decimator
// Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

instr 1                             // Bit depth reducer - "Decimator"

  bit1:i = p4                       // Start bit depth (1 to 16)
  bit2:i = p5                       // End bit depth (1 to 16)

  ain:a = diskin2:a("sa_BT_Fast_Satellite.wav", 1, 0, 1)
  ain = ain * 32768

  kin:k = downsamp(ain)             // Convert to kr
  kin = kin + 32768                 // Add DC to avoid (-)
  bits:k = expon:k(bit1, p3, bit2)  // Generate curve
  bits = 2^bits                     // Calc divide factor
  kin = kin * (bits / 65536)        // Divide signal level
  kin = int(kin)                    // Quantise
  aout:a = upsamp(kin)              // Convert to sr
  aout = aout * (65536 / bits) - 32768 // Scale and remove DC
  outall aout / 38551

endin
</CsInstruments>
<CsScore>
//  Strt Leng Bits1 Bits2
i 1 0.00 21   16    2
s
i 1 1.00 21 3 12
e
</CsScore>
</CsoundSynthesizer>
