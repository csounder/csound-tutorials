<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2207-modern.csd: A Pitch Shifter
// Russell Pinkston. From The Csound Book, chapter 22. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Triangle@global:i = ftgen(1, 0, 513, 20, 3)  // triangle window, to fade the taps

// two taps of one delay line, half a buffer apart, that fade in and out of each other
opcode shifter(in:a, longest:i, rate:k, feedback:i):(a)
  phase1:a = phasor(-rate)
  phase2:a = phasor(-rate, 0.5)
  buffer:a delayr longest
  tap1:a = deltapi(phase1 * longest) * tablei:a(phase1, Triangle, 1)
  tap2:a = deltapi(phase2 * longest) * tablei:a(phase2, Triangle, 1)
  delayw(in + (tap1 + tap2) * feedback)
  xout(tap1 + tap2)
endop

instr 2207                                   // pitch shifter
  setksmps(1)                                // the taps come very close to the input
  env:k = linen(p4, 0.01, p3, 0.05)
  rate:i = (semitone(p6) - 1) / p5             // subtract the speed it already has
  outall(shifter(soundin:a(p7), p5, rate, 0) * env)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  gain  maxdel  semis  file
i 2207  0     2    .45   .1      -12    "cello.aif"
i 2207  .     .    .     .       -5
i 2207  .     .    .     .       4
i 2207  .     .    .     .       12
</CsScore>
</CsoundSynthesizer>
