<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-bit-crusher-modern.csd: Fewer Bits, Fewer Samples
// Steven Cook, David Akbari, Menno Knevel and Joachim Heintz. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ;with code from Steven Cook / David Akbari, Menno Knevel and Joachim Heintz

seed 0

opcode Decimator(ain:a, bit:k, srate:k):a // UDO Sample rate / Bit depth reducer
  // see http://www.csounds.com/udo/displayOpcode.php?opcode_id=73
  setksmps 1

  bits:k = 2^bit                        // bit depth (1 to 16)
  kfold:k = (sr / srate)                // sample rate
  kin:k = downsamp(ain)                 // convert to kr
  kin = (kin + 0dbfs)                   // add DC to avoid (-)
  kin = kin * (bits / (0dbfs * 2))      // scale signal level
  kin = int(kin)                        // quantise
  aout:a = upsamp(kin)                  // convert to sr
  aout = aout * (2 / bits) - 0dbfs      // rescale and remove DC
  a0ut:a = fold(aout, kfold)            // resample
  xout a0ut
endop

instr 1                                 // avoid playing this too loud

  bit:k = p4
  ksr:k = 44100
  sig:a = diskin:a("fox.wav", 1)
  aout:a = Decimator(sig, bit, ksr)
  outs aout * 0.7, aout * 0.7
endin

instr 2                                 // moving randomly between different bit values (1 - 6)

  bit:k = randomi:k(1, 6, 0.5, 1)
  sig:a = diskin:a("fox.wav", 1, 0, 1)  // loop play
  aout:a = Decimator(sig, bit, 44100)
  outs aout * 0.7, aout * 0.7

endin
</CsInstruments>
<CsScore>
i 1 0 3  16  // sounds allright but
i 1 + 3  5  // it's getting worse
i 1 + 3  2  // and worse...
i 2 9 22  // or quality moves randomly
e
</CsScore>
</CsoundSynthesizer>
