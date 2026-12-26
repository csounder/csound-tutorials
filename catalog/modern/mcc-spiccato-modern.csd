<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-spiccato-modern.csd: The Bow Bounces
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gvibwav@global:i = ftgen(0, 0, 4096, 10, 1)
giDry@global:i = ftgen(0, 0, 1024, -7, 1, 512, 1, 512, 0)
giWet@global:i = ftgen(0, 0, 1024, -7, 0, 512, 1, 512, 1)

ndx:i = 0
loop:
val:i = table:i(ndx, gvibwav)
sig:i = val < 0 ? -1 : 1
tablew (abs(val)^0.75) * sig, ndx, gvibwav
loop_lt ndx, 1, ftlen(gvibwav), loop

gsendL@global:a, gsendR@global:a init 0

gactive@global:k init 0                   // Will contain number of active instances of instr 3 when legato mode is chosen. NB. notes in release stage will not be regarded as active.

opcode sspline, k, Kiii
  dur:k, istart:i, end:i, curve:i xin     // read in input arguments
  mid:i = istart + ((end - istart) / 2)   // spline mid point value
  isspline:i = ftgentmp(0, 0, 4096, -16, istart, 4096 * 0.5, curve, mid, (4096 / 2) - 1, -curve, end) // generate 's' spline
  spd:k = i(dur) / dur                    // pointer speed as a ratio (with reference to the original duration)
  ptr:k init 0                            // pointer initial value
  kout:k = tablei:k(ptr, isspline)        // read value from table
  ptr = limit:k(ptr + ((ftlen(isspline) / (i(dur) * kr)) * spd), 0, ftlen(isspline) - 1) // increment the pointer by the required number of table points in one control cycle and limit it between first and last table point - final value will be held if pointer attempts to exceed table duration
  xout kout                               // send value back to caller instrument
endop

opcode wgbowSR(vel:i, cps:k, pres:k, BowPos:k, vibf:k, vibamp:k, vibwav:i, MinFrq:i, PosA:k, PosF:k, PosIRnd:i):a // wgbow ENCAPSULATED WITHIN A UDO SO THAT ksmps CAN BE REDUCED TO IMPROVE SOUND QUALITY OF VIBRATO AND BOWING POSITION CHANGES
  setksmps 4                              // REDUCED ksmps. (ksmps = 1 DOESN'T SEEM TO WORK!)
  porttime:k = linseg:k(0, 0.001, 0.05)

  if PosA > 0 then                        // random spline randomise bowing position
  RatMod:k = rspline:k(-PosA, PosA, PosF * 0.5, PosF * 2)
  BowPos = mirror:k(BowPos + RatMod, 0, 1)
  else
  BowPos = portk(BowPos, porttime)
  endif
  PosRnd:i = random:i(-PosIRnd, PosIRnd)  // init time bow random position
  BowPos = mirror:k(BowPos + PosRnd, 0, 1)

  bow:a = wgbow(vel * 0.7, cps, pres, BowPos, vibf, vibamp, vibwav, MinFrq)

  xout bow
endop

opcode RecursiveInstrument, aa, iiiip
  num:i, vel:i, Layers:i, IntSemis:i, iCount:i xin
  aL:a, aR:a subinstr p1 + 1, num + ((iCount - 1) * IntSemis), vel // call voice instrument as a subinstrument. Audio will be fed back to this instrument before being sent to the outputs.
  if iCount < Layers then
  MixL:a, MixR:a RecursiveInstrument num, vel, Layers, IntSemis, iCount + 1
  endif
  xout aL + MixR, aR + MixR
endop

instr 1                                   // read in widgets. always on.
  gBowPos@global:k init 0.127236          // Bow position: Position, 0.01 to 0.5
  gPEnv@global:k = chnget:k("PEnv")
  gvibamp@global:k init 0.006             // Vibrato: Depth, 0 to 0.3
  gvibf@global:k init 3.5                 // Vibrato: Rate, 0 to 30
  gVibRise@global:k init 2                // Vibrato: Rise, 0 to 7
  gDereg@global:k init 1                  // Vibrato: Deregulate, 0 to 5
  gLegTime@global:k init 0.2              // Polyphony: Time, 0.001 to 2
  gRvbSize@global:k init 0.7              // Reverb: Size, 0 to 0.99
  gRvbDryWet@global:k init 0.4            // Reverb: Dry/wet, 0 to 1
  gkDry@global:k = table:k(gRvbDryWet, giDry, 1)
  gkWet@global:k = table:k(gRvbDryWet, giWet, 1)
  gPosIRnd@global:k init 0.05             // Bow position: Random offset, 0 to 0.2
  gPosA@global:k init 0.05                // Bow position: Modulation amplitude, 0 to 1
  gPosF@global:k init 0.5                 // Bow position: Modulation frequency, 0.1 to 50
  glevel@global:k init 1                  // Output: Level, 0 to 3
  gPanWidth@global:k init 0.2             // Output: Pan spread, 0 to 1
  gKybdShift@global:k init 0              // Keyboard: Shift, 0 to 127
  gKybdScale@global:k init 1              // Keyboard: Scale, 0 to 1
  gLayers@global:k init 1                 // Layers: Layers, 1 to 10
  gIntSemis@global:k init 2               // Layers: Semitones, 0 to 12
  gDetune@global:k init 0                 // Layers: Detune, 0 to 100

  glegato@global:k init 0                 // Polyphony: Legato
  if changed(glegato) == 1 then
  if glegato == 1 then
  chnset "visible(1)", "LegTimeID"
  chnset "visible(1)", "LegModeID"
  else
  chnset "visible(0)", "LegTimeID"
  chnset "visible(0)", "LegModeID"
  endif
  endif

  // presets
  preset:k init 1                         // Presets preset, 1 to 10: 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10

  if changed(preset) == 1 then
  // N 'PAtt'PAttLev'PDec'PSus'PRel'BowPos  'PosIRnd'PosA'PosF'KybdScale'KybdShift'vibamp'vibf'VibRise'Dereg'legato'LegMode'LegTime'RvbDryWet'RvbSize'PanWidth'level'Layers'IntSemis'Detune
  if preset == 1 then
  chnset k(0.1), "PAtt"
  chnset k(-0.4), "PAttLev"
  chnset k(0.1), "PDec"
  chnset k(-90), "PSus"
  chnset k(0.1), "PRel"
  chnset k(0.127236), "BowPos"
  chnset k(0.05), "PosIRnd"
  chnset k(0.05), "PosA"
  chnset k(0.5), "PosF"
  chnset k(1), "KybdScale"
  chnset k(0), "KybdShift"
  chnset k(0.006), "vibamp"
  chnset k(3.5), "vibf"
  chnset k(2), "VibRise"
  chnset k(1), "Dereg"
  chnset k(0), "legato"
  chnset k(1), "LegMode"
  chnset k(0.2), "LegTime"
  chnset k(0.4), "RvbDryWet"
  chnset k(0.7), "RvbSize"
  chnset k(0.2), "PanWidth"
  chnset k(1), "level"
  chnset k(1), "Layers"
  chnset k(2), "IntSemis"
  chnset k(0), "Detune"
  endif
  if preset == 2 then
  chnset k(0.004), "PAtt"
  chnset k(-0.4), "PAttLev"
  chnset k(0.05), "PDec"
  chnset k(-90), "PSus"
  chnset k(0.1), "PRel"
  chnset k(0.32), "BowPos"
  chnset k(0.05), "PosIRnd"
  chnset k(0.05), "PosA"
  chnset k(0.5), "PosF"
  chnset k(1), "KybdScale"
  chnset k(0), "KybdShift"
  chnset k(0.006), "vibamp"
  chnset k(3.5), "vibf"
  chnset k(2), "VibRise"
  chnset k(1), "Dereg"
  chnset k(0), "legato"
  chnset k(1), "LegMode"
  chnset k(0.2), "LegTime"
  chnset k(0.4), "RvbDryWet"
  chnset k(0.7), "RvbSize"
  chnset k(0.2), "PanWidth"
  chnset k(2), "level"
  chnset k(1), "Layers"
  chnset k(2), "IntSemis"
  chnset k(0), "Detune"
  endif
  if preset == 3 then
  chnset k(0.001), "PAtt"
  chnset k(-90), "PAttLev"
  chnset k(1), "PDec"
  chnset k(-13), "PSus"
  chnset k(2), "PRel"
  chnset k(0.05), "BowPos"
  chnset k(0.007), "PosIRnd"
  chnset k(0.176), "PosA"
  chnset k(0.1), "PosF"
  chnset k(1), "KybdScale"
  chnset k(0), "KybdShift"
  chnset k(0.009), "vibamp"
  chnset k(0.29), "vibf"
  chnset k(7), "VibRise"
  chnset k(0.177), "Dereg"
  chnset k(0), "legato"
  chnset k(1), "LegMode"
  chnset k(0.2), "LegTime"
  chnset k(0.3), "RvbDryWet"
  chnset k(0.8), "RvbSize"
  chnset k(0.53), "PanWidth"
  chnset k(0.8), "level"
  chnset k(1), "Layers"
  chnset k(2), "IntSemis"
  chnset k(0), "Detune"
  endif
  if preset == 4 then
  chnset k(0.001), "PAtt"
  chnset k(-11.8), "PAttLev"
  chnset k(0.43), "PDec"
  chnset k(-90), "PSus"
  chnset k(0.1), "PRel"
  chnset k(0.21), "BowPos"
  chnset k(0.007), "PosIRnd"
  chnset k(0.00), "PosA"
  chnset k(0.0), "PosF"
  chnset k(1), "KybdScale"
  chnset k(0), "KybdShift"
  chnset k(0.028), "vibamp"
  chnset k(9.5), "vibf"
  chnset k(2), "VibRise"
  chnset k(0.177), "Dereg"
  chnset k(1), "legato"
  chnset k(1), "LegMode"
  chnset k(0.2), "LegTime"
  chnset k(0.4), "RvbDryWet"
  chnset k(0.7), "RvbSize"
  chnset k(0.5), "PanWidth"
  chnset k(2.5), "level"
  chnset k(1), "Layers"
  chnset k(2), "IntSemis"
  chnset k(0), "Detune"
  endif
  if preset == 5 then
  chnset k(0.17), "PAtt"
  chnset k(-11.9), "PAttLev"
  chnset k(3), "PDec"
  chnset k(-29.3), "PSus"
  chnset k(0.1), "PRel"
  chnset k(0.25), "BowPos"
  chnset k(0.007), "PosIRnd"
  chnset k(0.028), "PosA"
  chnset k(25.6), "PosF"
  chnset k(1), "KybdScale"
  chnset k(0), "KybdShift"
  chnset k(0.007), "vibamp"
  chnset k(1.5), "vibf"
  chnset k(2), "VibRise"
  chnset k(1), "Dereg"
  chnset k(1), "legato"
  chnset k(1), "LegMode"
  chnset k(0.044), "LegTime"
  chnset k(0.6), "RvbDryWet"
  chnset k(0.54), "RvbSize"
  chnset k(0.002), "PanWidth"
  chnset k(3), "level"
  chnset k(1), "Layers"
  chnset k(2), "IntSemis"
  chnset k(0), "Detune"
  endif
  if preset == 6 then
  chnset k(0.5), "PAtt"
  chnset k(-0.4), "PAttLev"
  chnset k(0.277), "PDec"
  chnset k(-90), "PSus"
  chnset k(0.1), "PRel"
  chnset k(0.127236), "BowPos"
  chnset k(0.05), "PosIRnd"
  chnset k(0.05), "PosA"
  chnset k(0.5), "PosF"
  chnset k(1), "KybdScale"
  chnset k(0), "KybdShift"
  chnset k(0.006), "vibamp"
  chnset k(3.5), "vibf"
  chnset k(2), "VibRise"
  chnset k(1), "Dereg"
  chnset k(0), "legato"
  chnset k(1), "LegMode"
  chnset k(0.2), "LegTime"
  chnset k(0.4), "RvbDryWet"
  chnset k(0.7), "RvbSize"
  chnset k(0.2), "PanWidth"
  chnset k(0.2), "level"
  chnset k(1), "Layers"
  chnset k(2), "IntSemis"
  chnset k(0), "Detune"
  endif
  if preset == 7 then
  chnset k(0.5), "PAtt"
  chnset k(-15), "PAttLev"
  chnset k(1), "PDec"
  chnset k(-15), "PSus"
  chnset k(0.1), "PRel"
  chnset k(0.1), "BowPos"
  chnset k(0.05), "PosIRnd"
  chnset k(0.05), "PosA"
  chnset k(0.5), "PosF"
  chnset k(0.95), "KybdScale"
  chnset k(6), "KybdShift"
  chnset k(0.013), "vibamp"
  chnset k(0.3), "vibf"
  chnset k(0), "VibRise"
  chnset k(3.6), "Dereg"
  chnset k(0), "legato"
  chnset k(1), "LegMode"
  chnset k(0.2), "LegTime"
  chnset k(0.5), "RvbDryWet"
  chnset k(0.56), "RvbSize"
  chnset k(1), "PanWidth"
  chnset k(0.75), "level"
  chnset k(1), "Layers"
  chnset k(2), "IntSemis"
  chnset k(0), "Detune"
  endif
  if preset == 8 then
  chnset k(0.001), "PAtt"
  chnset k(-4.96), "PAttLev"
  chnset k(0.261), "PDec"
  chnset k(-16), "PSus"
  chnset k(0.1), "PRel"
  chnset k(0.127236), "BowPos"
  chnset k(0.004), "PosIRnd"
  chnset k(0.009), "PosA"
  chnset k(0.5), "PosF"
  chnset k(0.235), "KybdScale"
  chnset k(60), "KybdShift"
  chnset k(0.006), "vibamp"
  chnset k(3.5), "vibf"
  chnset k(2), "VibRise"
  chnset k(1), "Dereg"
  chnset k(0), "legato"
  chnset k(1), "LegMode"
  chnset k(0.2), "LegTime"
  chnset k(0.76), "RvbDryWet"
  chnset k(0.85), "RvbSize"
  chnset k(0.2), "PanWidth"
  chnset k(1), "level"
  chnset k(1), "Layers"
  chnset k(2), "IntSemis"
  chnset k(0), "Detune"
  endif
  if preset == 9 then
  chnset k(0.001), "PAtt"
  chnset k(-4.96), "PAttLev"
  chnset k(0.261), "PDec"
  chnset k(-16), "PSus"
  chnset k(0.1), "PRel"
  chnset k(0.127236), "BowPos"
  chnset k(0.004), "PosIRnd"
  chnset k(0.114), "PosA"
  chnset k(1.6), "PosF"
  chnset k(1), "KybdScale"
  chnset k(0), "KybdShift"
  chnset k(0.069), "vibamp"
  chnset k(0.018), "vibf"
  chnset k(0), "VibRise"
  chnset k(0.872), "Dereg"
  chnset k(0), "legato"
  chnset k(1), "LegMode"
  chnset k(0.2), "LegTime"
  chnset k(0.46), "RvbDryWet"
  chnset k(0.85), "RvbSize"
  chnset k(1), "PanWidth"
  chnset k(1.5), "level"
  chnset k(1), "Layers"
  chnset k(2), "IntSemis"
  chnset k(0), "Detune"
  endif
  if preset == 10 then
  chnset k(0.001), "PAtt"
  chnset k(-4.96), "PAttLev"
  chnset k(0.261), "PDec"
  chnset k(-16), "PSus"
  chnset k(0.1), "PRel"
  chnset k(0.127236), "BowPos"
  chnset k(0.004), "PosIRnd"
  chnset k(0.009), "PosA"
  chnset k(0.5), "PosF"
  chnset k(1), "KybdScale"
  chnset k(0), "KybdShift"
  chnset k(0.006), "vibamp"
  chnset k(3.5), "vibf"
  chnset k(2), "VibRise"
  chnset k(1), "Dereg"
  chnset k(1), "legato"
  chnset k(1), "LegMode"
  chnset k(0.2), "LegTime"
  chnset k(0.76), "RvbDryWet"
  chnset k(0.85), "RvbSize"
  chnset k(0.2), "PanWidth"
  chnset k(1), "level"
  chnset k(1), "Layers"
  chnset k(2), "IntSemis"
  chnset k(0), "Detune"
  endif
  endif
endin

instr 2
  gNoteTrig@global:k init 1               // at the beginning of a new note set note trigger flag to '1'
  num:i = p4
  gnum@global:k = num
  vel:i = 1 * p5 / 127                    // read in midi note velocity

  if i(glegato) == 0 then                 // if we are *not* in legato mode...

  aL:a, aR:a RecursiveInstrument num - (i(gDetune) * 0.01 * 0.5), vel, i(gLayers), i(gIntSemis) + (i(gDetune) * 0.01)
  outs aL * 0.98, aR * 0.98               // send audio to outputs

  else                                    // otherwise... (i.e. legato mode)
  iactive:i = i(gactive)                  // number of active notes of instr 3 (note in release are disregarded)
  if iactive == 0 then                    // ...if no notes are active
  iCount:i = 1
loop2:
  event_i "i", p1 + 1, 0, 3600, num - (i(gDetune) * 0.01 * 0.5), vel, (iCount - 1) * (i(gIntSemis) + (i(gDetune) * 0.01)) // ...start a new held note
  loop_le iCount, 1, i(gLayers), loop2
  endif
  endif
endin

instr 3
  if i(glegato) == 1 then                 // if we are in legato mode...
  rel:k = release()                       // sense when note has been released
  // gkactive = 1-krel   ;if note is in release, gkactive=0, otherwise=1
  gactive = 1 - rel                       // if note is in release, gkactive=0, otherwise=1
  if rel == 0 then
  trig:k = changed(gnum)                  // ...generate a trigger is a new note number is generated (from instr. 1)
  gNoteTrig = 0
  endif
  OldNum:k init p4                        // old note number = first note number upon initial note being played
  if trig=1 then                          // if a new (legato) note has been pressed
  reinit S_CURVE_2                        // begin a reinitialisation pass from label
  endif                                   // end of conditional branch
S_CURVE_2:                                // a label. reinitialisation begins from here.
  LegMode:i = 1                           // Polyphony: Mode, 1 to 2: Fixed Rate | Fixed Time
  idiff:i = LegMode == 0 ? 1 + abs(i(gnum) - i(OldNum)) : 1 // absolute difference between old note and new note in steps (+ 1)
  num:k = sspline((gLegTime * idiff) + ksmps / sr, i(OldNum), i(gnum), 1) // CALL sspline UDO (PORTAMENTO TIME MULTIPLIED BY NOTE GAP (idiff))
  rireturn                                // return from initialisation pass
  OldNum = num                            // set old number current number
  kactive:k = active:k(p1 - 1)            // ...check number of active midi notes (previous instrument)
  if kactive == 0 then                    // if no midi notes are active...
  turnoff                                 // ... turn this instrument off
  endif
  else                                    // otherwise... (polyphonic / non-legato mode)
  num = p4
  endif

  num += p6

  PAtt:i = 0.1                            // Bow pressure: Attack, 0.001 to 3
  PAttLev:i = -0.4                        // Bow pressure: Attack level, -90 to -0.4
  PDec:i = 0.1                            // Bow pressure: Decay, 0.001 to 3
  PSus:i = -90                            // Bow pressure: Sustain, -90 to -0.4
  PRel:i = 0.1                            // Bow pressure: Release, 0.001 to 3

  // keyboard note number scaling
  num = (num * gKybdScale) + gKybdShift

  cps:k = cpsmidinn(num)
  vel:i = p5

  // bow pressure envelope
  pres:k = expsegr:k(90, PAtt, -PAttLev, PDec, -PSus, PRel, 90)
  // pitch bend information is read
  env:a = linsegr:a(1, 3600, 1, 0.01 + PRel, 0) // anti-click envelope

  // vibrato
  RndVibF:k = rspline:k(-gDereg, gDereg, 2, 5) // deregulation of vibrato amplitude and frequency for more humanistic results
  vibf:k = gvibf * (2^RndVibF)
  RndVibA:k = rspline:k(-gDereg, gDereg, 2, 5)
  vibamp:k = gvibamp * (2^RndVibA)
  if i(gVibRise) > 0 then                 // vibrato amplitude envelope
  VibEnv:k = transeg:k(0, i(gVibRise), 4, 1)
  vibamp = vibamp * VibEnv
  endif

  bow:a = wgbowSR(vel * 0.7, cps, pres, gBowPos, vibf, vibamp, gvibwav, 20, gPosA, gPosF, i(gPosIRnd))

  // kporttime linseg 0,0.001,0.05
  // if gkPosA>0 then      ; random spline randomise bowing position
  // kRatMod rspline -gkPosA,gkPosA,gkPosF*0.5,gkPosF*2
  // kBowPos  mirror gkBowPos + kRatMod, 0, 1
  // else
  // kBowPos  portk gkBowPos, kporttime
  // endif
  // iPosRnd random -i(gkPosIRnd), i(gkPosIRnd)   ; init time bow random position
  // kBowPos mirror kBowPos + iPosRnd, 0, 1
  // abow wgbow ivel*0.7, kcps, kpres, kBowPos, kvibf, kvibamp, givibwav, 20

  bow = bow * env * glevel

  ipan:i = random:i(0, 1)
  aL:a, aR:a pan2 bow, 0.5 + ((ipan - 0.5) * gPanWidth)

  aL = delay(aL, (ipan * i(gPanWidth) * 0.1) + ksmps / sr)
  aR = delay(aR, ((1 - ipan) * i(gPanWidth) * 0.1) + ksmps / sr)

  gsendL = gsendL + (aL * gkWet)
  gsendR = gsendR + (aR * gkWet)

  outs (aL * gkDry) * 0.98, (aR * gkDry) * 0.98 // send audio to outputs
endin

instr 999
  aL:a, aR:a reverbsc gsendL, gsendR, gRvbSize, 8000
  outs aL * 0.98, aR * 0.98
  clear gsendL, gsendR
endin
</CsInstruments>
<CsScore>
i 1   0 40
i 999 0 40
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
