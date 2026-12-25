<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-moog-math-2-modern.csd: The Moog Filter on a Sawtooth
// Josep M. Comajuncosas. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)
Tab20@global:i = ftgen(20, 0, 8193, -25, 0, 4, 8192, 1)
Tab21@global:i = ftgen(21, 0, 8193, -27, 0, -1, 2048, -.22, 4096, .4, 6144, .83, 7168, .92, 8192, 1)

// orchestra

instr 1
  setksmps 1
  // bandlimited sawtooth generator

  bound:i = sr / 2
  freq:k = 100

  pulse1:a = buzz(1, freq, bound / freq, 1)
  sawdc:a = filter2:a(pulse1, 1, 1, 1, -0.99)  // leaky integrator
  saw:a = sawdc - 0.5

  // resonant filter (4-pole LPF)

  // you can replace this filter with any other you like

  ax:a = saw

  // cutoff and resonance envelopes
  // quick test curves
  res:k init p4
  fco:k = expseg:k(p6, p3 / 2, p5, p3 / 2, p6)

  ay1:a init 0
  ay2:a init 0
  ay3:a init 0
  ay4:a init 0

  fcon:k = fco / (sr / 2)                      // use freq normalized DC to nyquist
  kp:k = tablei:k(fcon, 21, 1)                 // (approximated) tuning table
  kscale:k = tablei:k((kp + 1) / 2, 20, 1)     // adjust feedback (approximation)
  kk:k = res * kscale

  // inverted feedback for corner peaking
  ax = ax - kk * ay4

  // 4 cascaded onepole filters (bilinear transform)
  ax1:a = delay1(ax)
  ay1 = ax * (kp + 1) / 2 + ax1 * (kp + 1) / 2 - kp * ay1

  y11:a = delay1(ay1)
  ay2 = ay1 * (kp + 1) / 2 + y11 * (kp + 1) / 2 - kp * ay2

  y21:a = delay1(ay2)
  ay3 = ay2 * (kp + 1) / 2 + y21 * (kp + 1) / 2 - kp * ay3

  y31:a = delay1(ay3)
  ay4 = ay3 * (kp + 1) / 2 + y31 * (kp + 1) / 2 - kp * ay4

  // clipper/distorter via waveshaping
  // to allow autooscillation without overdriving
  // certainly more efficient with table look-up,
  // but it didnt work. any idea?
  ay4 = ay4 - ay4 * ay4 * ay4 / 6              // kind of bandlimited sigmoid

  // filter output
  // envelope
  env:k = linen:k(1, 0.1, p3, 0.1)
  outall ay4 * 0.61 * env
endin
</CsInstruments>
<CsScore>
// SCORE

// a sine wave

// feedback adjusting curve

// tuning curve

// resonance max fco initial & final fco
i 1 0  1 .1  1000  200
i 1 1  5 .8  5000  500
i 1 6  5 .5  10000 50
i 1 11 5 .99 8000  20
e
</CsScore>
</CsoundSynthesizer>
