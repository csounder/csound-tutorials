<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-analog2-modern.csd: Pulse Wave Built from Eight Sines
// Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, -9, .5, 1.0, 0)

// implements pulse wave with varying duty cycle
// use higher k rates for faster transition speeds
// function 1 is sine
// function 2 is raised cosine
// freq amp speed minduty harmonic-stretchfactor

// note use of low k-rate

instr 1
  ipi:i = 3.141593
  stretch:i = p8
  if1:i = p4
  if2:i = if1 * 2.*stretch
  if3:i = if1 * 3.*stretch
  if4:i = if1 * 4.*stretch
  if5:i = if1 * 5.*stretch
  if6:i = if1 * 6.*stretch
  if7:i = if1 * 7.*stretch
  if8:i = if1 * 8.*stretch
  numharms:i = 8
  igain:i = p5 * (1 / numharms)
  ia1:i = igain
  ia2:i = ia1 / 2.
  ia3:i = ia1 / 3.
  ia4:i = ia1 / 4.
  ia5:i = ia1 / 5.
  ia6:i = ia1 / 6.
  ia7:i = ia1 / 7.
  ia8:i = ia1 / 8.

  dutyspeed:i = p6
  minduty:i = p7
  maxduty:i = 0.9999
  dutyamp:i = maxduty - minduty
  // parameterize envelope here if desired
  atk:i = 0.1
  idk:i = 0.2
  sust:i = p3 - (atk + idk)
  env:k = linseg:k(0, atk, igain, sust, igain, idk, 0)
  duty:k = oscil:k(dutyamp, dutyspeed, 2)
  duty = (duty + minduty) * dutyspeed
  amp1:k = sin(duty * ipi)

  amp2:k = sin(2 * duty * ipi)

  amp3:k = sin(3 * duty * ipi)

  amp4:k = sin(4 * duty * ipi)

  amp5:k = sin(5 * duty * ipi)

  amp6:k = sin(6 * duty * ipi)

  amp7:k = sin(7 * duty * ipi)

  amp8:k = sin(8 * duty * ipi)

  sig1:a = oscil:a(amp1, if1, 1)
  sig2:a = oscil:a(amp2, if2, 1)
  sig3:a = oscil:a(amp3, if3, 1)
  sig4:a = oscil:a(amp4, if4, 1)
  sig5:a = oscil:a(amp5, if5, 1)
  sig6:a = oscil:a(amp6, if6, 1)
  sig7:a = oscil:a(amp7, if7, 1)
  sig8:a = oscil:a(amp8, if8, 1)
  asum:a = sig1 + sig2 + sig3 + sig4 + sig5 + sig6 + sig7 + sig8
  outall asum * env

endin
</CsInstruments>
<CsScore>
// sever briskly

// freq amp speed minpulse harmonic-stretchfactor
i 1 0   2.7 83      .6 .3   .3  1.
i 1 1.5 2.7 57.241  .6 .7   .23 1.01
i 1 3   3.1 101.666 .6 .117 .23 1.1
i 1 4   7   27.5    .6 1.8  1.1 1.05
</CsScore>
</CsoundSynthesizer>
