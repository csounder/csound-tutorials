<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-butter3rdlow-modern.csd: Butterworth Low-Pass, Third Order
// Themis. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// instrument 1 is a realization of a butterworth 3rd order low-pass filter.
// the audio file is a sample  taken from "late late show-mcgill swing band"
// label: mcgill records, 1990

// the orchestra follows:

instr 1
  setksmps 1

  dur:i = p3                  // duration of the sound file
  cut:i = p4                  // cutoff frequency
  iscale:i = p5               // scaling factor for the output

  // calculate the intermediate coefficient c using table 4
  var:i = cos(3.14159 * cut / sr) / sin(3.14159 * cut / sr)

  // calculate the filter coefficients using the data from tables 1,3
  varsqrd:i = pow:i(var, 2)   // ivar squared
  varcbd:i = pow:i(var, 3)    // ivar cubed

  ia0:i = 1 / (1 + 2 * var + 2 * varsqrd + varcbd)
  ia1:i = 3 * ia0
  ia2:i = 3 * ia0
  ia3:i = ia0

  ib1:i = (3 + 2 * var - 2 * varsqrd - 3 * varcbd) * ia0
  ib2:i = (3 - 2 * var - 2 * varsqrd + 3 * varcbd) * ia0
  ib3:i = (1 - 2 * var + 2 * varsqrd - varcbd) * ia0

  // do the appropriate initializations
  out1:a init 0
  out2:a init 0
  out3:a init 0

  input:a = soundin("brahms.aif") // the input signal

  // create a 3rd order delay
  del1:a = delay1(input)
  del2:a = delay1(del1)
  del3:a = delay1(del2)

  // calculate the output signal
  aout:a = ia0 * input + ia1 * del1 + ia2 * del2 + ia3 * del3 - ib1 * out1 - ib2 * out2 - ib3 * out3

  // APPLY RECURSION FORMULA : y(n-1) = y(n), y(n-2) = y(n-1), etc.
  out3 = out2
  out2 = out1
  out1 = aout

  // provide a simple exponential segment envelope to the signal before output
  env:a = expseg:a(0.1, 0.1 * dur, 1, dur * 0.8, 1, dur * 0.1, 0.1)

  outall aout * env * iscale  // output the signal
endin
</CsInstruments>
<CsScore>
//INSTR START DUR CUTOFF SCALE
i 1     0     10  6000   1
i 1     10    10  2000   1.045
i 1     20    10  300    1.78

e
</CsScore>
</CsoundSynthesizer>
