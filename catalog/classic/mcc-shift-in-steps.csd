<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-shift-in-steps.csd: Pitch Shift, Again and Again
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giHanning ftgen     0, 0, 4097, 20, 2
giTriangle ftgen     0, 0, 4097, 20, 3
giHalfSine ftgen     0, 0, 4097, 9, 0.5, 1, 0
giSquare  ftgen     0, 0, 4097, 7, 0, 64, 1, 4096-128, 1, 64, 0
giPulse   ftgen     0, 0, 4097, 20, 6, 1, 0.5
giPerc    ftgen     0, 0, 4097, 16, 0, 64, -2, 1, 4096-64, -2, 0
giRevPerc ftgen     0, 0, 4097, 16, 0, 4096-64, -2, 1, 64, -2, 0

          opcode    pitchshifter, aa, aakkkkii    ; individual buffer feedback
ainL, ainR, kratio, kfeedback, kDelIn, kSmooth, imaxdelay, iwfn xin
          setksmps  1

kPortTime linseg    0, 0.001, 1
; if kSmooth>0 then     ; portamento smoothing
kratio    portk     kratio, kPortTime*kSmooth
kDelay    portk     kDelIn, kPortTime*kSmooth
; endif

aDelay    interp    kDelay

arate     =         (kratio-1)/kDelay             ; SUBTRACT 1/1 SPEED

aphase1   phasor    -arate                        ; MOVING PHASE 1-0
aphase2   phasor    -arate, .5                    ; MOVING PHASE 1-0 - PHASE OFFSET BY 180 DEGREES (.5 RADIANS)

agate1    tablei    aphase1, iwfn, 1, 0, 1        ;
agate2    tablei    aphase2, iwfn, 1, 0, 1        ;

abuf1     delayr    imaxdelay                     ; DECLARE DELAY BUFFER
adelsig1  deltap3   aphase1 * aDelay              ; VARIABLE TAP
aGatedSig1 =         adelsig1 * agate1
          delayw    ainL + (aGatedSig1*kfeedback) ; WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

abuf2     delayr    imaxdelay                     ; DECLARE DELAY BUFFER
adelsig2  deltap3   aphase2 * aDelay              ; VARIABLE TAP
aGatedSig2 =         adelsig2 * agate2
          delayw    ainL + (aGatedSig2*kfeedback) ; WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

abuf3     delayr    imaxdelay                     ; DECLARE DELAY BUFFER
adelsig3  deltap3   aphase1 * aDelay              ; VARIABLE TAP
aGatedSig3 =         adelsig3 * agate1
          delayw    ainR + (aGatedSig3*kfeedback) ; WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

abuf4     delayr    imaxdelay                     ; DECLARE DELAY BUFFER
adelsig4  deltap3   aphase2 * aDelay              ; VARIABLE TAP
aGatedSig4 =         adelsig4 * agate2
          delayw    ainR + (aGatedSig4*kfeedback) ; WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

aGatedMixL =         (aGatedSig1 + aGatedSig2) * 0.5
aGatedMixR =         (aGatedSig3 + aGatedSig4) * 0.5
          xout      aGatedMixL, aGatedMixR
          endop

          opcode    pitchshifter2, aa, aakkkkii   ; global feedback signal
ainL, ainR, kratio, kfeedback, kDelIn, kSmooth, imaxdelay, iwfn xin
          setksmps  1

kPortTime linseg    0, 0.001, 1
; if kSmooth>0 then     ; portamento smoothing
kratio    portk     kratio, kPortTime*kSmooth
kDelay    portk     kDelIn, kPortTime*kSmooth
; endif

aDelay    interp    kDelay

arate     =         (kratio-1)/kDelay             ; SUBTRACT 1/1 SPEED
aphase1   phasor    -arate                        ; MOVING PHASE 1-0
aphase2   phasor    -arate, .5                    ; MOVING PHASE 1-0 - PHASE OFFSET BY 180 DEGREES (.5 RADIANS)

agate1    tablei    aphase1, iwfn, 1, 0, 1        ;
agate2    tablei    aphase2, iwfn, 1, 0, 1        ;

aGatedMixL, aGatedMixR init      0

abuf1     delayr    imaxdelay                     ; DECLARE DELAY BUFFER
adelsig1  deltap3   aphase1 * aDelay              ; VARIABLE TAP
aGatedSig1 =         adelsig1 * agate1
          delayw    ainL + (aGatedMixL*kfeedback) ; WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

abuf2     delayr    imaxdelay                     ; DECLARE DELAY BUFFER
adelsig2  deltap3   aphase2 * aDelay              ; VARIABLE TAP
aGatedSig2 =         adelsig2 * agate2
          delayw    ainL + (aGatedMixL*kfeedback) ; WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

abuf3     delayr    imaxdelay                     ; DECLARE DELAY BUFFER
adelsig3  deltap3   aphase1 * aDelay              ; VARIABLE TAP
aGatedSig3 =         adelsig3 * agate1
          delayw    ainR + (aGatedMixR*kfeedback) ; WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

abuf4     delayr    imaxdelay                     ; DECLARE DELAY BUFFER
adelsig4  deltap3   aphase2 * aDelay              ; VARIABLE TAP
aGatedSig4 =         adelsig4 * agate2
          delayw    ainR + (aGatedMixR*kfeedback) ; WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

aGatedMixL =         (aGatedSig1 + aGatedSig2) * 0.5
aGatedMixR =         (aGatedSig3 + aGatedSig4) * 0.5

          xout      aGatedMixL, aGatedMixR
          endop

; ITERATIVE PITCHSHIFTER
          opcode    pitchshifter3, aa, aakikkiip  ; global feedback signal
ainL, ainR, kratio, iNIter, kDelIn, kSmooth, imaxdelay, iwfn, iCount xin
          setksmps  1

kPortTime linseg    0, 0.001, 1
; if kSmooth>0 then     ; portamento smoothing
kratioL   portk     kratio^iCount, kPortTime*kSmooth
kDelay    portk     kDelIn, kPortTime*kSmooth
; endif

aDelay    interp    kDelay

arate     =         (kratioL-1)/kDelay            ; SUBTRACT 1/1 SPEED
aphase1   phasor    -arate                        ; MOVING PHASE 1-0
aphase2   phasor    -arate, .5                    ; MOVING PHASE 1-0 - PHASE OFFSET BY 180 DEGREES (.5 RADIANS)

agate1    tablei    aphase1, iwfn, 1, 0, 1        ;
agate2    tablei    aphase2, iwfn, 1, 0, 1        ;

aGatedMixL, aGatedMixR init      0

abuf1     delayr    imaxdelay                     ; DECLARE DELAY BUFFER
adelsig1  deltap3   aphase1 * aDelay              ; VARIABLE TAP
aGatedSig1 =         adelsig1 * agate1
          delayw    ainL                          ; WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

abuf2     delayr    imaxdelay                     ; DECLARE DELAY BUFFER
adelsig2  deltap3   aphase2 * aDelay              ; VARIABLE TAP
aGatedSig2 =         adelsig2 * agate2
          delayw    ainL                          ; WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

abuf3     delayr    imaxdelay                     ; DECLARE DELAY BUFFER
adelsig3  deltap3   aphase1 * aDelay              ; VARIABLE TAP
aGatedSig3 =         adelsig3 * agate1
          delayw    ainR                          ; WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

abuf4     delayr    imaxdelay                     ; DECLARE DELAY BUFFER
adelsig4  deltap3   aphase2 * aDelay              ; VARIABLE TAP
aGatedSig4 =         adelsig4 * agate2
          delayw    ainR                          ; WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

aGatedMixL =         (aGatedSig1 + aGatedSig2) * 0.5
aGatedMixR =         (aGatedSig3 + aGatedSig4) * 0.5

aMixL, aMixR init      0
          if iCount<iNIter then
aMixL, aMixR pitchshifter3 ainL, ainR, kratio, iNIter, kDelay, kSmooth, imaxdelay, iwfn, iCount+1
          endif

          xout      aGatedMixL + aMixL, aGatedMixR + aMixR
          endop

; HARMONIC ITERATIVE
          opcode    pitchshifter4, aa, aakikkiip  ; global feedback signal
ainL, ainR, kratIn, iNIter, kDelIn, kSmooth, imaxdelay, iwfn, iCount xin
          setksmps  1

kratio    =         kratIn * (iCount+1)/iCount
iratio    =         i(kratio) * (iCount+1)/iCount

kPortTime linseg    0, 0.001, 1
          if kSmooth>0 then                       ; portamento smoothing
kratio    portk     kratio, kPortTime*kSmooth
kDelay    portk     kDelIn, kPortTime*kSmooth
          endif

aDelay    interp    kDelay
; koctfract = kSemitones/12   ;TRANSPOSITION AS FRACTION OF AN OCTAVE
; kratio  = cpsoct(8+koctfract)/cpsoct(8) ;RATIO OF NEW FREQ TO A DECLARED BASE FREQUENCY (MIDDLE C)

arate     =         (kratio-1)/kDelay             ; SUBTRACT 1/1 SPEED
aphase1   phasor    -arate                        ; MOVING PHASE 1-0
aphase2   phasor    -arate, .5                    ; MOVING PHASE 1-0 - PHASE OFFSET BY 180 DEGREES (.5 RADIANS)

agate1    tablei    aphase1, iwfn, 1, 0, 1        ;
agate2    tablei    aphase2, iwfn, 1, 0, 1        ;

aGatedMixL, aGatedMixR init      0

abuf1     delayr    imaxdelay                     ; DECLARE DELAY BUFFER
adelsig1  deltap3   aphase1 * aDelay              ; VARIABLE TAP
aGatedSig1 =         adelsig1 * agate1
          delayw    ainL                          ; WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

abuf2     delayr    imaxdelay                     ; DECLARE DELAY BUFFER
adelsig2  deltap3   aphase2 * aDelay              ; VARIABLE TAP
aGatedSig2 =         adelsig2 * agate2
          delayw    ainL                          ; WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

abuf3     delayr    imaxdelay                     ; DECLARE DELAY BUFFER
adelsig3  deltap3   aphase1 * aDelay              ; VARIABLE TAP
aGatedSig3 =         adelsig3 * agate1
          delayw    ainR                          ; WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

abuf4     delayr    imaxdelay                     ; DECLARE DELAY BUFFER
adelsig4  deltap3   aphase2 * aDelay              ; VARIABLE TAP
aGatedSig4 =         adelsig4 * agate2
          delayw    ainR                          ; WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

aGatedMixL =         (aGatedSig1 + aGatedSig2) * 0.5
aGatedMixR =         (aGatedSig3 + aGatedSig4) * 0.5

aMixL, aMixR init      0
          if iCount<iNIter then
aMixL, aMixR pitchshifter4 ainL, ainR, kratio, iNIter, kDelay, kSmooth, imaxdelay, iwfn, iCount+1
          endif

          xout      aGatedMixL + aMixL, aGatedMixR + aMixR
          endop

          instr     1
aInL      diskin2   "fox.wav", 1, 0, 1            ; the live input
aInR      =         aInL
; aInL  vco2 0.2,100,4,0.5
; aInR  = aInL

kFeedback init      0.9                           ; Feedback, 0 to 1
kNIter    init      1                             ; Iterations, 1 to 10

kDelay    =         0.1                           ; Delay, 0.01 to 4
kSmooth   init      0                             ; Smooth, 0 to 99
kMode     init      1                             ; Mode, 1 to 3: Feedback | Iteration | Harmonic
kIntervalMode init      1                         ; Interval, 1 to 2: Semitone | Ratio

          if changed(kIntervalMode)==1 then       ; semitones mode
          if kIntervalMode==1 then
          chnset    "visible(0)", "RatioPlant_ident"
          chnset    "visible(1)", "SemitonesPlant_ident"
          else                                    ; ratio mode
          chnset    "visible(1)", "RatioPlant_ident"
          chnset    "visible(0)", "SemitonesPlant_ident"
          endif
          endif

          if kIntervalMode==1 then
kSemitones =         7                            ; Semitones: Semitones, -48 to 48
kSnap     init      1                             ; Semitones: Snap
          if kSnap==1 then
          if frac(kSemitones)!=0 then
kSemitones =         round(kSemitones)
          chnset    kSemitones, "Semitones"
          endif
          endif
kRatio    =         semitone(kSemitones)
          else
kNumerator init      3                            ; Ratio: Numerator, 1 to 99
kDenominator init      2                          ; Ratio: Denominator, 1 to 99
kRatio    =         kNumerator/kDenominator
kSemitones =         log2(kRatio)*12
          endif

          if changed(kMode)==1 then
          if kMode==1 then
          chnset    "visible(1)", "Feedback_ident"
          chnset    "visible(1)", "FBLabel_ident"
          chnset    "visible(1)", "FBMethod_ident"
          chnset    "visible(0)", "NIter_ident"
          elseif kMode==2 then
          chnset    "visible(0)", "Feedback_ident"
          chnset    "visible(0)", "FBLabel_ident"
          chnset    "visible(0)", "FBMethod_ident"
          chnset    "visible(1)", "NIter_ident"
          else
          chnset    "visible(1)", "Feedback_ident"
          chnset    "visible(0)", "FBLabel_ident"
          chnset    "visible(0)", "FBMethod_ident"
          chnset    "visible(1)", "NIter_ident"
          endif
          endif

iMaxDelay =         4
kWindow   init      1                             ; Window, 1 to 7: Hanning | Triangle | Half Sine | Square | Pulse | Perc. | Rev.Perc.

          if changed(kWindow)==1 then
          reinit    UPDATE
          endif
UPDATE:
iWfn      =         giHanning + i(kWindow) - 1

          if kMode==1 then
kFBMethod init      1                             ; Feedback method, 1 to 2: Indiv. | Global

          if kFBMethod==1 then
aPS_L, aPS_R pitchshifter aInL, aInR, kRatio, kFeedback, kDelay, kSmooth, iMaxDelay, iWfn
          elseif kFBMethod==2 then
aPS_L, aPS_R pitchshifter2 aInL, aInR, kRatio, kFeedback, kDelay, kSmooth, iMaxDelay, iWfn
          endif
          elseif kMode==2 then
          if changed(kNIter)==1 then
          reinit    UPDATE3
          endif
UPDATE3:
aPS_L, aPS_R pitchshifter3 aInL, aInR, kRatio, i(kNIter), kDelay, kSmooth, iMaxDelay, iWfn
          elseif kMode==3 then                    ; HARMONIC ITERATIVE
          if changed(kNIter)==1 then
          reinit    UPDATE4
          endif
aFBL, aFBR init      0
UPDATE4:
aPS_L, aPS_R pitchshifter4 aInL+aFBL, aInR+aFBL, semitone(kSemitones-12), i(kNIter), kDelay, kSmooth, iMaxDelay, iWfn
aFBL      =         aPS_L*kFeedback
aFBR      =         aPS_R*kFeedback
          endif

          rireturn
kMix      init      0.5                           ; Mix, 0 to 1
aMixL     ntrpol    aInL, aPS_L, kMix
aMixR     ntrpol    aInR, aPS_R, kMix
kLevel    init      1                             ; Level, 0 to 1
          outs      aMixL*kLevel, aMixR*kLevel
          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
