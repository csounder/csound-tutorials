<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-feedback-pm-2-modern.csd: From Square to Saw
// Steven Yi. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // Sine wave for table 1

// ; feedback PM - feedback moves towards saw
instr PMFBSaw
  setksmps 1
  freq:i = p4
  amp:i = p5

  kfb:k = linseg(0, p3 * 0.5, 0.3, p3 * 0.5, 0)

  aphs:a = phasor(freq)

  // init for feedback
  car:a init 0
  car = tablei(aphs + (car * kfb), 1, 1, 0, 1)
  car *= linen:a(1, 0.1, p3, 0.1) * amp

  outs car, car
endin

// ; feedback PM - feedback moves towards square
instr PMFBSquare
  setksmps 1
  freq:i = p4
  amp:i = p5

  kfb:k = linseg(0, p3 * 0.5, 0.3, p3 * 0.5, 0)

  aphs:a = phasor(freq)

  // init for feedback
  car:a init 0
  car = tablei(aphs + (car * car * kfb), 1, 1, 0, 1)
  car *= linen:a(1, 0.1, p3, 0.1) * amp

  outs car, car
endin

// ; feedback PM - feedback moves from square to saw
// ; Based on Iain McCurdy's comments on Csound User List
instr PMFBSquareSaw
  setksmps 1
  freq:i = p4
  amp:i = p5

  kfb:k = 0.25
  // ;kfb = linseg(0, p3 * .5, 0.5, p3 * .5, 0)
  waveshape:k = linseg(0, p3 * 0.5, 1, p3 * 0.5, 0)  // range 0-1 for saw->square
  waveshape *= waveshape                             // adjust curve
  waveshape = 3.1415927 * (waveshape + 1)            // adjust from PI->2PI
  waveshape = (cos(waveshape) * 0.5) + 0.5           // adjust to 0-1

  aphs:a = phasor(freq)

  // init for feedback
  car:a init 0
  car = tablei(aphs + (ntrpol(car, a(1), waveshape) * car * kfb), 1, 1, 0, 1)
  car *= linen:a(1, 0.1, p3, 0.1) * amp

  outs car, car
endin
</CsInstruments>
<CsScore>
i "PMFBSaw"       0  8 440 0.5
i "PMFBSquare"    9  8 440 0.5
i "PMFBSquareSaw" 18 8 440 0.5
</CsScore>
</CsoundSynthesizer>
