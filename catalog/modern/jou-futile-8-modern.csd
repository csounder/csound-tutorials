<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-futile-8-modern.csd: Futile Movement: Endless Accelerando
// Iain McCurdy. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gAmpFn@global:i = ftgen(0, 0, 1024, 7, 0, 512, 1, 512, 0) // triangle

opcode EndlessSpeedChange, 0, kkkkkiip
  InsNum:k, Dur:k, Phase:k, Centre:k, Mult:k, AmpFn:i, Layers:i, iCount:i xin
  LPhs:k = wrap:k(Phase + ((iCount - 1) / Layers), 0, 1) // local phase
  Amp:k = tablei:k(LPhs, AmpFn, 1)               // read amplitude value from envelope
  Rate:k = scale(LPhs, Layers / 2, -Layers / 2)  // rate function (in octaves)
  Rate = Centre * (Mult^Rate)                    // rate (hz)
  Trig:k = metro(Rate)                           // trigger for this layer

  if Dur <= 0 then                               // event duration control if negative value
  Dur2:k = limit:k(abs(Dur), 0.1, 1 / Rate)      // limit to time gap (1/kRate)
  else
  Dur2 = Dur                                     // otherwise just use duration
  endif

  schedkwhen Trig, 0, 0, InsNum, 0, Dur2, Amp, iCount
  if iCount < Layers then                        // call next layer if required
  EndlessSpeedChange InsNum, Dur, Phase, Centre, Mult, AmpFn, Layers, iCount + 1
  endif
endop

instr 1                                          // define texture values and call UDO
  Amp:k = 0.2
  InsNum:k init 3                                // sound producing instrument that will be called by events
  Dur:k init -1.3                                // negative duration activates duration truncation mechanism for polyphony control
  Layers:i = 4                                   // number of layers
  Mult:k init 2                                  // rate multiplier
  Centre:k init 4                                // centre frequency (rate)
  Phase:k = phasor:k(-0.1)                       // phase position through entire pattern
  EndlessSpeedChange InsNum, Dur, Phase, Centre, Mult, gAmpFn, Layers
endin

instr 3                                          // sound producing instrument
  Layer:i = p5
  Note:i = 48 + (Layer * 5)
  Dur:i = 0.9 * (1 + (((64 - Note) / 127) * 3))
  Vel:i = p4^3
  Env1:a = expsegr:a(1, Dur, 0.0001, 0.01, 0.0001)
  Env2:a = expsegr:a(1, 0.2 * Dur, 0.0001, 0.01, 0.0001)
  Env3:a = expsegr:a(1, 0.02 * Dur, 0.0001, 0.01, 0.0001)
  Part1:a = oscili:a((Env1 - 0.0001) * 1, cpsmidinn(Note))
  Part2:a = oscili:a((Env2 - 0.0001) * Vel, cpsmidinn(Note) * 3.37)
  Mod:a = oscili:a(Env3, cpsmidinn(Note) * 2.77)
  Mix:a = sum:a((Part1 + Part2) * Vel * 0.3 * (1 - (Mod * Vel)))
  outall Mix
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
