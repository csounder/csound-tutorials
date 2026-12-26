<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-peeaaoooh.csd: Peeaaoooh
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

          opcode    DelayLayer, a, akkkkkkkkkip
aInSig, kBase, kShape, kInterval, kScatter, kSpread, kSepMode, kHPF, kLPF, kFeedback, iLayers, iCount xin
iRnd      random    -0.5, 0.5                  ; i-time random value. A unique fixed value for each delay layer (and channel).
kRnd      =         octave(iRnd * kScatter)    ; scale random value by GUI widget control
; SELECT THE SEPARATION MODE
          if kSepMode==1 then                  ; linear
aDel      interp    limit:k(kRnd/(kBase * semitone(kInterval*(iCount-1))), 1/kr, 2)
          else                                 ; exponential
aDel      interp    limit:k(kRnd/(kBase * semitone((kInterval+1)^iCount)), 1/kr, 2)
          endif
kAmp      =         (iCount/iLayers) ^ kShape
abuf      delayr    2
aWG       deltapi   aDel
aWG       atone     aWG, kHPF
aWG       tone      aWG, kLPF
aWG       dcblock2  aWG
          delayw    aInSig + (aWG*kFeedback)
          if iCount<iLayers then
aMix      DelayLayer aInSig, kBase, kShape, kInterval, kScatter, 1-kSpread, kSepMode, kHPF, kLPF, kFeedback, iLayers, iCount+1
          endif
          xout      aWG*limit:k(kSpread*2, 0, 1)*kAmp + aMix
aMix      =         0
          endop

          instr     1

; READ IN WIDGETS
kporttime linseg    0, 0.001, 0.1
kBase     =         50                         ; Base, 0.5 to 1000
iBase     =         50                         ; Base 2, 0.5 to 1000
kBase     init      iBase
kBase     portk     kBase, kporttime
kInterval =         0.07                       ; Interval, 0.001 to 1
iInterval =         0.07                       ; Interval 2, 0.001 to 1
kinterval init      iInterval
kInterval portk     kInterval, kporttime
kScatter  =         0                          ; Scatter, 0 to 1
kScatter  portk     kScatter, kporttime
kSpread   init      0                          ; Spread, 0 to 1
kFeedback init      0.95                       ; Feedback, 0 to 1.5
kLevel    init      1                          ; Level, 0 to 2
kLayers   init      8                          ; Layers, 1 to 60
kShape    init      0                          ; Shape, 0 to 3
kHPF      init      20                         ; Highpass, 20 to 20000
kLPF      init      20000                      ; Lowpass, 20 to 20000
kSepMode  init      1                          ; Separation mode, 1 to 2: Linear | Exponential
kPostHPF  init      20                         ; Highpass 2, 20 to 20000
kPostLPF  init      20000                      ; Lowpass 2, 20 to 20000
kMix      init      1                          ; Mix, 0 to 1
kPrePostFilter init      2                     ; Pre post filter, 1 to 2: Pre-mix | Post-mix
kTestNoise init      0                         ; Test clicks

          if kTestNoise==1 then
aL        dust2     1, 0.5*randomi:k(0.5, 2, 1, 1)
aR        dust2     1, 0.5*randomi:k(0.5, 2, 1, 1)
aL        butlp     aL, cpsoct(randomh:k(5, 11, 10))
aR        butlp     aR, cpsoct(randomh:k(5, 11, 10))
          else
aL        diskin2   "fox.wav", 1, 0, 1         ; the live input
aR        =         aL
          endif

; CALL DELAY STACK (VIA A UDO)
          if changed(kLayers)==1 then
          reinit    UPDATE
          endif
UPDATE:
iAmpScl   =         sqrt(i(kLayers))           ; amplitude will be scaled according to the number of layers selected
aWG_L     DelayLayer aL, kBase, kShape, kInterval, kScatter, 0.5+kSpread/2, kSepMode, kHPF, kLPF, kFeedback, i(kLayers)
aWG_R     DelayLayer aR, kBase, kShape, kInterval, kScatter, 0.5-kSpread/2, kSepMode, kHPF, kLPF, kFeedback, i(kLayers)
aWG_L     /=        iAmpScl                    ; scale amplitude according to the number of layers chosen
aWG_R     /=        iAmpScl
          rireturn

; TURN FEEDBACK KNOB RED IF GREATER THAN 1
          if trigger:k(kFeedback,1,0)==1 then  ; trigger to turn red
          chnset    "colour(170, 60, 70)", "FeedbackID" ; send message
          elseif trigger:k(kFeedback,1,1)==1 then ; trigger to turn back to normal
          chnset    "colour( 20, 60, 70)", "FeedbackID" ; send message
          endif

; PREVENT OVERLOADS
kRMS      rms       aWG_L                      ; scan rms
kOn       =         1                          ; on value (needs to be a k-rate var.)
kOff      =         0                          ; off value (needs to be a k-rate var.)
kOverload init      0                          ; Overload
          if kRMS>0.9 then                     ; if rms exceeds a given value...
          chnset    kOn, "Overload"            ; turn on 'Overload' LED
          chnset    kFeedback - (0.00003), "Feedback" ; decrement 'Feedback' slider. This will be repeated every k-cycle until rms is back below the threshold value prescribed above.
          elseif kOverload==1 then             ; otherwise..., i.e. if 'Overload' LED is on but rms is beneath the threshold...
          chnset    kOff, "Overload"           ; turn 'overload' LED off
          endif

; GLOBAL FILTERING CAN BE APPLIED TO JUST THE WET SIGNAL OR A MIXTURE OF THE WET AND DRY SIGNALS, ACCORDING TO A SELECTION MADE USING A COMBOBOX
; PRE-MIXER FILTERING OPTION
          if kPrePostFilter==1 then
          if kPostHPF>20 then                  ; if HPF is at its minimum value (20) bypass filtering to conserve CPU
aWG_L     buthp     aWG_L, kPostHPF            ; highpass filter left channel
aWG_R     buthp     aWG_R, kPostHPF            ; highpass fiter right channel
          endif
          if kPostLPF<20000 then               ; if HPF is at its minimum value (20) bypass filtering to conserve CPU
aWG_L     butlp     aWG_L, kPostLPF
aWG_R     butlp     aWG_R, kPostLPF
          endif
aMixL     ntrpol    aL, aWG_L, kMix
aMixR     ntrpol    aR, aWG_R, kMix
; PRE-MIXER FILTERING OPTION
          elseif kPrePostFilter==2 then
aMixL     ntrpol    aL, aWG_L, kMix
aMixR     ntrpol    aR, aWG_R, kMix
          if kPostHPF>20 then
aMixL     buthp     aMixL, kPostHPF
aMixR     buthp     aMixR, kPostHPF
          endif
          if kPostLPF<20000 then
aMixL     butlp     aMixL, kPostLPF
aMixR     butlp     aMixR, kPostLPF
          endif
          endif

          outs      (aMixL*kLevel)*.38, (aMixR*kLevel)*.38
          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
