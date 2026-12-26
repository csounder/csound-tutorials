<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-fog-player.csd: Granular Player with FOG
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr set by host

gichans   init      0
giReady   init      0
gSfilepath =         "808loop.wav"

giTriangle ftgen     0, 0, 4097, 20, 3

; CURE USED TO FORM ATTACK AND DECAY PORTIONS OF EACH GRAIN
; NUM | INIT_TIME | SIZE | GEN_ROUTINE |  PARTIAL_NUMBER_1 | STRENGTH_1 | PHASE_1 | DC_OFFSET_1
giattdec  ftgen     0, 0, 524288, 19, 0.5, 0.5, 270, 0.5 ; I.E. A RISING SIGMOID

          opcode    NextPowerOf2i, i, i
iInval    xin
icount    =         1
LOOP:
          if 2^icount>iInval then
          goto DONE
          else
icount    =         icount + 1
          goto LOOP
          endif
DONE:
          xout      2^icount
          endop

          opcode    FileNameFromPath, S, S    ; Extract a file name (as a string) from a full path (also as a string)
Ssrc      xin                                 ; Read in the file path string
icnt      strlen    Ssrc                      ; Get the length of the file path string
LOOP:                                         ; Loop back to here when checking for a backslash
iasc      strchar   Ssrc, icnt                ; Read ascii value of current letter for checking
          if iasc==92 igoto ESCAPE            ; If it is a backslash, escape from loop
          loop_gt   icnt, 1, 0, LOOP          ; Loop back and decrement counter which is also used as an index into the string
ESCAPE:                                       ; Escape point once the backslash has been found
Sname     strsub    Ssrc, icnt+1, -1          ; Create a new string of just the file name
          xout      Sname                     ; Send it back to the caller instrument
          endop

          opcode    ParallelWidgets, k, SS
SStr1, SStr2 xin
k1        chnget    SStr1
k2        chnget    SStr2
          if changed:k(k1)==1 then
          chnset    k1, SStr2
          elseif changed:k(k2)==1 then
          chnset    k2, SStr1
          endif
          xout      k1
          endop

          instr     1
kRampUp   linseg    0, 0.001, 1
gkport    init      0.01                      ; Voice 2: Portamento, 0 to 30
gkloop    chnget    "loop"
gkPlayStop init      0                        ; Voice 2: Play/stop
gkPhsMode init      2                         ; Voice 2: Ptr mode, 1 to 2: Manual | Speed

gklevel   =         0.7                       ; Control level, 0 to 3
gklevel   port      gklevel, 0.05
gkpch     =         1                         ; Voice 2: Transpose, -2 to 2
gkpch     portk     gkpch, kRampUp * 1        ; 0.1
gkspd     init      1                         ; Voice 2: Speed, -2 to 2
gkfreeze  init      0                         ; Voice 2: Freeze
gkrange   init      1                         ; Voice 2: Range, 0.01 to 1
gkshape   init      1                         ; Voice 2: Shape, 1 to 3: phasor | tri. | sine
gkTransMode init      1                       ; Voice 2: Transposition mode, 1 to 2: Grain by Grain | Continuous

gkOctDiv  init      0                         ; Voice 2: Octave division, 0 to 8
gkband    init      3                         ; Grain envelope: Bandwidth, 0 to 100
gkris     init      0.01                      ; Grain envelope: Rise, 0.001 to 0.2
gkdec     init      0.01                      ; Grain envelope: Decay, 0.001 to 0.2
gkdur     init      0.2                       ; Grain envelope: Duration, 0.01 to 2
gkfmd     init      0                         ; Randomize: Transposition modulation, 0 to 1
gkpmd     init      0.0055                    ; Randomize: Ptr modulation, 0 to 1
gkDensRnd init      0                         ; Randomize: Density modulation, 0 to 2
gkAmpRnd  init      0                         ; Randomize: Amplitude modulation, 0 to 1
gkDensLFODep init      0                      ; LFO: Density, -2 to 2
gkAmpLFODep init      0                       ; LFO: Amplitude, -1 to 1
gkLFORte  init      0.1                       ; LFO: Rate, 0.01 to 8
gkDualOnOff init      0                       ; Voice 2: On
gkDensRatio ParallelWidgets "DensRatio", "DensRatioN"
gkPtrDiff ParallelWidgets "PtrDiff", "PtrDiffN"
gkTransDiff ParallelWidgets "TransDiff", "TransDiffN"
gkPtrDiff port      gkPtrDiff, 0.1
gkDelay   =         0                         ; Voice 2: Delay, 0 to 1
gkDelay   port      gkDelay, 0.1

          if changed(gkPhsMode)==1 then
          if gkPhsMode==1 then

          elseif gkPhsMode==2 then

          endif
          endif

gSfilepath =         "808loop.wav"
kNewFileTrg changed   gSfilepath              ; if a new file is loaded generate a trigger
          if kNewFileTrg==1 then              ; if a new file has been loaded...
          event     "i", 99, 0, 0             ; call instrument to update sample storage function table
          endif

; START/STOP SOUNDING INSTRUMENT
ktrig     trigger   gkPlayStop, 0.5, 0
          schedkwhen ktrig, 0, 0, 2, 0, -1

; MOUSE SCRUBBING
gkMOUSE_DOWN_RIGHT chnget    "MOUSE_DOWN_RIGHT" ; Read in mouse left click status
kStartScrub trigger   gkMOUSE_DOWN_RIGHT, 0.5, 0
          if gkMOUSE_DOWN_RIGHT==1 then
          if kStartScrub==1 then
          reinit    RAMP_FUNC
          endif
RAMP_FUNC:
krampup   linseg    0, 0.001, 1
          rireturn
kMOUSE_X  chnget    "MOUSE_X"
kMOUSE_X  portk     kMOUSE_X, gkport*kRampUp
kMOUSE_Y  chnget    "MOUSE_Y"
kMOUSE_X  =         (kMOUSE_X - 5) / 1120
kMOUSE_Y  portk     1 - ((kMOUSE_Y - 5) / 175), krampup*0.05 ; SOME SMOOTHING OF DENSITY CHANGES IA THE MOUSE ENHANCES PERFORMANCE RESULTS. MAKE ANY ADJUSTMENTS WITH ADDITIONAL CONSIDERATION OF guiRefresh VALUE
gkphs     limit     kMOUSE_X, 0, 1
gkdens    limit     ((kMOUSE_Y^3) * 502) - 2, 0, 500
          schedkwhen kStartScrub, 0, 0, 2, 0, -1
          else
gkphs     =         0                         ; Voice 2: Manual, 0 to 1
gkphs     portk     gkphs, gkport*kRampUp
gkdens    init      50                        ; Voice 2: Density, 1 to 500
          endif

; Record
kRecOut   init      0                         ; Voice 2: REC
          if changed:k(kRecOut)==1 then
          if kRecOut==1 then
          event     "i", 1000, 0, -1
          else
          turnoff2  1000, 0, 1
          endif
          endif

          endin

          instr     99                        ; load sound file
gichans   filenchnls gSfilepath               ; derie the number of channels (mono=1,stereo=2) in the sound file
iFtlen    NextPowerOf2i filelen:i(gSfilepath)*sr
gitableL  ftgen     1, 0, iFtlen, 1, gSfilepath, 0, 0, 1
          if gichans==2 then
gitableR  ftgen     2, 0, iFtlen, 1, gSfilepath, 0, 0, 2
          endif
giReady   =         1                         ; if no string has yet been loaded giReady will be zero

; WRITE FILE NAME TO GUI
Sname     FileNameFromPath gSfilepath         ; Call UDO to extract file name from the full path

          endin

          instr     2                         ; triggered by 'play/stop' button
          if gkPlayStop==0&&gkMOUSE_DOWN_RIGHT==0 then
          turnoff
          endif
          if giReady = 1 then                 ; i.e. if a file has been loaded

; ENELOPE
iAttTim   =         0                         ; Envelope: Attack, 0 to 5
iRelTim   =         0.05                      ; Envelope: Release, 0.01 to 5
          if iAttTim>0 then                   ; is amplitude enelope attack time is greater than zero...
kenv      linsegr   0, iAttTim, 1, iRelTim, 0 ; create an amplitude enelope with an attack, a sustain and a release segment (senses realtime release)
          else
kenv      linsegr   1, iRelTim, 0             ; create an amplitude enelope with a sustain and a release segment (senses realtime release)
          endif
kenv      expcurve  kenv, 8                   ; remap amplitude value with a more natural cure
aenv      interp    kenv                      ; interpolate and create a-rate enelope

kporttime linseg    0, 0.001, 0.05            ; portamento time function. (Rises quickly from zero to a held value.)

kSwitch   changed   gkTransMode
          if kSwitch==1 then                  ; IF I-RATE ARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                     ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif
START:

kPmdRnd   unirand   gkpmd

          if gkPhsMode==1||gkMOUSE_DOWN_RIGHT==1 then
kptr      portk     gkphs+kPmdRnd, kporttime  ; PORTAMENTO IS APPLIED TO SMOOTH VALUE CHANGES IA THE FLTK SLIDERS
kptr      mirror    kptr, 0, 1
kptr      =         kptr * (nsamp(1)/ftlen(1))
aptr      interp    kptr                      ; A NEW A-RATE ARIABLE (aptr) IS CREATED BASE ON kptr
          else
          if gkshape==1 then
kptr      phasor    (gkspd * sr * (1-gkfreeze))/(nsamp(1) * gkrange)
          elseif gkshape==2 then
kptr      oscili    1, (gkspd * sr * (1-gkfreeze))/(nsamp(1) * gkrange), giTriangle
          elseif gkshape==3 then
kptr      oscili    0.5, (gkspd * sr * (1-gkfreeze))/(nsamp(1) * gkrange)
kptr      +=        0.5
          endif
kptr      =         kptr * (nsamp(1)/ftlen(1)) * gkrange
kptr      +=        (gkphs+kPmdRnd) * (nsamp(1)/ftlen(1))
kptr      mirror    kptr, 0, nsamp(1)/ftlen(1)
          endif
aptr      interp    kptr

iNumOverLaps =         2000
itotdur   =         3600

kPchRnd   bexprnd   gkfmd                     ; random pitch
kpch      =         gkpch * octave(kPchRnd)

kRndTrig  init      1
; kdens        init    30                    ; set to initial widget value
kDensRnd  bexprnd   gkDensRnd                 ; randomh -gkDensRnd, gkDensRnd, kdens
kdens     =         gkdens * octave(kDensRnd)
kRndTrig  metro     kdens

; amplitude random modulation
kAmpRnd   random    0, gkAmpRnd
klevel    =         gklevel-sqrt(kAmpRnd)

; LFO
kDensLFO  poscil    gkDensLFODep, gkLFORte
kdens     =         kdens * octave(kDensLFO)
kAmpLFO   poscil    gkAmpLFODep*0.5, gkLFORte
klevel    *=        1-((kAmpLFO+(abs(gkAmpLFODep)*0.5))^2)

          if gichans==1 then                  ; if mono...
a1        fog       klevel, kdens, kpch, aptr, gkOctDiv, gkband, gkris, gkdur, gkdec, iNumOverLaps, 1, giattdec, itotdur, 0, i(gkTransMode)-1, 1
          if gkDualOnOff==1 then
a1b       fog       klevel, kdens*gkDensRatio, kpch*octave(gkTransDiff), aptr+(gkPtrDiff*nsamp(1)/ftlen(1)), gkOctDiv, \
                      gkband, gkris, gkdur, gkdec, iNumOverLaps, 1, giattdec, itotdur, 0, i(gkTransMode)-1, 1
          if gkDelay>0 then
a1b       vdelay    a1b, (gkDelay*1000)/gkdens, 1000
          endif
a1        +=        a1b
          endif
          outs      (a1*aenv)*2.3, (a1*aenv)*2.3 ; send mono audio to both outputs
          elseif gichans==2 then              ; otherwise, if stereo...
a1        fog       klevel, kdens, kpch, aptr, gkOctDiv, gkband, gkris, gkdur, gkdec, iNumOverLaps, 1, giattdec, itotdur, 0, i(gkTransMode)-1, 1
a2        fog       klevel, kdens, kpch, aptr, gkOctDiv, gkband, gkris, gkdur, gkdec, iNumOverLaps, 2, giattdec, itotdur, 0, i(gkTransMode)-1, 1
          if gkDualOnOff==1 then
a1b       fog       klevel, kdens*gkDensRatio, kpch*octave(gkTransDiff), aptr+(gkPtrDiff*nsamp(1)/ftlen(1)), gkOctDiv, \
                      gkband, gkris, gkdur, gkdec, iNumOverLaps, 1, giattdec, itotdur, 0, i(gkTransMode)-1, 1
a2b       fog       klevel, kdens*gkDensRatio, kpch*octave(gkTransDiff), aptr+(gkPtrDiff*nsamp(1)/ftlen(1)), gkOctDiv, \
                      gkband, gkris, gkdur, gkdec, iNumOverLaps, 2, giattdec, itotdur, 0, i(gkTransMode)-1, 1
          if gkDelay>0 then
a1b       vdelay    a1b, (gkDelay*1000)/gkdens, 1000
a2b       vdelay    a2b, (gkDelay*1000)/gkdens, 1000
          endif
a1        +=        a1b
a2        +=        a2b
          endif
          outs      (a1*aenv)*2.3, (a2*aenv)*2.3 ; send stereo signal to outputs
          endif
          rireturn

          endif
          endin

          instr     3
icps      =         cpsmidinn(p4)             ; read in midi note data as cycles per second
iamp      =         1*p5/127                  ; read in midi elocity (as a value within the range 0 - 1)
kBend     init      0
iAttTim   =         0                         ; Envelope: Attack, 0 to 5
iRelTim   =         0.05                      ; Envelope: Release, 0.01 to 5
iMidiRef  =         60                        ; MidiRef, 0 to 127
iFrqRatio =         icps/cpsmidinn(iMidiRef)  ; derive playback speed from note played in relation to a reference note (MIDI note 60 / middle C)

          if giReady = 1 then                 ; i.e. if a file has been loaded
iAttTim   =         0                         ; Envelope: Attack, 0 to 5
iRelTim   =         0.05                      ; Envelope: Release, 0.01 to 5
          if iAttTim>0 then                   ; is amplitude enelope attack time is greater than zero...
kenv      linsegr   0, iAttTim, 1, iRelTim, 0 ; create an amplitude enelope with an attack, a sustain and a release segment (senses realtime release)
          else
kenv      linsegr   1, iRelTim, 0             ; create an amplitude enelope with a sustain and a release segment (senses realtime release)
          endif
kenv      expcurve  kenv, 8                   ; remap amplitude value with a more natural cure
aenv      interp    kenv                      ; interpolate and create a-rate enelope

kporttime linseg    0, 0.001, 0.05            ; portamento time function. (Rises quickly from zero to a held value.)

kBend     portk     kBend, kporttime

kSwitch   changed   gkTransMode
          if kSwitch==1 then                  ; IF I-RATE ARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                     ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif
START:

kPmdRnd   unirand   gkpmd

          if gkPhsMode==1 then
kptr      portk     gkphs+kPmdRnd, kporttime  ; PORTAMENTO IS APPLIED TO SMOOTH VALUE CHANGES IA THE FLTK SLIDERS
kptr      mirror    kptr, 0, 1
kptr      =         kptr * (nsamp(1)/ftlen(1))
aptr      interp    kptr                      ; A NEW A-RATE ARIABLE (aptr) IS CREATED BASE ON kptr
          else
          if gkshape==1 then
kptr      phasor    (gkspd * sr * (1-gkfreeze))/(nsamp(1) * gkrange)
          elseif gkshape==2 then
kptr      oscili    1, (gkspd * sr * (1-gkfreeze))/(nsamp(1) * gkrange), giTriangle
          elseif gkshape==3 then
kptr      oscili    0.5, (gkspd * sr * (1-gkfreeze))/(nsamp(1) * gkrange)
kptr      +=        0.5
          endif
kptr      =         kptr * (nsamp(1)/ftlen(1)) * gkrange
kptr      +=        (gkphs+kPmdRnd) * (nsamp(1)/ftlen(1))
kptr      mirror    kptr, 0, nsamp(1)/ftlen(1)
          endif
aptr      interp    kptr

iNumOverLaps =         2000
itotdur   =         3600

kPchRnd   bexprnd   gkfmd                     ; random pitch
kpch      =         iFrqRatio * octave(kPchRnd)
gklevel   *=        iamp

kRndTrig  init      1
kDensRnd  bexprnd   gkDensRnd
kdens     =         gkdens * octave(kDensRnd)
kRndTrig  metro     kdens

; amplitude random modulation
kAmpRnd   random    0, gkAmpRnd
klevel    =         gklevel-sqrt(kAmpRnd)

; LFO
kDensLFO  poscil    gkDensLFODep, gkLFORte
kdens     =         gkdens * octave(kDensLFO)
kAmpLFO   poscil    gkAmpLFODep*0.5, gkLFORte
klevel    *=        1-((kAmpLFO+(abs(gkAmpLFODep)*0.5))^2)

          if gichans==1 then                  ; if mono...
a1        fog       klevel, kdens, kpch * semitone(kBend), aptr, gkOctDiv, gkband, gkris, gkdur, gkdec, iNumOverLaps, \
                      1, giattdec, itotdur, 0, i(gkTransMode)-1, 1
          if gkDualOnOff==1 then
a1b       fog       klevel, kdens*gkDensRatio, kpch*octave(gkTransDiff) * semitone(kBend), \
                      aptr+(gkPtrDiff*nsamp(1)/ftlen(1)), gkOctDiv, gkband, gkris, gkdur, gkdec, iNumOverLaps, 1, \
                      giattdec, itotdur, 0, i(gkTransMode)-1, 1
          if gkDelay>0 then
a1b       vdelay    a1b, (gkDelay*1000)/gkdens, 1000
          endif
a1        +=        a1b
          endif
          outs      (a1*aenv)*2.3, (a1*aenv)*2.3 ; send mono audio to both outputs
          elseif gichans==2 then              ; otherwise, if stereo...
a1        fog       klevel, kdens, kpch * semitone(kBend), aptr, gkOctDiv, gkband, gkris, gkdur, gkdec, iNumOverLaps, \
                      1, giattdec, itotdur, 0, i(gkTransMode)-1, 1
a2        fog       klevel, kdens, kpch * semitone(kBend), aptr, gkOctDiv, gkband, gkris, gkdur, gkdec, iNumOverLaps, \
                      2, giattdec, itotdur, 0, i(gkTransMode)-1, 1
          if gkDualOnOff==1 then
a1b       fog       klevel, kdens*gkDensRatio, kpch*octave(gkTransDiff) * semitone(kBend), \
                      aptr+(gkPtrDiff*nsamp(1)/ftlen(1)), gkOctDiv, gkband, gkris, gkdur, gkdec, iNumOverLaps, 1, \
                      giattdec, itotdur, 0, i(gkTransMode)-1, 1
a2b       fog       klevel, kdens*gkDensRatio, kpch*octave(gkTransDiff) * semitone(kBend), \
                      aptr+(gkPtrDiff*nsamp(1)/ftlen(1)), gkOctDiv, gkband, gkris, gkdur, gkdec, iNumOverLaps, 2, \
                      giattdec, itotdur, 0, i(gkTransMode)-1, 1
          if gkDelay>0 then
a1b       vdelay    a1b, (gkDelay*1000)/gkdens, 1000
a2b       vdelay    a2b, (gkDelay*1000)/gkdens, 1000
          endif
a1        +=        a1b
a2        +=        a2b
          endif
          outs      (a1*aenv)*2.3, (a2*aenv)*2.3 ; send stereo signal to outputs
          endif
          rireturn

          endif

          endin

; record
          instr     1000
a1, a2    monitor

ilen      strlen    gSfilepath                ; Derive string length.
SOutputName strsub    gSfilepath, 0, ilen-4   ; Remove ".wav"
SOutputName strcat    SOutputName, "_Fog_"    ; Add suffix
iDate     date
SDate     sprintf   "%i", iDate
SOutputName strcat    SOutputName, SDate      ; Add date
SOutputName strcat    SOutputName, ".wav"     ; Add extension
          fout      SOutputName, 8, a1, a2

          endin
</CsInstruments>
<CsScore>
i 99 0 0  ; read the sound file
i 1  0 36
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 0   0.57 48 100
i 3 0.6 0.57 55 80
i 3 1.2 0.57 60 90
i 3 1.8 0.57 63 85
i 3 2.4 0.57 67 95
i 3 3   0.57 72 110
i 3 3.6 0.57 70 90
i 3 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
