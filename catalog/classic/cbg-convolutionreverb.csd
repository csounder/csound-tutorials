<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-convolutionreverb.csd: Convolution with Any Sound
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr set by host

; Author: Iain McCurdy (2012)

; giImpulse    ftgen    1,0,0,1,"stairwell.wav",0,0,0    ; load stereo file
giImpulse ftgen     1, 0, 2, -2, 0
giDisplay ftgen     2, 0, ftlen(giImpulse), 2, 0                ; display table table
          tableicopy 2, 1
gkReady   init      0

; reverse function table UDO
          opcode    tab_reverse, i, i
ifn       xin
iTabLen   =         ftlen(ifn)
iTableRev ftgen     ifn + 100, 0, -iTabLen, -2, 0
icount    =         0
loop:
ival      table     iTabLen - icount - 1, ifn
          tableiw   ival, icount, iTableRev
          loop_lt   icount, 1, iTabLen, loop
          xout      iTableRev
          endop

; compress function table UDO
          opcode    tab_compress, i, iii
ifn, iCompRat, iCurve xin
iTabLen   =         ftlen(ifn)
iTabLenComp =         int(ftlen(ifn) * iCompRat)
iTableComp ftgen     ifn + 200, 0, -iTabLenComp, -2, 0
iAmpScaleTab ftgen     ifn + 300, 0, -iTabLenComp, -16, 1, iTabLenComp, iCurve, 0
icount    =         0
loop:
ival      table     icount, ifn
iAmpScale table     icount, iAmpScaleTab
          tableiw   ival*iAmpScale, icount, iTableComp
          loop_lt   icount, 1, iTabLenComp, loop
          xout      iTableComp
          endop

; compress reverse function table UDO
          opcode    tab_compress_rev, i, iii
ifn, iCompRat, iCurve xin
iTabLen   =         nsamp(ifn)
iTabLenComp =         int(nsamp(ifn)*iCompRat)
iTableComp ftgen     ifn+400, 0, -iTabLenComp, -2, 0
iAmpScaleTab ftgen     ifn+500, 0, -iTabLenComp, -16, 1, iTabLenComp, iCurve, 0
icount    =         0
loop:
ival      table     icount, ifn
iAmpScale table     icount, iAmpScaleTab
          tableiw   ival*iAmpScale, iTabLenComp-icount-1, iTableComp
          loop_lt   icount, 1, iTabLenComp, loop
          xout      iTableComp
          endop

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
          instr     1999                                        ; the end
          event_i   "e", 0, 30
          endin

          instr     1
gSfilepath =         "808loop.wav"
kNewFileTrg changed   gSfilepath                                ; if a new file is loaded generate a trigger
          if kNewFileTrg==1 then                                ; if a new file has been loaded...
          event     "i", 99, 0, 0                               ; call instrument to update sample storage function table
          endif

          if trigger:k(gkReady,0.5,0)==1 then                   ; when a file is loaded for the first time do this conditional branch...
          event     "i", 2, 0, 3600*24*7                        ; start the convolution instrument
          endif
          endin

          instr     2                                           ; CONVOLUTION REVERB INSTRUMENT

kFwdBwd   init      0                                           ; Forward
kresize   init      0                                           ; Normal
kmix      init      0.25                                        ; Mix, 0 to 1
klevel    init      0.4                                         ; Level, 0 to 1
kCompRat  init      1                                           ; Size ratio, 0 to 1
kCurve    init      0                                           ; Curve, -8 to 8
kskipsamples init      0                                        ; In skip, 0 to 1
kDelayOS  init      0                                           ; Delay offset, -1 to 1

ainL      diskin2   "fox.wav", 1, 0, 1                          ; the live input
ainR      =         ainL
; ainL,ainR    diskin2    "808loop.wav",1,0,1    ;USE A SOUND FILE FOR TESTING
ainMix    sum       ainL, ainR

; CREATE REVERSED TABLES
irev      tab_reverse giImpulse

kSwitchStr changed   gSfilepath
kSwitchStr delayk    kSwitchStr, 1
kSwitch   changed   kskipsamples, kFwdBwd, kDelayOS, kCompRat, kCurve, kresize ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
kSwitch   +=        kSwitchStr
          if kSwitch=1 then                                     ; IF I-RATE VARIABLE IS CHANGED...
          reinit    UPDATE                                      ; BEGIN A REINITIALISATION PASS IN ORDER TO EFFECT THIS CHANGE. BEGIN THIS PASS AT LABEL ENTITLED 'UPDATE' AND CONTINUE UNTIL rireturn OPCODE
          endif                                                 ; END OF CONDITIONAL BRANCHING
UPDATE:                                                         ; LABEL

; CREATE COMPRESSED TABLES
icomp     tab_compress giImpulse, i(kCompRat), i(kCurve)

; CREATE COMPRESSED REVERSED TABLES
icomprev  tab_compress_rev giImpulse, i(kCompRat), i(kCurve)

iplen     =         1024                                        ; BUFFER LENGTH (INCREASE IF EXPERIENCING PERFORMANCE PROBLEMS, REDUCE IN ORDER TO REDUCE LATENCY)
itab      =         giImpulse                                   ; DERIVE FUNCTION TABLE NUMBER OF CHOSEN TABLE FOR IMPULSE FILE
iirlen    =         nsamp(itab)*0.5                             ; DERIVE THE LENGTH OF THE IMPULSE RESPONSE IN SAMPLES. DIVIDE BY 2 AS TABLE IS STEREO.
iskipsamples =         nsamp(itab)*0.5*i(kskipsamples)          ; DERIVE INSKIP INTO IMPULSE FILE. DIVIDE BY 2 (MULTIPLY BY 0.5) AS ALL IMPULSE FILES ARE STEREO

; FORWARDS REVERB
          if kFwdBwd==0&&kresize==0 then
aL, aR    ftconv    ainMix, itab, iplen, iskipsamples, iirlen   ; CONVOLUTE INPUT SOUND
adelL     delay     ainL, abs((iplen/sr)+i(kDelayOS))           ; DELAY THE INPUT SOUND ACCORDING TO THE BUFFER SIZE
adelR     delay     ainR, abs((iplen/sr)+i(kDelayOS))           ; DELAY THE INPUT SOUND ACCORDING TO THE BUFFER SIZE

; BACKWARDS REVERB
          elseif kFwdBwd==1&&kresize==0 then
aL, aR    ftconv    ainMix, irev, iplen, iskipsamples, iirlen   ; CONVOLUTE INPUT SOUND
adelL     delay     ainL, abs((iplen/sr)+(iirlen/sr)-(iskipsamples/sr)+i(kDelayOS)) ; DELAY THE INPUT SOUND ACCORDING TO THE BUFFER SIZE AND THE DURATION OF THE IMPULSE FILE
adelR     delay     ainR, abs((iplen/sr)+(iirlen/sr)-(iskipsamples/sr)+i(kDelayOS)) ; DELAY THE INPUT SOUND ACCORDING TO THE BUFFER SIZE AND THE DURATION OF THE IMPULSE FILE

; FORWARDS COMPRESSED
          elseif kFwdBwd==0&&kresize==1 then
aL, aR    ftconv    ainMix, icomp, iplen, iskipsamples, iirlen*i(kCompRat) ; CONVOLUTE INPUT SOUND
adelL     delay     ainL, abs((iplen/sr)+i(kDelayOS))           ; DELAY THE INPUT SOUND ACCORDING TO THE BUFFER SIZE
adelR     delay     ainR, abs((iplen/sr)+i(kDelayOS))           ; DELAY THE INPUT SOUND ACCORDING TO THE BUFFER SIZE

; BACKWARDS COMPRESSED
          elseif kFwdBwd==1&&kresize==1 then
aL, aR    ftconv    ainMix, icomprev, iplen, iskipsamples, iirlen*i(kCompRat) ; CONVOLUTE INPUT SOUND
adelL     delay     ainL, abs((iplen/sr)+((iirlen*i(kCompRat))/sr)-(iskipsamples/sr)+i(kDelayOS)) ; DELAY THE INPUT SOUND ACCORDING TO THE BUFFER SIZE AND THE DURATION OF THE IMPULSE FILE
adelR     delay     ainR, abs((iplen/sr)+((iirlen*i(kCompRat))/sr)-(iskipsamples/sr)+i(kDelayOS)) ; DELAY THE INPUT SOUND ACCORDING TO THE BUFFER SIZE AND THE DURATION OF THE IMPULSE FILE
          endif

          rireturn

; CREATE A DRY/WET MIX
aMixL     ntrpol    adelL, aL*0.1, kmix
aMixR     ntrpol    adelR, aR*0.1, kmix
          outs      (aMixL*klevel)*.56, (aMixR*klevel)*.56

          endin

          instr     99                                          ; load sound file
giImpulse ftgen     1, 0, 0, 1, gSfilepath, 0, 0, 0             ; load stereo file
gkReady   init      1                                           ; if no string has yet been loaded giReady will be zero

Sname     FileNameFromPath gSfilepath                           ; Call UDO to extract file name from the full path

          endin

; instr    99    ; load sound file
; Sname FileNameFromPath    gSfilepath                ; Call UDO to extract file name from the full path
; Smessage sprintfk "text(%s)",Sname
; chnset Smessage, "stringbox"
; endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
i 99   0 0  ; read the sound file
i 1    0 40
</CsScore>
</CsoundSynthesizer>
