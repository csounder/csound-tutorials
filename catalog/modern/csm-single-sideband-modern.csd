<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// csm-single-sideband-modern.csd: COSMO: Single Sideband
// Bernt Isak Wærstad. From The Csound Catalog: COSMO: Csound On Stage Musical Operator. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode SSB(aIn:a, modFreq0:k, modFreqMulti0:k, balance0:k, mix0:k):a
  modFreq:k = modFreq0
  modFreqMulti:k = modFreqMulti0
  kbalance:k = balance0
  mix:k = mix0
  modFreq = expcurve(modFreq, 30)
  modFreq = scale(modFreq, 30, 0.05)
  modFreqMulti = scale(modFreqMulti, 100, 1)
  modFreq *= modFreqMulti
  kbalance = limit:k(kbalance, 0, 1)
  mix = limit:k(mix, 0, 1)
  modFreq = port(modFreq, 0.1)
  Sine:i = ftgen(0, 0, 65536, 10, 1)     // sine
  // single sideband modulation
  aSin:a, aCos:a hilbert aIn
  ModSin:a = oscil:a(1, modFreq, Sine, 0.0)
  ModCos:a = oscil:a(1, modFreq, Sine, 0.25)
  Mod1:a = aSin * ModCos
  Mod2:a = aCos * ModSin
  aSum:a = Mod1 + Mod2
  aDiff:a = Mod1 - Mod2
  aAM:a = (aSum * sqrt(1 - kbalance)) + (aDiff * sqrt(kbalance))
  aOut:a = ntrpol:a(aIn, aAM, mix)
  xout aOut
endop

instr 1
  Freq:k init 0.35                       // Frequency, 0 to 1
  Multi:k init 0.05                      // Multiply the frequency, 0 to 1
  kBalance:k init 0.5                    // From upper to lower sideband, 0 to 1
  Mix:k init 1                           // Mix, 0 to 1
  ain:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  aout:a = SSB(ain, Freq, Multi, kBalance, Mix)
  outs aout*0.417, aout*0.417
endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
