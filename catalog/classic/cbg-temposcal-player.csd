<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-temposcal-player.csd: Speed and Pitch Apart with Temposcal
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr set by host

gichans   init      0                 ;
giReady   init      0                 ; flag to indicate function table readiness

giFFTSizes[] array     32768, 16384, 8192, 4096, 2048, 1024, 512, 256, 128, 64, 32, 16, 8, 4 ; an array is used to store FFT window sizes

gSfilepath =         "808loop.wav"

          opcode    FileNameFromPath, S, S ; Extract a file name (as a string) from a full path (also as a string)
Ssrc      xin                         ; Read in the file path string
icnt      strlen    Ssrc              ; Get the length of the file path string
LOOP:                                 ; Loop back to here when checking for a backslash
iasc      strchar   Ssrc, icnt        ; Read ascii value of current letter for checking
          if iasc==92 igoto ESCAPE    ; If it is a backslash, escape from loop
          loop_gt   icnt, 1, 0, LOOP  ; Loop back and decrement counter which is also used as an index into the string
ESCAPE:                               ; Escape point once the backslash has been found
Sname     strsub    Ssrc, icnt+1, -1  ; Create a new string of just the file name
          xout      Sname             ; Send it back to the caller instrument
          endop

          instr     1
gkPlayStop init      0                ; Play/stop
gkloop    chnget    "loop"
gktranspose init      0               ; Transpose, -48 to 48
gkPchBndRng init      2               ; Pitch bend, 0 to 24
gklevel   init      0.7               ; Level, 0 to 3
gkspeed   init      1                 ; Speed, -2 to 2
gklock    init      1                 ; Phase lock
gkfreeze  =         0                 ; Freeze
gkfreeze  =         1-gkfreeze
gkFFTSize init      4                 ; FFT size, 1 to 14: 32768 | 16384 | 8192 | 4096 | 2048 | 1024 | 512 | 256 | 128 | 64 | 32 | 16 | 8 | 4
gSfilepath =         "808loop.wav"
kNewFileTrg changed   gSfilepath      ; if a new file is loaded generate a trigger
          if kNewFileTrg==1 then      ; if a new file has been loaded...
          event     "i", 99, 0, 0     ; call instrument to update sample storage function table
          endif

ktrig     trigger   gkPlayStop, 0.5, 0
          schedkwhen ktrig, 0, 0, 2, 0, -1
          endin

          instr     99                ; load sound file
gichans   filenchnls gSfilepath       ; derive the number of channels (mono=1,stereo=2) in the sound file
gitableL  ftgen     1, 0, 0, 1, gSfilepath, 0, 0, 1
          if gichans==2 then
gitableR  ftgen     2, 0, 0, 1, gSfilepath, 0, 0, 2
          endif
giReady   =         1                 ; if no string has yet been loaded giReady will be zero

; WRITE FILE NAME TO GUI
Sname     FileNameFromPath gSfilepath ; Call UDO to extract file name from the full path

          endin

          instr     2
          if gkPlayStop==0 then
          turnoff
          endif
          if giReady = 1 then         ; i.e. if a file has been loaded
iAttTim   =         0                 ; Attack time, 0 to 5
iRelTim   =         0.05              ; Release time, 0.01 to 5
          if iAttTim>0 then           ;
kenv      linsegr   0, iAttTim, 1, iRelTim, 0
          else
kenv      linsegr   1, iRelTim, 0     ; attack time is zero so ignore this segment of the envelope (a segment of duration zero is not permitted
          endif
kenv      expcurve  kenv, 8           ; remap amplitude value with a more natural curve
aenv      interp    kenv              ; interpolate and create a-rate envelope

kporttime linseg    0, 0.001, 0.05
ktranspose portk     gktranspose, kporttime

ktrig     changed   gkFFTSize
          if ktrig==1 then
          reinit    RESTART
          endif
RESTART:
          if gichans=1 then
a1        temposcal gkspeed*gkfreeze, gklevel, semitone(ktranspose), gitableL, gklock, giFFTSizes[i(gkFFTSize)-1]
          outs      (a1*aenv)*2.2, (a1*aenv)*2.2
          elseif gichans=2 then
a1        temposcal gkspeed*gkfreeze, gklevel, semitone(ktranspose), gitableL, gklock, giFFTSizes[i(gkFFTSize)-1]
a2        temposcal gkspeed*gkfreeze, gklevel, semitone(ktranspose), gitableR, gklock, giFFTSizes[i(gkFFTSize)-1]
          outs      (a1*aenv)*2.2, (a2*aenv)*2.2
          endif
          endif

; print scrubber
kscrubber phasor    (gkspeed*gkfreeze*sr)/ftlen(gitableL)
          if(metro(20)==1) then

          endif

          endin

          instr     3                 ; midi triggered instrument
          if giReady = 1 then         ; i.e. if a file has been loaded
icps      =         cpsmidinn(p4)     ; read in midi note data as cycles per second
iamp      =         1*p5/127          ; read in midi velocity (as a value within the range 0 - 1)
kPchBnd   =         0                 ; Read in pitch bend
kPchBnd   *=        gkPchBndRng
kporttime linseg    0, 0.001, 0.05    ; portamento time function. (Rises quickly from zero to a held value.)
kPchBnd   portk     kPchBnd, kporttime
kSus      init      0.5               ; controller 64, 0 to 1

iMidiRef  =         60                ; MidiRef, 0 to 127
iFrqRatio =         icps/cpsmidinn(iMidiRef) ; derive playback speed from note played in relation to a reference note (MIDI note 60 / middle C)

iAttTim   =         0                 ; Attack time, 0 to 5
iRelTim   =         0.05              ; Release time, 0.01 to 5
          if iAttTim>0 then           ;
kenv      linsegr   0, iAttTim, 1, iRelTim, 0
          else
kenv      linsegr   1, iRelTim, 0     ; attack time is zero so ignore this segment of the envelope (a segment of duration zero is not permitted
          endif
kenv      expcurve  kenv, 8           ; remap amplitude value with a more natural curve
aenv      interp    kenv              ; interpolate and create a-rate envelope

ktrig     changed   gkFFTSize
          if ktrig==1 then
          reinit    RESTART
          endif
RESTART:
          if gichans=1 then
a1        temposcal gkspeed*gkfreeze, gklevel*iamp, iFrqRatio*semitone:k(kPchBnd), gitableL, gklock, giFFTSizes[i(gkFFTSize)-1]
          outs      (a1*aenv)*2.2, (a1*aenv)*2.2
          elseif gichans=2 then
a1        temposcal gkspeed*gkfreeze, gklevel*iamp, iFrqRatio*semitone:k(kPchBnd), gitableL, gklock, giFFTSizes[i(gkFFTSize)-1]
a2        temposcal gkspeed*gkfreeze, gklevel*iamp, iFrqRatio*semitone:k(kPchBnd), gitableR, gklock, giFFTSizes[i(gkFFTSize)-1]
          outs      (a1*aenv)*2.2, (a2*aenv)*2.2
          endif
          endif
          endin
</CsInstruments>
<CsScore>
i 99 0 0  ; read the sound file
i 1  0 14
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
