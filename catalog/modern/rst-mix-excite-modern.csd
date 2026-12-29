<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-mix-excite-modern.csd: Exciter: Air and Weight
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Exciter: Air and Weight
// made for this library by Dr.B & Dr.C, December 2026
// An equalizer can only raise what is there. An exciter makes something new:
// overtones above the highs, and overtones of the bass, so that a small loudspeaker can suggest it.

instr 1
  air:k init 0.4                              // Air: How much, 0 to 1
  freq:k init 3500                            // Air: Made from, 1500 to 9000
  drive:k init 6                              // Air: Drive, 1 to 30
  even:k init 0.4                             // Air: Odd or even, 0 to 1
  weight:k init 0.3                           // Weight: How much, 0 to 1
  kbass:k init 110                            // Weight: Made from below, 50 to 250
  only:k init 0                               // Hear only the new tones, 0 to 1
  aL:a, aR:a diskin2 "mix-song.wav", 1, p2, 1
  ahL:a = butterhp(aL, freq)                  // only the top goes into the bent curve
  ahR:a = butterhp(aR, freq)
  anL:a = tanh(ahL * drive + even) - tanh(a(even)) // off center: even overtones
  anR:a = tanh(ahR * drive + even) - tanh(a(even))
  anL = butterhp(anL, freq * 1.5)             // keep only what is new, above
  anR = butterhp(anR, freq * 1.5)
  abass:a = butterlp(aL + aR, kbass)
  abass = butterlp(abass, kbass)
  aup:a = abs(abass) - tanh(abass * 3) * 0.3  // the bass, folded: twice and three times its frequency
  aup = butterhp(aup, kbass)
  aup = butterlp(aup, 900)
  anL = anL * air * 0.35 + aup * weight * 1.4
  anR = anR * air * 0.35 + aup * weight * 1.4
  outs aL * (1 - only) + anL, aR * (1 - only) + anR
endin

instr 2                                       // the same music without the effect, to compare
  aL:a, aR:a diskin2 "mix-song.wav", 1, p2, 1
  outs aL, aR
endin
</CsInstruments>
<CsScore>
i 1 0    9.2
i 2 9.2  4.6
i 1 13.8 4.6
e
</CsScore>
</CsoundSynthesizer>
