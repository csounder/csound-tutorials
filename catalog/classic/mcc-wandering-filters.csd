<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-wandering-filters.csd: Two Filters That Wander
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kRateMin  init      0.5  ; Rate: Minimum, 0.01 to 20
kRateMax  init      3    ; Rate: Maximum, 0.01 to 20
kLPFtype  init      3    ; Lowpass: Type, 1 to 5: Bypass | 6 db/oct | 12 db/oct | 24 db/oct | Resonant
kLPFres   init      0.3  ; Lowpass: Resonance, 0 to 1
kLPFmin   init      6    ; Lowpass: Minimum, 4 to 14
kLPFmax   init      14   ; Lowpass: Maximum, 4 to 14

kHPFtype  init      3    ; Highpass: Type, 1 to 5: Bypass | 6 db/oct | 12 db/oct | 24 db/oct | Resonant
kHPFres   init      0.3  ; Highpass: Resonance, 0 to 1
kHPFmin   init      4    ; Highpass: Minimum, 4 to 14
kHPFmax   init      6    ; Highpass: Maximum, 4 to 14

kPanWidth init      1    ; Panning: Width, 0 to 1
kPanDepth init      1    ; Panning: Depth, 0 to 1

kAmpMin   init      0.4  ; Amplitude: Minimum, 0 to 2
kAmpMax   init      0.8  ; Amplitude: Maximum, 0 to 2

kBypass   init      0    ; Rate: Bypass

aL        diskin2   "fox.wav", 1, 0, 1 ; the live input
aR        =         aL

          if kBypass==1 then
          outs      aL, aR
          kgoto BYPASS
          endif

; aL vco2 0.1,100
; aR vco2 0.1,100

kLPFoct   rspline   kLPFmin, kLPFmax, kRateMin, kRateMax
kHPFoct   rspline   5, 14, kRateMin, kRateMax

kLPFoct   limit     kLPFoct, 4, 14
kHPFoct   limit     kHPFoct, 4, 14

          if kLPFtype==2 then
aL        tone      aL, cpsoct(kLPFoct)
aR        tone      aR, cpsoct(kLPFoct)
          elseif kLPFtype==3 then
aLPFoct   interp    kLPFoct
aL        butlp     aL, cpsoct(aLPFoct)
aR        butlp     aR, cpsoct(aLPFoct)
          elseif kLPFtype==4 then
aLPFoct   interp    kLPFoct
aL        butlp     aL, cpsoct(aLPFoct)
aR        butlp     aR, cpsoct(aLPFoct)
aL        butlp     aL, cpsoct(aLPFoct)
aR        butlp     aR, cpsoct(aLPFoct)
          elseif kLPFtype==5 then
aL        moogladder aL, cpsoct(kLPFoct), kLPFres
aR        moogladder aR, cpsoct(kLPFoct), kLPFres
          endif

          if kHPFtype==2 then
aL        atone     aL, cpsoct(kHPFoct)
aR        atone     aR, cpsoct(kHPFoct)
          elseif kHPFtype==3 then
aHPFoct   interp    kHPFoct
aL        buthp     aL, cpsoct(aHPFoct)
aR        buthp     aR, cpsoct(aHPFoct)
          elseif kHPFtype==4 then
aHPFoct   interp    kHPFoct
aL        buthp     aL, cpsoct(aHPFoct)
aR        buthp     aR, cpsoct(aHPFoct)
aL        buthp     aL, cpsoct(aHPFoct)
aR        buthp     aR, cpsoct(aHPFoct)
          elseif kHPFtype==5 then
aL        bqrez     aL, cpsoct(kHPFoct), 1+(kHPFres*40), 1
aR        bqrez     aR, cpsoct(kHPFoct), 1+(kHPFres*40), 1
          endif

aPan      rspline   -kPanWidth, kPanWidth, kRateMin, kRateMax
aPan      =         (aPan*0.5) + 0.5
aOutL     =         aL * sin((aPan + 0.5) * 1.5707963)
aOutR     =         aR * cos((aPan + 0.5) * 1.5707963)

          if kPanDepth>0 then
aOutL     vdelay    aOutL, 0.1+(aPan*kPanDepth*3), 20
aOutR     vdelay    aOutR, 0.1+((1-aPan)*kPanDepth*3), 20
          endif

aAmp      rspline   kAmpMin, kAmpMax, kRateMin, kRateMax

          outs      aOutL*aAmp, aOutR*aAmp
BYPASS:
          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
