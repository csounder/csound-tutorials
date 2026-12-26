<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-diskin-player.csd: A diskin2 Player
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giInterpArr[] array     1, 2, 4, 8
gSfilepath =         "808loop.wav"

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

          instr     1
gkPlayStop init      1                              ; Controls: Play/stop
gkloop    init      0                               ; Controls: Loop
gktranspose init      0                             ; Controls: Transpose, -48 to 24
gkspeed   init      1                               ; Controls: Speed, -4 to 4
gkinterp  init      3                               ; Controls: Interpolation, 1 to 4: No interp. | Linear | Cubic | Point Sinc
gkreverse init      0                               ; Controls: Reverse
gklevel   init      1                               ; Controls: Level, 0 to 3
gSfilepath =         "808loop.wav"                  ; filename
gkStretchOnOff init      0                          ; Stretch: On
gkstretchratio init      0.25                       ; Stretch: Str ratio, 0.01 to 8
gkthreshold init      0.005                         ; Stretch: Threshold, 0 to 1
gkModRange init      0                              ; Speed modulation: Modulation range, 0 to 4
gkRate1   init      1                               ; Speed modulation: Rate 1, 0 to 30
gkRate2   init      2                               ; Speed modulation: Rate 2, 0 to 30

          if changed:k(gSfilepath)==1 then          ; call instrument to update waveform viewer
          event     "i", 99, 0, 0
          endif

ktrig     trigger   gkPlayStop, 0.5, 0              ; if play/stop button toggles from low (0) to high (1) generate a '1' trigger
          schedkwhen ktrig, 0, 0, 2, 0, -1          ; start instrument 2

ktrig1    changed   gktranspose                     ; if 'transpose' button is changed generate a '1' trigger
ktrig2    changed   gkspeed                         ; if 'speed' button is changed generate a '1' trigger

          if ktrig1==1 then                         ; if transpose control has been changed...
          chnset    semitone(gktranspose), "speed"  ; set speed according to transpose value
          elseif ktrig2==1&&gkspeed>=0 then         ; if speed control has been changed...
          chnset    log2(gkspeed)*12, "transpose"   ; set transpose control according to speed value
          endif
          endin

          instr     2

          if gkPlayStop==0 then                     ; if play/stop is off (stop)...
          turnoff                                   ; turn off this instrument
          endif
iStrLen   strlen    gSfilepath                      ; derive string length
          if iStrLen > 0 then                       ; if string length is greater than zero (i.e. a file has been selected) then...
iAttTim   =         0                               ; Controls: Attack time, 0 to 5
iRelTim   =         0.05                            ; Controls: Release time, 0.01 to 5
          if iAttTim>0 then                         ;
kenv      linsegr   0, iAttTim, 1, iRelTim, 0
          else
kenv      linsegr   1, iRelTim, 0                   ; attack time is zero so ignore this segment of the envelope (a segment of duration zero is not permitted
          endif
kenv      expcurve  kenv, 8                         ; remap amplitude value with a more natural curve
aenv      interp    kenv                            ; interpolate and create a-rate envelope
iFileLen  filelen   gSfilepath                      ; derive chosen sound file length
iNChns    filenchnls gSfilepath                     ; derive the number of channels (mono=1 / stereo=2) from the chosen sound file
iinskip   =         0                               ; Controls: In skip, 0 to 1
iloop     =         0                               ; Controls: Loop 2, 0 to 1: off | on
ktrig     changed   gkloop, gkinterp                ; if loop setting or interpolation mode setting
          if ktrig==1 then                          ; if loop setting has been changed...
          reinit    RESTART                         ; reinitialise from label RESTART
          endif
RESTART:
kporttime linseg    0, 0.001, 0.05                  ; portamento time function. (Rises quickly from zero to a held value.)
kspeed    portk     gkspeed, kporttime              ; apply portamento smoothing to changes in speed

kMod      jspline   gkModRange, gkRate1, gkRate2
kspeed    *=        octave(kMod)

          if gkStretchOnOff!=1 kgoto SKIP_STRETCH
a1, a2    init      0
krms      rms       a1+a2
          if krms<gkthreshold then
kspeed    *=        gkstretchratio
kmute     =         0
          else
kmute     =         1
          endif
amute     interp    kmute
aenv      *=        amute
SKIP_STRETCH:

          if iNChns==2 then                         ; if stereo...
a1, a2    diskin2   gSfilepath, kspeed*(1-(gkreverse*2)), iinskip*iFileLen, i(gkloop), 0, giInterpArr[i(gkinterp)-1] ; use stereo diskin2
          outs      (a1*gklevel*aenv)*.61, (a2*gklevel*aenv)*.61 ; send audio to outputs
          elseif iNChns==1 then                     ; if mono
a1        diskin2   gSfilepath, kspeed*(1-(gkreverse*2)), iinskip*iFileLen, i(gkloop), 0, giInterpArr[i(gkinterp)-1] ; use mono diskin2
          outs      (a1*gklevel*aenv)*.61, (a1*gklevel*aenv)*.61 ; send audio to outputs
          endif
          endif
          endin

          instr     3
icps      =         cpsmidinn(p4)                   ; read in midi note data as cycles per second
iamp      =         1*p5/127                        ; read in midi velocity (as a value within the range 0 - 1)
iStrLen   strlen    gSfilepath                      ; derive string length
          if iStrLen > 0 then                       ; if string length is greater than zero (i.e. a file has been selected) then...
iMidiRef  =         60                              ; MidiRef, 0 to 127
iinskip   =         0                               ; Controls: In skip, 0 to 1
iloop     =         0                               ; Controls: Loop 2, 0 to 1: off | on
iAttTim   =         0                               ; Controls: Attack time, 0 to 5
iRelTim   =         0.05                            ; Controls: Release time, 0.01 to 5
          if iAttTim>0 then                         ;
kenv      linsegr   0, iAttTim, 1, iRelTim, 0
          else
kenv      linsegr   1, iRelTim, 0                   ; attack time is zero so ignore this segment of the envelope (a segment of duration zero is not permitted
          endif
kenv      expcurve  kenv, 8                         ; remap amplitude value with a more natural curve
aenv      interp    kenv                            ; interpolate and create a-rate envelope
iFileLen  filelen   gSfilepath                      ; derive chosen sound file length
ispeed    =         icps/cpsmidinn(iMidiRef)        ; derive playback speed from note played in relation to a reference note (MIDI note 60 / middle C)
iNChns    filenchnls gSfilepath                     ; derive the number of channels (mono=1 / stereo=2) from the chosen sound file
          if iNChns==2 then                         ; if stereo...
a1, a2    diskin2   gSfilepath, ispeed*(1-(gkreverse*2)), iinskip*iFileLen, i(gkloop), 0, giInterpArr[i(gkinterp)-1] ; use stereo diskin2
          outs      (a1*gklevel*aenv*iamp)*.61, (a2*gklevel*aenv*iamp)*.61 ; send audio to outputs
          elseif iNChns==1 then                     ; if mono
a1        diskin2   gSfilepath, ispeed*(1-(gkreverse*2)), iinskip*iFileLen, i(gkloop), 0, giInterpArr[i(gkinterp)-1] ; use mono diskin2
          outs      (a1*gklevel*aenv*iamp)*.61, (a1*gklevel*aenv*iamp)*.61 ; send audio to outputs
          endif
          endif
          endin

          instr     99
Smessage  sprintfk  "file(%s)", gSfilepath          ; print sound file image to fileplayer
          chnset    Smessage, "filer1"

; write file name to GUI
Sname     FileNameFromPath gSfilepath               ; Call UDO to extract file name from the full path
Smessage  sprintfk  "text(%s)", Sname               ; create string to update text() identifier for label widget
          chnset    Smessage, "stringbox"           ; send string to widget

          endin
</CsInstruments>
<CsScore>
i 1 0 14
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
