<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-syncgrain-player.csd: Granular Player with Syncgrain
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gichans   init      0
giReady   init      0
gSfilepath =         "808loop.wav"

; WINDOWING FUNCTIONS USED TO DYNAMICALLY SHAPE THE GRAINS
; NUM | INIT_TIME | SIZE | GEN_ROUTINE | PARTIAL_NUM | STRENGTH | PHASE
; GRAIN ENVELOPE WINDOW FUNCTION TABLES:
giwfn1    ftgen     0, 0, 131072, 20, 2, 1     ; HANNING
giwfn2    ftgen     0, 0, 131072, 7, 0, 3072, 1, 128000, 0 ; PERCUSSIVE - STRAIGHT SEGMENTS
giwfn3    ftgen     0, 0, 131072, 5, .001, 3072, 1, 128000, .001 ; PERCUSSIVE - EXPONENTIAL SEGMENTS
giwfn4    ftgen     0, 0, 131072, 7, 0, 1536, 1, 128000, 1, 1536, 0 ; GATE - WITH DE-CLICKING RAMP UP AND RAMP DOWN SEGMENTS
giwfn5    ftgen     0, 0, 131072, 7, 0, 128000, 1, 3072, 0 ; REVERSE PERCUSSIVE - STRAIGHT SEGMENTS
giwfn6    ftgen     0, 0, 131072, 5, .001, 128000, 1, 3072, .001 ; REVERSE PERCUSSIVE - EXPONENTIAL SEGMENTS

          instr     1
gkloop    chnget    "loop"
gkPlayStop init      0                         ; Play/stop
gktranspose init      0                        ; Transpose, -24 to 24
gkTransposeOS init      0                      ; Transposition offset, 0 to 12
gkdensity init      40                         ; Density, 0.5 to 400
gkDensOS  init      0                          ; Density offset, 0 to 5
gkgrsize  init      0.1                        ; Size, 0.001 to 1
gkSizeOS  init      0                          ; Size offset, 0 to 5
gkshape   init      1                          ; Shape, 1 to 6: Hanning | Perc.1 | Perc.2 | Gate | Rev.Perc.1 | Rev.Perc.2
gkspeed   init      1                          ; Speed, -2 to 2
gklevel   init      1                          ; Level, 0 to 3
gkfreeze  =         0                          ; Freeze
gkfreeze  =         1-gkfreeze
gkPchBndRng init      2                        ; Pitch bend, 0 to 24

gSfilepath =         "808loop.wav"
kNewFileTrg changed   gSfilepath               ; if a new file is loaded generate a trigger
          if kNewFileTrg==1 then               ; if a new file has been loaded...
          event     "i", 99, 0, 0              ; call instrument to update sample storage function table
          endif

ktrig     trigger   gkPlayStop, 0.5, 0
          schedkwhen ktrig, 0, 0, 2, 0, -1
          endin

          instr     99                         ; load sound file
gichans   filenchnls gSfilepath                ; derive the number of channels (mono=1,stereo=2) in the sound file
gitableL  ftgen     1, 0, 0, 1, gSfilepath, 0, 0, 1
          if gichans==2 then
gitableR  ftgen     2, 0, 0, 1, gSfilepath, 0, 0, 2
          endif
giReady   =         1                          ; if no string has yet been loaded giReady will be zero

          endin

          instr     2                          ; triggered by 'play/stop' button
          if gkPlayStop==0 then
          turnoff
          endif
          if giReady = 1 then                  ; i.e. if a file has been loaded
iAttTim   =         0                          ; Attack time, 0 to 5
iRelTim   =         0.05                       ; Release time, 0.01 to 5
          if iAttTim>0 then                    ; is amplitude envelope attack time is greater than zero...
kenv      linsegr   0, iAttTim, 1, iRelTim, 0  ; create an amplitude envelope with an attack, a sustain and a release segment (senses realtime release)
          else
kenv      linsegr   1, iRelTim, 0              ; create an amplitude envelope with a sustain and a release segment (senses realtime release)
          endif
kenv      expcurve  kenv, 8                    ; remap amplitude value with a more natural curve
aenv      interp    kenv                       ; interpolate and create a-rate envelope
kporttime linseg    0, 0.001, 0.05             ; portamento time function. (Rises quickly from zero to a held value.)
kdensity  portk     gkdensity, kporttime       ; apply portamento smoothing to changes in speed
kprate    portk     gkspeed, kporttime
klevel    portk     gklevel, kporttime         ; apply portamento smoothing to changes in level

kDensOS   gauss     gkDensOS
kDensMlt  =         octave(kDensOS)
kdensity  =         kdensity * kDensMlt

ktranspose portk     gktranspose, kporttime    ;
kTransposeOS gauss     gkTransposeOS
ktranspose =         ktranspose + kTransposeOS

kSizeOS   rand      gkSizeOS
kgrsize   =         gkgrsize * octave(kSizeOS)

giolaps   =         5000

ktrig     changed   gkshape
          if ktrig==1 then
          reinit    UPDATE
          endif
UPDATE:

iwfn      =         i(gkshape) + giwfn1 - 1
          if gichans==1 then                   ; if mono...
a1        syncgrain klevel, kdensity, semitone(ktranspose), kgrsize, (kprate*gkfreeze)/(kdensity*kgrsize), gitableL, iwfn, giolaps
          outs      a1*aenv, a1*aenv           ; send mono audio to both outputs
          elseif gichans==2 then               ; otherwise, if stereo...
a1        syncgrain klevel, kdensity, semitone(ktranspose), kgrsize, (kprate*gkfreeze)/(kdensity*kgrsize), gitableL, iwfn, giolaps
a2        syncgrain klevel, kdensity, semitone(ktranspose), kgrsize, (kprate*gkfreeze)/(kdensity*kgrsize), gitableR, iwfn, giolaps
          outs      a1*aenv, a2*aenv           ; send stereo signal to outputs
          endif
          rireturn
          endif
          endin

          instr     3
icps      =         cpsmidinn(p4)              ; read in midi note data as cycles per second
iamp      =         1*p5/127                   ; read in midi velocity (as a value within the range 0 - 1)
kPchBnd   =         0                          ; Read in pitch bend
kPchBnd   *=        gkPchBndRng
iAttTim   =         0                          ; Attack time, 0 to 5
iRelTim   =         0.05                       ; Release time, 0.01 to 5
iMidiRef  =         60                         ; MidiRef, 0 to 127
iFrqRatio =         icps/cpsmidinn(iMidiRef)   ; derive playback speed from note played in relation to a reference note (MIDI note 60 / middle C)

          if giReady = 1 then                  ; i.e. if a file has been loaded
iAttTim   =         0                          ; Attack time, 0 to 5
iRelTim   =         0.05                       ; Release time, 0.01 to 5
          if iAttTim>0 then                    ; is amplitude envelope attack time is greater than zero...
kenv      linsegr   0, iAttTim, 1, iRelTim, 0  ; create an amplitude envelope with an attack, a sustain and a release segment (senses realtime release)
          else
kenv      linsegr   1, iRelTim, 0              ; create an amplitude envelope with a sustain and a release segment (senses realtime release)
          endif
kenv      expcurve  kenv, 8                    ; remap amplitude value with a more natural curve
aenv      interp    kenv                       ; interpolate and create a-rate envelope
kporttime linseg    0, 0.001, 0.05             ; portamento time function. (Rises quickly from zero to a held value.)
kdensity  portk     gkdensity, kporttime       ; apply portamento smoothing to changes in speed
kprate    portk     gkspeed, kporttime
klevel    portk     gklevel, kporttime         ; apply portamento smoothing to changes in level
kPchBnd   portk     kPchBnd, kporttime

kDensOS   gauss     gkDensOS
kDensMlt  =         octave(kDensOS)
kdensity  =         kdensity * kDensMlt

kSizeOS   rand      gkSizeOS
kgrsize   =         gkgrsize * octave(kSizeOS)

giolaps   =         5000

ktrig     changed   gkshape
          if ktrig==1 then
          reinit    UPDATE
          endif
UPDATE:

iwfn      =         i(gkshape) + giwfn1 - 1
          if gichans==1 then                   ; if mono...
a1        syncgrain klevel*iamp, kdensity, iFrqRatio*semitone:k(kPchBnd), kgrsize, (kprate*gkfreeze)/(kdensity*kgrsize), gitableL, iwfn, giolaps
          outs      a1*aenv, a1*aenv           ; send mono audio to both outputs
          elseif gichans==2 then               ; otherwise, if stereo...
a1        syncgrain klevel*iamp, kdensity, iFrqRatio*semitone:k(kPchBnd), kgrsize, (kprate*gkfreeze)/(kdensity*kgrsize), gitableL, iwfn, giolaps
a2        syncgrain klevel*iamp, kdensity, iFrqRatio*semitone:k(kPchBnd), kgrsize, (kprate*gkfreeze)/(kdensity*kgrsize), gitableR, iwfn, giolaps
          outs      a1*aenv, a2*aenv           ; send stereo signal to outputs
          endif
          rireturn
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
