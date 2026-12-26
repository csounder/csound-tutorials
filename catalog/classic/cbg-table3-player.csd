<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-table3-player.csd: Table Player with Moving Loop Points
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr set by host

gichans   init      0
giFileLen init      0
giReady   init      0
gSfilepath =         "808loop.wav"
gkTabLen  init      2
gitri     ftgen     0, 0, 131072, 7, 0, 131072/2, 1, 131072/2, 0
gkEditMode init      2                              ; 1 = CAD 2 = sliders

          opcode    FileNameFromPath, S, S          ; Extract a file name (as a string) from a full path (also as a string)
Ssrc      xin                                       ; Read in the file path string
icnt      strlen    Ssrc                            ; Get the length of the file path string
LOOP:                                               ; Loop back to here when checking for a backslash
iasc      strchar   Ssrc, icnt                      ; Read ascii value of current letter for checking
          if iasc==92 igoto ESCAPE                  ; If it is a backslash, escape from loop
          loop_gt   icnt, 1, 0, LOOP                ; Loop back and decrement counter which is also used as an index into the string
ESCAPE:                                             ; Escape point once the backslash has been found
Sname     strsub    Ssrc, icnt+1, -1                ; Create a new string of just the file name
          xout      Sname                           ; Send it back to the caller instrument
          endop

          instr     1                               ; Read in widgets

gkloop    chnget    "loop"

gkLoopStart init      0                             ; Beginning
gkLoopLen init      0                               ; Length

gkLoopStart2 init      0                            ; Start, 0 to 1
gkLoopEnd2 init      1                              ; End, 0 to 1
gkPortamento init      0.01                         ; Portamento, 0 to 0.1

gkMOUSE_DOWN_LEFT chnget    "MOUSE_DOWN_LEFT"
gkMOUSE_DOWN_RIGHT chnget    "MOUSE_DOWN_RIGHT"     ; Read in mouse left click status

          if changed(gkLoopStart,gkLoopLen)==1 then
gkEditMode =         1                              ; Click-and-drag
          elseif changed(gkLoopStart2,gkLoopEnd2)==1||gkMOUSE_DOWN_RIGHT==1 then
gkEditMode =         2                              ; sliders
          endif

gkPlayStop init      0                              ; Play/stop
gktranspose =         0                             ; Transpose, -24 to 24
gkspeed   init      1                               ; Speed, 0 to 4
gkPchBndRng init      2                             ; Pitch bend, 0 to 24
gklevel   init      1                               ; Level, 0 to 3
gkmode    init      1                               ; Mode, 1 to 3: Forward | Backward | Fwd./Bwd.

gSfilepath =         "808loop.wav"
kNewFileTrg changed   gSfilepath                    ; if a new file is loaded generate a trigger
          if kNewFileTrg==1 then                    ; if a new file has been loaded...
          event     "i", 99, 0, 0                   ; call instrument to update sample storage function table
          endif

ktrig     trigger   gkPlayStop, 0.5, 0              ; if play button changes to 'play', generate a trigger
          schedkwhen ktrig, 0, 0, 2, 0, -1          ; start instr 2 playing a held note

ktrig1    changed   gktranspose                     ; if 'transpose' button is changed generate a '1' trigger
ktrig2    changed   gkspeed                         ; if 'speed' button is changed generate a '1' trigger

          if ktrig1==1 then                         ; if transpose control has been changed...
          chnset    semitone(gktranspose), "speed"  ; set speed according to transpose value
          elseif ktrig2==1 then                     ; if speed control has been changed...
          chnset    log2(abs(gkspeed))*12, "transpose" ; set transpose control according to speed value
          endif

; MOUSE SCRUBBING
kStartScrub trigger   gkMOUSE_DOWN_RIGHT, 0.5, 0
          if gkMOUSE_DOWN_RIGHT==1 then
          if kStartScrub==1 then
          reinit    RAMP_FUNC
          endif
RAMP_FUNC:
krampup   linseg    0, 0.001, 1
          rireturn
kMOUSE_X  chnget    "MOUSE_X"
kMOUSE_Y  chnget    "MOUSE_Y"
kMOUSE_X  =         (kMOUSE_X - 5) / 730
kMOUSE_Y  portk     1 - ((kMOUSE_Y - 5) / 175), krampup*0.05 ; SOME SMOOTHING OF DENSITY CHANGES VIA THE MOUSE ENHANCES PERFORMANCE RESULTS. MAKE ANY ADJUSTMENTS WITH ADDITIONAL CONSIDERATION OF guiRefresh VALUE
gkLoopStart2 limit     kMOUSE_X, 0, 1
gkLoopEnd2 limit     ((kMOUSE_Y^2) * (1-kMOUSE_X)) + kMOUSE_X, 0, 1
gktranspose =         ((kMOUSE_Y*2)-1)*gktranspose  ; , -gktranspose, gktranspose
          schedkwhen kStartScrub, 0, 0, 2, 0, -1
          else
gkptr     chnget    "ptr"

          endif

          endin

          instr     99                              ; load sound file
gichans   filenchnls gSfilepath                     ; derive the number of channels (mono=1,stereo=2) in the sound file
gitableL  ftgen     1, 0, 0, 1, gSfilepath, 0, 0, 1
giFileSamps =         nsamp(gitableL)               ; derive the file duration in samples
giFileLen filelen   gSfilepath                      ; derive the file duration in seconds
gkTabLen  init      ftlen(gitableL)                 ; table length in sample frames
          if gichans==2 then
gitableR  ftgen     2, 0, 0, 1, gSfilepath, 0, 0, 2
          endif
giReady   =         1                               ; if no string has yet been loaded giReady will be zero

; WRITE FILE NAME TO GUI
Sname     FileNameFromPath gSfilepath               ; Call UDO to extract file name from the full path

          endin

          instr     2                               ; Sample triggered by 'play/stop' button
          if gkPlayStop==0&&gkMOUSE_DOWN_RIGHT==0 then
          turnoff
          endif

          if giReady = 1 then                       ; i.e. if a file has been loaded

iAttTim   =         0.01                            ; Attack time, 0 to 5
iRelTim   =         0.05                            ; Release time, 0.01 to 5
          if iAttTim>0 then                         ; is amplitude envelope attack time is greater than zero...
kenv      linsegr   0, iAttTim, 1, iRelTim, 0       ; create an amplitude envelope with an attack, a sustain and a release segment (senses realtime release)
          else
kenv      linsegr   1, iRelTim, 0                   ; create an amplitude envelope with a sustain and a release segment (senses realtime release)
          endif
kenv      expcurve  kenv, 8                         ; remap amplitude value with a more natural curve
aenv      interp    kenv                            ; interpolate and create a-rate envelope
kporttime linseg    0, 0.001, 1                     ; portamento time function. (Rises quickly from zero to a held value.)
kspeed    portk     gkspeed, kporttime*gkPortamento ; apply portamento smoothing to changes in speed
klevel    portk     gklevel, kporttime*0.1          ; apply portamento smoothing to changes

          if gkEditMode==1 then                     ; click and drag edit mode
gkLoopLen limit     gkLoopLen, 1, giFileSamps       ; prevent loop lengths of zero
krate     =         (kspeed * sr) / gkLoopLen
arate     interp    krate
          if gkmode==1 then
aphasor   phasor    arate
          elseif gkmode==2 then
aphasor   phasor    -arate
          else
aphasor   poscil    1, -arate*0.5, gitri
          endif
          rireturn
aLoopStart interp    gkLoopStart
aLoopEnd  interp    gkLoopLen
aphasor   =         (aphasor*aLoopEnd)+aLoopStart
          if gichans==1 then                        ; if mono...
a1        table3    aphasor, gitableL
          outs      a1*aenv*klevel, a1*aenv*klevel  ; send mono audio to both outputs
          elseif gichans==2 then                    ; otherwise, if stereo...
a1        table3    aphasor, gitableL
a2        table3    aphasor, gitableR
          outs      a1*aenv*klevel, a2*aenv*klevel  ; send stereo signal to outputs
          endif

          elseif gkEditMode==2 then                 ; sliders edit mode
kLoopStart portk     gkLoopStart2, kporttime*gkPortamento
kLoopEnd  portk     gkLoopEnd2, kporttime*gkPortamento
kLoopEnd  =         (kLoopEnd=kLoopStart?kLoopEnd+0.001 : kLoopEnd)

kLoopLen  =         abs(kLoopEnd-kLoopStart)
kdir      =         (kLoopEnd>kLoopStart?1 : -1)

krate     divz      kspeed, kLoopLen*giFileLen, 1
arate     interp    krate
          if gkmode==1 then                         ; fwd
aphasor   phasor    arate*kdir
          elseif gkmode==2 then                     ; bwd
aphasor   phasor    -arate*kdir
          else                                      ; fwd-bwd
aphasor   poscil    1, -arate*0.5*kdir, gitri
          endif
; aphasor     phasor    arate*kdir
kLoopStart min       kLoopStart, kLoopEnd
aLoopStart interp    kLoopStart
aLoopLen  interp    kLoopLen
aphasor   =         (aphasor*aLoopLen)+aLoopStart

          if gichans==1 then                        ; if mono...
a1        table3    aphasor, gitableL, 1
          outs      a1*aenv*klevel, a1*aenv*klevel  ; send mono audio to both outputs
          elseif gichans==2 then                    ; otherwise, if stereo...
a1        table3    aphasor, gitableL, 1
a2        table3    aphasor, gitableR, 1
          outs      a1*aenv*klevel, a2*aenv*klevel  ; send stereo signal to outputs
          endif

          endif

          endif

; print scrubber
          if(metro(20)==1) then
kscrubber downsamp  aphasor

          endif

          endin

          instr     3                               ; sample triggered by midi note
kporttime linseg    0, 0.001, 0.05                  ; portamento time function. (Rises quickly from zero to a held value.)
icps      =         cpsmidinn(p4)                   ; read in midi note data as cycles per second
iamp      =         1*p5/127                        ; read in midi velocity (as a value within the range 0 - 1)
iMidiRef  =         60                              ; MidiRef, 0 to 127
kPchBnd   =         0                               ; Read in pitch bend
kPchBnd   *=        gkPchBndRng
kPchBnd   portk     kPchBnd, kporttime

          if giReady = 1 then                       ; i.e. if a file has been loaded
iAttTim   =         0.01                            ; Attack time, 0 to 5
iRelTim   =         0.05                            ; Release time, 0.01 to 5
          if iAttTim>0 then                         ; is amplitude envelope attack time is greater than zero...
kenv      linsegr   0, iAttTim, 1, iRelTim, 0       ; create an amplitude envelope with an attack, a sustain and a release segment (senses realtime release)
          else
kenv      linsegr   1, iRelTim, 0                   ; create an amplitude envelope with a sustain and a release segment (senses realtime release)
          endif
kenv      expcurve  kenv, 8                         ; remap amplitude value with a more natural curve
aenv      interp    kenv                            ; interpolate and create a-rate envelope
ispeed    =         icps/cpsmidinn(iMidiRef)        ; derive playback speed from note played in relation to a reference note (MIDI note 60 / middle C)
klevel    portk     gklevel, kporttime              ; apply portamento smoothing to changes in level

          if gkEditMode==1 then                     ; click and drag edit mode
gkLoopLen limit     gkLoopLen, 1, giFileSamps       ; prevent loop lengths of zero
krate     =         ispeed * sr / gkLoopLen
arate     interp    krate
          if gkmode==1 then
aphasor   phasor    arate
          elseif gkmode==2 then
aphasor   phasor    -arate
          else
aphasor   poscil    1, -arate*0.5, gitri
          endif
aLoopStart interp    gkLoopStart
aLoopEnd  interp    gkLoopLen
aphasor   =         (aphasor*aLoopEnd)+aLoopStart
          if gichans==1 then                        ; if mono...
a1        table3    aphasor, gitableL
          outs      a1*aenv*klevel*iamp*(1-gkMOUSE_DOWN_LEFT), a1*aenv*klevel*iamp*(1-gkMOUSE_DOWN_LEFT) ; send mono audio to both outputs
          elseif gichans==2 then                    ; otherwise, if stereo...
a1        table3    aphasor, gitableL
a2        table3    aphasor, gitableR
          outs      a1*aenv*klevel*iamp*(1-gkMOUSE_DOWN_LEFT), a2*aenv*klevel*iamp*(1-gkMOUSE_DOWN_LEFT) ; send stereo signal to outputs
          endif

          elseif gkEditMode==2 then                 ; sliders edit mode
kLoopStart portk     gkLoopStart2, kporttime
kLoopEnd  portk     gkLoopEnd2, kporttime
kLoopEnd  =         (kLoopEnd=kLoopStart?kLoopEnd+0.001 : kLoopEnd)
kLoopLen  =         abs(kLoopEnd-kLoopStart)
kdir      =         (kLoopEnd>kLoopStart?1 : -1)
krate     divz      ispeed, kLoopLen*giFileLen, 1
arate     interp    krate
          if gkmode==1 then                         ; fwd
aphasor   phasor    arate*kdir
          elseif gkmode==2 then                     ; bwd
aphasor   phasor    -arate*kdir
          else                                      ; fwd-bwd
aphasor   poscil    1, -arate*0.5*kdir, gitri
          endif
kLoopStart min       kLoopStart, kLoopEnd
aLoopStart interp    kLoopStart
aLoopLen  interp    kLoopLen
aphasor   =         (aphasor*aLoopLen)+aLoopStart

          if gichans==1 then                        ; if mono...
a1        table3    aphasor, gitableL, 1
          outs      a1*aenv*klevel*iamp, a1*aenv*klevel*iamp ; send mono audio to both outputs
          elseif gichans==2 then                    ; otherwise, if stereo...
a1        table3    aphasor, gitableL, 1
a2        table3    aphasor, gitableR, 1
          outs      a1*aenv*klevel*iamp, a2*aenv*klevel*iamp ; send stereo signal to outputs
          endif
          endif
          endif

          if active(p1)==1 then                     ; only print scrubber for first note
          if(metro(20)==1) then
kscrubber downsamp  aphasor

          endif
          endif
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
