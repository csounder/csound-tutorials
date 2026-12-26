<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-parp-modern.csd: Someone Learns the Trombone
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 1

opcode lineto2(input:k, time:k):k
  trig:k = changed(input, time)                // reset trigger
  if trig == 1 then                            // if new note has been received or if portamento time has been changed...
  reinit RESTART
  endif
RESTART:                                       // restart 'linseg' envelope
  if i(time) == 0 then                         // 'linseg' fails if duration is zero...
  output:k = i(input)                          // ...in which case output simply equals input
  else
  output = linseg:k(i(output), i(time), i(input)) // linseg envelope from old value to new value
  endif
  rireturn
  xout output
endop

// function tables map note numbers to breath power (ampscl) and output level in an attempt to provide a more playable instrument
gAmpScl@global:i = ftgen(0, 0, 128, -25, 0, 0.001, 30, 0.01, 36, 0.04, 48, 0.1, 60, 0.2, 72, 0.4, 84, 1.5, 96, 4, 108, 10, 128, 20)
gLevScl@global:i = ftgen(0, 0, 128, -25, 0, 10, 30, 6, 36, 4, 48, 1.6, 60, 1, 72, 0.6, 84, 0.15, 96, 0.05, 108, 0.02, 128, 0.01)

// each note played maps to a different (random but repeatable) panning location
gPanDist@global:i = ftgen(0, 0, 128, 21, 1, 1)
gsendL@global:a, gsendR@global:a init 0        // reverb send variable

instr 1
  PortTime:k = linseg:k(0, 0.001, 0.05)

  amp:k init 1                                 // Breath, 0.001 to 10
  gamp@global:k = portk(amp, PortTime)         // smooth changes
  gtens@global:k init 0.75                     // Tension: Offset, 0 to 5
  goutamp@global:k init 3                      // Level, 0.001 to 100
  gTRndDep@global:k init 0.1                   // Tension: Modulation depth, 0 to 0.8
  gTRndRte@global:k init 8                     // Tension: Modulation rate, 0.01 to 100
  gPanDep@global:k init 1                      // Spread, 0 to 1
  Stereo:k init 1                              // Stereo, 0 to 1
  gStereo@global:k = portk(Stereo, PortTime)   // smooth changes
  gRvbMix@global:k init 0.5                    // Reverb: Mix, 0 to 1
  gRvbSize@global:k init 0.005                 // Reverb: Size, 0 to 1
  gRvbDamp@global:k init 1                     // Reverb: Damp, 0 to 1
  gMonoPoly@global:k init 1                    // Mono
  gPortTime@global:k init 0.9                  // Portamento time, 0 to 5
endin

gvfn@global:i = ftgenonce(0, 0, 256, 10, 1)    // vibrato waveform (a sine wave) - (vibrato is not used)

instr 2                                        // responds to MIDI notes played
  num:i = p4                                   // read in note number
  gnum@global:k = num                          // assign to k-rate global variable for note number (needed in monophonic legato mode)
  iactive:i = active:i(3)                      // sense number of active notes in sounding instrument
  if i(gMonoPoly) == 0 && iactive == 0 then    // if monophonic/legato mode and this is the first note played...
  event_i "i", 3, 0, -1                        // start sounding instrument with a held note
  elseif i(gMonoPoly) == 1 then                // otherwise if polyphonic mode
  aL:a, aR:a subinstr 3, num                   // call sounding instrument as a subinstrument
  endif                                        // end of conditional branching
endin

instr 3                                        // sounding instrument
  if active:k(2) == 0 then                     // if all MIDI notes (instr 2 responds to MIDI) are released...
  turnoff                                      // turn this instrument off (allow release segments to complete)
  endif                                        // end of conditional branching
  PortTime:k = linseg:k(0, 0.001, 1)           // portamento function ramps up rapidly from zero to a held value of '1'

  if release:k() == 1 kgoto SKIP               // if note is in release stage do not read in any new note values
  if i(gMonoPoly) == 0 then                    // if monophonic/legato mode...
  num:k = lineto2(gnum, PortTime * gPortTime)  // ...glide to new note values (note number is defined by newest MIDI note played)
  elseif i(gMonoPoly) == 1 then                // otherwise (polyphonic mode)
  num init p4                                  // note is just defined by p4 value sent by the subinstr opcode in instr 2
  endif                                        // end of conditional branching
SKIP:                                          // jump to here if in release stage

  tensrnd:k = rspline:k(-gTRndDep, gTRndDep, gTRndRte, gTRndRte * 3) // random spline function used to modulate lip tension parameter

  tensenv:k = transeg:k(-0.2, 0.02, 4, 0)
  tensrnd += tensenv

  AmpScl:k = tablei:k(num, gAmpScl)            // read amp (breath power) scaling value according note number
  sig:a = wgbrass(gamp * AmpScl, cpsmidinn(num), gtens + tensrnd, 0.01, 0, 0, gvfn, 1) // generate a wgbrass tone
  LevScl:k = tablei:k(num, gLevScl)            // read output level scaling value according note number
  sig *= LevScl                                // apply level scaling value

  kPan:k = tablei:k(num, gPanDist)             // read in pan position for the note played from random distribution table
  aL:a, aR:a pan2 sig, (kPan * gPanDep) + (0.5 * (1 - gPanDep)) // create stereo (panned) signals

  if gStereo > 0 then
  kRndDelL:k = rspline:k(0, 0.04 * gStereo, 0.1, 0.2) // splinic random delay time (left channel)
  kRndDelR:k = rspline:k(0, 0.04 * gStereo, 0.1, 0.2) // splinic random delay time (right channel)
  kRndDelL = limit:k(kRndDelL, 0, 0.04)        // constrain possible out of range value
  kRndDelR = limit:k(kRndDelR, 0, 0.04)
  aRndDelL:a = interp(kRndDelL)                // convert to a-rate with liner interpolation
  aRndDelR:a = interp(kRndDelR)
  aL = vdelay(aL, 0.1 + (aRndDelL * 1000), 0.1 + 40) // create short delay versions of both channels with different delay times
  aR = vdelay(aR, 0.1 + (aRndDelR * 1000), 0.1 + 40)
  endif

  env:k = linsegr:k(1, 0.1, 0)                 // anti-click envelope
  aL *= env                                    // apply envelope
  aR *= env
  gsendL += aL                                 // mix in both channels to send signal for instr 99 (reverb and output)
  gsendR += aR

endin

instr 99                                       // reverb and output
  aL:a, aR:a freeverb gsendL, gsendR, gRvbSize, gRvbDamp // freeverbed signals
  aL = ntrpol:a(gsendL / 2, aL, gRvbMix)       // mix dry/wet
  aR = ntrpol:a(gsendR / 2, aR, gRvbMix)
  outs (aL * goutamp) * 4.1, (aR * goutamp) * 4.1 // send dry/wet mix to outputs
  clear gsendL, gsendR                         // clear audio send signals
endin

instr 100
  Preset:k init 1                              // Preset, 1 to 5: Preset 1 | Preset 2 | Preset 3 | Preset 4 | Preset 5

  if changed(Preset) == 1 then
  reinit SendPreset
SendPreset:
  if i(Preset) == 1 then
  // amp 'tens  'TRndDep'TRndRte'MonoPoly'PortTime'PanDep'Stereo'RvbMix'RvbSize'RvbDamp'outamp)
  chnset 1, "amp"
  chnset 0.75, "tens"
  chnset 0.1, "TRndDep"
  chnset 8, "TRndRte"
  chnset 1, "MonoPoly"
  chnset 0.9, "PortTime"
  chnset 1, "PanDep"
  chnset 1, "Stereo"
  chnset 0.5, "RvbMix"
  chnset 0.005, "RvbSize"
  chnset 1, "RvbDamp"
  chnset 3, "outamp"
  elseif i(Preset) == 2 then
  chnset 0.54, "amp"
  chnset 0.64, "tens"
  chnset 0.0, "TRndDep"
  chnset 0.1, "TRndRte"
  chnset 1, "MonoPoly"
  chnset 0.8, "PortTime"
  chnset 0.5, "PanDep"
  chnset 0.27, "Stereo"
  chnset 0.5, "RvbMix"
  chnset 0.005, "RvbSize"
  chnset 1, "RvbDamp"
  chnset 3, "outamp"
  elseif i(Preset) == 3 then
  chnset 0.79, "amp"
  chnset 0.64, "tens"
  chnset 0.065, "TRndDep"
  chnset 1.82, "TRndRte"
  chnset 1, "MonoPoly"
  chnset 0.7, "PortTime"
  chnset 1, "PanDep"
  chnset 0.3, "Stereo"
  chnset 0.5, "RvbMix"
  chnset 0.005, "RvbSize"
  chnset 1, "RvbDamp"
  chnset 3, "outamp"
  elseif i(Preset) == 4 then
  chnset 0.46, "amp"
  chnset 2.70, "tens"
  chnset 0.131, "TRndDep"
  chnset 32, "TRndRte"
  chnset 1, "MonoPoly"
  chnset 0.6, "PortTime"
  chnset 0.75, "PanDep"
  chnset 0.5, "Stereo"
  chnset 0.5, "RvbMix"
  chnset 0.005, "RvbSize"
  chnset 1, "RvbDamp"
  chnset 3, "outamp"
  elseif i(Preset) == 5 then
  chnset 0.77, "amp"
  chnset 0.63, "tens"
  chnset 0.065, "TRndDep"
  chnset 1.82, "TRndRte"
  chnset 0, "MonoPoly"
  chnset 1.7, "PortTime"
  chnset 1, "PanDep"
  chnset 0.22, "Stereo"
  chnset 1, "RvbMix"
  chnset 0.64, "RvbSize"
  chnset 1, "RvbDamp"
  chnset 3, "outamp"
  endif
  endif
endin
</CsInstruments>
<CsScore>
i 1   0   40  // READ IN WIDGETS
i 3   0.1 3  60  // INITIAL DUMMY NOTE - NEEDED TO PREVENT FIRST PLAYED NOTE FROM BEING SILENT. THIS IS A BIT MYSTERIOUS.
i 99  0   40  // REVERB AND OUTPUT
i 100 0   40  // PRESETS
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
