<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-butter5thhigh-modern.csd: Butterworth High-Pass, Fifth Order
// Themis. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// instrument 2 is a realization of a butterworth 5th order high-pass filter.
// the audio file is a sample  taken from "late late show-mcgill swing band"
// label: mcgill records, 1990

// the orchestra follows:

instr 2
  setksmps 1

  dur:i = p3                       // duration of the sound file
  cut:i = p4                       // cutoff frequency
  iscale:i = p5                    // scaling for the output

  // calculate the intermediate coefficient c from table 4
  iv:i = sin(3.14159 * cut / sr) / cos(3.14159 * cut / sr)

  // calculate the filter coefficients using the data from tables 2, 3
  iv2:i = pow:i(iv, 2)             // iv squared
  iv3:i = pow:i(iv, 3)             // iv cubed
  iv4:i = pow:i(iv, 4)             // iv to the fourth
  iv5:i = pow:i(iv, 5)             // iv to the fifth

  ia0:i = 1 / (1 + 3.2360680 * iv + 5.2360680 * iv2 + 5.2360680 * iv3 + 3.2360680 * iv4 + iv5)
  ia1:i = -5 * ia0
  ia2:i = 10 * ia0
  ia3:i = -10 * ia0
  ia4:i = 5 * ia0
  ia5:i = -ia0
  ib1:i = -(5 + 3 * 3.2360680 * iv + 5.2360680 * iv2 - 5.2360680 * iv3 - 3 * 3.2360680 * iv4 - 5 * iv5) * ia0
  ib2:i = (10 + 2 * 3.2360680 * iv - 2 * 5.2360680 * iv2 - 2 * 5.2360680 * iv3 + 2 * 3.2360680 * iv4 + 10 * iv5) * ia0
  ib3:i = -(10 - 2 * 3.2360680 * iv - 2 * 5.2360680 * iv2 + 2 * 5.2360680 * iv3 + 2 * 3.2360680 * iv4 - 10 * iv5) * ia0
  ib4:i = (5 - 3 * 3.2360680 * iv + 5.2360680 * iv2 + 5.2360680 * iv3 - 3 * 3.2360680 * iv4 + 5 * iv5) * ia0
  ib5:i = -(1 - 3.2360680 * iv + 5.2360680 * iv2 - 5.2360680 * iv3 + 3.2360680 * iv4 - iv5) * ia0

  // do the appropriate initializations
  out1:a init 0
  out2:a init 0
  out3:a init 0
  out4:a init 0
  out5:a init 0

  input:a = soundin("brahms.aif")  // the input signal

  // create a 5th order delay
  del1:a = delay1(input)
  del2:a = delay1(del1)
  del3:a = delay1(del2)
  del4:a = delay1(del3)
  del5:a = delay1(del4)

  // calculate the output signal
  aout:a = ia0 * input + ia1 * del1 + ia2 * del2 + ia3 * del3 + ia4 * del4 + ia5 * del5 - ib1 * out1 - ib2 * out2 - ib3 * out3 - ib4 * out4 - ib5 * out5

  // apply recursion formula :
  out5 = out4
  out4 = out3
  out3 = out2
  out2 = out1
  out1 = aout

  // provide a simple exponential segment envelope to the signal before output
  env:a = expseg:a(0.1, 0.1 * dur, 1, dur * 0.8, 1, dur * 0.1, 0.1)

  outall (aout * env * iscale) * 4 // output the signal
endin
</CsInstruments>
<CsScore>
//INSTR START DUR CUTOFF SCALE
i 2     0     10  700    1.5
i 2     10    10  1200   1.7
i 2     20    10  3000   2.7

e
</CsScore>
</CsoundSynthesizer>
