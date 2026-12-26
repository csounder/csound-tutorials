<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-river.csd: River Synth
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giSfn     ftgen     0, 0, 262144, 10, 1 ; source waveform for the fof2 burbles (a sine wave)
giAttDec  ftgen     0, 0, 262144, 16, 0, 262144, 4, 1 ; envelope shape for fof2 grains

          instr     1

; RIVER GRAPHICS
kPhs      phasor    -rspline:k(0.3, 0.4, 0.4, 0.5)
k1        rspline   0.4, 0.9, 2, 3
          if metro:k(20)==1 then
          reinit    RIVER
          endif
RIVER:
gi1       ftgen     1, 0, 512, -9, 3, i(k1), i(kPhs)*360

          rireturn

kPhs      phasor    -rspline:k(0.2, 0.5, 0.4, 0.5)
k1        rspline   0.4, 0.9, 2, 3
          if metro:k(20)==1 then
          reinit    RIVER2
          endif
RIVER2:
gi2       ftgen     2, 0, 512, -9, 4, i(k1), i(kPhs)*360

          rireturn

kPhs      phasor    -rspline:k(0.9, 1.2, 0.4, 0.5)
k1        rspline   0.2, 0.4, 2, 3
          if metro:k(20)==1 then
          reinit    RIVER3
          endif
RIVER3:
gi3       ftgen     3, 0, 512, -9, 2, i(k1), i(kPhs)*360

          rireturn

; READ IN WIDGETS
kGulp     init      1      ; Gulp
kGulpLev  init      3      ; Level, 0 to 6
kGulpDens init      6      ; Density, 1 to 1000
kGulpDur  init      0.17   ; Duration, 0.005 to 1
kGulpGliss init      0.25  ; Glide, -1 to 1
kGulpPitch init      80    ; Pitch, 20 to 10000
kGulpDiverg init      2    ; Spread, 0 to 6
kGulpHPF  init      300    ; Low cut, 20 to 1000
kGulpAttDec init      0.3  ; Att/dec, 0.1 to 0.9

kRoar     init      1      ; Roar: On
kRoarLev  init      1      ; Roar: Level, 0 to 4
kRoarTone init      100    ; Roar: Center frequency, 50 to 4000
kRoarBW   init      5      ; Roar: Bandwidth, 0.3 to 5

kBurb     init      1      ; Burble: On
kBurbLev  init      1.2    ; Burble: Level, 0 to 2
kBurbDens init      1400   ; Burble: Density, 1 to 2000
kBurbDur  init      0.034  ; Burble: Duration, 0.001 to 0.1
kBurbGliss init      0.3   ; Burble: Glide, -1 to 1
kBurbPitch init      380   ; Burble: Pitch, 20 to 8000
kBurbDiverg init      1.5  ; Burble: Spread, 0 to 10

; GULPS

iPan      =         0.2
kFund     =         kGulpPitch
kDiverg   gauss     kGulpDiverg
kFund     *=        2 ^ kDiverg

kdur      linrand   kGulpDur
kdur      +=        kGulpDur*0.5

kris      =         kdur * kGulpAttDec
kdec      =         kdur * (1-kGulpAttDec)

kDens     randomi   kGulpDens*0.5, kGulpDens*2, kGulpDens, 1

kAmp      exprand   kGulpLev

kGliss    exprand   0.4 * kGulpGliss
kGliss    +=        8 * kGulpGliss

kband     =         10

aGulp     fof2      (ampdbfs(kGulpLev)-ampdbfs(kAmp))*0.4*kGulp, kDens, kFund, 0, kband, kris, kdur, kdec, 2000, giSfn, giAttDec, 3600, 0, kGliss
aGulp     buthp     aGulp, port:k(kGulpHPF, 0.05)
aL, aR    pan2      aGulp, 0.5-iPan
          outs      aL*.64, aR*.64
kFund     =         kGulpPitch
kDiverg   gauss     kGulpDiverg
kFund     *=        2 ^ kDiverg

kdur      linrand   kGulpDur
kdur      +=        kGulpDur*0.5

kris      =         kdur * kGulpAttDec
kdec      =         kdur * (1-kGulpAttDec)

kDens     randomi   kGulpDens*0.5, kGulpDens*2, kGulpDens, 1

kAmp      exprand   kGulpLev

kGliss    exprand   0.4 * kGulpGliss
kGliss    +=        8 * kGulpGliss

kband     =         10

aGulp     fof2      (ampdbfs(kGulpLev)-ampdbfs(kAmp))*0.4*kGulp, kDens, kFund, 0, kband, kris, kdur, kdec, 2000, giSfn, giAttDec, 3600, 0, kGliss
aGulp     buthp     aGulp, port:k(kGulpHPF, 0.05)
aL, aR    pan2      aGulp, 0.5+iPan
          outs      aL*.64, aR*.64

; ROAR

aRoar     dust2     rspline(0.4, 0.6, 0.2, 0.3), rspline:k(10000, 12000, 0.2, 0.3)
aRoar     butbp     aRoar, kRoarTone, kRoarTone*kRoarBW
kCF       rspline   1200, 2000, 4, 1
aRoar     tone      aRoar, kCF
          outch     1, aRoar*kRoarLev*kRoar
aRoar     dust2     rspline(0.4, 0.6, 0.2, 0.3), rspline:k(10000, 12000, 0.2, 0.3)
aRoar     butbp     aRoar, kRoarTone, kRoarTone*kRoarBW
kCF       rspline   1200, 2000, 4, 1
aRoar     tone      aRoar, kCF
          outch     2, aRoar*kRoarLev*kRoar

; BURBLE

iPan      =         0.2
kFund     =         kBurbPitch
kDiverg   gauss     kBurbDiverg
kFund     *=        2 ^ kDiverg

kdur      linrand   kBurbDur
kdur      +=        kBurbDur*0.5

kris      =         kdur * 0.2
kdec      =         kdur * 0.8

kDens     randomi   kBurbDens*0.5, kBurbDens*2, kBurbDens, 1

kAmp      linrand   kBurbLev

kGliss    exprand   0.4 * kBurbGliss
kGliss    +=        8 * kBurbGliss

kband     =         10

aBurble   fof2      (ampdbfs(kBurbLev)-ampdbfs(kAmp))*0.1*kBurb, kDens, kFund, 0, kband, kris, kdur, kdec, 5000, giSfn, giAttDec, 3600, 0, kGliss
aL, aR    pan2      aBurble, 0.5-iPan
          outs      aL*.64, aR*.64
kFund     =         kBurbPitch
kDiverg   gauss     kBurbDiverg
kFund     *=        2 ^ kDiverg

kdur      linrand   kBurbDur
kdur      +=        kBurbDur*0.5

kris      =         kdur * 0.2
kdec      =         kdur * 0.8

kDens     randomi   kBurbDens*0.5, kBurbDens*2, kBurbDens, 1

kAmp      linrand   kBurbLev

kGliss    exprand   0.4 * kBurbGliss
kGliss    +=        8 * kBurbGliss

kband     =         10

aBurble   fof2      (ampdbfs(kBurbLev)-ampdbfs(kAmp))*0.1*kBurb, kDens, kFund, 0, kband, kris, kdur, kdec, 5000, giSfn, giAttDec, 3600, 0, kGliss
aL, aR    pan2      aBurble, 0.5+iPan
          outs      aL*.64, aR*.64

          endin
</CsInstruments>
<CsScore>
i 1 0 36  ; play a long note...
</CsScore>
</CsoundSynthesizer>
