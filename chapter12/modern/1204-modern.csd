<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1204-modern.csd: Phase Modulation with a Stack of Modulators
// Russell Pinkston. From The Csound Book, chapter 12. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i  = ftgen(1, 0, 2048, 10, 1)  // sine
Rise@global:i  = ftgen(2, 0, 513, 5, .001, 513, 1)  // exponential rise
Voice@global:i = ftgen(3, 0, 16, -2, .25, .5, 1, 1, 5, .5, 0, 1, 1, 3, 1, 0, 1)  // the sound: 13 numbers

// one operator: an oscillator whose phase is pushed by mod, with its own envelope
opcode operator(freq:i, mod:a, level:i, rise:i, dur:i, decay:i):(a)
  env:k = envlpx(level, rise, dur, decay, Rise, 1, 0.01, 0)
  phase:a = phasor(freq)
  xout(tablei:a(phase + mod, Sine, 1, 0, 1) * env)
endop

instr 1204                                   // phase modulation with a stack
  amp:i = p4
  pitch:i = cpspch(p5)
  voice:i = p6                                 // the table that holds the sound

  rise:i = table(0, voice)
  decay:i = table(1, voice)
  ratio:i = table(2, voice)
  ratio1:i = table(3, voice)
  index1:i = table(4, voice)
  rise1:i = table(5, voice)
  dur1:i = table(6, voice)
  decay1:i = table(7, voice)
  ratio2:i = table(8, voice)
  index2:i = table(9, voice)
  rise2:i = table(10, voice)
  dur2:i = table(11, voice)
  decay2:i = table(12, voice)

  // a length of 0 means the whole note
  length1:i = dur1 == 0 ? p3 : dur1
  length2:i = dur2 == 0 ? p3 : dur2

  // each operator pushes the phase of the next one
  mod1:a = operator(pitch * ratio1, a(0), index1 / (2 * $M_PI), rise1, length1, decay1)
  mod2:a = operator(pitch * ratio2, mod1, index2 / (2 * $M_PI), rise2, length2, decay2)
  outall(operator(pitch * ratio, mod2, amp, rise, p3, decay))
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp  pch   voice
i 1204  0     2    0.6  7.07  3
i 1204  +     .    .    8.07  .
i 1204  +     .    .    9.07  .
i 1204  +     .    .    6.07  .
</CsScore>
</CsoundSynthesizer>
