<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-vs-flanger-modern.csd: Virtual Sound: Flanger with Feedback
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// feedback.orc

ga1@global:a init 0

instr 1                  // instr 1 generates a plucked sound (see chap.16)
  frq:i = cpspch(p5)
  amp:i = ampdbfs(p4)
  ga1 = pluck(amp, frq, frq, 0, 1)
endin

instr 2
  amp:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0)
  rate:i = p4            // oscillator frequency for flanging effect
  depth:i = p5 / 10000   // amount of flange shift
  feed:i = p6            // feedback level
  deloff:i = p7 / 10000  // fixed delay
  del1:a init 0

  // the input signal gets delayed, the delay being modulated at a rate of .001
  // seconds. The direct signal is mixed with the delayed, and the result
  // is fed back into the feedback loop

  sig1:a = ga1 + feed * del1
  osc1:a = oscil:a(depth, rate, 1)
  osc1 = osc1 + depth + deloff / 2
  temp:a delayr 2 * depth + deloff
  del1 = deltapi(osc1)
  delayw sig1
  outall ga1 + del1
  ga1 = 0
endin
</CsInstruments>
<CsScore>
// feedback.sco
//ins act dur dB  pitch
i 1   0   .5  -10 8  // two arpeggiato major chords
i 1   +   .   .   8.04
i 1   +   .   .   8.07
i 1   +   .   .   9
i 1   +   .   .   8
i 1   +   .   .   8.04
i 1   +   .   .   8.07
i 1   +   .   .   9
//ins act dur rate depth feedb deloff
i 2   0   5   .5   10    .5    10
s  // end section

i 1 0 .5 -10 8
i 1 + .  .   8.04
i 1 + .  .   8.07
i 1 + .  .   9
i 1 + .  .   8
i 1 + .  .   8.04
i 1 + .  .   8.07
i 1 + .  .   9
//ins act dur rate depth feedb deloff
i 2   0   5   .5   10    .8    20
</CsScore>
</CsoundSynthesizer>
