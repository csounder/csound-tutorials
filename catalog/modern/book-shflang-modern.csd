<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-shflang-modern.csd: Endless Flanger
// Michael Pocino. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab100@global:i = ftgen(100, 0, 128, 7, 0, 128, 1)
Tab101@global:i = ftgen(101, 0, 128, 8, 0, 64, 1, 64, 0)

// This instrument is an effect which is sort of a combination of Sheppard
// tones and flanging. My original thought was to create a flanger that
// sounds like it is always going in the same direction, instead of
// oscillating back and forth. It comes out sounding sort of like a chorus
// effect in most cases. Extreme values generate a weird pitch shifting
// effect.

// There are 10 delayed versions of a sound which are varied by a sawtooth
// function. There's a gaussian-like curve that emphasizes each one while it
// is near the middle, cutting off the transition at the end of the sweep.
// The rate of the sweeps of the even and odd ones can be set independently
// so they can be going in different directions or at different rates.

// Eventually I want to beef this up so you can control the width of the sweep,
// the speed they move, and their spacing relative to each other.

instr 1

  sweepe:i = 0.1   // rate of change of the even delays
  sweepo:i = -0.1  // rate of change of the odd delays

  ktime:i = 1 / kr

  sound:a = soundin("speech1.aiff")

  del1:a = oscili:a(0.05, sweepo, 100)
  del2:a = oscili:a(0.05, sweepe, 100, 0.1)
  del3:a = oscili:a(0.05, sweepo, 100, 0.2)
  del4:a = oscili:a(0.05, sweepe, 100, 0.3)
  del5:a = oscili:a(0.05, sweepo, 100, 0.4)
  del6:a = oscili:a(0.05, sweepe, 100, 0.5)
  del7:a = oscili:a(0.05, sweepo, 100, 0.6)
  del8:a = oscili:a(0.05, sweepe, 100, 0.7)
  del9:a = oscili:a(0.05, sweepo, 100, 0.8)
  del10:a = oscili:a(0.05, sweepe, 100, 0.9)

  spam:a delayr 0.05 + ktime
  adelay1:a = deltapi(del1 + ktime)
  delay2:a = deltapi(del2 + ktime)
  delay3:a = deltapi(del3 + ktime)
  delay4:a = deltapi(del4 + ktime)
  delay5:a = deltapi(del5 + ktime)
  adelay:a = deltap(0.025 + ktime)
  delay6:a = deltapi(del6 + ktime)
  delay7:a = deltapi(del7 + ktime)
  delay8:a = deltapi(del8 + ktime)
  delay9:a = deltapi(del9 + ktime)
  delay10:a = deltapi(del10 + ktime)
  delayw sound

  amp1:a = oscili:a(adelay1, sweepo, 101)
  amp2:a = oscili:a(delay2, sweepe, 101, 0.1)
  amp3:a = oscili:a(delay3, sweepo, 101, 0.2)
  amp4:a = oscili:a(delay4, sweepe, 101, 0.3)
  amp5:a = oscili:a(delay5, sweepo, 101, 0.4)
  amp6:a = oscili:a(delay6, sweepe, 101, 0.5)
  amp7:a = oscili:a(delay7, sweepo, 101, 0.6)
  amp8:a = oscili:a(delay8, sweepe, 101, 0.7)
  amp9:a = oscili:a(delay9, sweepo, 101, 0.8)
  amp10:a = oscili:a(delay10, sweepe, 101, 0.9)

  tot:a = (adelay + amp1 + amp2 + amp3 + amp4 + amp5 + amp6 + amp7 + amp8 + amp9 + amp10)

  outall tot

endin
</CsInstruments>
<CsScore>
i 1 0 16

e
</CsScore>
</CsoundSynthesizer>
