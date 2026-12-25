<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-antosca-coda-modern.csd: Coda: FM with Too Much Reverb
// Steve Antosca. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 9, 1, 1, 0, 3, 4, 0, 4, 12, 0)

// coda.orc                                        ; FM INSTR WITH EXCESSIVE REVERB

grvbsig@global:a init 0               // global audio reverb signal

// initialization

// p4      =         amplitude of output wave
// p5      =         carrier frequency specified in Hz
// p6      =         modulating frequency in Hz
// p7      =         modulation index 1
// p8      =         modulation index 2

instr 1                               // FM instrument

  amp1:i = p7 * p6                    // amp for amod
  amp2:i = (p8 - p7) * p6             // amp for ampmod
  k1:k = randi:k(120, 10)             // xamp, xcps
  k2:k = randi:k(200, 20)             // xamp, xcps
  mpcar:a = oscil:a(p4, 1 / p3, 1)    // amp for carrier
  mpmod:a = oscil:a(amp2, 1 / p3, 1)  // amp for modulator

  mod:a = oscili:a(mpmod + amp1, p6 + k1, 1) // mod freq for global signal
  gsig@global:a = oscili:a(mpcar, k2 + p5 + mod, 1) // global signal
  outs1 gsig * 0.25                   // left direct audio output
  outs2 gsig * 0.25                   // right direct audio output
  grvbsig = grvbsig + gsig * 0.25     // add audio to audio receiver
  // prior to pan
endin

instr 99                              // global reverb instrument

  rvbtime:i = p4                      // seconds for signal to decay
  // 60 dB
  sig2:a = reverb(grvbsig, rvbtime)   // put global sig into reverb
  outs1 sig2                          // output reverb signal left
  outs2 sig2                          // output reverb signal right
  grvbsig = 0                         // reinitialize
endin
</CsInstruments>
<CsScore>
// CODA.SCO

// p4 = amplitude of output wave
// p5 = carrier frequency specified in Hz
// p6 = modulating frequency in Hz
// p7 = modulation index 1
// p8 = modulation index 2

// sine wave with partial, strength, phase

// p1 p2  p3  p4  p5  p6  p7  p8
//instr strt dur amp   cfrq mfreq modi1 modi2
i 1     0    16  .0656 150  300   5     10
i 1     7    14  <     <    <     <     <
i 1     12   20  .0945 300  650   10    20

// p1 p2  p3  p4
//instr strt dur rvbtm
i 99    0    40  35
e
</CsScore>
</CsoundSynthesizer>
