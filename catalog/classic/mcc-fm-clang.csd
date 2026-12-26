<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-fm-clang.csd: FM Clang
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisine    ftgen     0, 0, 4096, 10, 1                   ; A SINE WAVE. USED BY THE LFOs.

gidetuning ftgen     0, 0, 128, 21, 1, 1                ; random array used for fixing unique detune values for each note
giDryMap  ftgen     0, 0, 4096, 7, 1, 2048, 1, 2048, 0  ; dry mixer control mapping
giWetMap  ftgen     0, 0, 4096, 7, 0, 2048, 1, 2048, 1  ; wet mixer control mapping
gaSendL, gaSendR init      0                            ; initialise variable used for sending audio between instruments
giImp     ftgen     0, 0, 4097, 9, 0.5, 1, 0            ; shape for the hammer inpulse
gistereo  ftgen     0, 0, 256, 21, 1, 1                 ; random array used for fixing unique stereo values for each note
gidetune  ftgen     0, 0, 256, 21, 1, 1                 ; random array used for fixing unique detune values for each note

giscale   ftgen     0, 0, 128, -7, -1, 128, 1
gaSendM, gaSendL, gaSendR init      0

          opcode    Oscil1a, a, iii                     ; an oscillator that plays a single cycle of an audio waveform at a-rate
iamp, ifrq, ifn xin
aptr      line      0, 1/ifrq, 1
asig      tablei    aptr, ifn, 1
aenv      linseg    1, 1/ifrq, 1, 0.001, 0
          xout      asig*iamp*aenv
          endop

          instr     1                                   ; Read in widgets
iporttime =         0.05
gkmod     =         2.29                                ; Modulator: Ratio, 1 to 17
gkmod     port      gkmod, iporttime
gkNdxVel  init      1                                   ; Modulator: Index, 0 to 2
gkDur     init      12                                  ; Amplitude: Duration, 0.1 to 24
gkFiltFund init      1                                  ; Filter: Fundamental
gkNdxCurve init      16                                 ; Modulator: Decay, 8 to 256
gkLPF     init      16                                  ; Filter: Lowpass, 1 to 16
gkModDep  init      0.1                                 ; LFO: Depth, 0 to 1
gkModRte  init      3                                   ; LFO: Rate, 0 to 32
gkModRteKyb init      0                                 ; LFO: Keyboard follow, -4 to 4
gkModMix  init      1                                   ; LFO: Mix, 0 to 1
gkSustain init      1                                   ; Amplitude: Sustain
gkCarKyb  init      0                                   ; Keyboard scale, -4 to 4
gkStWidth init      0.01                                ; Stereo: Width, 0 to 0.2

gkStMix   init      0.5                                 ; Stereo: Dry/wet, 0 to 1
gkDryWet  init      0.3                                 ; Reverb: Dry/wet, 0 to 1
gkDry     table     gkDryWet, giDryMap, 1               ; map dry/wet control
gkWet     table     gkDryWet, giWetMap, 1               ;
gkRvbSize init      0.55                                ; Reverb: Size, 0 to 1
gkDetune  init      1.5                                 ; Detune: Amount, 0 to 25
gkDtnMix  init      1                                   ; Detune: Mix, 0 to 1
gkAmp     =         0.5                                 ; Amplitude: Level, 0 to 8
gkAmp     port      gkAmp, iporttime
gkAttTim  init      0                                   ; Amplitude: Attack, 0 to 0.1
gkAttVel  init      0                                   ; Amplitude: Velocity attack, 0 to 1
gkNseAmp  init      1000                                ; Noise: Amount, 0 to 2000
gkNseBW   init      0.001                               ; Noise: Filter, 0.0005 to 1
gkNseFllw init      0                                   ; Noise: Follow modulator
          endin

          instr     2                                   ; Sound producing instrument. Triggered by MIDI notes.
icps      =         cpsmidinn(p4)
inum      =         p4
iKybdScl  table     inum, giscale                       ; Keyboard scaling value. Note '0' maps to a value of -1, note 64 maps to a value of zero and note 127 maps to a value of 1.

; Amplitude Envelope
idur      =         i(gkDur)
iAmpCurve =         -8
iRelTim   =         (i(gkSustain)==1?idur : 0.1)
iAttVel   =         i(gkAttVel)*0.05+p5*(0-(i(gkAttVel)*0.05))/127
iAttTim   =         iAttVel + i(gkAttTim)
          if iAttTim==0 then
aAEnv     transegr  1, idur, iAmpCurve, 0, iRelTim, iAmpCurve, 0
          else
aAEnv     transegr  0, iAttTim, iAmpCurve, 1, idur, iAmpCurve, 0, iRelTim, iAmpCurve, 0
          endif

; Key velocity to amplitude
iAVel     =         0+p5*(0.1-(0))/127

; FM index
iNdx      =         0+p5*(i(gkNdxVel)-(0))/127          ; Key velocity to FM index
kIEnv     transeg   iNdx*octave(-iKybdScl*4), idur, -i(gkNdxCurve), 0 ; Index envelope. Amplitude influenced by 'Index' widget control and keyboard scaling (index reduced for higher notes, increased for lower notes)

; Carrier frequency keyboard scaling
icar      =         1 * octave(iKybdScl*i(gkCarKyb))

; Carrier ratio modulation
iModRte   table     inum, giscale
iModRte   =         octave(iModRte*i(gkModRteKyb))
kDepEnv   transeg   1, idur, -4, 0
amod      lfo       gkModDep*0.1*kDepEnv, gkModRte * iModRte, 0

; Noise bandpass filter cutoff as it respond to the 'Carrier Follow' switch
kcf       =         gkNseFllw==1?icps*gkmod : icps

; Noise amplitude keyboard following
kNseAmp   =         octave(iKybdScl*-4)*gkNseAmp

; Main FM algorithm
          if gkNseAmp>0 then                            ; If noise amplitude is greater than zero...
aNse      gauss     kNseAmp                             ; ... generate some gaussian noise
aNse      butbp     aNse, kcf, kcf*gkNseBW              ; bandpass filter the noise
aNse      butbp     aNse, kcf, kcf*gkNseBW              ; and again
          else
aNse      =         0                                   ; Otherwise no noise signal!
          endif
idetune   table     inum, gidetune                      ; Read a detuning value from a random table
asig      foscil    iAVel, icps*cent(-gkDetune*idetune), icar     +aNse, gkmod, kIEnv, gisine ; FM pair
aModSig   foscil    iAVel, icps*cent(-gkDetune*idetune), icar+amod+aNse, gkmod, kIEnv, gisine ; FM pair with modulation
asig      =         asig + (aModSig * gkModMix)         ; Mix the two FM pairs.

; Auxilliary FM algorithm (used for detuning)
          if gkDtnMix>0&&gkDetune>0 then
          if gkNseAmp>0 then
aNse      gauss     kNseAmp
aNse      butbp     aNse, kcf, kcf*gkNseBW
aNse      butbp     aNse, kcf, kcf*gkNseBW
          else
aNse      =         0
          endif
idetune   table     inum+128, gidetune                  ; Read a detuning value from a random table
asig2     foscil    iAVel, icps*cent(gkDetune*idetune), icar     +aNse, gkmod, kIEnv, gisine ; Detuning applied to fundemental
aModSig2  foscil    iAVel, icps*cent(gkDetune*idetune), icar+amod+aNse, gkmod, kIEnv, gisine
asig2     =         asig2 + (aModSig2 * gkModMix)
asig      =         asig + asig2*gkDtnMix
          endif

; Filter Fundemental
          if i(gkFiltFund)==1 then                      ; If filter fundemental switch is active
asig      butbr     asig, icps*icar, icps*icar*0.3      ; Filter out fundemental
asig      butbr     asig, icps*icar, icps*icar*0.3      ; and again to make sure it is all gone
          endif

; Lowpass Filter
          if i(gkLPF)<32 then                           ; If lowpass filter is less than maximum...
kCF       limit     icps*gkLPF, 20, 20000               ; ...create the cutoff value in CPS based on fundemental and LPF ratio control. Limit to prevent out of range values.
asig      clfilt    asig, kCF, 0, 2                     ; Butterworth lowpass filter
          endif

; Amplitude Envelope
asig      =         asig * aAEnv *gkAmp                 ; Apply amplitude envelope

; Stereo Effect
iDlyTimL  table     inum, gistereo                      ; Read a delay time value from a random table based on note played
iDlyTimR  table     inum+128, gistereo                  ; Read a different delay time value from a random table based on note played
          if gkStWidth>0&&gkStMix>0 then                ; If 'width' is above zero and 'mix' is above zero...
aL        vdelay    asig, iDlyTimL*gkStWidth*1000, 0.2*1000 ; ...left channel delay
aR        vdelay    asig, iDlyTimR*gkStWidth*1000, 0.2*1000 ; right channel delay
aL        ntrpol    asig, aL, gkStMix                   ; Mix delayed and dry signal
aR        ntrpol    asig, aR, gkStMix                   ;
          outs      (aL*gkDry)*5.7, (aR*gkDry)*5.7      ; Send to outputs
gaSendL   =         gaSendL + aL                        ; Send to reverb
gaSendR   =         gaSendR + aR
          else
          outs      (asig*gkDry)*5.7, (asig*gkDry)*5.7  ; Send to outputs
gaSendL   =         gaSendL + asig                      ; Send to reverb
gaSendR   =         gaSendR + asig
          endif
          endin

          instr     99                                  ; Reverb (always on)
iRvbHiCut =         1000
gaSendL   butlp     gaSendL, iRvbHiCut                  ; Remove some high frequencies
gaSendR   butlp     gaSendR, iRvbHiCut
aL, aR    freeverb  gaSendL, gaSendR, gkRvbSize, 1
          outs      (aL*gkWet*4)*5.7, (aR*gkWet*4)*5.7
          clear     gaSendL, gaSendR
          endin

          instr     1000
gkpreset  init      1                                   ; Presets select, 1 to 13: 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13
ktrig     changed   gkpreset

          if ktrig==1 then
          reinit    SEND_PRESET
          endif
SEND_PRESET:
; N'Amp'AttTim'AttVel'Dur'Sustain'mod 'NdxVel'NdxCurve'CarKyb'DtnMix'Detune'LPF'FiltFund'NseAmp'NseBW'NseFllw'ModMix'ModDep'ModRte'ModRteKyb'StMix'StWidth'RvbDryWet'RvbSize)
          if i(gkpreset)==1 then
          chnset    0.5, "Amp"
          chnset    0, "AttTim"
          chnset    0, "AttVel"
          chnset    12, "Dur"
          chnset    1, "Sustain"
          chnset    2.29, "mod"
          chnset    1, "NdxVel"
          chnset    16, "NdxCurve"
          chnset    0, "CarKyb"
          chnset    1, "DtnMix"
          chnset    1.5, "Detune"
          chnset    16, "LPF"
          chnset    1, "FiltFund"
          chnset    1000, "NseAmp"
          chnset    0.001, "NseBW"
          chnset    0, "NseFllw"
          chnset    1, "ModMix"
          chnset    0.1, "ModDep"
          chnset    3, "ModRte"
          chnset    0, "ModRteKyb"
          chnset    0.5, "StMix"
          chnset    0.01, "StWidth"
          chnset    0.3, "RvbDryWet"
          chnset    0.55, "RvbSize"
          endif
          if i(gkpreset)==2 then
          chnset    0.8, "Amp"
          chnset    0, "AttTim"
          chnset    0, "AttVel"
          chnset    1.7, "Dur"
          chnset    1, "Sustain"
          chnset    5.04, "mod"
          chnset    0.55, "NdxVel"
          chnset    100, "NdxCurve"
          chnset    0, "CarKyb"
          chnset    0, "DtnMix"
          chnset    0, "Detune"
          chnset    3.8, "LPF"
          chnset    0, "FiltFund"
          chnset    0, "NseAmp"
          chnset    0.001, "NseBW"
          chnset    0, "NseFllw"
          chnset    0, "ModMix"
          chnset    0.1, "ModDep"
          chnset    3, "ModRte"
          chnset    0, "ModRteKyb"
          chnset    0.5, "StMix"
          chnset    0.01, "StWidth"
          chnset    0.1, "RvbDryWet"
          chnset    0.55, "RvbSize"
          endif
          if i(gkpreset)==3 then
          chnset    0.5, "Amp"
          chnset    0.1, "AttTim"
          chnset    0.5, "AttVel"
          chnset    3.8, "Dur"
          chnset    1, "Sustain"
          chnset    1.00, "mod"
          chnset    2, "NdxVel"
          chnset    28, "NdxCurve"
          chnset    0, "CarKyb"
          chnset    1, "DtnMix"
          chnset    15, "Detune"
          chnset    16, "LPF"
          chnset    0, "FiltFund"
          chnset    500, "NseAmp"
          chnset    0.0077, "NseBW"
          chnset    1, "NseFllw"
          chnset    1, "ModMix"
          chnset    0.1, "ModDep"
          chnset    3, "ModRte"
          chnset    0, "ModRteKyb"
          chnset    0.5, "StMix"
          chnset    0.01, "StWidth"
          chnset    0.3, "RvbDryWet"
          chnset    0.55, "RvbSize"
          endif
          if i(gkpreset)==4 then
          chnset    0.5, "Amp"
          chnset    0, "AttTim"
          chnset    0.006, "AttVel"
          chnset    24, "Dur"
          chnset    1, "Sustain"
          chnset    3.19, "mod"
          chnset    1, "NdxVel"
          chnset    15, "NdxCurve"
          chnset    0, "CarKyb"
          chnset    0.47, "DtnMix"
          chnset    2.5, "Detune"
          chnset    16, "LPF"
          chnset    1, "FiltFund"
          chnset    0, "NseAmp"
          chnset    0.001, "NseBW"
          chnset    0, "NseFllw"
          chnset    1, "ModMix"
          chnset    0.1, "ModDep"
          chnset    0.33, "ModRte"
          chnset    1.7, "ModRteKyb"
          chnset    0.5, "StMix"
          chnset    0.01, "StWidth"
          chnset    0.3, "RvbDryWet"
          chnset    0.55, "RvbSize"
          endif
          if i(gkpreset)==5 then
          chnset    0.8, "Amp"
          chnset    0, "AttTim"
          chnset    1, "AttVel"
          chnset    6.6, "Dur"
          chnset    0, "Sustain"
          chnset    1.12, "mod"
          chnset    1, "NdxVel"
          chnset    13, "NdxCurve"
          chnset    -2.68, "CarKyb"
          chnset    1, "DtnMix"
          chnset    25, "Detune"
          chnset    3.8, "LPF"
          chnset    0, "FiltFund"
          chnset    0, "NseAmp"
          chnset    0.001, "NseBW"
          chnset    0, "NseFllw"
          chnset    0, "ModMix"
          chnset    0.1, "ModDep"
          chnset    3, "ModRte"
          chnset    0, "ModRteKyb"
          chnset    1, "StMix"
          chnset    0.02, "StWidth"
          chnset    0.172, "RvbDryWet"
          chnset    0.21, "RvbSize"
          endif
          if i(gkpreset)==6 then
          chnset    3.25, "Amp"
          chnset    0.1, "AttTim"
          chnset    1, "AttVel"
          chnset    1.28, "Dur"
          chnset    0, "Sustain"
          chnset    2.55, "mod"
          chnset    0.55, "NdxVel"
          chnset    35, "NdxCurve"
          chnset    -2.3, "CarKyb"
          chnset    0, "DtnMix"
          chnset    1.5, "Detune"
          chnset    16, "LPF"
          chnset    1, "FiltFund"
          chnset    2000, "NseAmp"
          chnset    0.0025, "NseBW"
          chnset    0, "NseFllw"
          chnset    0, "ModMix"
          chnset    0.1, "ModDep"
          chnset    3, "ModRte"
          chnset    0, "ModRteKyb"
          chnset    0.5, "StMix"
          chnset    0.01, "StWidth"
          chnset    0.68, "RvbDryWet"
          chnset    0.93, "RvbSize"
          endif
          if i(gkpreset)==7 then
          chnset    4, "Amp"
          chnset    0.1, "AttTim"
          chnset    1, "AttVel"
          chnset    2.39, "Dur"
          chnset    1, "Sustain"
          chnset    2.55, "mod"
          chnset    0.55, "NdxVel"
          chnset    35, "NdxCurve"
          chnset    -2.3, "CarKyb"
          chnset    0, "DtnMix"
          chnset    1.5, "Detune"
          chnset    16, "LPF"
          chnset    1, "FiltFund"
          chnset    16, "NseAmp"
          chnset    0.1262, "NseBW"
          chnset    0, "NseFllw"
          chnset    0, "ModMix"
          chnset    0.1, "ModDep"
          chnset    3, "ModRte"
          chnset    0, "ModRteKyb"
          chnset    0, "StMix"
          chnset    0.01, "StWidth"
          chnset    1.00, "RvbDryWet"
          chnset    0, "RvbSize"
          endif
          if i(gkpreset)==8 then
          chnset    1, "Amp"
          chnset    0, "AttTim"
          chnset    0, "AttVel"
          chnset    14.25, "Dur"
          chnset    1, "Sustain"
          chnset    6.97, "mod"
          chnset    0.55, "NdxVel"
          chnset    35, "NdxCurve"
          chnset    -2.3, "CarKyb"
          chnset    0.13, "DtnMix"
          chnset    1.5, "Detune"
          chnset    4.78, "LPF"
          chnset    1, "FiltFund"
          chnset    16, "NseAmp"
          chnset    0.0326, "NseBW"
          chnset    0, "NseFllw"
          chnset    1, "ModMix"
          chnset    0.1, "ModDep"
          chnset    3, "ModRte"
          chnset    0, "ModRteKyb"
          chnset    0, "StMix"
          chnset    0.01, "StWidth"
          chnset    0.6, "RvbDryWet"
          chnset    0, "RvbSize"
          endif
          if i(gkpreset)==9 then
          chnset    1.65, "Amp"
          chnset    0, "AttTim"
          chnset    0, "AttVel"
          chnset    1.7, "Dur"
          chnset    1, "Sustain"
          chnset    1.20, "mod"
          chnset    0.55, "NdxVel"
          chnset    100, "NdxCurve"
          chnset    0, "CarKyb"
          chnset    0, "DtnMix"
          chnset    0, "Detune"
          chnset    3.8, "LPF"
          chnset    0, "FiltFund"
          chnset    0, "NseAmp"
          chnset    0.001, "NseBW"
          chnset    0, "NseFllw"
          chnset    0, "ModMix"
          chnset    0.1, "ModDep"
          chnset    3, "ModRte"
          chnset    0, "ModRteKyb"
          chnset    0.5, "StMix"
          chnset    0.01, "StWidth"
          chnset    0.1, "RvbDryWet"
          chnset    0.55, "RvbSize"
          endif
          if i(gkpreset)==10 then
          chnset    2, "Amp"
          chnset    0, "AttTim"
          chnset    0, "AttVel"
          chnset    1, "Dur"
          chnset    1, "Sustain"
          chnset    2.15, "mod"
          chnset    0.55, "NdxVel"
          chnset    100, "NdxCurve"
          chnset    0, "CarKyb"
          chnset    0.21, "DtnMix"
          chnset    12, "Detune"
          chnset    3.8, "LPF"
          chnset    0, "FiltFund"
          chnset    0, "NseAmp"
          chnset    0.001, "NseBW"
          chnset    0, "NseFllw"
          chnset    0, "ModMix"
          chnset    0.1, "ModDep"
          chnset    3, "ModRte"
          chnset    0, "ModRteKyb"
          chnset    0.5, "StMix"
          chnset    0.01, "StWidth"
          chnset    0.35, "RvbDryWet"
          chnset    0.37, "RvbSize"
          endif
          if i(gkpreset)==11 then
          chnset    2, "Amp"
          chnset    0.1, "AttTim"
          chnset    1, "AttVel"
          chnset    3.44, "Dur"
          chnset    1, "Sustain"
          chnset    3.75, "mod"
          chnset    0.55, "NdxVel"
          chnset    100, "NdxCurve"
          chnset    0, "CarKyb"
          chnset    0.21, "DtnMix"
          chnset    25, "Detune"
          chnset    16, "LPF"
          chnset    0, "FiltFund"
          chnset    0, "NseAmp"
          chnset    0.001, "NseBW"
          chnset    1, "NseFllw"
          chnset    0, "ModMix"
          chnset    0.1, "ModDep"
          chnset    3, "ModRte"
          chnset    0, "ModRteKyb"
          chnset    0.5, "StMix"
          chnset    0.05, "StWidth"
          chnset    0, "RvbDryWet"
          chnset    0.37, "RvbSize"
          endif
          if i(gkpreset)==12 then
          chnset    2, "Amp"
          chnset    0.1, "AttTim"
          chnset    1, "AttVel"
          chnset    1.45, "Dur"
          chnset    1, "Sustain"
          chnset    2.66, "mod"
          chnset    1.00, "NdxVel"
          chnset    16, "NdxCurve"
          chnset    0, "CarKyb"
          chnset    0.21, "DtnMix"
          chnset    25, "Detune"
          chnset    16, "LPF"
          chnset    0, "FiltFund"
          chnset    0, "NseAmp"
          chnset    0.001, "NseBW"
          chnset    1, "NseFllw"
          chnset    0, "ModMix"
          chnset    0.1, "ModDep"
          chnset    3, "ModRte"
          chnset    0, "ModRteKyb"
          chnset    0.5, "StMix"
          chnset    0.05, "StWidth"
          chnset    0.6, "RvbDryWet"
          chnset    0.37, "RvbSize"
          endif
          if i(gkpreset)==13 then
          chnset    1.9, "Amp"
          chnset    0, "AttTim"
          chnset    0, "AttVel"
          chnset    24, "Dur"
          chnset    1, "Sustain"
          chnset    2.29, "mod"
          chnset    1.00, "NdxVel"
          chnset    23.25, "NdxCurve"
          chnset    -4, "CarKyb"
          chnset    1, "DtnMix"
          chnset    1.5, "Detune"
          chnset    16, "LPF"
          chnset    1, "FiltFund"
          chnset    151, "NseAmp"
          chnset    0.0178, "NseBW"
          chnset    1, "NseFllw"
          chnset    1, "ModMix"
          chnset    0.1, "ModDep"
          chnset    3, "ModRte"
          chnset    0, "ModRteKyb"
          chnset    0.5, "StMix"
          chnset    0.01, "StWidth"
          chnset    0.3, "RvbDryWet"
          chnset    0.55, "RvbSize"
          endif
          endin
</CsInstruments>
<CsScore>
i 1    0 14  ; Read in widgets
i 99   0 40  ; Reverb instrument
i 1000 0 40  ; presets
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
