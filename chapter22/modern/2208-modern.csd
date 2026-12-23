<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2208-modern.csd: A Harmonizer
// Russell Pinkston. From The Csound Book, chapter 22. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Triangle@global:i = ftgen(1, 0, 513, 20, 3)  // triangle window, to fade the taps
Sine@global:i     = ftgen(2, 0, 513, 10, 1)  // sine

send@global:a = init(0)                      // the effects send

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

instr 2208                                   // the source sound
  sound:a = soundin(p6)
  outall(sound * p4)
  send += sound * p5
endin

instr 2209                                   // harmonizer with feedback
  env:k = linen(p4, 0.01, p3, 0.05)
  rate:k = (semitone(p6) - 1) / p5
  if (p8 != 0) then
    rate *= oscili:k(1, p8, Sine)
  endif
  outall(shifter(send, p5, rate, p7) * env)
  send = 0
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  dry  wet  file
i 2208  0     2    0    1    "cello.aif"
//ins   strt  dur  gain  delay  semis  ifeed  lfohz
i 2209  0     4    .36   .33    5      .9     0
//ins   strt  dur  dry  wet  file
i 2208  4     2    0    1    "timpani.aif"
//ins   strt  dur  gain  delay  semis  ifeed  lfohz
i 2209  4     4    .32   .0123  -.1    .99    0
//ins   strt  dur  dry  wet  file
i 2208  8     4    .4   .8   "bass.aif"
//ins   strt  dur  gain  delay  semis  ifeed  lfohz
i 2209  8     4.5  .6    .05    -.2    .7     .5
</CsScore>
</CsoundSynthesizer>
