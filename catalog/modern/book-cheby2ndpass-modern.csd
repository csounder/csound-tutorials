<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-cheby2ndpass-modern.csd: Chebyshev Band-Pass
// Themis. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// instrument 3 is a realization of a chebyshev 2nd order band-pass filter.
// the audio file is a sample  taken from "late late show-mcgill swing band"
// label: mcgill records, 1990

// the orchestra follows:

instr 3
  setksmps 1

  dur:i = p3                            // duration of the sound file
  center:i = p4                         // center frequency
  bandwth:i = p5                        // bandwidth
  scaling:i = p6                        // scaling for the output

  // calculate the intermediate coefficient c using table 4
  var:i = cos(3.14159 * bandwth / sr) / sin(3.14159 * bandwth / sr)

  // calculate the scaling factor d using EQ. (14)
  iscale:i = 2 * cos(6.28318 * center / sr)

  // calculate the filter coefficients using the set of equations (16)
  ia0:i = 1 / (1 + 0.50883 * var)
  ia1:i = 0
  ia2:i = -ia0
  ib1:i = -var * iscale * ia0 / 1.965267
  ib2:i = (var - 1.965267) * ia0 / 1.965267

  // do the appropriate initializations
  out1:a init 0
  out2:a init 0

  input:a = soundin("brahms.aif")       // the input signal

  // create a 2nd order delay
  del1:a = delay1(input)
  del2:a = delay1(del1)

  // calculate the output signal
  aout:a = ia0 * input + ia1 * del1 + ia2 * del2 - ib1 * out1 - ib2 * out2

  // APPLY RECURSION FORMULA : y(n-1) = y(n), y(n-2) = y(n-1), etc.
  out2 = out1
  out1 = aout

  // provide a simple exponential segment envelope to the signal before output
  env:a = expseg:a(0.1, 0.1 * dur, 1, dur * 0.8, 1, dur * 0.1, 0.1)

  outall (aout * env * scaling) * 0.48  // output the signal
endin
</CsInstruments>
<CsScore>
//INSTR STAR DUR CENTER BNWTH SCALE
i 3     0    10  1000   200   3.3
i 3     10   10  400    20    12
i 3     20   10  700    60    5.2

e
</CsScore>
</CsoundSynthesizer>
