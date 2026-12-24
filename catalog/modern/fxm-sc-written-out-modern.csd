<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-sc-written-out-modern.csd: Reverbsc, Written Out
// Sean Costello. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode SCReverb, aa, aakkjpo

  setksmps 1
  inL:a, inR:a, FeedBack:k, LPFreq:k, SRate:i, PitchMod:i, Skip:i xin
  SRate:i = (SRate <= 0 ? 1 : (sr / SRate))

  if (Skip != 0) igoto SkipInit

  filt1:a init 0
  filt2:a init 0
  filt3:a init 0
  filt4:a init 0
  filt5:a init 0
  filt6:a init 0
  filt7:a init 0
  filt8:a init 0

  // Delay times chosen to be prime numbers.
  // Works with sr=44100 ONLY. If you wish to
  // use a different delay time, find some new
  // prime numbers that will give roughly the
  // same delay times for the new sampling rate.
  // Or adjust to taste.

  idel1:i = 2473.000 / (SRate * 44100)
  idel2:i = 2767.000 / (SRate * 44100)
  idel3:i = 3217.000 / (SRate * 44100)
  idel4:i = 3557.000 / (SRate * 44100)
  idel5:i = 3907.000 / (SRate * 44100)
  idel6:i = 4127.000 / (SRate * 44100)
  idel7:i = 2143.000 / (SRate * 44100)
  idel8:i = 1933.000 / (SRate * 44100)

  // kFeedBack:
  // gain of reverb. Adjust empirically
  // for desired reverb time. .6 gives
  // a good small "live" room sound, .8
  // a small hall, .9 a large hall,
  // .99 an enormous stone cavern.

  // iPitchMod:
  // amount of random pitch modulation
  // for the delay lines. 1 is the "normal"
  // amount, but this may be too high for
  // held pitches such as piano tones.
  // Adjust to taste.

  // kLPFreq:
  // Cutoff frequency of lowpass filters
  // in feedback loops of delay lines,
  // in Hz. Lower cutoff frequencies results
  // in a sound with more high-frequency
  // damping.

  // k1-k8 are used to add random pitch modulation to the
  // delay lines. Helps eliminate metallic overtones
  // in the reverb sound.

  PitchMod:i = PitchMod / SRate

  k1:k = randi:k(0.0010 * PitchMod, 3.100 * SRate, 0.06)
  k2:k = randi:k(0.0011 * PitchMod, 3.500 * SRate, 0.90)
  k3:k = randi:k(0.0017 * PitchMod, 1.110 * SRate, 0.70)
  k4:k = randi:k(0.0006 * PitchMod, 3.973 * SRate, 0.30)
  k5:k = randi:k(0.0010 * PitchMod, 2.341 * SRate, 0.63)
  k6:k = randi:k(0.0011 * PitchMod, 1.897 * SRate, 0.70)
  k7:k = randi:k(0.0017 * PitchMod, 0.891 * SRate, 0.90)
  k8:k = randi:k(0.0006 * PitchMod, 3.221 * SRate, 0.44)

  // apj is used to calculate "resultant junction pressure" for
  // the scattering junction of 8 lossless waveguides
  // of equal characteristic impedance. If you wish to
  // add more delay lines, simply add them to the following
  // equation, and replace the .25 by 2/N, where N is the
  // number of delay lines.

  apj:a = 0.25 * (filt1 + filt2 + filt3 + filt4 + filt5 + filt6 + filt7 + filt8)

  dum1:a delayr 1
  adel1:a = deltap3(idel1 + k1)
  delayw inL + apj - filt1

  dum2:a delayr 1
  adel2:a = deltap3(idel2 + k2)
  delayw inR + apj - filt2

  dum3:a delayr 1
  adel3:a = deltap3(idel3 + k3)
  delayw inL + apj - filt3

  dum4:a delayr 1
  adel4:a = deltap3(idel4 + k4)
  delayw inR + apj - filt4

  dum5:a delayr 1
  adel5:a = deltap3(idel5 + k5)
  delayw inL + apj - filt5

  dum6:a delayr 1
  adel6:a = deltap3(idel6 + k6)
  delayw inR + apj - filt6

  dum7:a delayr 1
  adel7:a = deltap3(idel7 + k7)
  delayw inL + apj - filt7

  dum8:a delayr 1
  adel8:a = deltap3(idel8 + k8)
  delayw inR + apj - filt8

  // 1st order lowpass filters in feedback
  // loops of delay lines.

  cut:k = LPFreq * SRate

  filt1 = tone(adel1 * FeedBack, cut)
  filt2 = tone(adel2 * FeedBack, cut)
  filt3 = tone(adel3 * FeedBack, cut)
  filt4 = tone(adel4 * FeedBack, cut)
  filt5 = tone(adel5 * FeedBack, cut)
  filt6 = tone(adel6 * FeedBack, cut)
  filt7 = tone(adel7 * FeedBack, cut)
  filt8 = tone(adel8 * FeedBack, cut)

  // The outputs of the delay lines are summed
  // and sent to the stereo outputs. This could
  // easily be modified for a 4 or 8-channel
  // sound system.

  outL:a = 0.35 * (filt1 + filt3 + filt5 + filt7)
  outR:a = 0.35 * (filt2 + filt4 + filt6 + filt8)

SkipInit:
  xout outL, outR

endop

instr 1  // Costello Reverb

  a1:a = vco2(0.75, 440, 10)
  frq:k = port(100, 0.008, 20000)
  a1 = butterlp(a1, frq)
  a2:a = linseg:a(0, 0.003, 1, 0.01, 0.7, 0.005, 0, 1, 0)
  a1 = a1 * a2
  aL:a, aR:a SCReverb a1, a1, 0.92, 7500, sr / 1.5, 0.5, 0
  outs a1 + aL, a1 + aR

endin
</CsInstruments>
<CsScore>
i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
