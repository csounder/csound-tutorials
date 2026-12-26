<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-air-raid-siren.csd: Air Raid Siren
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

giRatios[] fillarray 1/1, 2/1, 3/2, 4/3, 5/4, 6/5, 7/6, 8/7, 3/1, 5/3, 7/5, 9/7, 4/1, 5/2, 7/4, 8/5, 10/7
giRatioN[] fillarray 2, 4, 3, 4, 5, 6, 7, 8, 6, 5, 7, 9, 8, 5, 7, 8, 10
giRatioD[] fillarray 2, 2, 2, 3, 4, 5, 6, 7, 2, 3, 5, 7, 2, 2, 4, 5, 7

giWave    ftgen     101, 0, 512, 10, 1

          instr     1
kOn       init      1                                       ; On
kLatch    init      1                                       ; Latch
          if changed:k(kLatch)==1 then
Smsg      sprintfk  "latched(%d)", kLatch

          endif

          if changed:k(kOn)==1 then

          endif

kLevel    init      0.8                                     ; Level, 0 to 1
kSpeed    init      470                                     ; Top speed, 10 to 2000
kRiseDamp init      0.5                                     ; Rise, 0.01 to 10
kFallDamp init      4                                       ; Fall, 0.01 to 10
kClip     init      0.3                                     ; Clip, 0 to 1
kSkew     init      0.9                                     ; Skew, 0 to 1
kHornFrq  =         500                                     ; Horn frequency, 50 to 5000
kPortTime linseg    0, 0.001, 0.05
kHornFrq  portk     kHornFrq, kPortTime
kHornRes  init      0.3                                     ; Horn resonance, -0.9 to 0.9
kLoCut    init      2                                       ; Low cut, 1 to 8
kHiCut    init      3000                                    ; High cut, 50 to 8000
kRatio    =         giRatios[6-1]
kPan      init      0.4                                     ; Pan, 0 to 1
kDist     init      0.5                                     ; Distance, 0 to 0.99
kPTime    =         kOn > 0.5 ? kRiseDamp : kFallDamp       ; it seems helpful to use a different portamento time if the siren is rising or falling
kAmp      portk     kOn, kPTime                             ; apply portamento (lap) to create the amplitude of the siren
kCPS      limit     portk:k(kOn*kSpeed, kPTime), 10, 20000  ; apply portamento (lap) to create the frequency value of the siren (the maximum frequency of the siren is 470 hertz)
kWob      jspline   0.05, 1, 20                             ; a bit of analogue jitter

kMinSweep init      24                                      ; Rounding, 4 to 64

          if changed:k(kMinSweep)==1 then
          reinit    RESTART
          endif
RESTART:
; generate the two tones
aSiren1, a_ squinewave a(kCPS*semitone(kWob)), a(kClip), a(-kSkew), a(0), i(kMinSweep)
          if kRatio>1 then
aSiren2, a_ squinewave a(kCPS*(kRatio)*semitone(kWob)), a(kClip), a(-kSkew), a(0), i(kMinSweep)
          else
aSiren2   =         0
          endif

; update waveform view
aWave, aSync squinewave a(kCPS), a(kClip), a(-kSkew), a(0), i(kMinSweep), 0
aPtr      phasor    kCPS
          tablew    aWave, aPtr, 101, 1

          rireturn
aSiren    =         aSiren1 + aSiren2                       ; mix of the two halves of the siren
aSiren    buthp     aSiren, limit:k(kCPS*port:k(kLoCut, 0.05), 20, sr/2) ; highpass filter the siren

; filtering...
aSiren    dcblock2  aSiren                                  ; DC block the siren (this is another highpass filter but it seems to help).
aSiren    butlp     aSiren, port:k(kHiCut, 0.05)
; a short delay is applied the siren to emulate the pipe. This is like a comb filtering effect
aSiren    flanger   aSiren, a(1/kHornFrq), kHornRes

; stereo placement
aL, aR    pan2      aSiren * kAmp^2 * (1-kDist) * kLevel, kPan ; pan the siren left or right according to the direction indicated in the score p-field
          outs      aL*2.6, aR*2.6
; send some of the signal through a reverb
iRvbSend  =         2
          chnmix    aL * iRvbSend * kDist, "SendL"
          chnmix    aR * iRvbSend * kDist, "SendR"

          chnset    kCPS/2000, "VU_SPEED"

; meter
          if metro:k(10)==1 then
          reinit    REFRESH_METER
          endif
REFRESH_METER:
kres      init      0
kres      peak      aL
          rireturn
kres      lagud     kres, 0.01, 0.01
          chnset    kres, "VU_LEVEL"

          if changed:k(6)==1 then

kCnt      =         1
          while kCnt<=10 do
SID       sprintfk  "Fins1_ident%d", kCnt

SID       sprintfk  "Fins2_ident%d", kCnt

kCnt      +=        1
          od
          endif

; Draw fins
kPtr      phasor    kCPS/100

          if metro(30)==1 then
kCnt      =         1
; kNFins = 5
kNFins    =         giRatioN[6-1]
kWid      =         100/kNFins
kWid      *=        (100+kWid)/100
          while kCnt<=kNFins do
kPtr1     wrap      kPtr + ((kCnt-1)/kNFins), 0, 1

SID       sprintfk  "Fins1_ident%d", kCnt

kCnt      +=        1
          od

kCnt      =         1
; kNFins = 6
kNFins    =         giRatioD[6-1]
kWid      =         100/kNFins
kWid      *=        (100+kWid)/100
          while kCnt<=kNFins do
kPtr1     wrap      kPtr + ((kCnt-1)/kNFins), 0, 1

SID       sprintfk  "Fins2_ident%d", kCnt

kCnt      +=        1
          od

          endif

          endin

          instr     99                                      ; reverb
aInL      chnget    "SendL"
aInR      chnget    "SendR"
          chnclear  "SendL"
          chnclear  "SendR"

aDl, aDR  init      0
aDL       delayr    0.471
          delayw    aInL*0.3 + aDR*0.4
aDR       delayr    0.471
          delayw    aInR*0.3 + aDL*0.4

aL, aR    reverbsc  aInL + aDL, aInR + aDR, 0.8, 3000
          outs      aL*2.6, aR*2.6
          endin
</CsInstruments>
<CsScore>
i 1 0 24
e 26
</CsScore>
</CsoundSynthesizer>
