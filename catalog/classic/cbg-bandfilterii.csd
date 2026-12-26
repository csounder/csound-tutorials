<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-bandfilterii.csd: Band Filter: A High-Pass and a Low-Pass Together
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr is set by host

; Author: Iain McCurdy (2015)

          opcode    HighpassNetwork, aa, aakkk
aL, aR, kHPF, kHPF_res, kHPF_type xin
          if kHPF_type==1 then
aL        atone     aL, cpsoct(kHPF)
aR        atone     aR, cpsoct(kHPF)
          elseif kHPF_type==2 then
aL        buthp     aL, cpsoct(kHPF)
aR        buthp     aR, cpsoct(kHPF)
          elseif kHPF_type==3 then
aL        buthp     aL, cpsoct(kHPF)
aR        buthp     aR, cpsoct(kHPF)
aL        buthp     aL, cpsoct(kHPF)
aR        buthp     aR, cpsoct(kHPF)
          elseif kHPF_type==4 then
aL        buthp     aL, cpsoct(kHPF)
aR        buthp     aR, cpsoct(kHPF)
aL        buthp     aL, cpsoct(kHPF)
aR        buthp     aR, cpsoct(kHPF)
aL        buthp     aL, cpsoct(kHPF)
aR        buthp     aR, cpsoct(kHPF)
          elseif kHPF_type==5 then
aL        buthp     aL, cpsoct(kHPF)
aR        buthp     aR, cpsoct(kHPF)
aL        buthp     aL, cpsoct(kHPF)
aR        buthp     aR, cpsoct(kHPF)
aL        buthp     aL, cpsoct(kHPF)
aR        buthp     aR, cpsoct(kHPF)
aL        buthp     aL, cpsoct(kHPF)
aR        buthp     aR, cpsoct(kHPF)
          elseif kHPF_type==6 then
aL        bqrez     aL, cpsoct(kHPF), 1 + (kHPF_res * 40), 1
aR        bqrez     aR, cpsoct(kHPF), 1 + (kHPF_res * 40), 1
          endif
          xout      aL, aR
          endop

          opcode    LowpassNetwork, aa, aakkk
aL, aR, kLPF, kLPF_res, kLPF_type xin
          if kLPF_type==1 then
aL        tone      aL, cpsoct(kLPF)
aR        tone      aR, cpsoct(kLPF)
          elseif kLPF_type==2 then
aL        butlp     aL, cpsoct(kLPF)
aR        butlp     aR, cpsoct(kLPF)
          elseif kLPF_type==3 then
aL        butlp     aL, cpsoct(kLPF)
aR        butlp     aR, cpsoct(kLPF)
aL        butlp     aL, cpsoct(kLPF)
aR        butlp     aR, cpsoct(kLPF)
          elseif kLPF_type==4 then
aL        butlp     aL, cpsoct(kLPF)
aR        butlp     aR, cpsoct(kLPF)
aL        butlp     aL, cpsoct(kLPF)
aR        butlp     aR, cpsoct(kLPF)
aL        butlp     aL, cpsoct(kLPF)
aR        butlp     aR, cpsoct(kLPF)
          elseif kLPF_type==5 then
aL        butlp     aL, cpsoct(kLPF)
aR        butlp     aR, cpsoct(kLPF)
aL        butlp     aL, cpsoct(kLPF)
aR        butlp     aR, cpsoct(kLPF)
aL        butlp     aL, cpsoct(kLPF)
aR        butlp     aR, cpsoct(kLPF)
aL        butlp     aL, cpsoct(kLPF)
aR        butlp     aR, cpsoct(kLPF)
          elseif kLPF_type==6 then
aL        moogladder aL, cpsoct(kLPF), kLPF_res
aR        moogladder aR, cpsoct(kLPF), kLPF_res
          endif
          xout      aL, aR
          endop

          instr     1
kshift    init      0.5    ; shift
kwidth    init      0.3    ; width
kgain     init      1      ; Gain, 0 to 1
kPassRej  init      1      ; Pass rej, 1 to 3: Bandpass | Bandreject | Bypass

kTestSound init      0     ; Test sound
kSmoothing init      0.03  ; Smoothing, 0 to 0.1

kLPF_type init      2      ; LPF type
kHPF_type init      2      ; HPF type

kLPF_res  init      0      ; Lowpass resonance, 0 to 1
kHPF_res  init      0      ; Highpass resonance, 0 to 1

kLPF_active init      1    ; Lowpass active
kHPF_active init      1    ; Highpass active

          if changed(kHPF_type)==1 then
          if kHPF_type==6 then

          else

          endif
          endif

          if changed(kLPF_type)==1 then
          if kLPF_type==6 then

          else

          endif
          endif

kLim1     limit     scale:k(limit:k(kshift - (kwidth * kshift), 0, 1), 14, 4), 4, 14
kLim2     limit     scale:k(limit:k(kshift + (kwidth * kshift), 0, 1), 14, 4), 4, 14

          if kTestSound==1 then
aL        pinkish   0.5    ; use for testing
aR        pinkish   0.5    ; use for testing
          else
aL        diskin2   "fox.wav", 1, 0, 1 ; the live input
aR        =         aL
          endif

kporttime linseg    0, 0.01, 1
kporttime *=        kSmoothing
kLim1     portk     kLim1, kporttime
kLim2     portk     kLim2, kporttime

          if kPassRej==1 then
          if kHPF_active==1 then
aL, aR    HighpassNetwork aL, aR, kLim1, kHPF_res, kHPF_type
          endif
          if kLPF_active==1 then
aL, aR    LowpassNetwork aL, aR, kLim2, kLPF_res, kLPF_type
          endif
          elseif kPassRej==2 then
          if kHPF_active==1 then
aL1, aR1  HighpassNetwork aL, aR, kLim2, kHPF_res, kHPF_type
          endif
          if kLPF_active==1 then
aL2, aR2  LowpassNetwork aL, aR, kLim1, kLPF_res, kLPF_type
          endif
aL1, aR1, aL2, aR2 init      0
aL        sum       aL1, aL2
aR        sum       aR1, aR2
          clear     aL1, aR1, aL2, aR2
          endif

          outs      aL * kgain, aR * kgain

          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
