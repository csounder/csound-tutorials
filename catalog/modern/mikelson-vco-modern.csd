<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-vco-modern.csd: The vco Opcode
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)

// VCO
instr 10

  dur:i = p3            // duration
  amp:i = p4            // amplitude
  fqc:i = cpspch(p5)    // frequency
  wave:i = p6           // SELECTED WAVE FORM 1=Saw, 2=Square/PWM, 3=Tri/Saw-Ramp-Mod
  sine:i = 1
  maxd:i = 1 / fqc * 2  // allows pitch bend down of two octaves

  pw1:k = oscil:k(0.25, fqc / 200, 1)
  kpw:k = pw1 + 0.5

  sig:a = vco(amp, fqc, wave, kpw, 1, maxd)

  outs sig, sig         // ouput and amplification

endin
</CsInstruments>
<CsScore>
//   Sta Dur Amp  Pitch Wave
i 10 0   2   .214 5.00  1
i 10 +   .   .    .     2
i 10 .   .   .    .     3

i 10 . 2 .214 7.00 1
i 10 . . .    .    2
i 10 . . .    .    3

i 10 . 2 .214 9.00 1
i 10 . . .    .    2
i 10 . . .    .    3

i 10 . 2 .214 11.00 1
i 10 . . .    .     2
i 10 . . .    .     3
</CsScore>
</CsoundSynthesizer>
