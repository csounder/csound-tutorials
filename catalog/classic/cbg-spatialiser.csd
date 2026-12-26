<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-spatialiser.csd: Spatialiser: A Source That Moves
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr set by host

giSine    ftgen     1, 0, 4096, 10, 1
giTri     ftgen     2, 0, 4096, 7, 0, 1024, 1, 2048, -1, 1024, 0
giLoop    ftgen     3, 0, 4096, 7, -1, 4096, 1

          instr     1
          event_i   "i", 2, 0, 0.01  ; fix xypad init positions

iDelCF    =         1                ; delay time filter CF used to smooth sudden changes in delay time

kX        init      0                ; X
kY        init      0                ; Y
kHeadX    =         0                ; Head: X
kHeadY    =         0                ; Head: Y
kSeparation =         0.25           ; Mics: Separation, 0 to 0.5
kSeparation =         0.5 - kSeparation
kDistance =         0.5              ; Mics: Distance, 0 to 1
kDistance =         1 - kDistance
kRadius   init      1                ; Circle: Radius, 0 to 1
kCSpeed   =         0.25             ; Circle: Speed, -1 to 1
kCSpeed   =         (kCSpeed^3) * 20
kCShape   init      1                ; Circle: C shape, 1 to 4: CURVE | STRAIGHT | LOOP | RANDOM
kCSquash  init      0.5              ; Circle: Ellipse, 0 to 1
kCSkew    init      0.25             ; Circle: Skew, 0 to 0.5
kDoppler  init      0.1              ; Scaling: Doppler, 0 to 0.5
kAmplitude init      60              ; Scaling: Amplitude, 0 to 240
kPanning  init      24               ; Scaling: Panning, 0 to 90
kCircleOnOff init      1             ; Circle: On
kMicsOnOff init      1               ; Mics on off
kHeadOnOff init      0               ; Head on off
kFollowTime init      0.05           ; Setup: Follow time, 0 to 1
kRvbAmt   init      0.05             ; Reverb: Amount, 0 to 1
gkRvbSize init      0.8              ; Reverb: Size, 0.1 to 0.99
gkRvbDamp init      8000             ; Reverb: Damping, 1000 to 20000
kRvbDiff  =         0.8              ; Reverb: Diffusion, 0 to 1
kRvbDiff  =         1 - kRvbDiff
kHFDistLoss =         7              ; Scaling: High frequency loss, 0 to 10
kHFDistLoss =         (10 - kHFDistLoss) + 4
kPortRamp linseg    0, 0.001, 1
kMonoIn   init      1                ; Setup: Mono
kStereoIn init      0                ; Setup: Stereo

; toggle mics/head
          if changed:k(kMicsOnOff)==1 then

          endif

; animate mic positions
          if changed:k(kSeparation,kDistance)==1 then

          endif

; animate head position
          if changed:k(kHeadX,kHeadY)==1 then

          endif

; audio input
; a1, a2       diskin2  "Amen.wav",1,0,1

; a1        vco2     0.1, 100
; a2        =        a1

a1        diskin2   "fox.wav", 1, 0, 1 ; the live input
a2        =         a1

          if kMonoIn==1 then
a2        =         a1
          endif

; Circle
          if kCircleOnOff==1 then
          if kCShape==4 then
kAX       =         limit:k(rspline:k(0.5 - kRadius*0.5, 0.5 + kRadius*0.5, kCSpeed*0.5, kCSpeed*2), 0, 1)
kAY       =         limit:k(rspline:k(0.5 - kRadius*0.5, 0.5 + kRadius*0.5, kCSpeed*0.5, kCSpeed*2), 0, 1)
          else
; kAX       oscil    limit:k(kRadius * kCSquash,0,0.5), kCSpeed,  i(kCShape), 0.125
aAX       osciliktp kCSpeed, kCShape, kCSkew
kAX       limit     k(aAX) * kRadius * limit:k(kCSquash, 0, 0.5), -0.5, 0.5
; kAY       oscil    limit:k(kRadius * (1-kCSquash),0,0.5), kCSpeed, i(kCShape)
aAY       osciliktp kCSpeed, kCShape, k(0)
kAY       limit     k(aAY) * kRadius * limit:k((1-kCSquash), 0, 0.5), -0.5, 0.5
kAX       +=        0.5
kAY       +=        0.5
          endif
          chnset    kAX, "X"
          chnset    kAY, "Y"
          else
; Manual
kAX       portk     kX, kFollowTime * kPortRamp
kAY       portk     kY, kFollowTime * kPortRamp
          endif

; MICS
; calculate distances to mics
          if kMicsOnOff==1 then
ka1       =         abs((kSeparation) - kAX)
ko1       =         abs((1-kDistance) - kAY)
kh1       =         (ka1^2 + ko1^2) ^ 0.5
ka2       =         abs((1-kSeparation) - kAX)
kh2       =         (ka2^2 + ko1^2) ^ 0.5
; doppler
kDel1     =         kh1 * kDoppler
kDel2     =         kh2 * kDoppler
aDel1     interp    kDel1
aDel2     interp    kDel2
a1D       vdelayxw  a1, (tone:a(aDel1, iDelCF) + 1/kr), 1, 16
a2D       vdelayxw  a2, (tone:a(aDel2, iDelCF) + 1/kr), 1, 16
; amplitude
kdB1      =         kh1 * (-kAmplitude)
kdB2      =         kh2 * (-kAmplitude)
; filter
kCF1      scale     limit:k((1-kh1), 0, 1), 14, kHFDistLoss
kCF2      scale     limit:k((1-kh2), 0, 1), 14, kHFDistLoss
a1D       tone      a1D, cpsoct(kCF1)
a2D       tone      a2D, cpsoct(kCF2)
; reverb send
          chnmix    a1D*kRvbAmt*a(ampdbfs(kdB1*kRvbDiff)), "SendL"
          chnmix    a2D*kRvbAmt*a(ampdbfs(kdB1*kRvbDiff)), "SendR"
; amplitude scaling
a1D       *=        a(ampdbfs(kdB1))
a2D       *=        a(ampdbfs(kdB2))
          endif

; HEAD
          if kHeadOnOff==1 then
kHeadX    portk     kHeadX, kFollowTime * kPortRamp
kHeadY    portk     kHeadY, kFollowTime * kPortRamp
; distance
ka        =         abs(kHeadX - kAX)
ko        =         abs(kHeadY - kAY)
kh        =         (ka^2 + ko^2) ^ 0.5
kAng      =         taninv(ko/ka)
kAng      =         (1 - (kAng/(3.1415927*0.5))) * (kAX>kHeadY?1 : -1) ; -1 to 1
kIAT1     =         limit:k(kAng, 0, 1) * 0.007
kIAT2     =         limit:k(kAng+1, 0, 1) * 0.007
; doppler
kDel      =         kh * kDoppler
aDel1     interp    kDel + kIAT1
aDel2     interp    kDel + kIAT2
a1D       vdelayxw  a1, (tone:a(aDel1, iDelCF) + 1/kr), 1, 16
a2D       vdelayxw  a2, (tone:a(aDel2, iDelCF) + 1/kr), 1, 16
; panning
kDist     =         abs(kHeadY-kAY)
kDist     =         kPanning - ((kDist^0.5)*kPanning)
kPan      =         tanh((kHeadX - kAX)*kDist)
kPan      =         (kPan*0.5) + 0.5
a1D       *=        a(kPan)
a2D       *=        a(1-kPan)
; amplitude
kdB       =         kh^3 * (-kAmplitude)
; filter
kCF       scale     limit:k((1-kh), 0, 1), 14, kHFDistLoss
a1D       tone      a1D, cpsoct(kCF)
a2D       tone      a2D, cpsoct(kCF)
; reverb send
          chnmix    a1D*kRvbAmt*a(ampdbfs(kdB1*kRvbDiff)), "SendL"
          chnmix    a2D*kRvbAmt*a(ampdbfs(kdB1*kRvbDiff)), "SendR"
; amplitude scaling
a1D       *=        a(ampdbfs(kdB))
a2D       *=        a(ampdbfs(kdB))
          endif

          outs      a1D*4.9, a2D*4.9

          endin

          instr     2                ; initialise xypads
          chnset    k(0.501), "X"
          chnset    k(0.501), "Y"
          chnset    k(0.501), "HeadX"
          chnset    k(0.501), "HeadY"
          endin

          instr     99
aIn1      chnget    "SendL"
aIn2      chnget    "SendR"
          chnclear  "SendL"
          chnclear  "SendR"
a1, a2    reverbsc  aIn1, aIn2, gkRvbSize, gkRvbDamp
          outs      a1*4.9, a2*4.9
          endin
</CsInstruments>
<CsScore>
i 1  0 40
i 99 0 40
</CsScore>
</CsoundSynthesizer>
