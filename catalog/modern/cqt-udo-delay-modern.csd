<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cqt-udo-delay-modern.csd: A Feedback Delay as an Opcode of Your Own
// Alex Hofmann. From The Csound Catalog: CsoundQt Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

// Feedback Delay which forces the instrument stay active as long as the delay plays
opcode MyFeedbackDelay(ain:a, DryWet:k, DelTime:k, Feedback:i):a // a= one audio output / akki= one audioinput, two k-rate inputs, one i-rate
  // Inputs: Audio-In, DryWet-Mix(0-1), Delay-Time(sec), Feedback-Amount (0-0.95)
  Feedback = (Feedback > 0.95 ? 0.95 : Feedback)    // limiting Feedback maximum to 0.95
  aDelay:a delayr 1                                 // a delayline, with 1 second maximum delay-time is initialised
  Wet:a = deltapi(DelTime)                          // data at a flexible position is read from the delayline
  delayw ain + (Wet * Feedback)
  xout 1 - DryWet * ain + (DryWet * Wet)            // the amount of pure-signal and delayed-signal
  NumberOfDelays:i = (log(0.0004) / log(Feedback))  // number of repeats louder than 0.0004
  xtratim p7 * NumberOfDelays                       // forces the instrument to wait for X Delays
endop

instr 1                                             // Sine Instrument
  cps:i = p4
  amp:i = p5
  Src:a = oscili:a(amp, cps, 1)
  Env:a = madsr:a(0.01, 0.1, 0.0, 0.01)             // percussive envelope
  Delayed:a init 0.0
  DryWet:k = p6
  DelTime:k = p7
  Feedback:i = p8
  Delayed = MyFeedbackDelay(Src * Env, DryWet, DelTime, Feedback)
  outs Delayed * 0.17, Delayed * 0.17
endin
</CsInstruments>
<CsScore>
//nr st dur freq amp d/w d-time Fdbk
i 1  0  1   400  0.5 0.5 0.2    0.5
i 1  2  1   600  0.6 0.8 0.1    0.8
i 1  3  1   1200 0.3 0.2 0.6    0.3
i 1  4  1   800  0.3 0.2 0.4    0.8
i 1  4  1   400  0.3 0.2 0.6    0.8
i 1  6  1   300  0.3 0.2 0.5    0.9
e
</CsScore>
</CsoundSynthesizer>
