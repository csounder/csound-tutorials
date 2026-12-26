<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-gate-with-filter.csd: A Gate That Also Closes a Filter
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Iain McCurdy (2015)

          opcode    SwitchPort, k, kkk
kin, kupport, kdnport xin
kold      init      0
kporttime =         (kin<kold?kdnport : kupport)
kout      portk     kin, kporttime
kold      =         kout
          xout      kout
          endop

          instr     1
; READ IN WIDGETS
kOnThresh init      0.01                        ; On threshold: Level, 0 to 0.1
kOffThresh init      0.007                      ; Off threshold: Level, 0 to 0.1
kAttTime  init      0.04                        ; On threshold: Time, 0 to 0.3
kRelTime  init      0.03                        ; Off threshold: Time, 0 to 0.3
kAtten    init      90                          ; Master: Attenuation, 0 to 90
kGain     =         1                           ; Master: Gain, 0 to 2
kFilterGate init      1                         ; Filter gate: Gate, 1 to 3: Bypass | 12 dB/Oct | 24 dB/Oct
kFiltGateMin init      2                        ; Filter gate: Minimum, 2 to 14
kFiltGateMax init      14                       ; Filter gate: Maximum, 2 to 14
kInputMode init      1                          ; Processing configuration mode, 1 to 3: Stereo Mixed | Stereo Separate | Right Channel Side Chain
kHPF      init      0                           ; Highpass, 20 to 20000
kLPF      init      0                           ; Lowpass, 20 to 20000
kPreFiltOnOff init      0                       ; PreFiltOnOff
kDelTim   init      0                           ; Master: Delay, 0 to 0.1

kporttime linseg    0, 0.001, 0.05              ;
kGain     portk     kGain, kporttime

; INPUT
; aL,aR diskin2 "029_HPF.wav",1,0,1 ; use diskin for testing
aL        diskin2   "fox.wav", 1, 0, 1          ; the live input
aR        =         aL

; SHOW OR HIDE PRE-FILTER SLIDERS
          if changed(kPreFiltOnOff)==1 then
          if kPreFiltOnOff==1 then
          chnset    "visible(1)", "Filter"
          chnset    "visible(1)", "FilterL"
          else
          chnset    "visible(0)", "Filter"
          chnset    "visible(0)", "FilterL"
          endif
          endif

; STEREO MIX MODE
          if kInputMode==1 then

aInSig    sum       aL, aR                      ; mix left and right inputs

          if kPreFiltOnOff==1 then              ; if pre-filter switch is on...
aInSig    buthp     aInSig, kHPF                ; highpass filter
aInSig    buthp     aInSig, kHPF                ; and again to steepen slope
aInSig    butlp     aInSig, kLPF                ; lowpass filter
aInSig    butlp     aInSig, kLPF                ; and again to steepen slope
          endif

kRMS      rms       aInSig                      ; scan rms of input signal

; OPEN AND CLOSE GATE
kGate     init      1
          if kRMS < kOffThresh && kGate ==1 then
kGate     =         0
          elseif kRMS >= kOnThresh && kGate == 0 then
kGate     =         1
          endif

; TURN GATE STATUS INDICATORS ON AND OFF
          if changed(kGate)==1 then
          chnset    1-kGate, "GateIndicCl"
          chnset    kGate, "GateIndicOp"
          endif

; SMOOTH GATE OPENING AND CLOSING (CALL UDO)
kGateD    SwitchPort kGate, kAttTime, kRelTime  ; smooth opening and closing

; AMPLITUDE GATE
kGateDA   scale     kGateD, 1, ampdb(-kAtten)   ; modify gating function according to user defined attenuation setting
aGate     interp    kGateDA                     ; create an arate version (smoother)

; DELAY
          if kDelTim>0 then
aL        vdelay    aL, kDelTim*1000, 100
aR        vdelay    aR, kDelTim*1000, 100
          endif

; APPLY GATE
aL        *=        aGate
aR        *=        aGate

; FILTER GATE
          if kFilterGate>1 then
kcfoct    scale     kGateD, kFiltGateMax, kFiltGateMin
acf       interp    cpsoct(kcfoct)
          if kFilterGate==2 then
aL        tone      aL, acf
aR        tone      aR, acf
          else
aL        butlp     aL, acf
aR        butlp     aR, acf
          endif
          endif

; STEREO SEPARATE MODE
          elseif kInputMode==2 then

aInSigL   =         aL
aInSigR   =         aR

          if kPreFiltOnOff==1 then
aInSigL   buthp     aInSigL, kHPF
aInSigL   buthp     aInSigL, kHPF
aInSigL   butlp     aInSigL, kLPF
aInSigL   butlp     aInSigL, kLPF
aInSigR   buthp     aInSigR, kHPF
aInSigR   buthp     aInSigR, kHPF
aInSigR   butlp     aInSigR, kLPF
aInSigR   butlp     aInSigR, kLPF
          endif

kRMSL     rms       aInSigL*2
kRMSR     rms       aInSigR*2

kGateL, kGateR init      1

          if kRMSL < kOffThresh && kGateL ==1 then
kGateL    =         0
          elseif kRMSL >= kOnThresh && kGateL == 0 then
kGateL    =         1
          endif

          if kRMSR < kOffThresh && kGateR ==1 then
kGateR    =         0
          elseif kRMSR >= kOnThresh && kGateR == 0 then
kGateR    =         1
          endif

          if changed(kGateL)==1 then
          chnset    1-kGateL, "GateIndicCl"
          chnset    kGateL, "GateIndicOp"
          endif

kGateDL   SwitchPort kGateL, kAttTime, kRelTime ; smooth opening and closing
kGateDR   SwitchPort kGateR, kAttTime, kRelTime ; smooth opening and closing

kGateDAL  scale     kGateDL, 1, ampdb(-kAtten)
kGateDAR  scale     kGateDR, 1, ampdb(-kAtten)

aGateL    interp    kGateDAL
aGateR    interp    kGateDAR

; DELAY
          if kDelTim>0 then
aL        vdelay    aL, kDelTim*1000, 100
aR        vdelay    aR, kDelTim*1000, 100
          endif

; APPLY GATE
aL        *=        aGateL
aR        *=        aGateR

          if kFilterGate>1 then
kcfoctL   scale     kGateDL, kFiltGateMax, kFiltGateMin
kcfoctR   scale     kGateDR, kFiltGateMax, kFiltGateMin
acfL      interp    cpsoct(kcfoctL)
acfR      interp    cpsoct(kcfoctR)
          if kFilterGate==2 then
aL        tone      aL, acfL
aR        tone      aR, acfR
          else
aL        butlp     aL, acfL
aR        butlp     aR, acfR
          endif
          endif

; Right Channel Side Chain
          else

          if kPreFiltOnOff==1 then              ; if pre-filter switch is on...
aR        buthp     aR, kHPF                    ; highpass filter
aR        buthp     aR, kHPF                    ; and again to steepen slope
aR        butlp     aR, kLPF                    ; lowpass filter
aR        butlp     aR, kLPF                    ; and again to steepen slope
          endif

kRMS      rms       aR                          ; scan rms of input signal

; OPEN AND CLOSE GATE
kGate     init      1
          if kRMS < kOffThresh && kGate ==1 then
kGate     =         0
          elseif kRMS >= kOnThresh && kGate == 0 then
kGate     =         1
          endif

; TURN GATE STATUS INDICATORS ON AND OFF
          if changed(kGate)==1 then
          chnset    1-kGate, "GateIndicCl"
          chnset    kGate, "GateIndicOp"
          endif

; SMOOTH GATE OPENING AND CLOSING (CALL UDO)
kGateD    SwitchPort kGate, kAttTime, kRelTime  ; smooth opening and closing

; AMPLITUDE GATE
kGateDA   scale     kGateD, 1, ampdb(-kAtten)   ; modify gating function according to user defined attenuation setting
aGate     interp    kGateDA                     ; create an arate version (smoother)

; DELAY
          if kDelTim>0 then
aL        vdelay    aL, kDelTim*1000, 100
          endif

; APPLY GATE
aL        *=        aGate

; FILTER GATE
          if kFilterGate>1 then
kcfoct    scale     kGateD, kFiltGateMax, kFiltGateMin
acf       interp    cpsoct(kcfoct)
          if kFilterGate==2 then
aL        tone      aL, acf
          else
aL        butlp     aL, acf
          endif
          endif
aR        =         aL

          endif
          outs      (aL*kGain)*.88, (aR*kGain)*.88

          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
