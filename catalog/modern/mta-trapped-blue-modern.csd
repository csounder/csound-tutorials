<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-trapped-blue-modern.csd: Trapped, Now with Knobs: Blue
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gMasterLvl@global:k init 0.7  // Level, 0 to 1
gDur@global:k init 3          // Length of the gesture in seconds, 2 to 9
gAmp@global:k init 0.5        // Synth level, 0 to 1
gRndNote@global:k init 0      // Random step in semitones, -4 to 4
gShakeRate@global:k init 6    // Speed of the shake, 0 to 15
gNumHarmonics@global:k init 10 // Harmonics, 5 to 15
gSweepRate@global:k init 0.3  // Length of the sweep, 0.015 to 0.75
gRvbSend@global:k init 0.15   // Reverb: Send, 0 to 1
gRvbPan@global:k init 0.9     // Reverb: Speed of the panning, 0.001 to 9
gMacro1@global:k init 1       // Ratio, 0.5 to 2

grvb@global:a init 0

gSine@global:i = ftgen(1, 0, 8192, 10, 1)
gFun15@global:i = ftgen(15, 0, 8192, 9, 1, 1, 90)

instr 1                       // p4 = MIDI key, p5 = velocity

  Dur:i = i(gDur)
  Amp:i = i(gAmp) * p5 / 100

  Note:i = p4 + rnd(i(gRndNote))

  ShakeRate:k = gShakeRate

  NumHarmonics:i = i(gNumHarmonics)

  SweepRate:i = i(gSweepRate)

  k1:k = randi:k(1, 30)
  k2:k = linseg:k(0, Dur * 0.5, 1, Dur * 0.5, 0)
  k3:k = linseg:k(0.005, Dur * 0.71, 0.015, Dur * 0.29, 0.01)
  k4:k = oscil:k(k2, ShakeRate, 1, 0.2)
  k5:k = k4 + 2
  cut:i = 5000
  sweep:k = linseg:k(NumHarmonics, Dur * SweepRate, 1, Dur * (Dur - (Dur * SweepRate)), 1)

  env:k = expseg:k(0.001, Dur * 0.01, Amp, Dur * 0.99, 0.001)
  Sig:a = gbuzz(env, (cpsmidinn(Note) * gMacro1) + k3, k5, sweep, k1, 15)
  gate:k = transeg:k(1, Dur, 0, 0)
  mix:a = Sig * gate

  outs Sig * gMasterLvl, Sig * gMasterLvl

  grvb = grvb + (mix * gRvbSend)

endin

instr 90
  denorm grvb
  k1:k = oscil:k(0.5, gRvbPan, 1)
  k2:k = 0.5 + k1
  k3:k = 1 - k2
  sig:a = reverb(grvb, 3.1)
  outs (sig * k2) * gMasterLvl, ((sig * k3) * (-1)) * gMasterLvl
  grvb = 0
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0    5    60 100
i 1  3.5  5    67 100
i 1  7    5    58 100
i 1  10.5 5    65 100
i 90 0    19.5
e
</CsScore>
</CsoundSynthesizer>
