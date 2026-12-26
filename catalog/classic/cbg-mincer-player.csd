<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-mincer-player.csd: Scrubbing a Recording with Mincer
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr set by host

gichans   init      0                        ;
giReady   init      0                        ; flag to indicate function table readiness

giFFTSizes[] array     32768, 16384, 8192, 4096, 2048, 1024, 512, 256, 128, 64, 32, 16, 8, 4 ; an array is used to store FFT window sizes
giTriangle ftgen     0, 0, 4097, 7, 0, 2048, 1, 2048, 0
giRectSine ftgen     0, 0, 4097, 19, 1, 0.5, 0, 1
gSfilepath =         "808loop.wav"
gkFileLen init      0

          opcode    FileNameFromPath, S, S   ; Extract a file name (as a string) from a full path (also as a string)
Ssrc      xin                                ; Read in the file path string
icnt      strlen    Ssrc                     ; Get the length of the file path string
LOOP:                                        ; Loop back to here when checking for a backslash
iasc      strchar   Ssrc, icnt               ; Read ascii value of current letter for checking
          if iasc==92 igoto ESCAPE           ; If it is a backslash, escape from loop
          loop_gt   icnt, 1, 0, LOOP         ; Loop back and decrement counter which is also used as an index into the string
ESCAPE:                                      ; Escape point once the backslash has been found
Sname     strsub    Ssrc, icnt+1, -1         ; Create a new string of just the file name
          xout      Sname                    ; Send it back to the caller instrument
          endop

          opcode    mincerStack, a, akkikikkip
apointer, klevel, ktranspose, itable, klock, iFFTsize, kStackIntvl, kporttime, iStack, iCount xin
kStackIntvlL portk     kStackIntvl, randomi:k(kporttime*0.5, kporttime*2, 1, 1), i(kStackIntvl)
a1        mincer    apointer, klevel, ktranspose* semitone((iCount-1)*kStackIntvlL), itable, klock, iFFTsize, iStack
aMix      =         0
          if iCount<iStack then
aMix      mincerStack apointer, klevel, ktranspose, itable, klock, iFFTsize, kStackIntvl, kporttime, iStack, iCount+1
          endif
          xout      a1 + aMix
          endop

          instr     1                        ; always on
; PORTAMENTO TIME FUNCTION
gkporttimeW init      0.05                   ; Portamento time, 0 to 20
krampup   linseg    0, 0.001, 1
kporttime =         krampup * gkporttimeW

; SHOW HIDE INTERVAL MODE (SEMITONES OR RATIO) WIDGETS
kIntervalMode init      1                    ; Interval mode, 1 to 2: Semitone | Ratio
          if changed(kIntervalMode)==1 then  ; semitones mode
          if kIntervalMode==1 then

          else                               ; ratio mode

          endif
          endif
; DEFINE TRANSPOSITION RATIO BASED ON INTERVAL MODE CHOICE
          if kIntervalMode==1 then           ; semitones mode
kSemitones =         0                       ; Semitones, -48 to 48
kSemitones portk     kSemitones, kporttime
gktranspose =         semitone(kSemitones)
          else                               ; ratio mode
kNumerator init      3                       ; Ratio: Numerator, 1 to 99
kDenominator init      2                     ; Ratio: Denominator, 1 to 99
gkRatio   =         kNumerator/kDenominator
gktranspose portk     gkRatio, kporttime
          endif

gkr1      init      0                        ; R1
gkr2      init      1                        ; Mouse scrubber
gkr3      init      0                        ; Loop region
gkmode    =         (gkr1) + (gkr2*2) + (gkr3*3)
gkloop    chnget    "loop"
gkMIDI    init      0                        ; MIDI
gklock    init      0                        ; Lock
gkfreeze  chnget    "freeze"
gkfreeze  =         1 - gkfreeze
gklevel   =         1                        ; Output level, 0 to 1
gkFFTSize init      5                        ; FFT size, 1 to 14: 32768 | 16384 | 8192 | 4096 | 2048 | 1024 | 512 | 256 | 128 | 64 | 32 | 16 | 8 | 4
gSfilepath =         "808loop.wav"
kNewFileTrg changed   gSfilepath             ; if a new file is loaded generate a trigger
gkLoopStart init      0                      ; Beginning
gkLoopLen init      0                        ; Length
; printks  "%f\t   %f\n",1,gkLoopStart,gkLoopLen

; gkLoopLen   limit     gkLoopLen,1,gkFileLen
gkLoopMode init      1                       ; Loop region: Shape, 1 to 4: Forward | Backward | Triangle | Sine
gkSpeed   =         1                        ; Loop region: Speed, -2 to 2
          if 0==1 then
gkSpeed   *=        10
          endif
gkModRange init      0                       ; Loop region: Modulation range, 0 to 2
          if gkModRange>0 then
gkRate1   init      1                        ; Loop region: Rate 1, 0 to 30
gkRate2   init      2                        ; Loop region: Rate 2, 0 to 30
kMod      jspline   gkModRange, gkRate1, gkRate2
kSpeed2   =         gkSpeed + kMod
gkSpeed   =         kSpeed2
          endif
gkPtrModRange init      0                    ; Pointer modulation: Modulation range, 0 to 1
gkPtrRate1 init      1                       ; Pointer modulation: Rate 1, 0 to 500
gkPtrRate2 init      2                       ; Pointer modulation: Rate 2, 0 to 500
gkStack   init      1                        ; Stack, 1 to 30
gkStackIntvl init      1                     ; Interval, -12 to 12

gkMOUSE_DOWN_RIGHT chnget    "MOUSE_DOWN_RIGHT" ; Read in mouse right click status
kStartScrub trigger   gkMOUSE_DOWN_RIGHT, 0.5, 0 ; generate a momentary trigger whenver right mouse button is clicked

          if gkMOUSE_DOWN_RIGHT==1 && gkmode==2 then
kMOUSE_X  chnget    "MOUSE_X"
kMOUSE_Y  chnget    "MOUSE_Y"
          if kStartScrub==1 then             ; prevent initial portamento when a new note is started using right click
          reinit    RAMP_FUNC
          endif
RAMP_FUNC:
krampup   linseg    0, 0.001, 1
          rireturn
kMOUSE_X  portk     (kMOUSE_X - 5) / 990, kporttime ; Mouse X to pointer position
kMOUSE_Y  limit     ((kMOUSE_Y - 5) / 150), 0, 1 ; Mouse Y transposition
gapointer interp    kMOUSE_X
kSemitones =         0                       ; Semitones, -48 to 48
gktranspose portk     ((kMOUSE_Y*2)-1)*kSemitones, kporttime ; Transposition is scaled using transposition value derived either from 'Semitone' slider or 'Ratio' nslideres
gktranspose =         semitone(gktranspose)
gklevel   portk     kMOUSE_Y*gklevel + (1-gklevel), kporttime*krampup
          schedkwhen kStartScrub, 0, 0, 2, 0, -1
          else
kpointer  =         0.1                      ; Pointer, 0 to 1
kpointer  portk     kpointer, kporttime
gapointer interp    kpointer
          endif

          if kNewFileTrg==1 then             ; if a new file has been loaded...
          event     "i", 99, 0, 0            ; call instrument to update sample storage function table
          endif

          if changed(gkmode+gkMIDI)==1 then
          if gkmode==1||gkmode==3&&gkMIDI==0 then
          event     "i", 2, 0, -1
          endif
          endif
          endin

          instr     99                       ; load sound file
gichans   filenchnls gSfilepath              ; derive the number of channels (mono=1,stereo=2) in the sound file
gitableL  ftgen     1, 0, 0, 1, gSfilepath, 0, 0, 1
          if gichans==2 then
gitableR  ftgen     2, 0, 0, 1, gSfilepath, 0, 0, 2
          endif
giReady   =         1                        ; if no string has yet been loaded giReady will be zero
gkFileLen init      ftlen(1)

; WRITE FILE NAME TO GUI
Sname     FileNameFromPath gSfilepath        ; Call UDO to extract file name from the full path

          endin

          instr     2                        ; non-midi
          if gkmode!=1 && gkmode!=3 && gkMOUSE_DOWN_RIGHT!=1 || gkMIDI==1 then
          turnoff
          endif
          if giReady = 1 then                ; i.e. if a file has been loaded
aenv      linsegr   0, 0.01, 1, 0.01, 0      ; simple de-click envelope

iFileLen  filelen   gSfilepath

          if i(gkmode)==3 then
          if gkLoopMode==1 then              ; forward
apointer  phasor    (sr*gkSpeed)/gkLoopLen
          elseif gkLoopMode==2 then          ; backward
apointer  phasor    -(sr*gkSpeed)/gkLoopLen
          elseif gkLoopMode==3 then          ; tri
apointer  poscil    1, (sr*gkSpeed)/gkLoopLen, giTriangle
          elseif gkLoopMode==4 then          ; sine
apointer  poscil    1, (sr*gkSpeed)/gkLoopLen, giRectSine
          endif
apointer  =         (apointer * (gkLoopLen/sr)) + (gkLoopStart/sr)
          else
apointer  =         gapointer*iFileLen
          endif

; RANDOM POINTER MODULATION
          if gkPtrModRange>0 then
kRndPtrRate init      random(i(gkPtrRate1), i(gkPtrRate2))
kRndPtrTrig metro     kRndPtrRate
kRndPtrRate trandom   kRndPtrTrig, gkPtrRate1, gkPtrRate2
kRndPtrPos trandom   kRndPtrTrig, -gkPtrModRange*iFileLen, gkPtrModRange*iFileLen
apointer  +=        interp(kRndPtrPos)
          endif

ktrig     changed   gkFFTSize
          if ktrig==1 then
          reinit    RESTART
          endif
RESTART:
          if gichans=1 then

          if gkStack==1 then
a1        mincer    apointer, gklevel, gktranspose, gitableL, gklock, giFFTSizes[i(gkFFTSize)-1]
          else
          if changed:k(gkStack)==1 then
          reinit    RESTART_STACK1
          endif
RESTART_STACK1:
a1        mincerStack apointer, gklevel, gktranspose, gitableL, gklock, giFFTSizes[i(gkFFTSize)-1], gkStackIntvl, gkporttimeW, i(gkStack)
          endif

          outs      a1 * aenv, a1 * aenv
          elseif gichans=2 then
          if gkStack==1 then
a1        mincer    apointer, gklevel, gktranspose, gitableL, gklock, giFFTSizes[i(gkFFTSize)-1]
a2        mincer    apointer, gklevel, gktranspose, gitableR, gklock, giFFTSizes[i(gkFFTSize)-1]
          else
          if changed:k(gkStack)==1 then
          reinit    RESTART_STACK1
          endif
RESTART_STACK1:
a1        mincerStack apointer, gklevel, gktranspose, gitableL, gklock, giFFTSizes[i(gkFFTSize)-1], gkStackIntvl, gkporttimeW, i(gkStack)
a2        mincerStack apointer, gklevel, gktranspose, gitableR, gklock, giFFTSizes[i(gkFFTSize)-1], gkStackIntvl, gkporttimeW, i(gkStack)
          endif
          outs      a1 * aenv, a2 * aenv
          endif
          endif
          endin

          instr     3                        ; midi triggered instrument
          if giReady==1 then                 ; i.e. if a file has been loaded
icps      =         cpsmidinn(p4)            ; read in midi note data as cycles per second
iamp      =         1*p5/127                 ; read in midi velocity (as a value within the range 0 - 1)
iMidiRef  =         60                       ; MidiRef, 0 to 127
iFrqRatio =         icps/cpsmidinn(iMidiRef) ; derive playback speed from note played in relation to a reference note (MIDI note 60 / middle C)

iAttTim   =         0                        ; Attack time, 0 to 5
iRelTim   =         0.05                     ; Release time, 0.01 to 5
          if iAttTim>0 then                  ;
kenv      linsegr   0, iAttTim, 1, iRelTim, 0
          else
kenv      linsegr   1, iRelTim, 0            ; attack time is zero so ignore this segment of the envelope (a segment of duration zero is not permitted
          endif
kenv      expcurve  kenv, 8                  ; remap amplitude value with a more natural curve
aenv      interp    kenv                     ; interpolate and create a-rate envelope

iFileLen  filelen   gSfilepath

          if i(gkmode)==3 then
          if gkLoopMode==1 then
apointer  phasor    (sr*gkSpeed)/gkLoopLen
          elseif gkLoopMode==2 then
apointer  phasor    -(sr*gkSpeed)/gkLoopLen
          elseif gkLoopMode==3 then
apointer  poscil    1, (sr*gkSpeed*0.5)/gkLoopLen, giTriangle
          elseif gkLoopMode==4 then
apointer  poscil    1, (sr*gkSpeed*0.5)/gkLoopLen, giRectSine
          endif
apointer  =         (apointer * (gkLoopLen/sr)) + (gkLoopStart/sr)
          else
apointer  =         gapointer*iFileLen
          endif

; RANDOM POINTER MODULATION
          if gkPtrModRange>0 then
kRndPtrRate init      random(i(gkPtrRate1), i(gkPtrRate2))
kRndPtrTrig metro     kRndPtrRate
kRndPtrRate trandom   kRndPtrTrig, gkPtrRate1, gkPtrRate2
kRndPtrPos trandom   kRndPtrTrig, -gkPtrModRange*iFileLen, gkPtrModRange*iFileLen
apointer  +=        interp(kRndPtrPos)
          endif

ktrig     changed   gkFFTSize
          if ktrig==1 then
          reinit    RESTART
          endif
RESTART:
          if gichans=1 then
          if gkStack==1 then
a1        mincer    apointer, gklevel*iamp, iFrqRatio*gktranspose, gitableL, gklock, giFFTSizes[i(gkFFTSize)-1]
          else
          if changed:k(gkStack)==1 then
          reinit    RESTART_STACK1
          endif
RESTART_STACK1:
a1        mincerStack apointer, gklevel*iamp, iFrqRatio*gktranspose, gitableL, gklock, giFFTSizes[i(gkFFTSize)-1], \
                      gkStackIntvl, gkporttimeW, i(gkStack)
          endif
          outs      a1 * aenv, a1 * aenv
          elseif gichans=2 then
          if gkStack==1 then
a1        mincer    apointer, gklevel*iamp, iFrqRatio*gktranspose, gitableL, gklock, giFFTSizes[i(gkFFTSize)-1]
a2        mincer    apointer, gklevel*iamp, iFrqRatio*gktranspose, gitableR, gklock, giFFTSizes[i(gkFFTSize)-1]
          else
          if changed:k(gkStack)==1 then
          reinit    RESTART_STACK1
          endif
RESTART_STACK1:
a1        mincerStack apointer, gklevel*iamp, iFrqRatio*gktranspose, gitableL, gklock, giFFTSizes[i(gkFFTSize)-1], \
                      gkStackIntvl, gkporttimeW, i(gkStack)
a1        mincerStack apointer, gklevel*iamp, iFrqRatio*gktranspose, gitableR, gklock, giFFTSizes[i(gkFFTSize)-1], \
                      gkStackIntvl, gkporttimeW, i(gkStack)
          endif
          outs      a1 * aenv, a2 * aenv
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
