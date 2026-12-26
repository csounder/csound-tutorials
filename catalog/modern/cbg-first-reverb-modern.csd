<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-first-reverb-modern.csd: A First Effect
// Unknown author. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// sr is set by the host

instr 1
  FDBack:k init 0.2                      // Size, 0 to 1
  Fco:k init 10000                       // Cutoff, 0 to 22000
  kGain:k init 0.5                       // Gain, 0 to 1
  InL:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  InR:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  OutL:a, OutR:a reverbsc InL, InR, FDBack, Fco
  outs (OutL * kGain) * 12, (OutR * kGain) * 12
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
