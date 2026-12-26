<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-hard-sync.csd: Hard Sync
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisine    ftgen     3000, 0, 4096, 10, 1                        ; Sine
gihalfsine ftgen     3001, 0, 4096, 9, 0.5, 1, 0                ; Half-Sine

i_        ftgen     3002, 0, 131073, 9, 1, 1, 0, 2, 1/4, 0
i_        ftgen     3003, 0, 131073, 9, 1, 1, 0, 5, 1/4, 0
i_        ftgen     3004, 0, 131073, 9, 1, 1, 0, 11, 1/4, 0
i_        ftgen     3005, 0, 131073, 9, 6, 1, 0, 9, 1/10, 0, 13, 1/14, 0, 17, 1/18, 0, 21, 1/22, 0, 25, 1/26, 0, 29, 1/30, 0, 33, 1/34, 0
i_        ftgen     3006, 0, 131073, 9, 8, 1, 0, 11, 1/10, 0, 15, 1/14, 0, 19, 1/18, 0, 23, 1/22, 0, 27, 1/26, 0, 31, 1/30, 0, 35, 1/34, 0
i_        ftgen     3007, 0, 131073, 9, 10, 1, 0, 13, 1/10, 0, 17, 1/14, 0, 21, 1/18, 0, 25, 1/22, 0, 29, 1/26, 0, 33, 1/30, 0, 37, 1/34, 0
i_        ftgen     3008, 0, 131073, 9, 12, 1/4, 0, 25, 1, 0, 39, 1/14, 0, 63, 1/18, 0, 87, 1/22, 0, 111, 1/26, 0, 135, 1/30, 0, 159, 1/34, 0

; 127 band limited triangles
gitri     ftgen     0, 0, 4097, 7, 1, 2048, 1, 0, -1, 2048, -1
icount    =         0
loop1:
imaxh     =         sr / (2 * 440.0 * exp(log(2.0) * (icount - 69) / 12))
ifn       ftgen     4000+icount, 0, 4097, -30, gitri, 1, imaxh
          loop_le   icount, 1, 127, loop1

; 127 band limited squares
gisquare  ftgen     0, 0, 4097, 10, 7, 1, 2048, 1, 0, -1, 2048, -1 ; Square
icount    =         0
loop2:
imaxh     =         sr / (2 * 440.0 * exp(log(2.0) * (icount - 69) / 12))
ifn       ftgen     5000+icount, 0, 4097, -30, gisquare, 1, imaxh
          loop_le   icount, 1, 127, loop2

; 127 band limited saws
gisaw     ftgen     0, 0, 4097, 7, 1, 4096, -1                  ; Sawtooth
icount    =         0
loop3:
imaxh     =         sr / (2 * 440.0 * exp(log(2.0) * (icount - 69) / 12))
ifn       ftgen     6000+icount, 0, 4097, -30, gisaw, 1, imaxh
          loop_le   icount, 1, 127, loop3

; 127 band limited pulses
gipulse   ftgen     0, 0, 4097, 7, 1, 128, 1, 0, 0, 4096-128, 0 ; Pulse
icount    =         0
loop4:
imaxh     =         sr / (2 * 440.0 * exp(log(2.0) * (icount - 69) / 12))
ifn       ftgen     7000+icount, 0, 4097, -30, gipulse, 1, imaxh
          loop_le   icount, 1, 127, loop4

giWndw    ftgen     0, 0, 4097, 20, 2                           ; window used to envelope out dicontinuity at sync retrigger point

; main waveform shapes for display
i_        ftgen     1000, 0, -40, 10, 1                         ; display
i_        ftgen     1001, 0, -40, 10, 1                         ; sine
i_        ftgen     1002, 0, -40, 7, 0, 10, 1, 20, -1, 10, 0    ; triangle
i_        ftgen     1003, 0, -40, 7, 0, 1, 1, 19, 1, 0, -1, 20, -1 ; square
i_        ftgen     1004, 0, -40, 7, 0, 1, 1, 39, -1            ; saw
i_        ftgen     1005, 0, -40, 7, 0, 1, 1, 3, 1, 0, 0, 36, 0 ; pulse
i_        ftgen     1006, 0, -40, 9, 0.5, 1, 0                  ; Half-Sine
i_        ftgen     1007, 0, -40, 9, 1, 1, 0, 2, 1/4, 0
i_        ftgen     1008, 0, -40, 9, 1, 1, 0, 5, 1/4, 0
i_        ftgen     1009, 0, -40, 9, 1, 1, 0, 11, 1/4, 0
i_        ftgen     1010, 0, -40, 9, 6, 1, 0, 9, 1/10, 0, 13, 1/14, 0, 17, 1/18, 0, 21, 1/22, 0, 25, 1/26, 0, 29, 1/30, 0, 33, 1/34, 0
i_        ftgen     1011, 0, -40, 9, 8, 1, 0, 11, 1/10, 0, 15, 1/14, 0, 19, 1/18, 0, 23, 1/22, 0, 27, 1/26, 0, 31, 1/30, 0, 35, 1/34, 0
i_        ftgen     1012, 0, -40, 9, 10, 1, 0, 13, 1/10, 0, 17, 1/14, 0, 21, 1/18, 0, 25, 1/22, 0, 29, 1/26, 0, 33, 1/30, 0, 37, 1/34, 0
i_        ftgen     1013, 0, -40, 9, 12, 1/4, 0, 25, 1, 0, 39, 1/14, 0, 63, 1/18, 0, 87, 1/22, 0, 111, 1/26, 0, 135, 1/30, 0, 159, 1/34, 0

; LFO waveform shapes for display
i_        ftgen     2000, 0, -40, 10, 1                         ; display
i_        ftgen     2001, 0, -40, 10, 1                         ; sine
i_        ftgen     2002, 0, -40, 7, 0, 10, 1, 20, -1, 10, 0    ; triangle
i_        ftgen     2003, 0, -40, 7, 0, 1, 1, 19, 1, 0, -1, 20, -1 ; square
i_        ftgen     2004, 0, -40, 7, 0, 1, -1, 39, 1            ; saw-up
i_        ftgen     2005, 0, -40, 7, 0, 1, 1, 39, -1            ; saw-down
i_        ftgen     2006, 0, -40, 21, 3                         ; random

          instr     1
gkVoice2OnOff init      1                                       ; Voice 2: On
gkSyncRate init      440                                        ; Sync trigger envelope: Manual, 1 to 4000
gkSyncEnvMan init      0                                        ; Sync trigger envelope: Envelope man, 0 to 1
kSubSemis init      -24                                         ; Voice 2: Semitones, -24 to 24
kSubCents init      0                                           ; Voice 2: Cents, -100 to 100
gkSubTrans =         semitone(kSubSemis)*cent(kSubCents)
gkSyncLFO_Shape chnget    "SyncLFO_Shape"
gkLFO_Depth init      2                                         ; Sync trigger LFO: Depth, 0 to 4
gkLFO_Rate init      0.07                                       ; Sync trigger LFO: Rate, 0 to 99
gkLFO_Delay init      0                                         ; Sync trigger LFO: Delay, 0 to 8
gkLFO_Rise init      0                                          ; Sync trigger LFO: Rise, 0 to 8
gkV2Lev   init      1                                           ; Voice 2: Level, 0 to 1
gkVel     init      0.5                                         ; Mixer: Velocity, 0 to 1
gkLev     init      0.05                                        ; Mixer: Level, 0 to 1

; update view of main waveform
gkWaveform init      3                                          ; Waveform, 1 to 13: Sine | Triangle | Square | Sawtooth | Pulse | Half-Sine | Add 1 | Add 2 | Add 3 | Add 4 | Add 5 | Add 6 | Add 7
          if changed(gkWaveform)==1 then
          reinit    SEND_WAVEFORM_VIEW
SEND_WAVEFORM_VIEW:
          tableicopy 1000, 1000+i(gkWaveform)
          chnset    "tablenumber(1000)", "Waveform_ID"
          rireturn
          endif

; update view of LFO waveform
gkLFO_Shape init      2                                         ; Sync trigger LFO: LFO shape, 1 to 6: Sine | Triangle | Square | Saw-up | Saw-Down | Random
          if changed(gkLFO_Shape)==1 then
          reinit    SEND_LFO_SHAPE_VIEW
SEND_LFO_SHAPE_VIEW:
          tableicopy 2000, 2000+i(gkLFO_Shape)
          chnset    "tablenumber(2000)", "LFO_Shape_ID"
          rireturn
          endif

kpreset   init      1                                           ; Presets preset, 1 to 10: 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10
ktrig     changed   kpreset
          if ktrig==1 then
          reinit    PRESET
PRESET:

          if i(kpreset)==1 then
          chnset    1, "Waveform"
          chnset    0, "Voice2OnOff"
          chnset    -12, "SubSemis"
          chnset    0, "SubCents"
          chnset    0.1, "Attack"
          chnset    0.5, "Decay"
          chnset    0.1, "Sustain"
          chnset    0.2, "Release"
          chnset    -2, "Minimum"
          chnset    2, "Maximum"
          chnset    0, "SyncEnvMan"
          chnset    440, "SyncRate"
          chnset    1, "LFO_Shape"
          chnset    0, "LFO_Depth"
          chnset    5, "LFO_Rate"
          chnset    1, "LFO_Delay"
          chnset    2, "LFO_Rise"
          chnset    0.01, "AAtt"
          chnset    0.1, "ADec"
          chnset    0.6, "ASus"
          chnset    0.2, "ARel"
          chnset    1, "StMix"
          chnset    0.2, "RvbMix"
          chnset    0.8, "RvbSize"
          chnset    8000, "RvbCF"
          chnset    1, "V2Lev"
          chnset    0.5, "Vel"
          chnset    0.05, "Lev"
          endif
          if i(kpreset)==2 then
          chnset    7, "Waveform"
          chnset    1, "Voice2OnOff"
          chnset    -10, "SubSemis"
          chnset    0, "SubCents"
          chnset    0.008, "Attack"
          chnset    0.6, "Decay"
          chnset    0, "Sustain"
          chnset    0.5, "Release"
          chnset    -2, "Minimum"
          chnset    2, "Maximum"
          chnset    0, "SyncEnvMan"
          chnset    1600, "SyncRate"
          chnset    1, "LFO_Shape"
          chnset    0, "LFO_Depth"
          chnset    5, "LFO_Rate"
          chnset    1, "LFO_Delay"
          chnset    2, "LFO_Rise"
          chnset    0, "AAtt"
          chnset    1.6, "ADec"
          chnset    0, "ASus"
          chnset    1, "ARel"
          chnset    1, "StMix"
          chnset    0.2, "RvbMix"
          chnset    0.8, "RvbSize"
          chnset    8000, "RvbCF"
          chnset    1, "V2Lev"
          chnset    0.8, "Vel"
          chnset    0.05, "Lev"
          endif
          if i(kpreset)==3 then
          chnset    3, "Waveform"
          chnset    1, "Voice2OnOff"
          chnset    -12, "SubSemis"
          chnset    0, "SubCents"
          chnset    2, "Attack"
          chnset    8, "Decay"
          chnset    0.2, "Sustain"
          chnset    6, "Release"
          chnset    -2, "Minimum"
          chnset    1.7, "Maximum"
          chnset    0, "SyncEnvMan"
          chnset    440, "SyncRate"
          chnset    6, "LFO_Shape"
          chnset    0.3, "LFO_Depth"
          chnset    2.3, "LFO_Rate"
          chnset    1, "LFO_Delay"
          chnset    2, "LFO_Rise"
          chnset    0.01, "AAtt"
          chnset    0.1, "ADec"
          chnset    0.6, "ASus"
          chnset    0.2, "ARel"
          chnset    1, "StMix"
          chnset    0.2, "RvbMix"
          chnset    0.8, "RvbSize"
          chnset    8000, "RvbCF"
          chnset    1, "V2Lev"
          chnset    0.5, "Vel"
          chnset    0.05, "Lev"
          endif
          if i(kpreset)==4 then
          chnset    5, "Waveform"
          chnset    1, "Voice2OnOff"
          chnset    -24, "SubSemis"
          chnset    0, "SubCents"
          chnset    8, "Attack"
          chnset    0, "Decay"
          chnset    1, "Sustain"
          chnset    3.5, "Release"
          chnset    -8, "Minimum"
          chnset    -0.4, "Maximum"
          chnset    0, "SyncEnvMan"
          chnset    440, "SyncRate"
          chnset    1, "LFO_Shape"
          chnset    0.5, "LFO_Depth"
          chnset    5, "LFO_Rate"
          chnset    0, "LFO_Delay"
          chnset    3, "LFO_Rise"
          chnset    1, "AAtt"
          chnset    0, "ADec"
          chnset    1, "ASus"
          chnset    6, "ARel"
          chnset    1, "StMix"
          chnset    0.2, "RvbMix"
          chnset    0.8, "RvbSize"
          chnset    8000, "RvbCF"
          chnset    1, "V2Lev"
          chnset    0.5, "Vel"
          chnset    0.05, "Lev"
          endif
          if i(kpreset)==5 then
          chnset    13, "Waveform"
          chnset    0, "Voice2OnOff"
          chnset    -12, "SubSemis"
          chnset    0, "SubCents"
          chnset    0, "Attack"
          chnset    5, "Decay"
          chnset    0.22, "Sustain"
          chnset    5, "Release"
          chnset    -4.5, "Minimum"
          chnset    0, "Maximum"
          chnset    0, "SyncEnvMan"
          chnset    440, "SyncRate"
          chnset    1, "LFO_Shape"
          chnset    0, "LFO_Depth"
          chnset    5, "LFO_Rate"
          chnset    1, "LFO_Delay"
          chnset    2, "LFO_Rise"
          chnset    0, "AAtt"
          chnset    8, "ADec"
          chnset    0, "ASus"
          chnset    8, "ARel"
          chnset    1, "StMix"
          chnset    0.2, "RvbMix"
          chnset    0.8, "RvbSize"
          chnset    8000, "RvbCF"
          chnset    1, "V2Lev"
          chnset    0.5, "Vel"
          chnset    0.05, "Lev"
          endif
          if i(kpreset)==6 then
          chnset    10, "Waveform"
          chnset    0, "Voice2OnOff"
          chnset    -12, "SubSemis"
          chnset    0, "SubCents"
          chnset    0, "Attack"
          chnset    5, "Decay"
          chnset    0.22, "Sustain"
          chnset    5, "Release"
          chnset    -4.5, "Minimum"
          chnset    4, "Maximum"
          chnset    0, "SyncEnvMan"
          chnset    440, "SyncRate"
          chnset    1, "LFO_Shape"
          chnset    0, "LFO_Depth"
          chnset    5, "LFO_Rate"
          chnset    1, "LFO_Delay"
          chnset    2, "LFO_Rise"
          chnset    0, "AAtt"
          chnset    8, "ADec"
          chnset    0, "ASus"
          chnset    8, "ARel"
          chnset    1, "StMix"
          chnset    0.2, "RvbMix"
          chnset    0.8, "RvbSize"
          chnset    8000, "RvbCF"
          chnset    1, "V2Lev"
          chnset    0.5, "Vel"
          chnset    0.05, "Lev"
          endif
          if i(kpreset)==7 then
          chnset    4, "Waveform"
          chnset    0, "Voice2OnOff"
          chnset    -12, "SubSemis"
          chnset    0, "SubCents"
          chnset    2, "Attack"
          chnset    5, "Decay"
          chnset    1, "Sustain"
          chnset    5, "Release"
          chnset    -4, "Minimum"
          chnset    -4.01, "Maximum"
          chnset    0, "SyncEnvMan"
          chnset    440, "SyncRate"
          chnset    2, "LFO_Shape"
          chnset    1.3, "LFO_Depth"
          chnset    0.1, "LFO_Rate"
          chnset    0, "LFO_Delay"
          chnset    0, "LFO_Rise"
          chnset    0.05, "AAtt"
          chnset    8, "ADec"
          chnset    1, "ASus"
          chnset    8, "ARel"
          chnset    1, "StMix"
          chnset    0.2, "RvbMix"
          chnset    0.8, "RvbSize"
          chnset    8000, "RvbCF"
          chnset    1, "V2Lev"
          chnset    0.5, "Vel"
          chnset    0.05, "Lev"
          endif
          if i(kpreset)==8 then
          chnset    3, "Waveform"
          chnset    1, "Voice2OnOff"
          chnset    -12, "SubSemis"
          chnset    -30, "SubCents"
          chnset    3, "Attack"
          chnset    5, "Decay"
          chnset    0, "Sustain"
          chnset    5, "Release"
          chnset    -5.4, "Minimum"
          chnset    -1, "Maximum"
          chnset    0, "SyncEnvMan"
          chnset    440, "SyncRate"
          chnset    5, "LFO_Shape"
          chnset    4, "LFO_Depth"
          chnset    3.36, "LFO_Rate"
          chnset    0, "LFO_Delay"
          chnset    0, "LFO_Rise"
          chnset    0.05, "AAtt"
          chnset    8, "ADec"
          chnset    1, "ASus"
          chnset    8, "ARel"
          chnset    1, "StMix"
          chnset    0.2, "RvbMix"
          chnset    0.8, "RvbSize"
          chnset    8000, "RvbCF"
          chnset    1, "V2Lev"
          chnset    0.5, "Vel"
          chnset    0.05, "Lev"
          endif
          if i(kpreset)==9 then
          chnset    1, "Waveform"
          chnset    1, "Voice2OnOff"
          chnset    7, "SubSemis"
          chnset    0, "SubCents"
          chnset    0, "Attack"
          chnset    0.5, "Decay"
          chnset    0, "Sustain"
          chnset    2.5, "Release"
          chnset    -2.47, "Minimum"
          chnset    1.57, "Maximum"
          chnset    0, "SyncEnvMan"
          chnset    440, "SyncRate"
          chnset    3, "LFO_Shape"
          chnset    1.3, "LFO_Depth"
          chnset    3.1, "LFO_Rate"
          chnset    0, "LFO_Delay"
          chnset    0, "LFO_Rise"
          chnset    0, "AAtt"
          chnset    0.1, "ADec"
          chnset    1, "ASus"
          chnset    2.4, "ARel"
          chnset    1, "StMix"
          chnset    0.2, "RvbMix"
          chnset    0.8, "RvbSize"
          chnset    8000, "RvbCF"
          chnset    1, "V2Lev"
          chnset    0.5, "Vel"
          chnset    0.05, "Lev"
          endif
          if i(kpreset)==10 then
          chnset    5, "Waveform"
          chnset    1, "Voice2OnOff"
          chnset    0, "SubSemis"
          chnset    61, "SubCents"
          chnset    0.1, "Attack"
          chnset    2, "Decay"
          chnset    0, "Sustain"
          chnset    2.4, "Release"
          chnset    -5.5, "Minimum"
          chnset    2, "Maximum"
          chnset    0.5, "SyncEnvMan"
          chnset    90, "SyncRate"
          chnset    6, "LFO_Shape"
          chnset    0.4, "LFO_Depth"
          chnset    30, "LFO_Rate"
          chnset    0, "LFO_Delay"
          chnset    0, "LFO_Rise"
          chnset    0, "AAtt"
          chnset    0, "ADec"
          chnset    1, "ASus"
          chnset    2.4, "ARel"
          chnset    1, "StMix"
          chnset    0.2, "RvbMix"
          chnset    0.8, "RvbSize"
          chnset    8000, "RvbCF"
          chnset    1, "V2Lev"
          chnset    0.8, "Vel"
          chnset    0.05, "Lev"
          endif
          rireturn
          endif

          endin

          instr     2                                           ; MIDI triggered instrument
icps      =         cpsmidinn(p4)
inum      =         p4
iVel      =         i(gkVel)*p5/127
iVel      +=        1-i(gkVel)

; sync trigger envelope
iAttack   =         2                                           ; Sync trigger envelope: Attack, 0 to 8
iDecay    =         5                                           ; Sync trigger envelope: Decay, 0 to 8
iSustain  =         1                                           ; Sync trigger envelope: Sustain, 0 to 1
iRelease  =         5                                           ; Sync trigger envelope: Release, 0 to 8
iMinimum  =         -0.6                                        ; Sync trigger envelope: Minimum, -8 to 4
iMaximum  =         -0.7                                        ; Sync trigger envelope: Maximum, -8 to 4
kcps      linsegr   0, iAttack+0.0001, 1, iDecay+0.0001, iSustain, iRelease+0.0001, 0
kcps      *=        iVel
kcps      scale     kcps, iMaximum, iMinimum
acps      =         icps * octave(a(kcps))

acps      ntrpol    acps, a(gkSyncRate), gkSyncEnvMan

; sync trigger LFO
kLFO_Env  linseg    0.001, i(gkLFO_Delay)+0.0001, 0.001, i(gkLFO_Rise)+0.0001, 1-0.001 ; lfo envelope
kLFO_Env  +=        -0.001
          if gkLFO_Shape==1 then
aLFO      poscil    gkLFO_Depth*kLFO_Env, gkLFO_Rate            ; sine
          elseif gkLFO_Shape==2 then
aLFO      lfo       gkLFO_Depth*kLFO_Env, gkLFO_Rate, 1         ; triangle
          elseif gkLFO_Shape==3 then
aLFO      lfo       gkLFO_Depth*kLFO_Env, gkLFO_Rate, 2         ; bipolar square
          elseif gkLFO_Shape==4 then
aLFO      lfo       gkLFO_Depth*kLFO_Env, gkLFO_Rate, 4         ; saw up
          elseif gkLFO_Shape==5 then
aLFO      lfo       gkLFO_Depth*kLFO_Env, gkLFO_Rate, 5         ; saw down
          elseif gkLFO_Shape==6 then
aLFO      rspline   -gkLFO_Depth*kLFO_Env, gkLFO_Depth*kLFO_Env, gkLFO_Rate, gkLFO_Rate*2 ; random
          endif
acps      *=        octave(aLFO)

; voice 1
          if i(gkWaveform)==1 then
iWaveform =         3000
          elseif i(gkWaveform)>5 then
iWaveform =         3000 + i(gkWaveform) - 5
          else
iWaveform =         2000 + i(gkWaveform)*1000 + inum
          endif
aPhaseMast, aSyncMast syncphasor icps, a(0)                     ;
aWndw     table3    aPhaseMast, giWndw, 1
aPhaseSlave, aSyncSlave syncphasor acps, aSyncMast
asig      table3    aPhaseSlave, iWaveform, 1
; anti-alias filter
asig      buthp     asig, icps
asig      buthp     asig, icps
asig      *=        aWndw

; voice 2
          if gkVoice2OnOff==1 then
aPhaseMast, aSyncMast syncphasor icps*gkSubTrans, a(0)
aWndw     tablei    aPhaseMast, giWndw, 1
aPhaseSlave, aSyncSlave syncphasor acps, aSyncMast
asig2     tablei    aPhaseSlave, iWaveform, 1
; anti-alias filter
asig2     buthp     asig2, icps*gkSubTrans
asig2     buthp     asig2, icps*gkSubTrans
asig2     *=        aWndw
asig      +=        asig2*gkV2Lev
          endif

; amplitude envelope
; sync trigger envelope
iAAtt     =         0.05                                        ; Amplitude envelope: Attack, 0 to 8
iADec     =         0.5                                         ; Amplitude envelope: Decay, 0 to 8
iASus     =         1                                           ; Amplitude envelope: Sustain, 0 to 1
iARel     =         5                                           ; Amplitude envelope: Release, 0 to 8
kEnv      linsegr   0, iAAtt+0.0001, 1, iADec+0.0001, iASus, iARel+0.0001, 0
asig      *=        a(expcurve(kEnv, 4))

ivel      =         0.2*p5/127
          chnmix    asig*iVel, "Send"                           ; mix into global send channel

          endin

          instr     10                                          ; output
aSig      chnget    "Send"
aSig      *=        gkLev
; voicing filter
aSig      pareq     aSig, 150, ampdbfs(12), 0.01

; lowpass filter
iCF       =         4000
aSig      tone      aSig, iCF

; stereo processing
kDep      =         1                                           ; Chnget st depth
kRte      =         0.1                                         ; chnget "StRte"
kWid      =         (1*0.5) + 0.5
iMaxDel   =         0.03
kDlt1     rspline   1/kr, iMaxDel*kDep, kRte, kRte*2
kDlt2     rspline   1/kr, iMaxDel*kDep, kRte, kRte*2
kDlt1     limit     kDlt1, 1/kr, iMaxDel*kDep
kDlt2     limit     kDlt2, 1/kr, iMaxDel*kDep
aDel1     vdelay    aSig, a(kDlt1)*1000, iMaxDel*1000
aDel2     vdelay    aSig, a(kDlt2)*1000, iMaxDel*1000

kMix      init      1                                           ; Reverb: Width, 0 to 1
; aL  ntrpol aSig,aDel1*(1-kWid)  +  aDel2*kWid,     kMix
; aR  ntrpol aSig,aDel1*kWid      +  aDel2*(1-kWid), kMix
aL        ntrpol    aSig, aDel1, kMix
aR        ntrpol    aSig, aDel2, kMix

; reverb
kRvbMix   init      0.2                                         ; Reverb: Mix, 0 to 1
kRvbSize  init      0.8                                         ; Reverb: Size, 0 to 1
kRvbCF    =         8000                                        ; chnget "RvbCF"
aRvbL, aRvbR reverbsc  aL, aR, kRvbSize, kRvbCF
aL        ntrpol    aL, aRvbL, kRvbMix
aR        ntrpol    aR, aRvbR, kRvbMix

          outs      aL, aR
          chnclear  "Send"
          endin
</CsInstruments>
<CsScore>
i 1  0 40
i 10 0 40
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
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
