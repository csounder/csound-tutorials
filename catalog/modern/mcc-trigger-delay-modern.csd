<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-trigger-delay-modern.csd: Each Attack Gets a New Echo
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Iain McCurdy (2012)

instr 1
  threshold:k init 0.1               // Threshold, 0 to 1
  dly1:k init 0.001                  // Delay 1, 0.0001 to 2
  dly2:k init 0.1                    // Delay 2, 0.0001 to 2
  fback1:k init 0.5                  // Feedback 1, 0 to 1.2
  fback2:k init 0.9                  // Feedback 2, 0 to 1.2
  width:k init 1                     // Width, 0 to 1
  mix:k init 0.5                     // Mix, 0 to 1
  level:k init 1                     // Level, 0 to 1
  porttime:k init 0                  // Portamento, 0 to 5
  kcf:k = 5000                       // Cutoff, 50 to 10000
  kbw:k = 4000                       // Bandwidth, 600 to 22050
  inL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  inR:a = inL

  krms:k = rms((inL + inR) * 0.5)

  trig:k = trigger(krms, threshold, 0)

  dly:k = trandom(trig, 0, 1)
  dly = expcurve(dly, 8)
  MinDly:k = min:k(dly1, dly2)
  dly = (dly * abs(dly2 - dly1)) + MinDly

  ramp:k = linseg:k(0, 0.001, 1)

  kcf = portk(kcf, ramp * 0.05)
  kbw = portk(kbw, ramp * 0.05)

  dly = portk(dly, porttime * ramp)
  time:a = interp(dly)

  fback:k = trandom(trig, fback1, fback2)

  // offset delay (no feedback)
  buf:a delayr 5
  first:a = deltap3(time)
  first = butbp(first, kcf, kbw)
  delayw inL

  // left channel delay (note that 'atime' is doubled)
  buf delayr 10
  tapL:a = deltap3(time * 2)
  tapL = clip(tapL, 0, 0.9)
  tapL = butbp(tapL, kcf, kbw)
  delayw first + (tapL * fback)

  // right channel delay (note that 'atime' is doubled)
  buf delayr 10
  tapR:a = deltap3(time * 2)
  tapR = clip(tapR, 0, 0.9)
  tapR = butbp(tapR, kcf, kbw)
  delayw inR + (tapR * fback)

  // create width control. note that if width is zero the result is the same as 'simple' mode
  tapL = first + tapL + (tapR * (1 - width))
  tapR = tapR + (tapL * (1 - width))

  mixL:a = ntrpol:a(inL, tapL, mix)  // create a dry/wet mix between the dry and the effect signal
  mixR:a = ntrpol:a(inR, tapR, mix)  // create a dry/wet mix between the dry and the effect signal
  outs mixL * level, mixR * level
endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
