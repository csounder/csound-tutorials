<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-small-motor-modern.csd: Small Electric Motor
// Rory Walsh. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, -16, 0, 2048, -6, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1)

// Initialize the global variables.

// Rory Walsh - 2017
// Based on "Practical 21: Motors" from Andy Farnell's Designing Sound
// I took some liberty in the parts I didn't quite understand, so it
// may not sound as good as Andy's..

instr PLAYsOUND
  setksmps 1

  RotorOut:a, StatorOut:a, BrushOut:a init 0

  BrushAmp:k init 0.46               // brushAmp, 0 to 1
  RotorAmp:k init 0.64               // rotorAmp, 0 to 1
  TopRPM:k = 820                     // topRPM, 0 to 5000
  TopRPM = portk(TopRPM, 0.1)        // smoothes RPM slider movement

  // creates a logarithmic curve for the attack
  Index:k = linseg:k(0, 0.9, 1)
  RevEnv:k = logcurve(Index, 2)
  // creates a linear fade when the power is killed
  if release() == 1 then
  RevEnv = linsegr:k(1, 7 * 0.85, 0.2, 7 * 0.15, 0, 7 * 0.15, 0.001)
  endif

  // creates the engine
  aDrivePhasor:a = phasor:a(2 + RevEnv * TopRPM + jspline:a(10 * RevEnv, 1, 3))
  DrivePhasorMod:a = aDrivePhasor * aDrivePhasor
  DrivePhasorMod = DrivePhasorMod * DrivePhasorMod
  RotorOut = ((RotorOut + 0.2) * DrivePhasorMod) * (RotorAmp) * 1.1

  // noise source for brushes
  aNoise:a = randi:a(1, sr / 2)
  Brush:a = butterbp(aNoise, 4000, 4000)
  BrushPhasor:a = phasor:a((TopRPM + jspline:a(10, 1, 3) * 820))
  BrushPhasor = BrushPhasor * BrushPhasor
  BrushPhasor = BrushPhasor * BrushPhasor
  BrushOut = Brush * BrushPhasor * BrushAmp * RevEnv

  // stator noise, dropped wrap~ and cos~
  StatorOut = oscili:a(RevEnv, RevEnv * TopRPM * 4, 2, 0.5)
  StatorOut = (StatorOut * StatorOut) + 1
  StatorOut = 1 - ((StatorOut + 1) - 0.5)
  StatorOut = StatorOut * 0.2 * 0.6

  // plastic casing. AF used an FM technique to create this
  // type of resonance. I've used a simple additive synthesis model.
  kDrivePhasor:k = downsamp(aDrivePhasor)
  Buzz1:a = vco2(kDrivePhasor * 0.1 / 10, 178)
  Buzz2:a = vco2(kDrivePhasor * 0.1 / 10, 178 + 0.2)
  aOut:a = (Buzz1 + Buzz2) * RevEnv  // butterhp (aBuzz1+aBuzz2)/2, 180

  Mix:a = ((aOut + StatorOut + BrushOut + RotorOut) / 4) * RevEnv
  outs Mix * 5.7, Mix * 5.7

  // create unique file name for recorded

endin
</CsInstruments>
<CsScore>
i "PLAYsOUND" 0 6
i "PLAYsOUND" 8 3
e 14
</CsScore>
</CsoundSynthesizer>
