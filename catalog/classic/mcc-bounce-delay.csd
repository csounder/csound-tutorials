<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-bounce-delay.csd: The Bouncing Delay
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giCurveRange =         4                                        ; extent of the control over shaping curves. This governs all curves: amplitude, LPF and HPF but it might be preferrable to have independent global variables for independent control.
giMaxDelay =         4                                          ; maximum delay time (this should correspond with the maximum value used for the 'Total Time' widget)

; UDO that defines a single delay layer
; recursion is used to generate multiple delays. Layer counting is used to differentiate between layers.
          opcode    EchoDelays, aa, aakkkkkkkkii
aInL, aInR, kTotTim, kWarp, kFeedback, kAmpCurve, kLPFCurve, kLPFType, kHPFCurve, kHPFType, iNumber, iCount xin ; read in input arguments
; setksmps 1
kRatio    pow       (iCount-1)/(iNumber-1), kWarp               ; define delay time ratio according to layer number and 'Warp' amount.
kTim      =         kTotTim * kRatio                            ; scale ratio by total delay time
aTim      interp    kTim                                        ; create interpolated a-rate version. Creates higher quality results than just using a k-rate variable in the delay.
abuf      delayr    giMaxDelay                                  ; establish delay buffer (establish memory/RAM needed)
atapL     deltapi   aTim                                        ; read from within delay buffer
          delayw    aInL + (atapL*kFeedback)                    ; write into delay buffer
abuf      delayr    giMaxDelay                                  ; do the same for the right channel
atapR     deltapi   aTim
          delayw    aInR + (atapR*kFeedback)

; define amplitude
          if kAmpCurve<=0 then                                  ; negative or zero curve values
kAmpVal   pow       1-(iCount/iNumber), octave((abs(kAmpCurve)*giCurveRange)-giCurveRange/2) ; calculate amplitude scaling value (will be a value between zero and 1). Each layer will have its own value.
          else                                                  ; positive curve values
kAmpVal   pow       (iCount/iNumber), octave((abs(kAmpCurve)*giCurveRange)-giCurveRange/2)
          endif

; define LPF
          if kLPFCurve<-0.01||kLPFCurve>0.01 then               ; only apply filtering if curve value is moved away from zero (!=0 didn't seem to be working)
          if kLPFCurve<=0 then                                  ; when curve widget is negative or zero
kLPFVal   pow       1-(iCount/iNumber), octave((abs(kLPFCurve)*giCurveRange)-giCurveRange/2) ; calculate lowpass filtering ratio (a value between 0 and 1)
          else                                                  ; positive values
kLPFVal   pow       iCount/iNumber, octave((kLPFCurve*giCurveRange)-giCurveRange/2)
          endif
          if kLPFType==2 then                                   ; choose between 6db and 12dB/oct filter slopes i.e. tone or butlp opcodes
atapL     tone      atapL, cpsoct((kLPFVal*10)+4)
atapR     tone      atapR, cpsoct((kLPFVal*10)+4)
          elseif kLPFType==3 then
atapL     butlp     atapL, cpsoct((kLPFVal*10)+4)
atapR     butlp     atapR, cpsoct((kLPFVal*10)+4)
          endif
          endif

; define HPF
          if kHPFCurve<-0.01||kHPFCurve>0.01 then
          if kHPFCurve<=0 then
kHPFVal   pow       1-(iCount/iNumber), octave((abs(kHPFCurve)*giCurveRange)-giCurveRange/2)
          else
kHPFVal   pow       iCount/iNumber, octave((kHPFCurve*giCurveRange)-giCurveRange/2)
          endif
          if kHPFType==2 then
atapL     atone     atapL, cpsoct(((1-kHPFVal)*10)+4)
atapR     atone     atapR, cpsoct(((1-kHPFVal)*10)+4)
          elseif kHPFType==3 then
atapL     buthp     atapL, cpsoct(((1-kHPFVal)*10)+4)
atapR     buthp     atapR, cpsoct(((1-kHPFVal)*10)+4)
          endif
          endif

; call the next echo (if required)
          if iCount<iNumber then
aMixL, aMixR EchoDelays aInL, aInR, kTotTim, kWarp, kFeedback, kAmpCurve, kLPFCurve, kLPFType, kHPFCurve, kHPFType, iNumber, iCount+1
          endif

; send back to instrument
          xout      atapL*kAmpVal+aMixL, (atapR*kAmpVal)+aMixR
aMixL     =         0
aMixR     =         0
          endop

          instr     1
kporttime linseg    0, 0.001, 0.05
kTotTim   =         1.7                                         ; Total time, 0.01 to 4
kTotTim   portk     kTotTim, kporttime
kNumber   init      10                                          ; Number, 1 to 32

kWarp     init      1                                           ; Warp, -3 to 3
kWarp     portk     octave(kWarp), kporttime

kFeedback init      0                                           ; Feedback, 0 to 1
kAmpCurve init      0                                           ; Amplitude curve, -1 to 1

kLPFCurve init      -0.8                                        ; Lowpass filter: Curve, -1 to 1
kLPFType  init      2                                           ; Lowpass filter: Slope, 1 to 3: Bypass | 6dB/oct | 12dB/oct
kHPFCurve init      0                                           ; Highpass filter: Curve, -1 to 1
kHPFType  init      1                                           ; Highpass filter: Slope, 1 to 3: Bypass | 6dB/oct | 12dB/oct
kMix      init      0.5                                         ; Mix, 0 to 1
kLevel    init      1                                           ; Level, 0 to 1

aInL      diskin2   "fox.wav", 1, 0, 1                          ; the live input
aInR      =         aInL

; reinitialise if 'Number' (of layers) changes
          if changed(kNumber)==1 then
          reinit    UPDATE
          endif
UPDATE:

iNumber   =         i(kNumber)
          if iNumber>1 then                                     ; only call UDO if more than one layer is asked for (the dry/undelayed signal is the first layer)
aDelL, aDelR EchoDelays aInL, aInR, kTotTim, kWarp, kFeedback, kAmpCurve, kLPFCurve, kLPFType, kHPFCurve, kHPFType, iNumber, 1
          else
aDelL     =         0
aDelR     =         0
          endif

; define amplitude
          if kAmpCurve>0 then                                   ; attenuate dry signal completely if 'Amp.Curve' is positive
aInL      =         0
aInR      =         0
          endif

; define LPF
          if kLPFCurve>0 then                                   ; if (Lowpass) curve is positive we need to apply maximum lowpass filtering to the first sound iteration (the dry signal)
          if kLPFType==2 then                                   ; choose between filter types
aInL      tone      aInL, cpsoct(4)
aInR      tone      aInR, cpsoct(4)
          elseif kLPFType==3 then
aInL      butlp     aInL, cpsoct(4)
aInR      butlp     aInR, cpsoct(4)
          endif
          endif

; if (Highpass) curve is positive we need to apply maximum highpass filtering to the first sound iteration (the dry signal)
          if kHPFCurve>0 then
          if kHPFType==2 then
aInL      atone     aInL, cpsoct(14)
aInR      atone     aInR, cpsoct(14)
          elseif kHPFType==3 then
aInL      buthp     aInL, cpsoct(14)
aInR      buthp     aInR, cpsoct(14)
          endif
          endif

aMixL     ntrpol    aInL, aDelL, kMix                           ; dry/wet mixing
aMixR     ntrpol    aInR, aDelR, kMix

          outs      (aMixL*kLevel)*.61, (aMixR*kLevel)*.61

; move display bars
          if changed(kNumber)==1 then                           ; hide all
          reinit    HideAndShow
          endif
HideAndShow:
icount    =         1
loop0:
Sident    sprintf   "Bars_ident%i", icount
          chnset    "visible(0)", Sident
          loop_le   icount, 1, 32, loop0
icount    =         1
loop1:
Sident    sprintf   "Bars_ident%i", icount
          chnset    "visible(1)", Sident
          loop_lt   icount, 1, i(kNumber), loop1
          rireturn

          if metro(5)==1 then
          if changed(kNumber,kTotTim,kWarp,kAmpCurve)==1 then
          reinit    MoveBars
          endif
          endif
MoveBars:
icount    =         1
inum      =         i(kNumber)
iwid      =         450 * (i(kTotTim)/giMaxDelay)
ipos      =         0
loop:
Sident    sprintf   "Bars_ident%i", icount
iRatio    pow       (icount-1)/(inum-1), i(kWarp)
ipos      =         iwid * iRatio

iAmpCurve =         i(kAmpCurve)
          if iAmpCurve>-0.01&&iAmpCurve<0.01 then
iAmpVal   =         1
          elseif iAmpCurve<=0 then                              ; negative or zero curve values
iAmpVal   pow       1-(icount/inum), octave((abs(iAmpCurve)*giCurveRange)-giCurveRange/2) ; calculate amplitude scaling value (will be a value between zero and 1). Each layer will have its own value.
          else                                                  ; positive curve values
iAmpVal   pow       (icount/inum), octave((abs(iAmpCurve)*giCurveRange)-giCurveRange/2)
          endif

Smess     sprintf   "bounds(%i, %i, 1, %i)", ipos, 20+(100*(1-iAmpVal)), 100*iAmpVal
          chnset    Smess, Sident
          loop_le   icount, 1, inum, loop
          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
