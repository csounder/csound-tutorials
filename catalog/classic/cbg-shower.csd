<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-shower.csd: Shower with a Squeaking Tap
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giSfn     ftgen     0, 0, 262144, 10, 1                ; source waveform for the fof2 burbles (a sine wave)
giAttDec  ftgen     0, 0, 262144, 16, 0, 262144, 4, 1  ; envelope shape for fof2 grains

          instr     1

; READ IN WIDGETS
kDrips    chnget    "Drips"
gkDripsDens init      3                                ; DripsDens, 0 to 600
kDripsDur =         0.5                                ; DripsDur, 0.2 to 2
kDripsDur *=        0.01
kDripsDur =         kDripsDur * 2 ^ (exprand:k(0.3))
kDripsPitch init      2000                             ; DripsPitch, 1000 to 8000
kDripsDiverg init      1                               ; DripsDiverg, 0 to 8

gkDripNum init      1
kTrig     dust      1, limit:k(gkDripsDens, 0, 50)
          schedkwhen kTrig, 0, 0, 2, 0, 1, gkDripNum

; DRIPS

iPan      =         0.2
kFund     =         kDripsPitch
kDiverg   bexprnd   kDripsDiverg
kFund     *=        2 ^ kDiverg

kdur      linrand   kDripsDur
kdur      +=        kDripsDur*0.5

kris      =         kdur * 0.2
kdec      =         kdur * 0.8

kDens     randomi   gkDripsDens*0.5, gkDripsDens*2, gkDripsDens, 1

kAmp      linrand   6.4

kGliss    exprand   0.4 * 0.2
kGliss    +=        8 * 0.2

kband     =         10

aDripsle  fof2      (ampdbfs(1.6)-ampdbfs(kAmp))*0.2, kDens, kFund, 0, kband, kris, kdur, kdec, 5000, giSfn, giAttDec, 3600, 0, kGliss
aL, aR    pan2      aDripsle, 0.5-iPan
          outs      aL*6.2, aR*6.2
          chnmix    aL, "SendL"
          chnmix    aR, "SendR"
kFund     =         kDripsPitch
kDiverg   bexprnd   kDripsDiverg
kFund     *=        2 ^ kDiverg

kdur      linrand   kDripsDur
kdur      +=        kDripsDur*0.5

kris      =         kdur * 0.2
kdec      =         kdur * 0.8

kDens     randomi   gkDripsDens*0.5, gkDripsDens*2, gkDripsDens, 1

kAmp      linrand   6.4

kGliss    exprand   0.4 * 0.2
kGliss    +=        8 * 0.2

kband     =         10

aDripsle  fof2      (ampdbfs(1.6)-ampdbfs(kAmp))*0.2, kDens, kFund, 0, kband, kris, kdur, kdec, 5000, giSfn, giAttDec, 3600, 0, kGliss
aL, aR    pan2      aDripsle, 0.5+iPan
          outs      aL*6.2, aR*6.2
          chnmix    aL, "SendL"
          chnmix    aR, "SendR"

; ROAR

aRoar     dust2     rspline(2, 2.4, 2, 3), rspline:k(1500, 2000, 2, 3)*(gkDripsDens/600)
aRoar     butbp     aRoar, 500, 500*5
kCF       rspline   1200, 2000, 4, 1
aRoar     tone      aRoar, kCF
          outch     1, aRoar*(gkDripsDens/600)
aRoar     dust2     rspline(2, 2.4, 2, 3), rspline:k(1500, 2000, 2, 3)*(gkDripsDens/600)
aRoar     butbp     aRoar, 500, 500*5
kCF       rspline   1200, 2000, 4, 1
aRoar     tone      aRoar, kCF
          outch     2, aRoar*(gkDripsDens/600)

          endin

; Draw drips
          instr     2
kHeight   line      0, p3, 245
iRange    trirand   10 * limit:i(i(gkDripsDens)^0.25, 0, 50)
iX        =         200
kX        transeg   iX, p3, -4, iX + iRange

iSize     random    2, 6

SID       sprintfk  "Drip_ident%d", p4

gkDripNum init      (p4 + 1) % 100
          endin

; squeaky tap
          instr     10

kDripsDensPrev init      0
kChange   =         abs(gkDripsDens - kDripsDensPrev)
kDripsDensPrev delayk    gkDripsDens, 0.1
kChange   port      kChange, 0.01
kChange   limit     kChange, 0, 1

          if timeinsts()<0.2 then
kChange   =         0
          endif

kpos      =         0.2
gkPosModDep =         0.4
gkPosModRte =         9
kPosMod   rspline   -gkPosModDep, gkPosModDep, gkPosModRte*0.5, gkPosModRte
kpos      limit     kpos + kPosMod, 0, 1
kpos      *=        kChange

kbowpres  =         12

kcps      rspline   300, 350, 2, 4
gkgain    =         0.8
gkconst   =         0.999
abowedbar wgbowedbar k(0), kcps, kpos, kbowpres, gkgain, i(gkconst), 0, 0, 20

abowedbar *=        1.2 * kChange
abowedbar *=        oscili:a(1, 333)
abowedbar butbp     abowedbar, 2000, 2000
kRndDelL  rspline   0, 0.01, 0.4, 0.8
kRndDelR  rspline   0, 0.01, 0.4, 0.8
kRndDelL  limit     kRndDelL, 0, 0.01
kRndDelR  limit     kRndDelR, 0, 0.01
aRndDelL  interp    kRndDelL
aRndDelR  interp    kRndDelR
aL        vdelay    abowedbar, 0.1+(aRndDelL*1000), 0.1 + 10
aR        vdelay    abowedbar, 0.1+(aRndDelR*1000), 0.1 + 10

          outs      aL*6.2, aR*6.2
          chnmix    aL, "SendL"
          chnmix    aR, "SendR"
          endin

          instr     99
aInL      chnget    "SendL"
aInR      chnget    "SendR"
          chnclear  "SendL"
          chnclear  "SendR"
aL, aR    reverbsc  aInL, aInR, 0.45, 1500
          outs      aL*6.2, aR*6.2
          endin
</CsInstruments>
<CsScore>
i 1  0 36  ; play a long note...
i 10 0 0.1  ; INITIALISES THE ALGORITHM (OTHERWISE THE FIRST NOTE PLAYED DOESN'T SOUND)
i 10 1 36
i 99 0 36  ; play a long note...
</CsScore>
</CsoundSynthesizer>
