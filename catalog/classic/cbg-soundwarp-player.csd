<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-soundwarp-player.csd: Granular Player with Sndwarp
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gichans   init      0
giFileLen init      0
giReady   init      0
gSfilepath =         "808loop.wav"

; WINDOWING FUNCTIONS USED TO DYNAMICALLY SHAPE THE GRAINS
; NUM | INIT_TIME | SIZE | GEN_ROUTINE | PARTIAL_NUM | STRENGTH | PHASE
; GRAIN ENVELOPE WINDOW FUNCTION TABLES:
; giwfn1    ftgen    0,  0, 131072,  20,   1, 1                     ; HANNING
giwfn1    ftgen     0, 0, 131072, 9, 0.5, 1, 0      ; HALF SINE
giwfn2    ftgen     0, 0, 131072, 7, 0, 3072, 1, 128000, 0 ; PERCUSSIVE - STRAIGHT SEGMENTS
giwfn3    ftgen     0, 0, 131072, 5, .001, 3072, 1, 128000, .001 ; PERCUSSIVE - EXPONENTIAL SEGMENTS
giwfn4    ftgen     0, 0, 131072, 7, 0, 1536, 1, 128000, 1, 1536, 0 ; GATE - WITH DE-CLICKING RAMP UP AND RAMP DOWN SEGMENTS
giwfn5    ftgen     0, 0, 131072, 7, 0, 128000, 1, 3072, 0 ; REVERSE PERCUSSIVE - STRAIGHT SEGMENTS
giwfn6    ftgen     0, 0, 131072, 5, .001, 128000, 1, 3072, .001 ; REVERSE PERCUSSIVE - EXPONENTIAL SEGMENTS

          instr     1
gkloop    chnget    "loop"
gkPlayStop init      0                              ; Play/stop
gkfreeze  =         0                               ; Freeze
gkfreeze  =         1-gkfreeze
gktranspose =         0                             ; Transpose, -48 to 48
gkoverlap init      100                             ; Overlaps, 1 to 500
gkgrsize  init      1600                            ; Size, 1 to 40000
gkgrsizeOS init      0.5                            ; Size offset, 0 to 5
gkshape   init      1                               ; Shape, 1 to 6: Hanning | Perc.1 | Perc.2 | Gate | Rev.Perc.1 | Rev.Perc.2
gkmode    init      1                               ; Mode, 1 to 3: Speed | Pointer | Region

gkspeed   init      1                               ; Speed, 0 to 5
gkptrOS   init      0                               ; Ptr offset, 0 to 1
gkport    init      0.01                            ; Portamento, 0 to 30
kporttime linseg    0, 0.001, 1
gkinskip  init      0                               ; Start in the file, 0 to 1
gklevel   init      0.4                             ; Level, 0 to 1
gkLoopStart init      0                             ; Beginning
gkLoopLen init      0                               ; Length
gkPchBndRng init      2                             ; Pitch bend, 0 to 24

; SHOW OR HIDE WIDGETS
kchange   changed   gkmode
          if(kchange==1) then
          if gkmode==1 then

          endif
          if gkmode==2 then

          endif
          if gkmode==3 then

          endif
          endif

gSfilepath =         "808loop.wav"
kNewFileTrg changed   gSfilepath                    ; if a new file is loaded generate a trigger
          if kNewFileTrg==1 then                    ; if a new file has been loaded...
          event     "i", 99, 0, 0                   ; call instrument to update sample storage function table
          endif

ktrig     trigger   gkPlayStop, 0.5, 0
          schedkwhen ktrig, 0, 0, 2, 0, -1

; MOUSE SCRUBBING
gkMOUSE_DOWN_RIGHT chnget    "MOUSE_DOWN_RIGHT"     ; Read in mouse left click status
kStartScrub trigger   gkMOUSE_DOWN_RIGHT, 0.5, 0
          if gkMOUSE_DOWN_RIGHT==1 then
gkmode    =         2
          if kStartScrub==1 then
          reinit    RAMP_FUNC
          endif
RAMP_FUNC:
krampup   linseg    0, 0.001, 1
          rireturn
kMOUSE_X  chnget    "MOUSE_X"
kMOUSE_Y  chnget    "MOUSE_Y"
kMOUSE_X  =         (kMOUSE_X - 5) / 825
kMOUSE_Y  portk     1 - ((kMOUSE_Y - 5) / 175), krampup*0.05 ; SOME SMOOTHING OF DENSITY CHANGES VIA THE MOUSE ENHANCES PERFORMANCE RESULTS. MAKE ANY ADJUSTMENTS WITH ADDITIONAL CONSIDERATION OF guiRefresh VALUE
; ;printk2 kMOUSE_Y
gkptr     limit     kMOUSE_X, 0, 1
gklevel   limit     kMOUSE_Y^2, 0, 1
gktranspose =         ((kMOUSE_Y*2)-1)*gktranspose  ; , -gktranspose, gktranspose
          schedkwhen kStartScrub, 0, 0, 2, 0, -1
          else
kptr      init      0.5                             ; Pointer, 0 to 1
gkptr     portk     kptr, gkport * kporttime

          endif

          endin

          instr     99                              ; load sound file
gichans   filenchnls gSfilepath                     ; derive the number of channels (mono=1,stereo=2) in the sound file
giFileLen filelen   gSfilepath                      ; derive the number of channels (mono=1,stereo=2) in the sound file
gitableL  ftgen     1, 0, 0, 1, gSfilepath, 0, 0, 1
          if gichans==2 then
gitableR  ftgen     2, 0, 0, 1, gSfilepath, 0, 0, 2
          endif
giReady   =         1                               ; if no string has yet been loaded giReady will be zero

          endin

          instr     2                               ; triggered by 'play/stop' button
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

kporttime linseg    0, 0.001, 0.02                  ; portamento time function. (Rises quickly from zero to a held value.)

kspeed    portk     gkspeed, kporttime
kptr      portk     gkptr, kporttime

ktranspose portk     gktranspose, kporttime*3       ;

ktrig     changed   gkshape, gkoverlap, gkgrsize, gkgrsizeOS, gkmode, gkinskip
          if ktrig==1 then
          reinit    UPDATE
          endif
UPDATE:

iwfn      =         i(gkshape) + giwfn1 - 1
imode     =         i(gkmode) - 1

          if imode==0 then                          ; timestretch mode
iPMode    =         0                               ; pointer mode
kwarp     =         1/(kspeed*gkfreeze)
ibeg      =         i(gkinskip) * giFileLen
kscrubber init      ibeg*sr
kscrubber +=        kspeed*ksmps*gkfreeze
          elseif imode==1 then                      ; pointer mode
iPMode    =         1                               ; pointer mode
kwarp     =         giFileLen * kptr
ibeg      =         0
kptrOS    random    0, (giFileLen - kwarp) * gkptrOS
kwarp     =         kwarp + kptrOS
kscrubber =         (kwarp + kptrOS) * sr
          else                                      ; region mode
iPMode    =         1                               ; sndwarp mode used in region mode will be pointer mode
kwarp     random    gkLoopStart/sr, (gkLoopStart+gkLoopLen)/sr
ibeg      =         0
kscrubber =         kwarp * sr
          endif

apch      interp    semitone(ktranspose)
klevel    portk     gklevel/(i(gkoverlap)^0.25), kporttime ; apply portamento smoothing to changes in level

; ; note that:
; ; 1. grain size offset is expressed as a factor of the grain size
; ; 2. grain size offsets are *only* added, therefore compensation is made to the grain size so that the average grain size remains the same, regardless of the setting for grain size offset

          if gichans==1 then                        ; if mono...
a1        sndwarp   klevel, kwarp, apch, gitableL, ibeg, i(gkgrsize) - (i(gkgrsize) * i(gkgrsizeOS) * 0.5), \
                      i(gkgrsize) * i(gkgrsizeOS), i(gkoverlap), iwfn, iPMode
          outs      (a1*aenv)*.75, (a1*aenv)*.75    ; send mono audio to both outputs
          elseif gichans==2 then                    ; otherwise, if stereo...
a1        sndwarp   klevel, kwarp, apch, gitableL, ibeg, i(gkgrsize) - (i(gkgrsize) * i(gkgrsizeOS) * 0.5), \
                      i(gkgrsize) * i(gkgrsizeOS), i(gkoverlap), iwfn, iPMode
a2        sndwarp   klevel, kwarp, apch, gitableR, ibeg, i(gkgrsize) - (i(gkgrsize) * i(gkgrsizeOS) * 0.5), \
                      i(gkgrsize) * i(gkgrsizeOS), i(gkoverlap), iwfn, iPMode
          outs      (a1*aenv)*.75, (a2*aenv)*.75    ; send stereo signal to outputs
          endif
          rireturn
          endif

; print scrubber
          if(metro(10)==1) then

          endif

          endin

          instr     3                               ; MIDI triggered instrument
icps      =         cpsmidinn(p4)                   ; read in midi note data as cycles per second
iamp      =         1*p5/127                        ; read in midi velocity (as a value within the range 0 - 1)
kPchBnd   =         0                               ; Read in pitch bend
kPchBnd   *=        gkPchBndRng
iAttTim   =         0.01                            ; Attack time, 0 to 5
iRelTim   =         0.05                            ; Release time, 0.01 to 5
iMidiRef  =         60                              ; MidiRef, 0 to 127
iFrqRatio =         icps/cpsmidinn(iMidiRef)        ; derive playback speed from note played in relation to a reference note (MIDI note 60 / middle C)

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

kporttime linseg    0, 0.001, 0.05                  ; portamento time function. (Rises quickly from zero to a held value.)

kspeed    portk     gkspeed, kporttime
kptr      portk     gkptr, kporttime
kPchBnd   portk     kPchBnd, kporttime

ktrig     changed   gkshape, gkoverlap, gkgrsize, gkgrsizeOS, gkmode, gkinskip
          if ktrig==1 then
          reinit    UPDATE
          endif
UPDATE:

iwfn      =         i(gkshape) + giwfn1 - 1
imode     =         i(gkmode) - 1

          if imode==0 then                          ; timestretch mode
kwarp     =         1/(kspeed*gkfreeze)
ibeg      =         i(gkinskip) * giFileLen
kscrubber init      ibeg*sr
kscrubber +=        kspeed*ksmps*gkfreeze
          elseif imode==1 then                      ; pointer mode
kwarp     =         giFileLen * kptr
kptrOS    random    0, (giFileLen - kwarp) * gkptrOS
kwarp     =         kwarp + kptrOS
ibeg      =         0
kscrubber =         (kwarp + kptrOS) * sr
          else                                      ; region mode
imode     =         1                               ; sndwarp mode used in region mode will be pointer mode
kwarp     random    gkLoopStart/sr, (gkLoopStart+gkLoopLen)/sr
ibeg      =         0
kscrubber =         kwarp * sr
          endif

klevel    portk     gklevel/(i(gkoverlap)^0.25), kporttime ; apply portamento smoothing to changes in level

          if gichans==1 then                        ; if mono...
a1        sndwarp   klevel*iamp, kwarp, a(iFrqRatio*semitone:k(kPchBnd)), gitableL, ibeg, \
                      i(gkgrsize) - (i(gkgrsize) * i(gkgrsizeOS) * 0.5), i(gkgrsize) * i(gkgrsizeOS), i(gkoverlap), \
                      iwfn, imode
          outs      (a1*aenv)*.75, (a1*aenv)*.75    ; send mono audio to both outputs
          elseif gichans==2 then                    ; otherwise, if stereo...
a1        sndwarp   klevel*iamp, kwarp, a(iFrqRatio*semitone:k(kPchBnd)), gitableL, ibeg, \
                      i(gkgrsize) - (i(gkgrsize) * i(gkgrsizeOS) * 0.5), i(gkgrsize) * i(gkgrsizeOS), i(gkoverlap), \
                      iwfn, imode
a2        sndwarp   klevel*iamp, kwarp, a(iFrqRatio*semitone:k(kPchBnd)), gitableR, ibeg, \
                      i(gkgrsize) - (i(gkgrsize) * i(gkgrsizeOS) * 0.5), i(gkgrsize) * i(gkgrsizeOS), i(gkoverlap), \
                      iwfn, imode
          outs      (a1*aenv)*.75, (a2*aenv)*.75    ; send stereo signal to outputs
          endif
          rireturn
          endif

iactive   active    p1
          if iactive==1 then
          if imode==0 then                          ; timestretch mode
kscrubber init      0
kscrubber +=        kspeed*ksmps*gkfreeze
          else                                      ; pointer mode
kptrOS    random    0, (giFileLen - kwarp) * gkptrOS
kwarp     =         kwarp + kptrOS
kscrubber =         (kwarp + kptrOS) * sr
          endif

; print scrubber
          if(metro(10)==1) then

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
