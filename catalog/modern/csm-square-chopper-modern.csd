<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// csm-square-chopper-modern.csd: COSMO: Square Modulator
// Bernt Isak Wærstad. From The Csound Catalog: COSMO: Csound On Stage Musical Operator. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode MykLinExp(kInValue:k, InLow:i, InHigh:i, OutLow:i, OutHigh:i):k
  Base:k = (OutHigh / OutLow)
  kPow:k = ((kInValue - InLow) / (InHigh - InLow))
  OutputExpValue:k = pow:k(Base, kPow)
  xout OutputExpValue * OutLow
endop
opcode SquareMod(inL:a, inR:a, Freq:k, Mix0:k):(a, a)
  Mix:k = Mix0
  Rate:k = MykLinExp(Freq, 0, 1, 0.5, 45)
  Mix = scale(Mix, 1, 0)

  Mod:a = lfo:a(1, Rate, 3)
  Mod = butlp(Mod, 300)
  FXL:a = inL * Mod
  FXR:a = inR * Mod
  outL:a = (inL * (1 - Mix)) + (FXL * Mix)
  outR:a = (inR * (1 - Mix)) + (FXR * Mix)
  xout outL, outR
endop

instr 1
  Freq:k init 0.4                           // Frequency, 0 to 1
  Mix:k init 0.9                            // Mix, 0 to 1
  ain:a = diskin2:a("guitar.wav", 1, 0, 1)  // the live input
  aL:a, aR:a SquareMod ain, ain, Freq, Mix
  outs aL, aR
endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
