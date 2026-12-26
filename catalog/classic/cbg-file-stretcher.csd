<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-file-stretcher.csd: Time Stretch That Keeps the Attack
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr set by host

gichans   init      0                                           ;
giReady   init      0                                           ; flag to indicate function table readiness
gSfilepath =         "808loop.wav"
giFFTSizes[] array     32768, 16384, 8192, 4096, 2048, 1024, 512, 256, 128, 64, 32 ; an array is used to store FFT window sizes

; FN_NUM | INIT_TIME | SIZE | GEN_ROUTINE | NUM_GRADES | REPEAT |  BASE_FREQ  | BASE_KEY_MIDI | TUNING_RATIOS:-0-|----1----|---2----|----3----|----4----|----5----|----6----|----7----|----8----|----9----|----10-----|---11----|---12---|---13----|----14---|----15---|---16----|----17---|---18----|---19---|----20----|---21----|---22----|---23---|----24----|----25----|----26----|----27----|----28----|----29----|----30----|----31----|----32----|----33----|----34----|----35----|----36----|
giTTable1 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(60), 60, 1, 1.059463, 1.1224619, 1.1892069, 1.2599207, 1.33483924, \
                      1.414213, 1.4983063, 1.5874001, 1.6817917, 1.7817962, 1.8877471, 2 ; STANDARD
giTTable2 ftgen     0, 0, 64, -2, 24, 2, cpsmidinn(60), 60, 1, 1.0293022, 1.059463, 1.0905076, 1.1224619, 1.1553525, \
                      1.1892069, 1.2240532, 1.2599207, 1.2968391, 1.33483924, 1.3739531, 1.414213, 1.4556525, \
                      1.4983063, 1.54221, 1.5874001, 1.6339145, 1.6817917, 1.73107, 1.7817962, 1.8340067, 1.8877471, \
                      1.9430623, 2 ; QUARTER TONES
giTTable3 ftgen     0, 0, 64, -2, 12, 0.5, cpsmidinn(60), 60, 2, 1.8877471, 1.7817962, 1.6817917, 1.5874001, \
                      1.4983063, 1.414213, 1.33483924, 1.2599207, 1.1892069, 1.1224619, 1.059463, \
                      1 ; STANDARD REVERSED
giTTable4 ftgen     0, 0, 64, -2, 24, 0.5, cpsmidinn(60), 60, 2, 1.9430623, 1.8877471, 1.8340067, 1.7817962, 1.73107, \
                      1.6817917, 1.6339145, 1.5874001, 1.54221, 1.4983063, 1.4556525, 1.414213, 1.3739531, 1.33483924, \
                      1.2968391, 1.2599207, 1.2240532, 1.1892069, 1.1553525, 1.1224619, 1.0905076, 1.059463, \
                      1.0293022, 1 ; QUARTER TONES REVERSED
giTTable5 ftgen     0, 0, 64, -2, 10, 2, cpsmidinn(60), 60, 1, 1.0717734, 1.148698, 1.2311444, 1.3195079, 1.4142135, \
                      1.5157165, 1.6245047, 1.7411011, 1.8660659, 2 ; DECATONIC
giTTable6 ftgen     0, 0, 64, -2, 36, 2, cpsmidinn(60), 60, 1, 1.0194406, 1.0392591, 1.059463, 1.0800596, 1.1010566, \
                      1.1224618, 1.1442831, 1.1665286, 1.1892067, 1.2123255, 1.2358939, 1.2599204, 1.284414, \
                      1.3093838, 1.334839, 1.3607891, 1.3872436, 1.4142125, 1.4417056, 1.4697332, 1.4983057, \
                      1.5274337, 1.5571279, 1.5873994, 1.6182594, 1.6497193, 1.6817909, 1.7144859, 1.7478165, \
                      1.7817951, 1.8164343, 1.8517469, 1.8877459, 1.9244448, 1.9618572, 2 ; THIRD TONES
giTTable7 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(60), 60, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2 ; JUST INTONATION
giTTable8 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(61), 61, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2 ; JUST INTONATION
giTTable9 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(62), 62, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2 ; JUST INTONATION
giTTable10 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(63), 63, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2 ; JUST INTONATION
giTTable11 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(64), 64, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2 ; JUST INTONATION
giTTable12 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(65), 65, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2 ; JUST INTONATION
giTTable13 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(66), 66, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2 ; JUST INTONATION
giTTable14 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(67), 67, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2 ; JUST INTONATION
giTTable15 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(68), 68, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2 ; JUST INTONATION
giTTable16 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(69), 69, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2 ; JUST INTONATION
giTTable17 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(70), 70, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2 ; JUST INTONATION
giTTable18 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(71), 71, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2 ; JUST INTONATION

          opcode    FileNameFromPath, S, S                      ; Extract a file name (as a string) from a full path (also as a string)
Ssrc      xin                                                   ; Read in the file path string
icnt      strlen    Ssrc                                        ; Get the length of the file path string
LOOP:                                                           ; Loop back to here when checking for a backslash
iasc      strchar   Ssrc, icnt                                  ; Read ascii value of current letter for checking
          if iasc==92 igoto ESCAPE                              ; If it is a backslash, escape from loop
          loop_gt   icnt, 1, 0, LOOP                            ; Loop back and decrement counter which is also used as an index into the string
ESCAPE:                                                         ; Escape point once the backslash has been found
Sname     strsub    Ssrc, icnt+1, -1                            ; Create a new string of just the file name
          xout      Sname                                       ; Send it back to the caller instrument
          endop

          instr     1
gkPlayStr init      0                                           ; Play str
gkPlayNorm init      0                                          ; Play norm
gkRecord  init      0                                           ; Record
gSfilepath =         "808loop.wav"
kNewFileTrg changed   gSfilepath                                ; if a new file is loaded generate a trigger
gkLevel   init      0.9                                         ; Level, 0 to 1
gkSemitones init      0                                         ; Semitones, -48 to 48
gkCents   init      0                                           ; Cents, -100 to 100
gkTranspose =         gkSemitones + gkCents*0.01
kporttime linseg    0, 0.01, 0.05
gkTranspose portk     semitone(gkTranspose), kporttime
gklock    init      0                                           ; Phase lock
gkStrFr   init      1                                           ; Stretch/freeze, 1 to 2: Stretch | Freeze
gkAttack  init      0                                           ; Beginning
gkLen     init      0                                           ; Length
gkRise    init      0.02                                        ; Rise, 0 to 8
gkHarmony init      0                                           ; Harmony

          if trigger(gkAttack,1,0)==1 then                      ; Hide instruction once stretch area has been selected

          endif

          if kNewFileTrg==1 then                                ; if a new file has been loaded...
          event     "i", 99, 0, 0.01                            ; call instrument to update sample storage function table
          endif

ktrig     trigger   gkPlayStr, 0.5, 0                           ; Generate an impulse if PLAY STRETCHED button is clicked
          schedkwhen ktrig, 0, 0, 2, 0, 0.01, 60

ktrig     trigger   gkPlayNorm, 0.5, 0                          ; Generate an impulse if PLAY NORM. button is clicked
          schedkwhen ktrig, 0, 0, 3, 0, 0.01

ktrig     trigger   gkRecord, 0.5, 0                            ; Generate an impulse if RECORD button is clicked
          schedkwhen ktrig, 0, 0, 4, 0, 0.1

          endin

          instr     99                                          ; load sound file

; write file selection to function tables
gichans   filenchnls gSfilepath                                 ; derive the number of channels (mono=1,stereo=2) in the sound file
gitableL  ftgen     1, 0, 0, 1, gSfilepath, 0, 0, 1
          if gichans==2 then
gitableR  ftgen     2, 0, 0, 1, gSfilepath, 0, 0, 2
          endif
giReady   =         1                                           ; if no string has yet been loaded giReady will be zero

; write file name to GUI
Sname     FileNameFromPath gSfilepath                           ; Call UDO to extract file name from the full path

          if i(gkAttack)==0 then                                ; Reveal instruction when a file is opened for the first time

          endif

          endin

          instr     2                                           ; play stretched

          if p3==-1 then                                        ; MIDI
iNum      =         p4
iTuning   =         1                                           ; Tuning, 1 to 18: 12-TET | 24-TET | 12-TET rev. | 24-TET rev. | 10-TET | 36-TET | Just C | Just C# | Just D | Just D# | Just E | Just F | Just F# | Just G | Just G# | Just A | Just A# | Just B
iCPS      cpstuni   p4, giTTable1 + iTuning - 1
iMlt      =         iCPS/cpsmidinn(60)
          else
iMlt      =         1
          endif

          if giReady = 1 then                                   ; i.e. if a file has been loaded
kStop     init      0                                           ; Stop
ktrig     trigger   kStop, 0.5, 0                               ; Generate an impulse if 'STOP' is clicked
          if ktrig==1 then
          chnset    k(0), "PlayStr"
          turnoff
          endif

iFileLen  =         ftlen(gitableL)/sr                          ; File length in seconds
iAttPnt   =         (i(gkAttack) == 0 ? 0.01 : (i(gkAttack)/sr)) ; If stretch points haven't been set, replace with defaults.
iRelPnt   =         (i(gkAttack) == 0 ? 0.01 : ((i(gkAttack) + i(gkLen))/sr))
; iAttPnt     =    i(gkStrt)*iFileLen
; iRelPnt     =    i(gkEnd)*iFileLen

iDuration =         3                                           ; Duration, 0.1 to 3600

iFFTSize  =         5                                           ; FFT size, 1 to 11: 32768 | 16384 | 8192 | 4096 | 2048 | 1024 | 512 | 256 | 128 | 64 | 32
iFFTSize  =         giFFTSizes[iFFTSize-1]

; File reading pointer main shape
aptr      linseg    0, iAttPnt, iAttPnt, iDuration-iAttPnt-(iFileLen-iRelPnt), iRelPnt, iFileLen-iRelPnt, iFileLen
p3        =         -1
          if k(aptr)>=iFileLen then
          turnoff
          endif

; print scrubber

; File reading pointer jitter
kJitDep   init      0.2                                         ; Jit depth, 0 to 1
kJitRte   init      2                                           ; Jit rate, 0.5 to 100
irise     =         0.01
kJitEnv   linseg    0, iAttPnt, 0, irise, .1, p3-iAttPnt-(iFileLen-iRelPnt) - (2*irise), .1, irise, 0
ajit      jspline   kJitDep*kJitEnv, kJitRte*0.5, kJitRte*2

          if gichans=1 then                                     ; Mono
a1        mincer    aptr+ajit, 1, gkTranspose*iMlt, gitableL, gklock, iFFTSize
a1h       mincer    aptr+ajit, 1, 1*iMlt, gitableL, gklock, iFFTSize
          if gkHarmony==1 then
a1        +=        a1h
          endif
          if i(gkRise)>0 then
aEnv      cossegr   0, i(gkRise), 1, i(gkRise)*2, 0
aCF       cossegr   4, i(gkRise), 14, i(gkRise)*2, 4
a1        tone      a1, cpsoct(aCF)
a1        *=        aEnv
          endif
          outs      a1*gkLevel, a1*gkLevel

          elseif gichans=2 then                                 ; Stereo
a1        mincer    aptr+ajit, 1, gkTranspose*iMlt, gitableL, gklock, iFFTSize
a1h       mincer    aptr+ajit, 1, 1*iMlt, gitableL, gklock, iFFTSize
          if gkHarmony==1 then
a1        +=        a1h
          endif
a2        mincer    aptr+ajit, 1, gkTranspose*iMlt, gitableR, gklock, iFFTSize
a2h       mincer    aptr+ajit, 1, 1*iMlt, gitableR, gklock, iFFTSize
          if gkHarmony==1 then
a2        +=        a2h
          endif
          if i(gkRise)>0 then
aEnv      cossegr   0, i(gkRise), 1, i(gkRise)*2, 0
aCF       cossegr   4, i(gkRise), 14, i(gkRise)*2, 4
a1        tone      a1, cpsoct(aCF)
a1        *=        aEnv
a2        tone      a2, cpsoct(aCF)
a2        *=        aEnv
          endif
          outs      a1*gkLevel, a2*gkLevel
          endif
          endif

          if trigger:k(gkPlayStr,0.5,1)==1 then
          turnoff
          endif
          if release:k()==1 then
          chnset    k(0), "PlayStr"
          endif
          endin

          instr     3                                           ; normal speed playback
iMlt      =         ftsr(gitableL)/sr                           ; scale playback speed for mismatching Cabbage sr and file sample rate
p3        =         ftlen(gitableL)/(sr*i(gkTranspose)*iMlt)
aptr      line      0, p3, 1

; print scrubber

aL        table3    aptr, gitableL, 1
          if gichans==1 then
          outs      aL*gkLevel, aL*gkLevel
          else
aR        table3    aptr, gitableR, 1
          outs      aL*gkLevel, aR*gkLevel
          endif
kStop     init      0                                           ; Stop
ktrig     trigger   kStop, 0.5, 0                               ; Generate an impulse if 'STOP' is clicked
          if ktrig==1 then
          chnset    k(0), "PlayNorm"
          turnoff
          endif

          if trigger:k(gkPlayNorm,0.5,1)==1 then
          turnoff
          endif

          if release:k()==1 then
          chnset    k(0), "PlayNorm"
          endif

          endin

          instr     4                                           ; record/render
          if giReady = 1 then                                   ; i.e. if a file has been loaded

iFileLen  =         ftlen(gitableL)/sr                          ; File length in seconds
iAttPnt   =         (i(gkAttack) == 0 ? 0.01 : (i(gkAttack)/sr)) ; If stretch points haven't been set, replace with defaults.
iRelPnt   =         (i(gkAttack) == 0 ? 0.01 : ((i(gkAttack) + i(gkLen))/sr))
; iAttPnt     =    i(gkStrt)*iFileLen
; iRelPnt     =    i(gkEnd)*iFileLen

iDuration =         3                                           ; Duration, 0.1 to 3600

p3        =         iDuration

ilen      strlen    gSfilepath                                  ; Derive string length.
SOutputName strsub    gSfilepath, 0, ilen-4                     ; Remove ".wav"
SOutputName strcat    SOutputName, "_stretched"                 ; Add suffix
iDate     date
SDate     sprintf   "%i", iDate
SOutputName strcat    SOutputName, SDate                        ; Add date
SOutputName strcat    SOutputName, ".wav"                       ; Add extension

iFFTSize  =         5                                           ; FFT size, 1 to 11: 32768 | 16384 | 8192 | 4096 | 2048 | 1024 | 512 | 256 | 128 | 64 | 32
iFFTSize  =         giFFTSizes[iFFTSize-1]

iNKCycles =         (iDuration * sr) / ksmps
kCount    init      0

loop:

; File reading pointer main shape
aptr      linseg    0, iAttPnt, iAttPnt, p3-iAttPnt-(iFileLen-iRelPnt), iRelPnt, iFileLen-iRelPnt, iFileLen

; File reading pointer jitter
kJitDep   init      0.2                                         ; Jit depth, 0 to 1
kJitRte   init      2                                           ; Jit rate, 0.5 to 100
irise     =         0.01
kJitEnv   linseg    0, iAttPnt, 0, irise, .1, p3-iAttPnt-(iFileLen-iRelPnt) - (2*irise), .1, irise, 0
ajit      jspline   kJitDep*kJitEnv, kJitRte*0.5, kJitRte*2

          if gichans=1 then                                     ; Mono
a1        mincer    aptr+ajit, 1, gkTranspose, gitableL, gklock, iFFTSize
a1h       mincer    aptr+ajit, 1, 1, gitableL, gklock, iFFTSize
          if gkHarmony==1 then
a1        +=        a1h
          endif
          if i(gkRise)>0 then
aEnv      cossegr   0, i(gkRise), 1, i(gkRise)*2, 0
aCF       cossegr   4, i(gkRise), 14, i(gkRise)*2, 4
a1        tone      a1, cpsoct(aCF)
a1        *=        aEnv
          endif
          fout      SOutputName, 8, a1

          elseif gichans=2 then                                 ; Stereo
a1        mincer    aptr+ajit, 1, gkTranspose, gitableL, gklock, iFFTSize
a1h       mincer    aptr+ajit, 1, 1, gitableL, gklock, iFFTSize
          if gkHarmony==1 then
a1        +=        a1h
          endif
a2        mincer    aptr+ajit, 1, gkTranspose, gitableR, gklock, iFFTSize
a2h       mincer    aptr+ajit, 1, 1, gitableR, gklock, iFFTSize
          if gkHarmony==1 then
a2        +=        a2h
          endif
; kptr    linseg    0,iAttPnt,iAttPnt, p3-iAttPnt-(iFileLen-iRelPnt), iRelPnt, iFileLen-iRelPnt, iFileLen    ; experimental
          if i(gkRise)>0 then
aEnv      cossegr   0, i(gkRise), 1, i(gkRise)*2, 0
aCF       cossegr   4, i(gkRise), 14, i(gkRise)*2, 4
a1        tone      a1, cpsoct(aCF)
a1        *=        aEnv
a2        tone      a2, cpsoct(aCF)
a2        *=        aEnv
          endif
          fout      SOutputName, 8, a1, a2
          endif

          loop_lt   kCount, 1, iNKCycles, loop

          turnoff

          endif
          endin
</CsInstruments>
<CsScore>
i 99 0 0  ; read the sound file
i 1  0 14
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
