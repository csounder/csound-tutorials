<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-four-taps.csd: Four Taps, Three Kinds of Feedback
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Iain McCurdy (2015)

          instr     1
kDelTim1  init      12.5   ; Set 1: Time, 0 to 100
aDelTim1  interp    kDelTim1*0.01
kTone1    init      12000  ; Set 1: Tone, 0 to 20000
kPan1     init      0.2    ; Set 1: Pan, 0 to 1
kLevel1   init      0.8    ; Set 1: Level, 0 to 1

kDelTim2  init      50     ; Set 2: Time, 0 to 100
aDelTim2  interp    kDelTim2*0.01
kTone2    init      5000   ; Set 2: Tone, 0 to 20000
kPan2     init      0.4    ; Set 2: Pan, 0 to 1
kLevel2   init      0.25   ; Set 2: Level, 0 to 1

kDelTim3  init      87.5   ; Set 3: Time, 0 to 100
aDelTim3  interp    kDelTim3*0.01
kTone3    init      16000  ; Set 3: Tone, 0 to 20000
kPan3     init      0.8    ; Set 3: Pan, 0 to 1
kLevel3   init      0.5    ; Set 3: Level, 0 to 1

kDelTim4  init      1.5    ; Set 4: Time, 0.001 to 30
aDelTim4  interp    kDelTim4
kTone4    init      8000   ; Set 4: Tone, 0 to 20000
kPan4     init      0.6    ; Set 4: Pan, 0 to 1
kLevel4   init      0.7    ; Set 4: Level, 0 to 1

kFeedback init      0.75   ; Feedback, 0 to 1
kLevel    init      1      ; Level, 0 to 1
kMix      init      0.5    ; Mix, 0 to 1
kMode     init      1      ; Type, 1 to 3: Mode 1 | Mode 2 | Mode 3

aInL      diskin2   "fox.wav", 1, 0, 1 ; the live input
aInR      =         aInL

          if kMode==1 then

; left channel
abufL     delayr    30
aTapL1    deltapi   aDelTim1 * aDelTim4
aTapL1    tone      aTapL1, kTone1
aTapL2    deltapi   aDelTim2 * aDelTim4
aTapL2    tone      aTapL2, kTone2
aTapL3    deltapi   aDelTim3 * aDelTim4
aTapL3    tone      aTapL3, kTone3
aTapL4    deltapi   aDelTim4
aTapL4    tone      aTapL4, kTone4
          delayw    aInL + (aTapL4*kFeedback)

; right channel
abufR     delayr    30
aTapR1    deltapi   aDelTim1 * aDelTim4
aTapR1    tone      aTapR1, kTone1
aTapR2    deltapi   aDelTim2 * aDelTim4
aTapR2    tone      aTapR2, kTone2
aTapR3    deltapi   aDelTim3 * aDelTim4
aTapR3    tone      aTapR3, kTone3
aTapR4    deltapi   aDelTim4
aTapR4    tone      aTapR4, kTone4
          delayw    aInR + (aTapR4*kFeedback)

          elseif kMode==2 then

; left channel
abuf      delayr    30
aTapL1    deltapi   aDelTim1 * aDelTim4
aTapL1    tone      aTapL1, kTone1
          delayw    aInL + (aTapL1*kFeedback)
abuf      delayr    30
aTapL2    deltapi   aDelTim2 * aDelTim4
aTapL2    tone      aTapL2, kTone2
          delayw    aInL + (aTapL2*kFeedback)
abuf      delayr    30
aTapL3    deltapi   aDelTim3 * aDelTim4
aTapL3    tone      aTapL3, kTone3
          delayw    aInL + (aTapL3*kFeedback)
abuf      delayr    30
aTapL4    deltapi   aDelTim4
aTapL4    tone      aTapL4, kTone4
          delayw    aInL + (aTapL4*kFeedback)

; right channel
abuf      delayr    30
aTapR1    deltapi   aDelTim1 * aDelTim4
aTapR1    tone      aTapR1, kTone1
          delayw    aInR + (aTapR1*kFeedback)
abuf      delayr    30
aTapR2    deltapi   aDelTim2 * aDelTim4
aTapR2    tone      aTapR2, kTone2
          delayw    aInR + (aTapR2*kFeedback)
abuf      delayr    30
aTapR3    deltapi   aDelTim3 * aDelTim4
aTapR3    tone      aTapR3, kTone3
          delayw    aInR + (aTapR3*kFeedback)
abuf      delayr    30
aTapR4    deltapi   aDelTim4
aTapR4    tone      aTapR4, kTone4
          delayw    aInR + (aTapR4*kFeedback)

          elseif kMode==3 then

aFBmixL, aFBmixR init      0
aTapL1    vdelay    aInL+aFBmixL, aDelTim1*aDelTim4*1000, 30000
aTapL2    vdelay    aInL+aFBmixL, aDelTim2*aDelTim4*1000, 30000
aTapL3    vdelay    aInL+aFBmixL, aDelTim3*aDelTim4*1000, 30000
aTapL4    vdelay    aInL+aFBmixL, aDelTim4         *1000, 30000
aTapR1    vdelay    aInR+aFBmixR, aDelTim1*aDelTim4*1000, 30000
aTapR2    vdelay    aInR+aFBmixR, aDelTim2*aDelTim4*1000, 30000
aTapR3    vdelay    aInR+aFBmixR, aDelTim3*aDelTim4*1000, 30000
aTapR4    vdelay    aInR+aFBmixR, aDelTim4         *1000, 30000

aTapL1    tone      aTapL1, kTone1
aTapL2    tone      aTapL2, kTone2
aTapL3    tone      aTapL3, kTone3
aTapL4    tone      aTapL4, kTone4
aTapR1    tone      aTapR1, kTone1
aTapR2    tone      aTapR2, kTone2
aTapR3    tone      aTapR3, kTone3
aTapR4    tone      aTapR4, kTone4

aFBmixL   =         (aTapL1 + aTapL2 + aTapL3 + aTapL4) * kFeedback / 4
aFBmixR   =         (aTapR1 + aTapR2 + aTapR3 + aTapR4) * kFeedback / 4

          endif

aMixL     sum       aTapL1*kLevel1*kPan1, aTapL2*kLevel2*kPan2, aTapL3*kLevel3*kPan3, aTapL4*kLevel4*kPan4
aMixR     sum       aTapR1*kLevel1*(1-kPan1), aTapR2*kLevel2*(1-kPan2), aTapR3*kLevel3*(1-kPan3), aTapR4*kLevel4*(1-kPan4)

          outs      ((aMixL*kMix) + (aInL*(1-kMix)))*kLevel, ((aMixR*kMix) + (aInR*(1-kMix)))*kLevel
          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
