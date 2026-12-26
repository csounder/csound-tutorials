<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-honk-modern.csd: Honk
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// 0dbfs = 1

gsendL@global:a, gsendR@global:a init 0

// mapping to scale amplitudes according to bow pressure (higher bow pressures demand amplitude attenuations)
gPresScale@global:i = ftgen(0, 0, 128 * 4, 16, 1, 78 * 4, 0, 1, 50 * 4, -1, 0.01)

// udo to contain explosions in amplitude
opcode AmpLimit(sig:a, imax:i, att:i, rel:i):a
  krms:k init 0
  GainCtrl:k init 1
  if krms > imax then
  GainCtrl = limit:k(GainCtrl - att, 0, 1)
  else
  GainCtrl = limit:k(GainCtrl + rel, 0, 1)
  endif
  sig = sig * GainCtrl
  krms = rms(sig)
  xout sig
endop

instr 1                                  // wgbowedbar instrument
  porttime:k = linseg:k(0, 0.001, 0.05)  // portamento time used to smooth value changes from widgets

  gamp@global:k = 0.85                   // Input: Amplitude, 0 to 1
  gvel@global:k init 0.66                // Input: Velocity, 0 to 1

  // bow position
  gpos@global:k init 0.7                 // Bowing position: Manual, 0 to 1
  pos:k = portk(gpos, porttime)
  gPosModDep@global:k init 0.25          // Bowing position: Depth, 0 to 0.5
  gPosModRte@global:k init 3             // Bowing position: Rate, 0.01 to 50
  if gPosModDep > 0 then                 // if modulation depth greater than zero...
  PosMod:k = rspline:k(-gPosModDep, gPosModDep, gPosModRte * 0.5, gPosModRte)
  pos = limit:k(pos + PosMod, 0, 1)
  endif

  // bow pressure
  gbowpres@global:k init 0.45            // Bowing pressure: Manual, 0 to 1
  bowpres:k = portk(gbowpres, porttime)
  gBowPresDep@global:k init 0.25         // Bowing pressure: Depth, 0 to 0.5
  gBowPresRte@global:k init 3.5          // Bowing pressure: Rate, 0.01 to 50
  if gBowPresDep > 0 then                // if modulation depth greater than zero...
  BowPresMod:k = rspline:k(-gBowPresDep, gBowPresDep, gBowPresRte * 0.5, gBowPresRte)
  bowpres = limit:k(bowpres + BowPresMod, 0, 1)
  endif
  BowPresVel:i = 0                       // Bowing pressure: Velocity, 0 to 1
  VelPres:i = BowPresVel * p5 / 127      // velocity to bow pressure
  bowpres = limit:k(bowpres + VelPres, 0, 1) // limit to prevent out of range values that could result from the combination of manual, random and velocity control of bow pressure
  BowPresScale:k = tablei:k(bowpres, gPresScale, 1) // read pressure amplitude scale value from table (n.b. higher bow pressure values demand amplitude scaling)
  BowPresScale = portk(BowPresScale, porttime) // smooth changes in bow pressure amplitude scaling
  bowpres = scale(bowpres, 0.2, 20.00)   // remap bow pressure value from 0 - 1 to 0.2 - 20

  gAEnv@global:k init 0                  // Input: Envelope, 0 to 1
  gAAttTim@global:k init 0.1             // Input: Attack time, 0 to 2
  gADecTim@global:k init 0.1             // Input: Decay time, 0.001 to 5
  gASusLev@global:k init 1               // Input: Sustain level, 0 to 1
  gARelTim@global:k init 0.1             // Input: Release time, 0 to 2

  gRvbSend@global:k init 0.2             // Output: Reverb send, 0 to 1
  gRvbSize@global:k init 0.6             // Output: Reverb size, 0.5 to 0.99
  gwidth@global:k init 0.3               // Output: Width, 0 to 1

  gamp = portk(gamp, porttime)

  // amplitude envelope
  if i(gAAttTim) > 0 then                // if zero attack time, skip attack stage in envelope
  kAmpEnv:k = linsegr:k(0, i(gAAttTim), 1, i(gADecTim), i(gASusLev), i(gARelTim), 0)
  else
  kAmpEnv = linsegr:k(1, i(gADecTim), i(gASusLev), i(gARelTim), 0) // with attack stage
  endif
  kAmpEnv = ntrpol:k(1, kAmpEnv, gAEnv)  // mix of envelope influence: 0=no_envelope_influence 1=full_envelope_influence
  aAmpEnv:a = interp(kAmpEnv)
  gamp = gamp * aAmpEnv                  // scale manual amplitude control with envelope

  cps:i = cpsmidinn(p4)                  // read MIDI pitch values - this value can be mapped to grain density and/or pitch depending on the setting of the MIDI mapping switches
  vel:i = 0 + p5 * (1 - (0)) / 127       // read note velocity. will be within the range 0 and 1
  iamp:i = i(gvel) * (-4) * p5 / 127
  gamp = scale(gamp, 0, 4)
  kamp:k = limit:k(iamp + gamp, 0, 10)

  ggain@global:k init 0.95               // Feedback: Feedback, 0 to 1
  gconst@global:k init 0.97              // Feedback: Discord, 0 to 1
  kSwitch:k = changed(gconst)
  if kSwitch=1 then                      // if i-rate variable change trigger is '1'...
  reinit UPDATE                          // begin a reinitialisation pass from label 'update'
  endif
UPDATE:
  bowedbar:a = wgbowedbar(kamp, cps, pos, bowpres, ggain, i(gconst), 0, 0, 20)
  rireturn                               // return from reinitialisation pass to performance time passes

  // output level control
  gOutGain@global:k init 0.5             // Output: Level, 0 to 10
  env:a = linsegr:a(1, i(gARelTim), 0)   // anti-click envelope
  bowedbar = bowedbar * gOutGain * env * BowPresScale

  // CALL THE AmpLimit UDO
  // input     | amp_limit | attack | release
  bowedbar = AmpLimit(bowedbar, 0.9 * 0dbfs, 0.01, 0.01)

  // stereo widening
  if gwidth > 0 then
  kRndDelL:k = rspline:k(0, 0.01 * gwidth, 0.4, 0.8)
  kRndDelR:k = rspline:k(0, 0.01 * gwidth, 0.4, 0.8)
  kRndDelL = limit:k(kRndDelL, 0, 0.01)
  kRndDelR = limit:k(kRndDelR, 0, 0.01)
  aRndDelL:a = interp(kRndDelL)
  aRndDelR:a = interp(kRndDelR)
  aL:a = vdelay(bowedbar, 0.1 + (aRndDelL * 1000), 0.1 + 10)
  aR:a = vdelay(bowedbar, 0.1 + (aRndDelR * 1000), 0.1 + 10)

  gsendL = gsendL + (aL * gRvbSend)
  gsendR = gsendR + (aR * gRvbSend)
  outs aL * 4.8, aR * 4.8
  else                                   // width control is zero (no stereo effect)
  gsendL = gsendL + (bowedbar * gRvbSend)
  gsendR = gsendR + (bowedbar * gRvbSend)

  outs bowedbar * 4.8, bowedbar * 4.8
  endif
endin

instr 99
  aL:a, aR:a reverbsc gsendL, gsendR, gRvbSize, 4000
  outs aL * 4.8, aR * 4.8
  clear gsendL, gsendR
endin
</CsInstruments>
<CsScore>
i 99 0 14  // REVERB
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
