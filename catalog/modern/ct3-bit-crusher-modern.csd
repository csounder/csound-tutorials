<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-bit-crusher-modern.csd: Fewer Bits, Fewer Samples
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode decimator(ain:a, bit:k, srate:k):a
  setksmps 1

  bits:k = 2^bit              // Bit depth (1 to 16)
  kfold:k = (sr / srate)      // Sample rate
  kin:k = downsamp(ain)       // Convert to kr
  kin = (kin + 32768)         // Add DC to avoid (-)
  kin = kin * (bits / 65536)  // Divide signal level
  kin = int(kin)              // Quantise
  aout:a = upsamp(kin)        // Convert to sr
  aout = aout * (65536 / bits) - 32768 // Scale and remove DC

  a0ut:a = fold(aout, kfold)  // Resample

  xout a0ut

endop

instr 1

  bet:k init 8.5              // controller 10, 1 to 16
  ser:k init 27562.5          // controller 11, 11025 to 44100

  sig:a = diskin:a("dl_break5.aif", 1, 0, 1)
  sig = sig * 32768

  aout:a = decimator(sig, bet, ser)

  outs aout / 38102, aout / 38102

endin
</CsInstruments>
<CsScore>
i 1 0 36

e
</CsScore>
</CsoundSynthesizer>
