<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-granule-player.csd: Granular Player with Granule
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gichans   init      0
giFileLen init      0
giReady   init      0
gSfilepath =         "808loop.wav"

          instr     1
kporttime linseg    0, 0.001, 0.02
gkPlayStop init      0             ; Play/stop
gkfreeze  chnget    "freeze"
gkfreeze  =         1-gkfreeze
gkAmp     =         0.5            ; Level, 0 to 1
gkNVoice  =         32             ; N voices, 1 to 128
gkAmp     /=        gkNVoice^0.8
gkNPitches init      1             ; Transpositions: Number of pitches, 0 to 4
gkNVoice  limit     gkNVoice, gkNPitches, 128 ; can't be lower than number of pitch shift voices
gkSpeedRatio init      1           ; Speed ratio, 0.01 to 20
gkmode    init      3              ; Grain mode, 1 to 3: Reverse | Random | Forward
gkGSize   =         0.05           ; Grain size: Size, 0.01 to 1
gkGSize   portk     gkGSize, kporttime
gkGSizeOS init      30             ; Grain size: Gr size offset, 0 to 100
katt      init      30             ; Grain size: Gr attack, 0 to 100
kdec      init      30             ; Grain size: Gr decay, 0 to 100
          if (katt+kdec)>100 then
gkatt     =         int(katt * (100/(katt+kdec)))
gkdec     =         int(kdec * (100/(katt+kdec)))
          else
gkatt     =         katt
gkdec     =         kdec
          endif
gkGap     init      0              ; Grain gap, 0 to 10
gkGapOS   init      10             ; Gap offset, 0 to 100
gkPitch1  init      0              ; Transpositions: Pitch 1, -24 to 24
gkPitch2  init      0              ; Transpositions: Pitch 2, -24 to 24
gkPitch3  init      0              ; Transpositions: Pitch 3, -24 to 24
gkPitch4  init      0              ; Transpositions: Pitch 4, -24 to 24
gkInskip  init      0              ; Start, 0 to 0.99
gkInskipOS init      0             ; Start offset, 0 to 1

gSfilepath =         "808loop.wav"
kNewFileTrg changed   gSfilepath   ; if a new file is loaded generate a trigger
          if kNewFileTrg==1 then   ; if a new file has been loaded...
          event     "i", 99, 0, 0  ; call instrument to update sample storage function table
          endif

ktrig     trigger   gkPlayStop, 0.5, 0
          schedkwhen ktrig, 0, 0, 2, 0, -1

          endin

          instr     99             ; load sound file
gichans   filenchnls gSfilepath    ; derive the number of channels (mono=1,stereo=2) in the sound file
giFileLen filelen   gSfilepath     ; derive the number of channels (mono=1,stereo=2) in the sound file
gitableL  ftgen     1, 0, 0, 1, gSfilepath, 0, 0, 1
          if gichans==2 then
gitableR  ftgen     2, 0, 0, 1, gSfilepath, 0, 0, 2
          endif
giReady   =         1              ; if no string has yet been loaded giReady will be zero

          endin

          instr     2              ; triggered by 'play/stop' button

          if gkPlayStop==0 then
          turnoff
          endif
          if giReady = 1 then      ; i.e. if a file has been loaded
iAttTim   =         0.01           ; Attack time, 0 to 5
iRelTim   =         0.05           ; Release time, 0.01 to 5
          if iAttTim>0 then        ; is amplitude envelope attack time is greater than zero...
kenv      linsegr   0, iAttTim, 1, iRelTim, 0 ; create an amplitude envelope with an attack, a sustain and a release segment (senses realtime release)
          else
kenv      linsegr   1, iRelTim, 0  ; create an amplitude envelope with a sustain and a release segment (senses realtime release)
          endif
kenv      expcurve  kenv, 8        ; remap amplitude value with a more natural curve
aenv      interp    kenv           ; interpolate and create a-rate envelope
ithd      =         0
iLen      =         ftlen(gitableL)/sr
iseed     =         0
ifenv     =         0

          if changed:k(gkNVoice,gkNPitches,gkSpeedRatio,gkmode,gkGSizeOS,gkatt,gkdec,gkGapOS,gkPitch1,gkPitch2, \
                      gkPitch3,gkPitch4,gkInskip,gkInskipOS)==1 then
          reinit    UPDATE
          endif
UPDATE:
igskip    =         i(gkInskip)*iLen
igskip_os =         i(gkInskipOS)
ilength   =         iLen-igskip

          if gichans==1 then       ; if mono...
a1        granule   gkAmp, i(gkNVoice), i(gkSpeedRatio), i(gkmode)-2, ithd, gitableL, i(gkNPitches), igskip, \
                      igskip_os, ilength, gkGap, i(gkGapOS), gkGSize, i(gkGSizeOS), i(gkatt), i(gkdec), iseed, \
                      semitone(i(gkPitch1)), semitone(i(gkPitch2)), semitone(i(gkPitch3)), semitone(i(gkPitch4))
a1        *=        aenv
          outs      a1, a1
          elseif gichans==2 then   ; otherwise, if stereo...
a1        granule   gkAmp, i(gkNVoice), i(gkSpeedRatio), i(gkmode)-2, ithd, gitableL, i(gkNPitches), igskip, \
                      igskip_os, ilength, gkGap, i(gkGapOS), gkGSize, i(gkGSizeOS), i(gkatt), i(gkdec), iseed, \
                      semitone(i(gkPitch1)), semitone(i(gkPitch2)), semitone(i(gkPitch3)), semitone(i(gkPitch4))
a2        granule   gkAmp, i(gkNVoice), i(gkSpeedRatio), i(gkmode)-2, ithd, gitableR, i(gkNPitches), igskip, \
                      igskip_os, ilength, gkGap, i(gkGapOS), gkGSize, i(gkGSizeOS), i(gkatt), i(gkdec), iseed, \
                      semitone(i(gkPitch1)), semitone(i(gkPitch2)), semitone(i(gkPitch3)), semitone(i(gkPitch4))
a1        *=        aenv
a2        *=        aenv
          outs      a1, a2
          endif
          rireturn
          endif

          endin

          instr     3              ; MIDI triggered instrument
icps      =         cpsmidinn(p4)  ; read in midi note data as cycles per second
iMidiRef  =         60             ; MidiRef, 0 to 127
iFrqRatio =         icps/cpsmidinn(iMidiRef) ; derive playback speed from note played in relation to a reference note (MIDI note 60 / middle C)
iamp      =         1*p5/127       ; read in midi velocity (as a value within the range 0 - 1)

          if giReady = 1 then      ; i.e. if a file has been loaded
iAttTim   =         0.01           ; Attack time, 0 to 5
iRelTim   =         0.05           ; Release time, 0.01 to 5
          if iAttTim>0 then        ; is amplitude envelope attack time is greater than zero...
kenv      linsegr   0, iAttTim, 1, iRelTim, 0 ; create an amplitude envelope with an attack, a sustain and a release segment (senses realtime release)
          else
kenv      linsegr   1, iRelTim, 0  ; create an amplitude envelope with a sustain and a release segment (senses realtime release)
          endif
kenv      expcurve  kenv, 8        ; remap amplitude value with a more natural curve
aenv      interp    kenv           ; interpolate and create a-rate envelope
ithd      =         0
iLen      =         ftlen(gitableL)/sr
iseed     =         0
ifenv     =         0

igskip    =         i(gkInskip)*iLen
igskip_os =         i(gkInskipOS)
ilength   =         iLen-igskip

          if gichans==1 then       ; if mono...
a1        granule   gkAmp, i(gkNVoice), i(gkSpeedRatio), i(gkmode)-2, ithd, gitableL, i(gkNPitches), igskip, \
                      igskip_os, ilength, gkGap, i(gkGapOS), gkGSize, i(gkGSizeOS), i(gkatt), i(gkdec), iseed, \
                      semitone(i(gkPitch1))*iFrqRatio, semitone(i(gkPitch2))*iFrqRatio, \
                      semitone(i(gkPitch3))*iFrqRatio, semitone(i(gkPitch4))*iFrqRatio
a1        *=        aenv
          outs      a1, a1
          elseif gichans==2 then   ; otherwise, if stereo...
a1        granule   gkAmp, i(gkNVoice), i(gkSpeedRatio), i(gkmode)-2, ithd, gitableL, i(gkNPitches), igskip, \
                      igskip_os, ilength, gkGap, i(gkGapOS), gkGSize, i(gkGSizeOS), i(gkatt), i(gkdec), iseed, \
                      semitone(i(gkPitch1))*iFrqRatio, semitone(i(gkPitch2))*iFrqRatio, \
                      semitone(i(gkPitch3))*iFrqRatio, semitone(i(gkPitch4))*iFrqRatio
a2        granule   gkAmp, i(gkNVoice), i(gkSpeedRatio), i(gkmode)-2, ithd, gitableR, i(gkNPitches), igskip, \
                      igskip_os, ilength, gkGap, i(gkGapOS), gkGSize, i(gkGSizeOS), i(gkatt), i(gkdec), iseed, \
                      semitone(i(gkPitch1))*iFrqRatio, semitone(i(gkPitch2))*iFrqRatio, \
                      semitone(i(gkPitch3))*iFrqRatio, semitone(i(gkPitch4))*iFrqRatio
a1        *=        aenv
a2        *=        aenv
          outs      a1, a2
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
