<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-hard-sync-modern.csd: Hard Sync
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsine@global:i = ftgen(3000, 0, 4096, 10, 1)          // Sine
ghalfsine@global:i = ftgen(3001, 0, 4096, 9, 0.5, 1, 0) // Half-Sine

i_:i = ftgen(3002, 0, 131073, 9, 1, 1, 0, 2, 1 / 4, 0)
i_ = ftgen(3003, 0, 131073, 9, 1, 1, 0, 5, 1 / 4, 0)
i_ = ftgen(3004, 0, 131073, 9, 1, 1, 0, 11, 1 / 4, 0)
i_ = ftgen(3005, 0, 131073, 9, 6, 1, 0, 9, 1 / 10, 0, 13, 1 / 14, 0, 17, 1 / 18, 0, 21, 1 / 22, 0, 25, 1 / 26, 0, 29, 1 / 30, 0, 33, 1 / 34, 0)
i_ = ftgen(3006, 0, 131073, 9, 8, 1, 0, 11, 1 / 10, 0, 15, 1 / 14, 0, 19, 1 / 18, 0, 23, 1 / 22, 0, 27, 1 / 26, 0, 31, 1 / 30, 0, 35, 1 / 34, 0)
i_ = ftgen(3007, 0, 131073, 9, 10, 1, 0, 13, 1 / 10, 0, 17, 1 / 14, 0, 21, 1 / 18, 0, 25, 1 / 22, 0, 29, 1 / 26, 0, 33, 1 / 30, 0, 37, 1 / 34, 0)
i_ = ftgen(3008, 0, 131073, 9, 12, 1 / 4, 0, 25, 1, 0, 39, 1 / 14, 0, 63, 1 / 18, 0, 87, 1 / 22, 0, 111, 1 / 26, 0, 135, 1 / 30, 0, 159, 1 / 34, 0)

// 127 band limited triangles
gtri@global:i = ftgen(0, 0, 4097, 7, 1, 2048, 1, 0, -1, 2048, -1)
icount:i = 0
loop1:
maxh:i = sr / (2 * 440.0 * exp(log(2.0) * (icount - 69) / 12))
ifn:i = ftgen(4000 + icount, 0, 4097, -30, gtri, 1, maxh)
loop_le icount, 1, 127, loop1

// 127 band limited squares
gsquare@global:i = ftgen(0, 0, 4097, 10, 7, 1, 2048, 1, 0, -1, 2048, -1) // Square
icount = 0
loop2:
maxh = sr / (2 * 440.0 * exp(log(2.0) * (icount - 69) / 12))
ifn = ftgen(5000 + icount, 0, 4097, -30, gsquare, 1, maxh)
loop_le icount, 1, 127, loop2

// 127 band limited saws
gsaw@global:i = ftgen(0, 0, 4097, 7, 1, 4096, -1)     // Sawtooth
icount = 0
loop3:
maxh = sr / (2 * 440.0 * exp(log(2.0) * (icount - 69) / 12))
ifn = ftgen(6000 + icount, 0, 4097, -30, gsaw, 1, maxh)
loop_le icount, 1, 127, loop3

// 127 band limited pulses
gpulse@global:i = ftgen(0, 0, 4097, 7, 1, 128, 1, 0, 0, 4096 - 128, 0) // Pulse
icount = 0
loop4:
maxh = sr / (2 * 440.0 * exp(log(2.0) * (icount - 69) / 12))
ifn = ftgen(7000 + icount, 0, 4097, -30, gpulse, 1, maxh)
loop_le icount, 1, 127, loop4

gWndw@global:i = ftgen(0, 0, 4097, 20, 2)             // window used to envelope out dicontinuity at sync retrigger point

// main waveform shapes for display
i_ = ftgen(1000, 0, -40, 10, 1)                       // display
i_ = ftgen(1001, 0, -40, 10, 1)                       // sine
i_ = ftgen(1002, 0, -40, 7, 0, 10, 1, 20, -1, 10, 0)  // triangle
i_ = ftgen(1003, 0, -40, 7, 0, 1, 1, 19, 1, 0, -1, 20, -1) // square
i_ = ftgen(1004, 0, -40, 7, 0, 1, 1, 39, -1)          // saw
i_ = ftgen(1005, 0, -40, 7, 0, 1, 1, 3, 1, 0, 0, 36, 0) // pulse
i_ = ftgen(1006, 0, -40, 9, 0.5, 1, 0)                // Half-Sine
i_ = ftgen(1007, 0, -40, 9, 1, 1, 0, 2, 1 / 4, 0)
i_ = ftgen(1008, 0, -40, 9, 1, 1, 0, 5, 1 / 4, 0)
i_ = ftgen(1009, 0, -40, 9, 1, 1, 0, 11, 1 / 4, 0)
i_ = ftgen(1010, 0, -40, 9, 6, 1, 0, 9, 1 / 10, 0, 13, 1 / 14, 0, 17, 1 / 18, 0, 21, 1 / 22, 0, 25, 1 / 26, 0, 29, 1 / 30, 0, 33, 1 / 34, 0)
i_ = ftgen(1011, 0, -40, 9, 8, 1, 0, 11, 1 / 10, 0, 15, 1 / 14, 0, 19, 1 / 18, 0, 23, 1 / 22, 0, 27, 1 / 26, 0, 31, 1 / 30, 0, 35, 1 / 34, 0)
i_ = ftgen(1012, 0, -40, 9, 10, 1, 0, 13, 1 / 10, 0, 17, 1 / 14, 0, 21, 1 / 18, 0, 25, 1 / 22, 0, 29, 1 / 26, 0, 33, 1 / 30, 0, 37, 1 / 34, 0)
i_ = ftgen(1013, 0, -40, 9, 12, 1 / 4, 0, 25, 1, 0, 39, 1 / 14, 0, 63, 1 / 18, 0, 87, 1 / 22, 0, 111, 1 / 26, 0, 135, 1 / 30, 0, 159, 1 / 34, 0)

// LFO waveform shapes for display
i_ = ftgen(2000, 0, -40, 10, 1)                       // display
i_ = ftgen(2001, 0, -40, 10, 1)                       // sine
i_ = ftgen(2002, 0, -40, 7, 0, 10, 1, 20, -1, 10, 0)  // triangle
i_ = ftgen(2003, 0, -40, 7, 0, 1, 1, 19, 1, 0, -1, 20, -1) // square
i_ = ftgen(2004, 0, -40, 7, 0, 1, -1, 39, 1)          // saw-up
i_ = ftgen(2005, 0, -40, 7, 0, 1, 1, 39, -1)          // saw-down
i_ = ftgen(2006, 0, -40, 21, 3)                       // random

instr 1
  gVoice2OnOff@global:k init 1                        // Voice 2: On
  gSyncRate@global:k init 440                         // Sync trigger envelope: Manual, 1 to 4000
  gSyncEnvMan@global:k init 0                         // Sync trigger envelope: Envelope man, 0 to 1
  SubSemis:k init -24                                 // Voice 2: Semitones, -24 to 24
  SubCents:k init 0                                   // Voice 2: Cents, -100 to 100
  gSubTrans@global:k = semitone(SubSemis) * cent(SubCents)
  gSyncLFO_Shape@global:k = chnget:k("SyncLFO_Shape")
  gLFO_Depth@global:k init 2                          // Sync trigger LFO: Depth, 0 to 4
  gLFO_Rate@global:k init 0.07                        // Sync trigger LFO: Rate, 0 to 99
  gLFO_Delay@global:k init 0                          // Sync trigger LFO: Delay, 0 to 8
  gLFO_Rise@global:k init 0                           // Sync trigger LFO: Rise, 0 to 8
  gV2Lev@global:k init 1                              // Voice 2: Level, 0 to 1
  gVel@global:k init 0.5                              // Mixer: Velocity, 0 to 1
  gLev@global:k init 0.05                             // Mixer: Level, 0 to 1

  // update view of main waveform
  gWaveform@global:k init 3                           // Waveform, 1 to 13: Sine | Triangle | Square | Sawtooth | Pulse | Half-Sine | Add 1 | Add 2 | Add 3 | Add 4 | Add 5 | Add 6 | Add 7
  if changed(gWaveform) == 1 then
  reinit SEND_WAVEFORM_VIEW
SEND_WAVEFORM_VIEW:
  tableicopy 1000, 1000 + i(gWaveform)
  chnset "tablenumber(1000)", "Waveform_ID"
  rireturn
  endif

  // update view of LFO waveform
  gLFO_Shape@global:k init 2                          // Sync trigger LFO: LFO shape, 1 to 6: Sine | Triangle | Square | Saw-up | Saw-Down | Random
  if changed(gLFO_Shape) == 1 then
  reinit SEND_LFO_SHAPE_VIEW
SEND_LFO_SHAPE_VIEW:
  tableicopy 2000, 2000 + i(gLFO_Shape)
  chnset "tablenumber(2000)", "LFO_Shape_ID"
  rireturn
  endif

  preset:k init 1                                     // Presets preset, 1 to 10: 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10
  trig:k = changed(preset)
  if trig == 1 then
  reinit PRESET
PRESET:

  if i(preset) == 1 then
  chnset 1, "Waveform"
  chnset 0, "Voice2OnOff"
  chnset -12, "SubSemis"
  chnset 0, "SubCents"
  chnset 0.1, "Attack"
  chnset 0.5, "Decay"
  chnset 0.1, "Sustain"
  chnset 0.2, "Release"
  chnset -2, "Minimum"
  chnset 2, "Maximum"
  chnset 0, "SyncEnvMan"
  chnset 440, "SyncRate"
  chnset 1, "LFO_Shape"
  chnset 0, "LFO_Depth"
  chnset 5, "LFO_Rate"
  chnset 1, "LFO_Delay"
  chnset 2, "LFO_Rise"
  chnset 0.01, "AAtt"
  chnset 0.1, "ADec"
  chnset 0.6, "ASus"
  chnset 0.2, "ARel"
  chnset 1, "StMix"
  chnset 0.2, "RvbMix"
  chnset 0.8, "RvbSize"
  chnset 8000, "RvbCF"
  chnset 1, "V2Lev"
  chnset 0.5, "Vel"
  chnset 0.05, "Lev"
  endif
  if i(preset) == 2 then
  chnset 7, "Waveform"
  chnset 1, "Voice2OnOff"
  chnset -10, "SubSemis"
  chnset 0, "SubCents"
  chnset 0.008, "Attack"
  chnset 0.6, "Decay"
  chnset 0, "Sustain"
  chnset 0.5, "Release"
  chnset -2, "Minimum"
  chnset 2, "Maximum"
  chnset 0, "SyncEnvMan"
  chnset 1600, "SyncRate"
  chnset 1, "LFO_Shape"
  chnset 0, "LFO_Depth"
  chnset 5, "LFO_Rate"
  chnset 1, "LFO_Delay"
  chnset 2, "LFO_Rise"
  chnset 0, "AAtt"
  chnset 1.6, "ADec"
  chnset 0, "ASus"
  chnset 1, "ARel"
  chnset 1, "StMix"
  chnset 0.2, "RvbMix"
  chnset 0.8, "RvbSize"
  chnset 8000, "RvbCF"
  chnset 1, "V2Lev"
  chnset 0.8, "Vel"
  chnset 0.05, "Lev"
  endif
  if i(preset) == 3 then
  chnset 3, "Waveform"
  chnset 1, "Voice2OnOff"
  chnset -12, "SubSemis"
  chnset 0, "SubCents"
  chnset 2, "Attack"
  chnset 8, "Decay"
  chnset 0.2, "Sustain"
  chnset 6, "Release"
  chnset -2, "Minimum"
  chnset 1.7, "Maximum"
  chnset 0, "SyncEnvMan"
  chnset 440, "SyncRate"
  chnset 6, "LFO_Shape"
  chnset 0.3, "LFO_Depth"
  chnset 2.3, "LFO_Rate"
  chnset 1, "LFO_Delay"
  chnset 2, "LFO_Rise"
  chnset 0.01, "AAtt"
  chnset 0.1, "ADec"
  chnset 0.6, "ASus"
  chnset 0.2, "ARel"
  chnset 1, "StMix"
  chnset 0.2, "RvbMix"
  chnset 0.8, "RvbSize"
  chnset 8000, "RvbCF"
  chnset 1, "V2Lev"
  chnset 0.5, "Vel"
  chnset 0.05, "Lev"
  endif
  if i(preset) == 4 then
  chnset 5, "Waveform"
  chnset 1, "Voice2OnOff"
  chnset -24, "SubSemis"
  chnset 0, "SubCents"
  chnset 8, "Attack"
  chnset 0, "Decay"
  chnset 1, "Sustain"
  chnset 3.5, "Release"
  chnset -8, "Minimum"
  chnset -0.4, "Maximum"
  chnset 0, "SyncEnvMan"
  chnset 440, "SyncRate"
  chnset 1, "LFO_Shape"
  chnset 0.5, "LFO_Depth"
  chnset 5, "LFO_Rate"
  chnset 0, "LFO_Delay"
  chnset 3, "LFO_Rise"
  chnset 1, "AAtt"
  chnset 0, "ADec"
  chnset 1, "ASus"
  chnset 6, "ARel"
  chnset 1, "StMix"
  chnset 0.2, "RvbMix"
  chnset 0.8, "RvbSize"
  chnset 8000, "RvbCF"
  chnset 1, "V2Lev"
  chnset 0.5, "Vel"
  chnset 0.05, "Lev"
  endif
  if i(preset) == 5 then
  chnset 13, "Waveform"
  chnset 0, "Voice2OnOff"
  chnset -12, "SubSemis"
  chnset 0, "SubCents"
  chnset 0, "Attack"
  chnset 5, "Decay"
  chnset 0.22, "Sustain"
  chnset 5, "Release"
  chnset -4.5, "Minimum"
  chnset 0, "Maximum"
  chnset 0, "SyncEnvMan"
  chnset 440, "SyncRate"
  chnset 1, "LFO_Shape"
  chnset 0, "LFO_Depth"
  chnset 5, "LFO_Rate"
  chnset 1, "LFO_Delay"
  chnset 2, "LFO_Rise"
  chnset 0, "AAtt"
  chnset 8, "ADec"
  chnset 0, "ASus"
  chnset 8, "ARel"
  chnset 1, "StMix"
  chnset 0.2, "RvbMix"
  chnset 0.8, "RvbSize"
  chnset 8000, "RvbCF"
  chnset 1, "V2Lev"
  chnset 0.5, "Vel"
  chnset 0.05, "Lev"
  endif
  if i(preset) == 6 then
  chnset 10, "Waveform"
  chnset 0, "Voice2OnOff"
  chnset -12, "SubSemis"
  chnset 0, "SubCents"
  chnset 0, "Attack"
  chnset 5, "Decay"
  chnset 0.22, "Sustain"
  chnset 5, "Release"
  chnset -4.5, "Minimum"
  chnset 4, "Maximum"
  chnset 0, "SyncEnvMan"
  chnset 440, "SyncRate"
  chnset 1, "LFO_Shape"
  chnset 0, "LFO_Depth"
  chnset 5, "LFO_Rate"
  chnset 1, "LFO_Delay"
  chnset 2, "LFO_Rise"
  chnset 0, "AAtt"
  chnset 8, "ADec"
  chnset 0, "ASus"
  chnset 8, "ARel"
  chnset 1, "StMix"
  chnset 0.2, "RvbMix"
  chnset 0.8, "RvbSize"
  chnset 8000, "RvbCF"
  chnset 1, "V2Lev"
  chnset 0.5, "Vel"
  chnset 0.05, "Lev"
  endif
  if i(preset) == 7 then
  chnset 4, "Waveform"
  chnset 0, "Voice2OnOff"
  chnset -12, "SubSemis"
  chnset 0, "SubCents"
  chnset 2, "Attack"
  chnset 5, "Decay"
  chnset 1, "Sustain"
  chnset 5, "Release"
  chnset -4, "Minimum"
  chnset -4.01, "Maximum"
  chnset 0, "SyncEnvMan"
  chnset 440, "SyncRate"
  chnset 2, "LFO_Shape"
  chnset 1.3, "LFO_Depth"
  chnset 0.1, "LFO_Rate"
  chnset 0, "LFO_Delay"
  chnset 0, "LFO_Rise"
  chnset 0.05, "AAtt"
  chnset 8, "ADec"
  chnset 1, "ASus"
  chnset 8, "ARel"
  chnset 1, "StMix"
  chnset 0.2, "RvbMix"
  chnset 0.8, "RvbSize"
  chnset 8000, "RvbCF"
  chnset 1, "V2Lev"
  chnset 0.5, "Vel"
  chnset 0.05, "Lev"
  endif
  if i(preset) == 8 then
  chnset 3, "Waveform"
  chnset 1, "Voice2OnOff"
  chnset -12, "SubSemis"
  chnset -30, "SubCents"
  chnset 3, "Attack"
  chnset 5, "Decay"
  chnset 0, "Sustain"
  chnset 5, "Release"
  chnset -5.4, "Minimum"
  chnset -1, "Maximum"
  chnset 0, "SyncEnvMan"
  chnset 440, "SyncRate"
  chnset 5, "LFO_Shape"
  chnset 4, "LFO_Depth"
  chnset 3.36, "LFO_Rate"
  chnset 0, "LFO_Delay"
  chnset 0, "LFO_Rise"
  chnset 0.05, "AAtt"
  chnset 8, "ADec"
  chnset 1, "ASus"
  chnset 8, "ARel"
  chnset 1, "StMix"
  chnset 0.2, "RvbMix"
  chnset 0.8, "RvbSize"
  chnset 8000, "RvbCF"
  chnset 1, "V2Lev"
  chnset 0.5, "Vel"
  chnset 0.05, "Lev"
  endif
  if i(preset) == 9 then
  chnset 1, "Waveform"
  chnset 1, "Voice2OnOff"
  chnset 7, "SubSemis"
  chnset 0, "SubCents"
  chnset 0, "Attack"
  chnset 0.5, "Decay"
  chnset 0, "Sustain"
  chnset 2.5, "Release"
  chnset -2.47, "Minimum"
  chnset 1.57, "Maximum"
  chnset 0, "SyncEnvMan"
  chnset 440, "SyncRate"
  chnset 3, "LFO_Shape"
  chnset 1.3, "LFO_Depth"
  chnset 3.1, "LFO_Rate"
  chnset 0, "LFO_Delay"
  chnset 0, "LFO_Rise"
  chnset 0, "AAtt"
  chnset 0.1, "ADec"
  chnset 1, "ASus"
  chnset 2.4, "ARel"
  chnset 1, "StMix"
  chnset 0.2, "RvbMix"
  chnset 0.8, "RvbSize"
  chnset 8000, "RvbCF"
  chnset 1, "V2Lev"
  chnset 0.5, "Vel"
  chnset 0.05, "Lev"
  endif
  if i(preset) == 10 then
  chnset 5, "Waveform"
  chnset 1, "Voice2OnOff"
  chnset 0, "SubSemis"
  chnset 61, "SubCents"
  chnset 0.1, "Attack"
  chnset 2, "Decay"
  chnset 0, "Sustain"
  chnset 2.4, "Release"
  chnset -5.5, "Minimum"
  chnset 2, "Maximum"
  chnset 0.5, "SyncEnvMan"
  chnset 90, "SyncRate"
  chnset 6, "LFO_Shape"
  chnset 0.4, "LFO_Depth"
  chnset 30, "LFO_Rate"
  chnset 0, "LFO_Delay"
  chnset 0, "LFO_Rise"
  chnset 0, "AAtt"
  chnset 0, "ADec"
  chnset 1, "ASus"
  chnset 2.4, "ARel"
  chnset 1, "StMix"
  chnset 0.2, "RvbMix"
  chnset 0.8, "RvbSize"
  chnset 8000, "RvbCF"
  chnset 1, "V2Lev"
  chnset 0.8, "Vel"
  chnset 0.05, "Lev"
  endif
  rireturn
  endif

endin

instr 2                                               // MIDI triggered instrument
  icps:i = cpsmidinn(p4)
  num:i = p4
  iVel:i = i(gVel) * p5 / 127
  iVel += 1 - i(gVel)

  // sync trigger envelope
  Attack:i = 2                                        // Sync trigger envelope: Attack, 0 to 8
  Decay:i = 5                                         // Sync trigger envelope: Decay, 0 to 8
  Sustain:i = 1                                       // Sync trigger envelope: Sustain, 0 to 1
  iRelease:i = 5                                      // Sync trigger envelope: Release, 0 to 8
  Minimum:i = -0.6                                    // Sync trigger envelope: Minimum, -8 to 4
  Maximum:i = -0.7                                    // Sync trigger envelope: Maximum, -8 to 4
  kcps:k = linsegr:k(0, Attack + 0.0001, 1, Decay + 0.0001, Sustain, iRelease + 0.0001, 0)
  kcps *= iVel
  kcps = scale(kcps, Maximum, Minimum)
  acps:a = icps * octave(a(kcps))

  acps = ntrpol:a(acps, a(gSyncRate), gSyncEnvMan)

  // sync trigger LFO
  LFO_Env:k = linseg:k(0.001, i(gLFO_Delay) + 0.0001, 0.001, i(gLFO_Rise) + 0.0001, 1 - 0.001) // lfo envelope
  LFO_Env += -0.001
  if gLFO_Shape == 1 then
  aLFO:a = poscil:a(gLFO_Depth * LFO_Env, gLFO_Rate)  // sine
  elseif gLFO_Shape == 2 then
  aLFO = lfo:a(gLFO_Depth * LFO_Env, gLFO_Rate, 1)    // triangle
  elseif gLFO_Shape == 3 then
  aLFO = lfo:a(gLFO_Depth * LFO_Env, gLFO_Rate, 2)    // bipolar square
  elseif gLFO_Shape == 4 then
  aLFO = lfo:a(gLFO_Depth * LFO_Env, gLFO_Rate, 4)    // saw up
  elseif gLFO_Shape == 5 then
  aLFO = lfo:a(gLFO_Depth * LFO_Env, gLFO_Rate, 5)    // saw down
  elseif gLFO_Shape == 6 then
  aLFO = rspline:a(-gLFO_Depth * LFO_Env, gLFO_Depth * LFO_Env, gLFO_Rate, gLFO_Rate * 2) // random
  endif
  acps *= octave(aLFO)

  // voice 1
  if i(gWaveform) == 1 then
  Waveform:i = 3000
  elseif i(gWaveform) > 5 then
  Waveform = 3000 + i(gWaveform) - 5
  else
  Waveform = 2000 + i(gWaveform) * 1000 + num
  endif
  PhaseMast:a, SyncMast:a syncphasor icps, a(0)
  Wndw:a = table3:a(PhaseMast, gWndw, 1)
  PhaseSlave:a, SyncSlave:a syncphasor acps, SyncMast
  sig:a = table3:a(PhaseSlave, Waveform, 1)
  // anti-alias filter
  sig = buthp(sig, icps)
  sig = buthp(sig, icps)
  sig *= Wndw

  // voice 2
  if gVoice2OnOff == 1 then
  PhaseMast, SyncMast syncphasor icps * gSubTrans, a(0)
  Wndw = tablei:a(PhaseMast, gWndw, 1)
  PhaseSlave, SyncSlave syncphasor acps, SyncMast
  sig2:a = tablei:a(PhaseSlave, Waveform, 1)
  // anti-alias filter
  sig2 = buthp(sig2, icps * gSubTrans)
  sig2 = buthp(sig2, icps * gSubTrans)
  sig2 *= Wndw
  sig += sig2 * gV2Lev
  endif

  // amplitude envelope
  // sync trigger envelope
  AAtt:i = 0.05                                       // Amplitude envelope: Attack, 0 to 8
  ADec:i = 0.5                                        // Amplitude envelope: Decay, 0 to 8
  ASus:i = 1                                          // Amplitude envelope: Sustain, 0 to 1
  ARel:i = 5                                          // Amplitude envelope: Release, 0 to 8
  Env:k = linsegr:k(0, AAtt + 0.0001, 1, ADec + 0.0001, ASus, ARel + 0.0001, 0)
  sig *= a(expcurve(Env, 4))

  ivel:i = 0.2 * p5 / 127
  chnmix sig * iVel, "Send"                           // mix into global send channel

endin

instr 10                                              // output
  Sig:a = chnget:a("Send")
  Sig *= gLev
  // voicing filter
  Sig = pareq(Sig, 150, ampdbfs(12), 0.01)

  // lowpass filter
  iCF:i = 4000
  Sig = tone(Sig, iCF)

  // stereo processing
  Dep:k = 1                                           // Chnget st depth
  Rte:k = 0.1                                         // chnget "StRte"
  Wid:k = (1 * 0.5) + 0.5
  MaxDel:i = 0.03
  Dlt1:k = rspline:k(1 / kr, MaxDel * Dep, Rte, Rte * 2)
  Dlt2:k = rspline:k(1 / kr, MaxDel * Dep, Rte, Rte * 2)
  Dlt1 = limit:k(Dlt1, 1 / kr, MaxDel * Dep)
  Dlt2 = limit:k(Dlt2, 1 / kr, MaxDel * Dep)
  Del1:a = vdelay(Sig, a(Dlt1) * 1000, MaxDel * 1000)
  Del2:a = vdelay(Sig, a(Dlt2) * 1000, MaxDel * 1000)

  Mix:k init 1                                        // Reverb: Width, 0 to 1
  // aL  ntrpol aSig,aDel1*(1-kWid)  +  aDel2*kWid,     kMix
  // aR  ntrpol aSig,aDel1*kWid      +  aDel2*(1-kWid), kMix
  aL:a = ntrpol:a(Sig, Del1, Mix)
  aR:a = ntrpol:a(Sig, Del2, Mix)

  // reverb
  RvbMix:k init 0.2                                   // Reverb: Mix, 0 to 1
  RvbSize:k init 0.8                                  // Reverb: Size, 0 to 1
  RvbCF:k = 8000                                      // chnget "RvbCF"
  RvbL:a, RvbR:a reverbsc aL, aR, RvbSize, RvbCF
  aL = ntrpol:a(aL, RvbL, RvbMix)
  aR = ntrpol:a(aR, RvbR, RvbMix)

  outs aL, aR
  chnclear "Send"
endin
</CsInstruments>
<CsScore>
i 1  0 40
i 10 0 40
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.66 48 100
i 2 0.6 0.66 55 80
i 2 1.2 0.66 60 90
i 2 1.8 0.66 63 85
i 2 2.4 0.66 67 95
i 2 3   0.66 72 110
i 2 3.6 0.66 70 90
i 2 4.2 1.32 67 80
i 2 5.4 3    48 85
i 2 5.4 3    60 85
i 2 5.4 3    63 85
i 2 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
