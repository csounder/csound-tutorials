<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2404-modern.csd: Chebyshev 2nd Order Band-Reject
// Themis Katsianos. From The Csound Book, CD-ROM chapter 24. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 4                                           // chebyshev 2nd order band-reject filter
  dur:i = p3                                      // duration of the sound file
  center:i = p4                                   // center frequency
  bandwth:i = p5                                  // bandwidth
  scaling:i = p6                                  // scaling for the output
  // calculate the intermediate coefficient c using table 4
  var:i = sin(3.14159 * bandwth / sr) / cos(3.14159 * bandwth / sr)
  // calculate the scaling factor d using EQ. (14)
  iscale:i = 2 * cos(6.28318 * center / sr)
  // calculate the filter coefficients using the set of equations (19)
  ia0:i = 1 / (1 + 0.50883 * var)
  ia1:i = -iscale * ia0
  ia2:i = ia0
  ib1:i = -iscale * ia0
  ib2:i = (1 - 0.50883 * var) * ia0
  // do the appropriate initializations
  out1:a init 0
  out2:a init 0
  input:a = diskin2:a("test_sound.wav", 1, 0, 1)  // the input signal
  // create a 2nd order delay
  del1:a = delay1(input)
  del2:a = delay1(del1)
  // calculate the output signal
  aout:a = ia0 * input + ia1 * del1 + ia2 * del2 - ib1 * out1 - ib2 * out2
  // apply recursion formula : y(n-1) = y(n), y(n-2) = y(n-1), etc
  out2 = out1
  out1 = aout
  // a simple envelope
  env:a = expseg:a(0.1, 0.1 * dur, 1, dur * 0.8, 1, dur * 0.1, 0.1)
  outall aout * env * scaling
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  center  bndw  scale
i 4    0     4    1000    980   1.1
i 4    4     4    3000    2500  1.15
i 4    8     4    8000    7500  1.12
</CsScore>
</CsoundSynthesizer>
