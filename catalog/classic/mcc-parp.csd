<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-parp.csd: Someone Learns the Trombone
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

          opcode    lineto2, k, kk
kinput, ktime xin
ktrig     changed   kinput, ktime                    ; reset trigger
          if ktrig==1 then                           ; if new note has been received or if portamento time has been changed...
          reinit    RESTART
          endif
RESTART:                                             ; restart 'linseg' envelope
          if i(ktime)==0 then                        ; 'linseg' fails if duration is zero...
koutput   =         i(kinput)                        ; ...in which case output simply equals input
          else
koutput   linseg    i(koutput), i(ktime), i(kinput)  ; linseg envelope from old value to new value
          endif
          rireturn
          xout      koutput
          endop

; FUNCTION TABLES MAP NOTE NUMBERS TO BREATH POWER (AMPSCL) AND OUTPUT LEVEL IN AN ATTEMPT TO PROVIDE A MORE PLAYABLE INSTRUMENT
giAmpScl  ftgen     0, 0, 128, -25, 0, 0.001, 30, 0.01, 36, 0.04, 48, 0.1, 60, 0.2, 72, 0.4, 84, 1.5, 96, 4, 108, 10, 128, 20
giLevScl  ftgen     0, 0, 128, -25, 0, 10, 30, 6, 36, 4, 48, 1.6, 60, 1, 72, 0.6, 84, 0.15, 96, 0.05, 108, 0.02, 128, 0.01

; EACH NOTE PLAYED MAPS TO A DIFFERENT (RANDOM BUT REPEATABLE) PANNING LOCATION
giPanDist ftgen     0, 0, 128, 21, 1, 1
gasendL, gasendR init      0                         ; REVERB SEND VARIABLE

          instr     1
kPortTime linseg    0, 0.001, 0.05

kamp      init      1                                ; Breath, 0.001 to 10
gkamp     portk     kamp, kPortTime                  ; SMOOTH CHANGES
gktens    init      0.75                             ; Tension: Offset, 0 to 5
gkoutamp  init      3                                ; Level, 0.001 to 100
gkTRndDep init      0.1                              ; Tension: Modulation depth, 0 to 0.8
gkTRndRte init      8                                ; Tension: Modulation rate, 0.01 to 100
gkPanDep  init      1                                ; Spread, 0 to 1
kStereo   init      1                                ; Stereo, 0 to 1
gkStereo  portk     kStereo, kPortTime               ; SMOOTH CHANGES
gkRvbMix  init      0.5                              ; Reverb: Mix, 0 to 1
gkRvbSize init      0.005                            ; Reverb: Size, 0 to 1
gkRvbDamp init      1                                ; Reverb: Damp, 0 to 1
gkMonoPoly init      1                               ; Mono
gkPortTime init      0.9                             ; Portamento time, 0 to 5
          endin

givfn     ftgenonce 0, 0, 256, 10, 1                 ; VIBRATO WAVEFORM (A SINE WAVE) - (VIBRATO IS NOT USED)

          instr     2                                ; RESPONDS TO MIDI NOTES PLAYED
inum      =         p4                               ; READ IN NOTE NUMBER
gknum     =         inum                             ; ASSIGN TO K-RATE GLOBAL VARIABLE FOR NOTE NUMBER (NEEDED IN MONOPHONIC LEGATO MODE)
iactive   active    3                                ; SENSE NUMBER OF ACTIVE NOTES IN SOUNDING INSTRUMENT
          if i(gkMonoPoly)==0&&iactive==0 then       ; IF MONOPHONIC/LEGATO MODE AND THIS IS THE FIRST NOTE PLAYED...
          event_i   "i", 3, 0, -1                    ; START SOUNDING INSTRUMENT WITH A HELD NOTE
          elseif i(gkMonoPoly)==1 then               ; OTHERWISE IF POLYPHONIC MODE
aL, aR    subinstr  3, inum                          ; CALL SOUNDING INSTRUMENT AS A SUBINSTRUMENT
          endif                                      ; END OF CONDITIONAL BRANCHING
          endin

          instr     3                                ; SOUNDING INSTRUMENT
          if active:k(2)==0 then                     ; IF ALL MIDI NOTES (INSTR 2 RESPONDS TO MIDI) ARE RELEASED...
          turnoff                                    ; TURN THIS INSTRUMENT OFF (ALLOW RELEASE SEGMENTS TO COMPLETE)
          endif                                      ; END OF CONDITIONAL BRANCHING
kPortTime linseg    0, 0.001, 1                      ; PORTAMENTO FUNCTION RAMPS UP RAPIDLY FROM ZERO TO A HELD VALUE OF '1'

          if release:k()==1 kgoto SKIP               ; IF NOTE IS IN RELEASE STAGE DO NOT READ IN ANY NEW NOTE VALUES
          if i(gkMonoPoly)==0 then                   ; IF MONOPHONIC/LEGATO MODE...
knum      lineto2   gknum, kPortTime*gkPortTime      ; ...GLIDE TO NEW NOTE VALUES (NOTE NUMBER IS DEFINED BY NEWEST MIDI NOTE PLAYED)
          elseif i(gkMonoPoly)==1 then               ; OTHERWISE (POLYPHONIC MODE)
knum      init      p4                               ; NOTE IS JUST DEFINED BY p4 VALUE SENT BY THE SUBINSTR OPCODE IN INSTR 2
          endif                                      ; END OF CONDITIONAL BRANCHING
SKIP:                                                ; JUMP TO HERE IF IN RELEASE STAGE

ktensrnd  rspline   -gkTRndDep, gkTRndDep, gkTRndRte, gkTRndRte*3 ; RANDOM SPLINE FUNCTION USED TO MODULATE LIP TENSION PARAMETER

ktensenv  transeg   -0.2, .02, 4, 0
ktensrnd  +=        ktensenv

kAmpScl   tablei    knum, giAmpScl                   ; READ AMP (BREATH POWER) SCALING VALUE ACCORDING NOTE NUMBER
asig      wgbrass   gkamp*kAmpScl, cpsmidinn(knum), gktens+ktensrnd, 0.01, 0, 0, givfn, 1 ; GENERATE A WGBRASS TONE
kLevScl   tablei    knum, giLevScl                   ; READ OUTPUT LEVEL SCALING VALUE ACCORDING NOTE NUMBER
asig      *=        kLevScl                          ; APPLY LEVEL SCALING VALUE

kPan      tablei    knum, giPanDist                  ; READ IN PAN POSITION FOR THE NOTE PLAYED FROM RANDOM DISTRIBUTION TABLE
aL, aR    pan2      asig, (kPan*gkPanDep) + (0.5*(1-gkPanDep)) ; CREATE STEREO (PANNED) SIGNALS

          if gkStereo>0 then
kRndDelL  rspline   0, 0.04*gkStereo, 0.1, 0.2       ; SPLINIC RANDOM DELAY TIME (LEFT CHANNEL)
kRndDelR  rspline   0, 0.04*gkStereo, 0.1, 0.2       ; SPLINIC RANDOM DELAY TIME (RIGHT CHANNEL)
kRndDelL  limit     kRndDelL, 0, 0.04                ; CONSTRAIN POSSIBLE OUT OF RANGE VALUE
kRndDelR  limit     kRndDelR, 0, 0.04
aRndDelL  interp    kRndDelL                         ; CONVERT TO A-RATE WITH LINER INTERPOLATION
aRndDelR  interp    kRndDelR
aL        vdelay    aL, 0.1+(aRndDelL*1000), 0.1 + 40 ; CREATE SHORT DELAY VERSIONS OF BOTH CHANNELS WITH DIFFERENT DELAY TIMES
aR        vdelay    aR, 0.1+(aRndDelR*1000), 0.1 + 40
          endif

kenv      linsegr   1, 0.1, 0                        ; ANTI-CLICK ENVELOPE
aL        *=        kenv                             ; APPLY ENVELOPE
aR        *=        kenv
gasendL   +=        aL                               ; MIX IN BOTH CHANNELS TO SEND SIGNAL FOR INSTR 99 (REVERB AND OUTPUT)
gasendR   +=        aR

          endin

          instr     99                               ; REVERB AND OUTPUT
aL, aR    freeverb  gasendL, gasendR, gkRvbSize, gkRvbDamp ; FREEVERBED SIGNALS
aL        ntrpol    gasendL/2, aL, gkRvbMix          ; MIX DRY/WET
aR        ntrpol    gasendR/2, aR, gkRvbMix
          outs      (aL*gkoutamp)*4.1, (aR*gkoutamp)*4.1 ; SEND DRY/WET MIX TO OUTPUTS
          clear     gasendL, gasendR                 ; CLEAR AUDIO SEND SIGNALS
          endin

          instr     100
kPreset   init      1                                ; Preset, 1 to 5: Preset 1 | Preset 2 | Preset 3 | Preset 4 | Preset 5

          if changed(kPreset)==1 then
          reinit    SendPreset
SendPreset:
          if i(kPreset)==1 then
; amp 'tens  'TRndDep'TRndRte'MonoPoly'PortTime'PanDep'Stereo'RvbMix'RvbSize'RvbDamp'outamp)
          chnset    1, "amp"
          chnset    0.75, "tens"
          chnset    0.1, "TRndDep"
          chnset    8, "TRndRte"
          chnset    1, "MonoPoly"
          chnset    0.9, "PortTime"
          chnset    1, "PanDep"
          chnset    1, "Stereo"
          chnset    0.5, "RvbMix"
          chnset    0.005, "RvbSize"
          chnset    1, "RvbDamp"
          chnset    3, "outamp"
          elseif i(kPreset)==2 then
          chnset    0.54, "amp"
          chnset    0.64, "tens"
          chnset    0.0, "TRndDep"
          chnset    0.1, "TRndRte"
          chnset    1, "MonoPoly"
          chnset    0.8, "PortTime"
          chnset    0.5, "PanDep"
          chnset    0.27, "Stereo"
          chnset    0.5, "RvbMix"
          chnset    0.005, "RvbSize"
          chnset    1, "RvbDamp"
          chnset    3, "outamp"
          elseif i(kPreset)==3 then
          chnset    0.79, "amp"
          chnset    0.64, "tens"
          chnset    0.065, "TRndDep"
          chnset    1.82, "TRndRte"
          chnset    1, "MonoPoly"
          chnset    0.7, "PortTime"
          chnset    1, "PanDep"
          chnset    0.3, "Stereo"
          chnset    0.5, "RvbMix"
          chnset    0.005, "RvbSize"
          chnset    1, "RvbDamp"
          chnset    3, "outamp"
          elseif i(kPreset)==4 then
          chnset    0.46, "amp"
          chnset    2.70, "tens"
          chnset    0.131, "TRndDep"
          chnset    32, "TRndRte"
          chnset    1, "MonoPoly"
          chnset    0.6, "PortTime"
          chnset    0.75, "PanDep"
          chnset    0.5, "Stereo"
          chnset    0.5, "RvbMix"
          chnset    0.005, "RvbSize"
          chnset    1, "RvbDamp"
          chnset    3, "outamp"
          elseif i(kPreset)==5 then
          chnset    0.77, "amp"
          chnset    0.63, "tens"
          chnset    0.065, "TRndDep"
          chnset    1.82, "TRndRte"
          chnset    0, "MonoPoly"
          chnset    1.7, "PortTime"
          chnset    1, "PanDep"
          chnset    0.22, "Stereo"
          chnset    1, "RvbMix"
          chnset    0.64, "RvbSize"
          chnset    1, "RvbDamp"
          chnset    3, "outamp"
          endif
          endif
          endin
</CsInstruments>
<CsScore>
i 1   0   40  ; READ IN WIDGETS
i 3   0.1 3  60  ; INITIAL DUMMY NOTE - NEEDED TO PREVENT FIRST PLAYED NOTE FROM BEING SILENT. THIS IS A BIT MYSTERIOUS.
i 99  0   40  ; REVERB AND OUTPUT
i 100 0   40  ; PRESETS
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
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
