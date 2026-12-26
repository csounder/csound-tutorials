<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-nowarpdelay.csd: A Delay That Does Not Warp
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; UDO for the delay, this saves having to repeat a lot of code for both channels

          opcode    pvsdelay, a, akkiiiii
ain, kDlyTim, kFBamt, iMaxDelay, iFFTsize, ioverlap, iwinsize, iwintype xin
f_FB      pvsinit   iFFTsize, ioverlap, iwinsize, iwintype, 0 ; INITIALISE FEEDBACK FSIG
f_Dry     pvsanal   ain, iFFTsize, ioverlap, iwinsize, iwintype ; ANALYSE THE AUDIO SIGNAL THAT WAS CREATED IN INSTRUMENT 1. OUTPUT AN F-SIGNAL.
f_Mix     pvsmix    f_Dry, f_FB                    ; MIX AUDIO INPUT WITH FEEDBACK SIGNAL
ibuffer, ktime pvsbuffer f_Mix, iMaxDelay+1/ksmps  ; BUFFER FSIG
khandle   init      ibuffer                        ; INITIALISE HANDLE TO BUFFER
kread     =         ktime-kDlyTim                  ; READ POINTER LAGS BEHIND WRITE POINTER BY gkdlt SECONDS
f_Delay   pvsbufread kread, khandle                ; READ BUFFER
f_FB      pvsgain   f_Delay, kFBamt                ; CREATE FEEDBACK F-SIGNAL FOR NEXT PASS
aresyn    pvsynth   f_Delay                        ; RESYNTHESIZE THE f-SIGNAL AS AN AUDIO SIGNAL
          xout      aresyn                         ; SEND AUDIO BACK TO CALLER INSTRUMENT
          endop

          instr     1

aInL      diskin2   "fox.wav", 1, 0, 1             ; the live input
aInR      =         aInL
kInGain   =         1                              ; In gain, 0 to 1
kPortTime linseg    0, 0.001, 0.1
kInGain   portk     kInGain, kPortTime

aInL      *=        kInGain
aInR      *=        kInGain

kDlyTimL  init      0.2                            ; Time L, 0.01 to 5
kDlyTimR  init      0.2                            ; Time R, 0.01 to 5
kLink     init      0                              ; Link

; code for linking delay time controls
          if kLink==1 then
          if changed:k(kDlyTimL)==1 then
          chnset    kDlyTimL, "DlyTimR"
          elseif changed:k(kDlyTimR)==1 then
          chnset    kDlyTimR, "DlyTimL"
          endif
          endif

kTimeScale init      1                             ; Time scale, 0.01 to 1

kDecayTime init      10                            ; Decay time, 0.001 to 60

; calculate feedback ratio for chosen RT60 value (left channel)
kNumL     =         kDecayTime / (kDlyTimL*kTimeScale)
kStepL    =         -60 / kNumL
kFeedbackL =         ampdbfs(kStepL)

; calculate feedback ratio for chosen RT60 value (right channel)
kNumR     =         kDecayTime / (kDlyTimR*kTimeScale)
kStepR    =         -60 / kNumR
kFeedbackR =         ampdbfs(kStepR)

kPanL     init      0                              ; Pan L, 0 to 1
kPanR     init      1                              ; Pan R, 0 to 1

iMaxDelay =         5

kFFTsize  init      2                              ; FFT size, 1 to 4: 512 | 1024 | 2048 | 4096

          if changed:k(kFFTsize)==1 then
          reinit    RESTART
          endif
RESTART:

iFFTsize  =         2 ^ (i(kFFTsize) + 8)

ioverlap  =         iFFTsize/8
iwinsize  =         iFFTsize
iwintype  =         0

; call UDO
aOutL     pvsdelay  aInL, kDlyTimL*kTimeScale, kFeedbackL, iMaxDelay, iFFTsize, ioverlap, iwinsize, iwintype
aOutR     pvsdelay  aInR, kDlyTimR*kTimeScale, kFeedbackR, iMaxDelay, iFFTsize, ioverlap, iwinsize, iwintype

          rireturn

; dry/wet control
kDryWet   init      0.5                            ; Dry/wet, 0 to 1
kDry      limit     (2 - kDryWet*2), 0, 1
kWet      limit     (kDryWet * 2), 0, 1

; send audio mix to outputs
          outs      ((aInL*kDry) + ((aOutL*(1-kPanL) + aOutR*(1-kPanR))*kWet))*.69, ((aInR*kDry) + ((aOutL*kPanL + aOutR*kPanR)*kWet))*.69

          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
