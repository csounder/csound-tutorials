<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-beat-macros-modern.csd: A Beat Written with Macros
// Brian Baughn. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 4096, 7, -1, 4096, 1)  // sawtooth

// Real time parameter control of a continuous loop
// Brian Baughn
// Notes

// Beat Macro

// enter bpm here!

// enter beats per measure here!

gdelay@global:a init 0
gdelay2@global:a init 0

// The Loop
instr 1
  ktrigger:k init 1
  if (ktrigger == 0) goto contin

  event "i", 3, ((60 / 135 * 4) * (1 - 1)) + ((1 - 1) * 60 / 135), 60 / 135 * 4 // turn on delay
  // instr start  dur   note    level
  event "i", 2, ((60 / 135 * 4) * (1 - 1)) + ((1 - 1) * 60 / 135), 60 / 135 / 4, 10.9133822323 * (2^(5 + 1)), 1
  event "i", 2, ((60 / 135 * 4) * (1 - 1)) + ((1.25 - 1) * 60 / 135), 60 / 135 / 4, 8.1757989156 * (2^(4 + 1)), 1
  event "i", 2, ((60 / 135 * 4) * (1 - 1)) + ((1.5 - 1) * 60 / 135), 60 / 135 / 4, 8.1757989156 * (2^(5 + 1)), 1
  event "i", 2, ((60 / 135 * 4) * (1 - 1)) + ((1.75 - 1) * 60 / 135), 60 / 135 / 4, 12.2498573744 * (2^(4 + 1)), 1
  event "i", 2, ((60 / 135 * 4) * (1 - 1)) + ((2 - 1) * 60 / 135), 60 / 135 / 4, 9.7227182413 * (2^(5 + 1)), 1
  event "i", 2, ((60 / 135 * 4) * (1 - 1)) + ((2.25 - 1) * 60 / 135), 60 / 135 / 4, 8.1757989156 * (2^(4 + 1)), 1
  event "i", 2, ((60 / 135 * 4) * (1 - 1)) + ((2.5 - 1) * 60 / 135), 60 / 135 / 4, 8.1757989156 * (2^(5 + 1)), 1
  event "i", 2, ((60 / 135 * 4) * (1 - 1)) + ((2.75 - 1) * 60 / 135), 60 / 135 / 4, 12.2498573744 * (2^(4 + 1)), 1

  event "i", 2, ((60 / 135 * 4) * (1 - 1)) + ((3 - 1) * 60 / 135), 60 / 135 / 4, 10.9133822323 * (2^(5 + 1)), 1
  event "i", 2, ((60 / 135 * 4) * (1 - 1)) + ((3.25 - 1) * 60 / 135), 60 / 135 / 4, 9.7227182413 * (2^(5 + 1)), 1
  event "i", 2, ((60 / 135 * 4) * (1 - 1)) + ((3.5 - 1) * 60 / 135), 60 / 135 / 4, 14.5676175474 * (2^(3 + 1)), 1
  event "i", 2, ((60 / 135 * 4) * (1 - 1)) + ((3.75 - 1) * 60 / 135), 60 / 135 / 4, 9.7227182413 * (2^(5 + 1)), 1
  event "i", 2, ((60 / 135 * 4) * (1 - 1)) + ((4 - 1) * 60 / 135), 60 / 135 / 4, 10.9133822323 * (2^(4 + 1)), 1
  event "i", 2, ((60 / 135 * 4) * (1 - 1)) + ((4.25 - 1) * 60 / 135), 60 / 135 / 4, 9.7227182413 * (2^(5 + 1)), 1
  event "i", 2, ((60 / 135 * 4) * (1 - 1)) + ((4.5 - 1) * 60 / 135), 60 / 135 / 4, 14.5676175474 * (2^(3 + 1)), 1
  event "i", 2, ((60 / 135 * 4) * (1 - 1)) + ((4.75 - 1) * 60 / 135), 60 / 135 / 4, 8.1757989156 * (2^(5 + 1)), 1

  // event "i", 2,
  ktrigger = 0
contin:
endin

// The Synthesizer
instr 2
  cutoff:k init 2500                                      // Cutoff, 200 to 8000
  res:k init 20                                           // Resonance, 1 to 80
  kpan:k init 0.5                                         // Pan, 0 to 1
  a1:a = oscil:a((0.626 * p5), p4, 2)
  a2:a = oscil:a((0.626 * p5), p4 * 1.01, 2)
  a3:a = oscil:a((0.626 * p5), p4 * 0.99, 2)
  as:a = a1 + a2 + a3
  filt:a = rezzy(as, cutoff, res)
  kenv:k = linseg:k(0, 0.001, 1, 0.1, 0)
  aenv:a = filt * kenv

  fin:a = aenv
  gdelay = fin * 0.9
  left:a = (fin * (1 - kpan))
  right:a = fin * (kpan)
  outs left, right
endin

instr 3                                                   // delay
  sig:a = delay(gdelay, 60 / 135 / 2)
  sig2:a = delay(gdelay, 60 / 135)
  outs (sig + sig2) * 0.2, (sig + sig2) * 0.2
endin
</CsInstruments>
<CsScore>
// start the loop
i 1 0      .1
i 1 1.7778 .1
i 1 3.5556 .1
i 1 5.3333 .1
f 0 9
</CsScore>
</CsoundSynthesizer>
