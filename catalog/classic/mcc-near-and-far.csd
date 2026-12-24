<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-near-and-far.csd: Near and Far
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kPortTime linseg    0, 0.001, 0.2
kAmp1     init      1     ; Amp1, 0 to 1
kAmp2     init      0.25  ; Amp2, 0 to 1
kRvb1     init      0     ; Rvb1, 0 to 1
kRvb2     init      1     ; Rvb2, 0 to 1
kRvbSize  init      0.8   ; RvbSize, 0 to 0.999
kRvbLPF   init      5000  ; RvbLPF, 20 to 20000
kLPF1     init      0     ; LPF1, 0 to 1
kLPF2     init      1     ; LPF2, 0 to 1
kLPF_CF   init      5000  ; LPF_CF, 20 to 20000
kHPF1     init      0     ; HPF1, 0 to 1
kHPF2     init      1     ; HPF2, 0 to 1
kHPF_CF   init      150   ; HPF_CF, 20 to 20000
kWid1     init      1     ; Wid1, 0 to 1
kWid2     init      1     ; Wid2, 0 to 1
kMor      =         0     ; Mor, 0 to 1
kMor      portk     kMor, kPortTime

aL        diskin2   "fox.wav", 1, 0, 1 ; the live input
aR        =         aL
; aL,aR diskin2 "ClassicalGuitar.wav",1,0,1

kAmp      ntrpol    kAmp1, kAmp2, kMor
kRvb      ntrpol    kRvb1, kRvb2, kMor
kLPF      ntrpol    kLPF1, kLPF2, kMor
kHPF      ntrpol    kHPF1, kHPF2, kMor
kWid      ntrpol    kWid1, kWid2, kMor
kHPF      pow       kHPF, 0.2
kLPF      pow       kLPF, 0.2

aL        *=        kAmp^2
aR        *=        kAmp^2

aLPF_L    butlp     aL, kLPF_CF
aLPF_R    butlp     aR, kLPF_CF
aL        ntrpol    aL, aLPF_L, kLPF
aR        ntrpol    aR, aLPF_R, kLPF

aHPF_L    buthp     aL, kHPF_CF
aHPF_R    buthp     aR, kHPF_CF
aL        ntrpol    aL, aHPF_L, kHPF
aR        ntrpol    aR, aHPF_R, kHPF

aRvbL, aRvbR reverbsc  aL, aR, kRvbSize, kRvbLPF
aL        ntrpol    aL, aRvbL, kRvb
aR        ntrpol    aR, aRvbR, kRvb

aWidL     ntrpol    aL, (aL+aR)*0.75, kWid
aWidR     ntrpol    aR, (aL+aR)*0.75, kWid
aL        =         aWidL
aR        =         aWidR

          outs      aL*.57, aR*.57

          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
