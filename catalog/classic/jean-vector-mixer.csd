<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jean-vector-mixer.csd: Vector Mixer
; Jeanette C. From The Csound Catalog: Jeanette C. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    m_vecmix_k, k[], kkiopp ; iMode=0: kmix 0-n, iMode!=0: kmix 0-1
kIn, kMix, iOuts, iMode, iWrap, iBlend xin

; Set up internal controls
kOut[]    init      iOuts
kRealMix  init      0                     ; internal mix control
kIndex    init      0                     ; lower vector index
kLastIndex init      0                    ; previous lower vector index
kVol      init      1                     ; volume/balance of higher output
iHiMix    init      (iOuts - 1)           ; maximum value for internal mix balance

; Check the indexing/mix mode and set the internal rescale factor
          if (iMode == 0) then            ; between 0 and n-1
iFactor   init      1
          else
iFactor   init      (iOuts -1)
          endif

; Process the mix value according mode and wrap state
          if (iWrap == 0) then
kRealMix  =         limit((kMix * iFactor), 0, iHiMix)
          else
kRealMix  =         wrap((kMix * iFactor), 0, (iHiMix + .999))
          endif

; Set up the index and balance
kIndex    =         int(kRealMix)
          if (kIndex < iHiMix) then
kVol      =         frac(kRealMix)
          else                            ; above maximum output
          if (iWrap == 0) then            ; if wrap is off stop at last output on max
kVol      =         0
          else
kVol      =         frac(kRealMix)
          endif
          endif

          if (kIndex != kLastIndex) then  ; set old output elements to 0
kOut[kLastIndex] =         0
          if (kLastIndex < iHiMix) then
kOut[kLastIndex + 1] =         0
          else
          if (iWrap == 1) then
kOut[0]   =         0
          endif
          endif
          endif

; Set the output values
          if (iBlend == 0) then
kOut[kIndex] =         kIn
          else
kOut[kIndex] =         kIn * (1 - kVol)
          if (kIndex < iHiMix) then
kOut[kIndex + 1] =         kIn * kVol
          else
          if (iWrap == 1) then
kOut[0]   =         kIn * kVol
          endif
          endif
          endif

; Update the last index
kLastIndex =         kIndex

; Control output
          xout      kOut
          endop

          opcode    m_vecmix_a, a[], akiopp ; iMode=0: kmix 0-n, iMode!=0: kmix 0-1
aIn, kMix, iOuts, iMode, iWrap, iBlend xin

; Set up internal controls
aOut[]    init      iOuts
kRealMix  init      0                     ; internal mix control
kIndex    init      0                     ; lower vector index
kLastIndex init      0                    ; previous lower vector index
kVol      init      1                     ; volume/balance of higher output
iHiMix    init      (iOuts - 1)           ; maximum value for internal mix balance

; Check the indexing/mix mode and set the internal rescale factor
          if (iMode == 0) then            ; between 0 and n-1
iFactor   init      1
          else
iFactor   init      (iOuts -1)
          endif

; Process the mix value according mode and wrap state
          if (iWrap == 0) then
kRealMix  =         limit((kMix * iFactor), 0, iHiMix)
          else
kRealMix  =         wrap((kMix * iFactor), 0, (iHiMix + .999))
          endif

; Set up the index and balance
kIndex    =         int(kRealMix)
          if (kIndex < iHiMix) then
kVol      =         frac(kRealMix)
          else                            ; above maximum output
          if (iWrap == 0) then            ; if wrap is off stop at last output on max
kVol      =         0
          else
kVol      =         frac(kRealMix)
          endif
          endif

          if (kIndex != kLastIndex) then  ; set old output elements to 0
aOut[kLastIndex] =         0
          if (kLastIndex < iHiMix) then
aOut[kLastIndex + 1] =         0
          else
          if (iWrap == 1) then
aOut[0]   =         0
          endif
          endif
          endif

; Set the output values
          if (iBlend == 0) then
aOut[kIndex] =         aIn
          else
aOut[kIndex] =         aIn * (1 - kVol)
          if (kIndex < iHiMix) then
aOut[kIndex + 1] =         aIn * kVol
          else
          if (iWrap == 1) then
aOut[0]   =         aIn * kVol
          endif
          endif
          endif

; Update the last index
kLastIndex =         kIndex

; Audio output
          xout      aOut
          endop

; p4 = iMode, p5 = iWrap, p6 = iBlend
          instr     Control
iMode     =         p4                    ; indexing mode
iWrap     init      p5                    ; Wrap around mode
iBlend    init      p6                    ; Blend mode
; Create a sine LFO
iSquare   =         ftgenonce(0, 0, 4096, 7, 1, 2048, 1, 0, 0, 2048, 0)
kLFO      =         oscil(10, 3, iSquare)

; Set up a mix control
kMix      =         line(0, p3, 3)

; Engage the vector mixer
iNumOutputs =         3                   ; three array elements/channels
kOuts[]   =         m_vecmix_k(kLFO, kMix, iNumOutputs, iMode, iWrap, iBlend)

; Create three oscillators, whose frequency is influenced by one vector
; mixer output each
aOsc1     =         vco2(.2, (110 + kOuts[0]), 0)
aOsc2     =         vco2(.2, (220 + kOuts[1]), 0)
aOsc3     =         vco2(.2, (330 + kOuts[2]), 0)

; Mix the audio and output
aMix      =         aOsc1 + aOsc2 + aOsc3
          outs      aMix*.83, aMix*.83
          endin

; Audio vector mixer
; p4 = iMode, p5 = iWrap, p6 = iBlend
          instr     Audio
; Get the inputs
iMode     init      p4                    ; Indexiing mode
iWrap     init      p5                    ; wrap around mode
iBlend    init      p6                    ; blending mode

; Create a sawtooth oscillator
aOsc      =         vco2(.5, 110, 0)

; Set up a mix control
kMix      =         line(0, p3, 3)
iNumOutputs init      3                   ; number of outputs
aOuts[]   =         m_vecmix_a(aOsc, kMix, iNumOutputs, iMode, iWrap, iBlend)

; Pass each output to a different filter
aLp       =         butterlp(aOuts[0], 400)
aHp       =         butterhp(aOuts[1], 300)
aBp       =         butterbp(aOuts[2], 800, 50)

; Sum the audio and output
aMix      =         aLp + aHp + aBp
          outs      aMix*.83, aMix*.83
          endin
</CsInstruments>
<CsScore>
; Test the control signal vector mixer
; p4 = iMode, p5 = iWrap, p6 = iBlend
; real      index, no wrap, discrete switching
i "Control" 0      6  0     0        0
;   Real index, no wrap, blending
i . +    .      0  0     1
; Normalised index (will go round three times), wrapping, discrete switch
i . . . 1 1 0
;   Normalised index, wrap and blend
i . .          .      1    1   1

; Test the audio vector mixer
; Real    index, no wrap, discrete switching
i "Audio" 24     6  0     0        0
;   Real index, no wrap, blending
i . +    .      0  0     1
;   Normalised index, wrap around, switching
i . .          .      1    1       0
;   Normalise index, wrap around, blend
i . .         .      1    1       1
e
</CsScore>
</CsoundSynthesizer>
