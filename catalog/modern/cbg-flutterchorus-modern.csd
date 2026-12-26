<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-flutterchorus-modern.csd: Flutter Chorus
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode FlutterChorus(aIn:a, DelTim:a, AmpMod:a, Feedback:k, Damping:k, DryWetMix:k, MaxDel:i):a
  // delay buffer
  Ignore:a delayr MaxDel
  Tap:a = deltapi(DelTim)
  Tap *= AmpMod
  Tap = tone(Tap, Damping)
  delayw aIn + (Tap * Feedback)
  Mix:a = ntrpol:a(aIn, Tap, DryWetMix)
  xout Mix
endop

instr 1

  InL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  InR:a = InL

  Cycles:k init 1             // Cycles, 1 to 32
  PitchModDepth:k init 0.002  // Pitch modulation depth, 0 to 0.1
  AmpModDepth:k init 0        // Amplitude modulation depth, 0 to 12
  kDelTime:k = 0.4            // Delay time, 0.01 to 4
  Feedback:k init 0.9         // Feedback, 0 to 0.98
  Damping:k init 20000        // Damping, 1000 to 20000
  InputGain:k init 0.5        // Input gain, 0 to 1
  DryWetMix:k init 0.5        // Dry/wet, 0 to 1
  PitchShape:k init 1         // Pitch shape, 1 to 4: Sine | Tri. | Exp | Log
  PhaseOS:k init 0.5          // Phase offset, 0 to 0.5

  PortTime:k = linseg:k(0, 0.01, 0.1)
  kDelTime = portk(kDelTime, PortTime)
  aDelTime:a = interp(kDelTime)

  InL *= a(InputGain)
  InR *= a(InputGain)

  iSin:i = ftgen(1, 0, 4096, 10, 1)
  Tri:i = ftgen(2, 0, 4096, -7, -1, 2048, 1, 2048, -1)
  iExp:i = ftgen(3, 0, 4096, 9, 0.5, 1, 0)
  iLog:i = ftgen(4, 0, 4096, 9, 0.5, 1, 180)

  Freq:k = 1 / kDelTime
  Tri = ftgen(0, 0, 1024, 7, 0, 512, 1, 512, 0)
  kPhs:k = oscil:k(1, Freq, Tri)
  Col:k = kPhs * 255

  if changed:k(PitchShape, PhaseOS) == 1 then
  reinit RESTART_LFO1
  endif
RESTART_LFO1:

  TimeMod:a = oscili:a((PitchModDepth * kDelTime) / Cycles, Cycles / kDelTime, i(PitchShape), i(PhaseOS) * 0)

  AmpDep:i = 0
  AmpMod:a = oscili:a(AmpModDepth / 2, Cycles / kDelTime, Tri, i(PhaseOS) * 0)
  AmpMod -= AmpModDepth / 2

  rireturn

  MaxDel:i = 5
  AmpMod = ampdbfs(AmpMod)
  aOut:a = FlutterChorus(InL, aDelTime + TimeMod, AmpMod, Feedback, Damping, DryWetMix, MaxDel)
  outch 1, aOut
  Freq = 1 / kDelTime
  Tri = ftgen(0, 0, 1024, 7, 0, 512, 1, 512, 0)
  kPhs = oscil:k(1, Freq, Tri)
  Col = kPhs * 255

  if changed:k(PitchShape, PhaseOS) == 1 then
  reinit RESTART_LFO2
  endif
RESTART_LFO2:

  TimeMod = oscili:a((PitchModDepth * kDelTime) / Cycles, Cycles / kDelTime, i(PitchShape), i(PhaseOS) * 1)

  AmpDep = 0
  AmpMod = oscili:a(AmpModDepth / 2, Cycles / kDelTime, Tri, i(PhaseOS) * 1)
  AmpMod -= AmpModDepth / 2

  rireturn

  MaxDel = 5
  AmpMod = ampdbfs(AmpMod)
  aOut = FlutterChorus(InL, aDelTime + TimeMod, AmpMod, Feedback, Damping, DryWetMix, MaxDel)
  outch 2, aOut

endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
