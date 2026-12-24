<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-modulr2-modern.csd: Modular Synthesizer, Second Patch
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // SINE
Tab2@global:i = ftgen(2, 0, 256, 7, -1, 128, -1, 0, 1, 128, 1)  // SQUARE
Tab3@global:i = ftgen(3, 0, 8192, 7, 1, 8192, -1)  // SAWTOOTH
Tab20@global:i = ftgen(20, 0, 1024, 7, 0, 128, 1, 256, .7, 384, .7, 128, .3, 128, 0)  // AMP
Tab21@global:i = ftgen(21, 0, 1024, -7, 420, 256, 90, 256, 140, 256, 40, 256, 420)  // FCO
Tab22@global:i = ftgen(22, 0, 1024, -7, 200, 1024, 100)  // REZ

// this instrument is an attempt at simulating a modular synthesizer.
// modules
// 1. simple trigger
// 2. keyboard trigger
// 5. envelope
// 6. table LFO
// 10. control adder
// 11. control multiplier
// 15. VCO
// 20. VCF
// 25. VCA
// 100. mixer
// 110. channel clear

zakinit 30, 30

// simple trigger
instr 1

  dur:i = p3                          // just send the duration out
  durch:i = p4                        // on the duration channel

  zkw dur, durch

endin

// keyboard trigger
instr 2

  dur:k init p3
  amp:k init p4
  fqc:k init cpspch(p5)
  durch:i = p6
  ampch:i = p7
  fqcch:i = p8

  zkw dur, durch                      // just send out triggers for duration
  zkw amp, ampch                      // amplitude
  zkw fqc, fqcch                      // and pitch as if someone had hit a keyboard

endin

// envelope
instr 5

  durch:i = p4
  amp:i = p5
  tab1:i = p6
  iout:i = p7

  dur:k = zkr(durch)
  env:k = oscil:k(amp, 1 / dur, tab1) // envelope for the duration on the channel

  zkw env, iout                       // write to output

endin

// table LFO
instr 6

  amp:i = p4
  fqc:i = p5
  tab1:i = p6
  offset:i = p7
  iout:i = p8

  koscil:k = oscil:k(amp, fqc, tab1)  // table oscillator
  kout:k = koscil + offset

  zkw kout, iout                      // send to output channel

endin

// control mixer
instr 10

  nch1:i = p4
  nch2:i = p5
  ioutch:i = p6

  in1:k = zkr(nch1)
  in2:k = zkr(nch2)
  zkw in1 + in2, ioutch

endin

// VCO
// allows for pulse width mod
// saw ramp transform and oscillator sync all though not quite the same type
// of oscillator sync as my matrix 6r.
instr 15

  fqch:i = p4                         // frequency channel
  isynch:i = p5                       // oscillator synch channel
  pwmch:i = p6                        // pulse width modulation channel
  tri:k init -1                       // initialize triangle wave generator
  kmax:k init 1                       // use a scale it to 1.
  pulse:k init 1                      // initialize the pulse
  ksynch:k init -1                    // initialize the synch value
  ioutch:i = p7                       // audio output channel
  syncout:i = p8                      // synch output channel (k)
  shape:i = p9                        // shape 0=triangular, 1=square
  pwdth:i = p10                       // initial pulse width -1 to 1
  fqcadj:i = p11                      // frequency multiplier
  kdx:k init -1                       // delta x

  oldsync:k = ksynch                  // save the old value
  fqc:k = zkr(fqch)                   // read new values for
  fqc = fqc * fqcadj
  ksynch = zkr(isynch)                // frequency, synch and pwm.
  pwmi:k = zkr(pwmch)

  pwm:k = pwmi + pwdth                // if this equals 1 or -1 it will crash

  fsr:k = 4 * fqc / kr                // calculate frequency/sample rate constant
  dx1:k = fsr / (1 + pwm)             // that allows for going from -1 to 1 in
  dx2:k = fsr / (1 - pwm)             // the right amount of time. likewise 1 to -1.
  new:k = tri + kdx                   // suggest the next value and check it below
  // to make sure it is ok.
  if (oldsync >= 0 || ksynch <= 0) goto next1 // if it is the end of a cycle
  kdx = -dx2                          // reset the oscillator
  pulse = kmax
  new = kmax
  goto next4

next1:
  if (new <= kmax) goto next3         // the new value is beyond the maximum
  new = kmax - dx2 * (dx1 - kmax + tri) / dx1 // so calculate the correct position.
  kdx = -dx2                          // and new slope, set pulse to the other
  pulse = kmax                        // extreme.
  goto next4

next3:
  if (new >= -kmax) goto next4        // same as above
  new = -kmax + dx1 * (dx2 - kmax - tri) / dx2
  kdx = dx1
  pulse = -kmax

next4:
  tri = new                           // the new value is now ok so update.

  aout:a = (shape=0 ? tri : pulse)    // output either pulse or triangle waveform

  zawm aout, ioutch
  zkw kdx, syncout

endin

// 4 pole low pass resonant filter
instr 20

  fcoch:i = p4                        // cut-off frequency
  rezch:i = p5                        // resonance
  rzmix:i = p6                        // resonance mix
  zin:i = p7                          // input channel
  zout:i = p8                         // output channel
  cut:i = 0.0000001

  fco:k = zkr(fcoch)                  // cut-off frequency envelope from channel
  fcort:k = sqrt(fco)                 // needed for the filter
  rezo:k = zkr(rezch)                 // resonance envelope from channel
  rez:k = rezo * fco / 500            // add more resonance at high fco
  dclick:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0) // declick

  axn:a = zar(zin)                    // read input channel

  ka1:k = 1000 / rez / fco - 1        // compute filter coeff. A1
  ka2:k = 100000 / fco / fco          // compute filter coeff. A2
  kb:k = 1 + ka1 + ka2                // compute filter coeff. b
  ay1:a = nlfilt(axn / kb, (ka1 + 2 * ka2) / kb, -ka2 / kb, 0, 0, 1) // use the non-linear filter
  ay:a = nlfilt(ay1 / kb, (ka1 + 2 * ka2) / kb, -ka2 / kb, 0, 0, 1) // as an ordinary filter.

  a1lp:k = 1000 / fco - 1             // resonance of 1 is a low pass filter
  a2lp:k = 100000 / fco / fco
  blp:k = 1 + a1lp + a2lp
  y1lp:a = nlfilt(axn / blp, (a1lp + 2 * a2lp) / blp, -a2lp / blp, 0, 0, 1) // low-pass filter
  ylp:a = nlfilt(y1lp / blp, (a1lp + 2 * a2lp) / blp, -a2lp / blp, 0, 0, 1)

  yrez:a = ay - ylp                   // extract the resonance part.
  yrz:a = yrez / fco / (1 + cut * fco * fco * fco) // use lower amplitudes at higher fco
  // ayrz     =         ayrez/kfco                                   ; USE LOWER AMPLITUDES AT HIGHER FCO

  ay2:a = ylp * 6 * (1 - rzmix) + yrz * 300 * rzmix // scale the low pass and resonance separately

  zaw ay2 * dclick, zout              // write to the output channel

endin

// contolled amplifier
instr 25

  maxch:i = p4
  gainch:i = p5
  chin:i = p6
  ioutch:i = p7

  kmax:k = zkr(maxch)
  kgain:k = zkr(gainch)
  sig:a = zar(chin)

  aout:a = kmax * kgain * sig         // use the envelope to control the gain.

  zaw aout, ioutch

endin

// mixer section
instr 100

  sig1:a = zar(p4)                    // read input channel 1
  gl1:i = p5 * p6                     // left gain
  gr1:i = p5 * (1 - p6)               // right gain

  sig2:a = zar(p7)                    // read input channel 2
  gl2:i = p8 * p9                     // left gain
  gr2:i = p8 * (1 - p9)               // right gain

  dclick:k = linseg:k(0, 0.001, 1, p3 - 0.002, 1, 0.001, 0) // declick

  sigl:a = sig1 * gl1 + sig2 * gl2    // scale and sum
  sigr:a = sig1 * gr1 + sig2 * gr2

  outs dclick * sigl, dclick * sigr   // output stereo pair

endin

// clear audio
instr 110

  zacl 0, 30                          // clear audio channels 0 to 30

endin
</CsInstruments>
<CsScore>
// MODULAR SYNTHESIZER
// WAVEFORMS

// SIMPLE TRIGGER FOR VCF ENVELOPES
//  STA DUR DURCH
i 1 0.0 1.6 9

// KEYBOARD TRIGGERS
//  STA DUR AMP   PCH   DURCH AMPCH  PCHCH
// i2  0.0  0.2  9000   7.00  1  2    3
// i2  +  0.2  8000   7.00  1  2    3
// i2  .  0.2  6000   7.07  1  2    3
// i2  .  0.2  6000   7.00  1  2    3
// i2  .  0.4  8000   7.06  1  2    3
// i2  .  0.2  8000   7.00  1  2    3
// i2  .  0.2  9000   7.09  1  2    3
// i2  .  0.2  8000   7.09  1  2    3
// i2  .  0.2  9000   7.00  1  2    3
// i2  .  0.2  8000   7.00  1  2    3
// i2  .  0.4  6000   7.07  1  2    3
// i2  .  0.2  8000   7.05  1  2    3
// i2  .  0.2  9000   7.09  1  2    3
//i2 .   0.2 9000 7.09 1 2 3
i 2  0.0 1.6 .275 7.00 1 2 3
i 2  +   1.6 .244 7.00 1 2 3

// F22 0 1024 -7 100 512 130   256  80   256  40      ; rez

// ENVELOPE
//  STA DUR DURCH AMP TABLE OUTKCH
i 5 0.0 1.6 1     1   20    4  // AMP
i 5 0.0 1.6 9     1   21    5  // FCO
i 5 0.0 1.6 9     1   22    6  // REZ

// LFO
//  STA DUR AMP FQC TABLE OFFSET OUTCH
i 6 0   1.6 .8  .5  1     0      11
i 6 0   1.6 50  4   3     0      12

// CONTROL MIXER
//   STA DUR INCH1 INCH2 OUTCH
i 10 0   3.2 12    5     13

// VCO
//INS STA DUR FQCCH SYNCIN PWMCH AUDIOOUT SYNCOUT SHAPE PWIDTH FQCADJ
i 15  0.0 1.6 3     0      11    2        8       1     0      1
i 15  1.6 1.6 3     0      0     1        7       0     0      .7
i 15  1.6 1.6 3     7      0     2        8       0     .9     1

// VCF
//   STA DUR FREQCH REZCH RZMIX INACH OUTACH
i 20 0   3.2 13     6     .5    2     3

// CONTROLLED AMPLIFIER
//   STA DUR MAXCH CONTCH INCH OUTCH
i 25 0   3.2 2     4      3    4

// FINAL MIXER
//    STA DUR CH1 GAIN PAN CH2 GAIN PAN
i 100 0   3.2 4   1    .5  4   0    0

// CLEAR AUDIO
i 110 0 3.2
</CsScore>
</CsoundSynthesizer>
