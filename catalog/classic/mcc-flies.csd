<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-flies.csd: Ten Flies in a Room
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

giPanelWidth =         1000
giPanelHeight =         530
gisine    ftgen     0, 0, 131072, 10, 1
giMaxFlies =         50

; UDO that provide different portamento times whether a value is rising or falling
          opcode    SwitchPort, k, kkk
kin, kUpPort, kDnPort xin
kold      init      0
kporttime =         (kin<kold?kDnPort : kUpPort)
kout      portk     kin, kporttime
kold      =         kout
          xout      kout
          endop

; UDO for an i-rate version of the 'scale' opcode
          opcode    scale_i, i, iii
ival, imax, imin xin
ival      =         (ival * (imax-imin)) + imin
          xout      ival
          endop
          instr     1999                                     ; the end
          event_i   "e", 0, 30
          endin

          instr     1
kMOUSE_X  chnget    "MOUSE_X"                                ; track mouse activity
kMOUSE_Y  chnget    "MOUSE_Y"
kMOUSE_DOWN_LEFT chnget    "MOUSE_DOWN_LEFT"
kMOUSE_DOWN_RIGHT chnget    "MOUSE_DOWN_RIGHT"

kSplat    init      0                                        ; splat status: 0 = alive, 1 = splatted

aMixL, aMixR init      0                                     ; audio mix of all buzzing sounds (initialised)
kLiveliness init      4                                      ; Liveliness, 0.1 to 10
kExcursion init      50                                      ; Excursion, 2 to 300
kFlySize  init      5                                        ; Fly size, 2 to 12
koct      scale     (kFlySize-1)/9, 7, 12                    ; scale buzzing pitch (oct format)
kporttime linseg    0, 0.001, 0.05                           ; portamento time rises from zero to a held value
koct      portk     koct, kporttime                          ; smooth chages to buzzing frequency
kSwarmSpeed init      0.3                                    ; Swarm speed, 0.1 to 10

          if kSplat==0 then                                  ; if flies are alive...
gkPopulation init      10                                    ; Population, 1 to 50
          endif

          if changed(gkPopulation)==1 then                   ; if a change to the number of flies is made by the user. (Changes made while flies are dead will only register once the flies are unsplatted.)
          event     "i", 10, 0, 0                            ; call instrument that hides all active flies. This is done so to ensure that deactivated flies are no longer visible. Flies that should be active flies will be made visible immediately after in this instrument.
          endif

          if trigger(kSplat,0.5,0)==1 then                   ; if a succesful splatting has been made...
          event     "i", 20, 0, 0                            ; call the instrument that splats all active flies
          endif

          if kSplat==0 then                                  ; if flies are living...
kOffX     rspline   0, giPanelWidth, kSwarmSpeed, kSwarmSpeed*2 ; generate variables that move the entire swarm. i.e. the swarm should not move while all flies are splatted.
kOffY     rspline   0, giPanelHeight, kSwarmSpeed, kSwarmSpeed*2
          endif

; if a left click is made within the boundaries of the swarm it will be alternately splatted or unsplatted as appropriate
          if trigger(kMOUSE_DOWN_LEFT,0.5, \
                      0)==1 && kMOUSE_X>=(kOffX-kExcursion) && kMOUSE_X<=(kOffX+kExcursion) && kMOUSE_Y>=(kOffY-kExcursion) && kMOUSE_Y<=(kOffY+kExcursion) then
kSplat    =         (kSplat==1?0 : 1)
          endif

; macro for moving and printing an individual fly and creating its buzzing sound

; expand macro for each fly needed
iN        =         1
          if gkPopulation < 1 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize1 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 1/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize1, kDist*kFlySize1
Sident    sprintfk  "fly_ident%d", 1
          chnset    Smess, Sident
          endif
iN        =         2
          if gkPopulation < 2 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize2 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 2/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize2, kDist*kFlySize2
Sident    sprintfk  "fly_ident%d", 2
          chnset    Smess, Sident
          endif
iN        =         3
          if gkPopulation < 3 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize3 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 3/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize3, kDist*kFlySize3
Sident    sprintfk  "fly_ident%d", 3
          chnset    Smess, Sident
          endif
iN        =         4
          if gkPopulation < 4 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize4 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 4/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize4, kDist*kFlySize4
Sident    sprintfk  "fly_ident%d", 4
          chnset    Smess, Sident
          endif
iN        =         5
          if gkPopulation < 5 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize5 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 5/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize5, kDist*kFlySize5
Sident    sprintfk  "fly_ident%d", 5
          chnset    Smess, Sident
          endif
iN        =         6
          if gkPopulation < 6 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize6 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 6/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize6, kDist*kFlySize6
Sident    sprintfk  "fly_ident%d", 6
          chnset    Smess, Sident
          endif
iN        =         7
          if gkPopulation < 7 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize7 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 7/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize7, kDist*kFlySize7
Sident    sprintfk  "fly_ident%d", 7
          chnset    Smess, Sident
          endif
iN        =         8
          if gkPopulation < 8 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize8 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 8/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize8, kDist*kFlySize8
Sident    sprintfk  "fly_ident%d", 8
          chnset    Smess, Sident
          endif
iN        =         9
          if gkPopulation < 9 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize9 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 9/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize9, kDist*kFlySize9
Sident    sprintfk  "fly_ident%d", 9
          chnset    Smess, Sident
          endif
iN        =         10
          if gkPopulation < 10 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize10 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 10/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize10, kDist*kFlySize10
Sident    sprintfk  "fly_ident%d", 10
          chnset    Smess, Sident
          endif
iN        =         11
          if gkPopulation < 11 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize11 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 11/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize11, kDist*kFlySize11
Sident    sprintfk  "fly_ident%d", 11
          chnset    Smess, Sident
          endif
iN        =         12
          if gkPopulation < 12 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize12 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 12/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize12, kDist*kFlySize12
Sident    sprintfk  "fly_ident%d", 12
          chnset    Smess, Sident
          endif
iN        =         13
          if gkPopulation < 13 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize13 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 13/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize13, kDist*kFlySize13
Sident    sprintfk  "fly_ident%d", 13
          chnset    Smess, Sident
          endif
iN        =         14
          if gkPopulation < 14 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize14 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 14/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize14, kDist*kFlySize14
Sident    sprintfk  "fly_ident%d", 14
          chnset    Smess, Sident
          endif
iN        =         15
          if gkPopulation < 15 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize15 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 15/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize15, kDist*kFlySize15
Sident    sprintfk  "fly_ident%d", 15
          chnset    Smess, Sident
          endif
iN        =         16
          if gkPopulation < 16 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize16 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 16/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize16, kDist*kFlySize16
Sident    sprintfk  "fly_ident%d", 16
          chnset    Smess, Sident
          endif
iN        =         17
          if gkPopulation < 17 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize17 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 17/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize17, kDist*kFlySize17
Sident    sprintfk  "fly_ident%d", 17
          chnset    Smess, Sident
          endif
iN        =         18
          if gkPopulation < 18 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize18 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 18/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize18, kDist*kFlySize18
Sident    sprintfk  "fly_ident%d", 18
          chnset    Smess, Sident
          endif
iN        =         19
          if gkPopulation < 19 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize19 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 19/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize19, kDist*kFlySize19
Sident    sprintfk  "fly_ident%d", 19
          chnset    Smess, Sident
          endif
iN        =         20
          if gkPopulation < 20 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize20 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 20/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize20, kDist*kFlySize20
Sident    sprintfk  "fly_ident%d", 20
          chnset    Smess, Sident
          endif
iN        =         21
          if gkPopulation < 21 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize21 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 21/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize21, kDist*kFlySize21
Sident    sprintfk  "fly_ident%d", 21
          chnset    Smess, Sident
          endif
iN        =         22
          if gkPopulation < 22 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize22 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 22/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize22, kDist*kFlySize22
Sident    sprintfk  "fly_ident%d", 22
          chnset    Smess, Sident
          endif
iN        =         23
          if gkPopulation < 23 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize23 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 23/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize23, kDist*kFlySize23
Sident    sprintfk  "fly_ident%d", 23
          chnset    Smess, Sident
          endif
iN        =         24
          if gkPopulation < 24 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize24 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 24/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize24, kDist*kFlySize24
Sident    sprintfk  "fly_ident%d", 24
          chnset    Smess, Sident
          endif
iN        =         25
          if gkPopulation < 25 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize25 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 25/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize25, kDist*kFlySize25
Sident    sprintfk  "fly_ident%d", 25
          chnset    Smess, Sident
          endif
iN        =         26
          if gkPopulation < 26 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize26 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 26/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize26, kDist*kFlySize26
Sident    sprintfk  "fly_ident%d", 26
          chnset    Smess, Sident
          endif
iN        =         27
          if gkPopulation < 27 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize27 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 27/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize27, kDist*kFlySize27
Sident    sprintfk  "fly_ident%d", 27
          chnset    Smess, Sident
          endif
iN        =         28
          if gkPopulation < 28 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize28 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 28/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize28, kDist*kFlySize28
Sident    sprintfk  "fly_ident%d", 28
          chnset    Smess, Sident
          endif
iN        =         29
          if gkPopulation < 29 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize29 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 29/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize29, kDist*kFlySize29
Sident    sprintfk  "fly_ident%d", 29
          chnset    Smess, Sident
          endif
iN        =         30
          if gkPopulation < 30 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize30 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 30/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize30, kDist*kFlySize30
Sident    sprintfk  "fly_ident%d", 30
          chnset    Smess, Sident
          endif
iN        =         31
          if gkPopulation < 31 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize31 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 31/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize31, kDist*kFlySize31
Sident    sprintfk  "fly_ident%d", 31
          chnset    Smess, Sident
          endif
iN        =         32
          if gkPopulation < 32 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize32 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 32/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize32, kDist*kFlySize32
Sident    sprintfk  "fly_ident%d", 32
          chnset    Smess, Sident
          endif
iN        =         33
          if gkPopulation < 33 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize33 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 33/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize33, kDist*kFlySize33
Sident    sprintfk  "fly_ident%d", 33
          chnset    Smess, Sident
          endif
iN        =         34
          if gkPopulation < 34 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize34 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 34/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize34, kDist*kFlySize34
Sident    sprintfk  "fly_ident%d", 34
          chnset    Smess, Sident
          endif
iN        =         35
          if gkPopulation < 35 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize35 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 35/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize35, kDist*kFlySize35
Sident    sprintfk  "fly_ident%d", 35
          chnset    Smess, Sident
          endif
iN        =         36
          if gkPopulation < 36 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize36 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 36/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize36, kDist*kFlySize36
Sident    sprintfk  "fly_ident%d", 36
          chnset    Smess, Sident
          endif
iN        =         37
          if gkPopulation < 37 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize37 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 37/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize37, kDist*kFlySize37
Sident    sprintfk  "fly_ident%d", 37
          chnset    Smess, Sident
          endif
iN        =         38
          if gkPopulation < 38 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize38 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 38/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize38, kDist*kFlySize38
Sident    sprintfk  "fly_ident%d", 38
          chnset    Smess, Sident
          endif
iN        =         39
          if gkPopulation < 39 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize39 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 39/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize39, kDist*kFlySize39
Sident    sprintfk  "fly_ident%d", 39
          chnset    Smess, Sident
          endif
iN        =         40
          if gkPopulation < 40 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize40 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 40/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize40, kDist*kFlySize40
Sident    sprintfk  "fly_ident%d", 40
          chnset    Smess, Sident
          endif
iN        =         41
          if gkPopulation < 41 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize41 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 41/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize41, kDist*kFlySize41
Sident    sprintfk  "fly_ident%d", 41
          chnset    Smess, Sident
          endif
iN        =         42
          if gkPopulation < 42 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize42 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 42/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize42, kDist*kFlySize42
Sident    sprintfk  "fly_ident%d", 42
          chnset    Smess, Sident
          endif
iN        =         43
          if gkPopulation < 43 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize43 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 43/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize43, kDist*kFlySize43
Sident    sprintfk  "fly_ident%d", 43
          chnset    Smess, Sident
          endif
iN        =         44
          if gkPopulation < 44 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize44 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 44/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize44, kDist*kFlySize44
Sident    sprintfk  "fly_ident%d", 44
          chnset    Smess, Sident
          endif
iN        =         45
          if gkPopulation < 45 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize45 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 45/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize45, kDist*kFlySize45
Sident    sprintfk  "fly_ident%d", 45
          chnset    Smess, Sident
          endif
iN        =         46
          if gkPopulation < 46 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize46 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 46/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize46, kDist*kFlySize46
Sident    sprintfk  "fly_ident%d", 46
          chnset    Smess, Sident
          endif
iN        =         47
          if gkPopulation < 47 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize47 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 47/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize47, kDist*kFlySize47
Sident    sprintfk  "fly_ident%d", 47
          chnset    Smess, Sident
          endif
iN        =         48
          if gkPopulation < 48 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize48 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 48/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize48, kDist*kFlySize48
Sident    sprintfk  "fly_ident%d", 48
          chnset    Smess, Sident
          endif
iN        =         49
          if gkPopulation < 49 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize49 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 49/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize49, kDist*kFlySize49
Sident    sprintfk  "fly_ident%d", 49
          chnset    Smess, Sident
          endif
iN        =         50
          if gkPopulation < 50 goto SKIP

          if kSplat==0 then
kX        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kY        rspline   -kExcursion, kExcursion, kLiveliness, kLiveliness*2
kDist     rspline   0.5, 1.5, 0.02, 0.03
          endif

kamp      =         ((kY*0.5)/kExcursion) + 0.5
kamp      scale     kamp, 1, 0.1
asig      vco2      0.01*kamp, cpsoct(koct)*semitone((kX+kY)*0.02), 6

kpan      =         ((kX*0.5)/kExcursion) + 0.5
aL, aR    pan2      asig, kpan
aMixL     +=        aL
aMixR     +=        aR

kFlySize50 scale     (kFlySize-1)/9, 3, 0.5

kRefreshTrig metro     ksmps, 50/giMaxFlies
          if kRefreshTrig==1 && kSplat==0 then
Smess     sprintfk  "bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", kOffX+kX, kOffY+kY, kDist*kFlySize50, kDist*kFlySize50
Sident    sprintfk  "fly_ident%d", 50
          chnset    Smess, Sident
          endif
SKIP:                                                        ; escape to here when not all flies are needed

kenv      linseg    0, 4, 1                                  ; initial rise in amplitude
aMixL     *=        SwitchPort((1-kSplat), 0.5, 0.001)*kenv  ; turn audio on an off according to splat status. When splatted audio is interrupted suddenly, when unsplatted audio rises more slowly.
aMixR     *=        SwitchPort((1-kSplat), 0.5, 0.001)*kenv  ;
          outs      aMixL, aMixR                             ; send audio to outputs
          clear     aMixL, aMixR                             ; clear audio mix variables
          endin

          instr     10                                       ; hide all flies

          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident1"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident2"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident3"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident4"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident5"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident6"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident7"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident8"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident9"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident10"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident11"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident12"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident13"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident14"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident15"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident16"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident17"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident18"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident19"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident20"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident21"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident22"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident23"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident24"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident25"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident26"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident27"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident28"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident29"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident30"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident31"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident32"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident33"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident34"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident35"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident36"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident37"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident38"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident39"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident40"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident41"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident42"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident43"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident44"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident45"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident46"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident47"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident48"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident49"
          chnset    "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident50"
          endin

          instr     20                                       ; graphically splat flies
          event_i   "i", 21, 0, 0.1                          ; call instrument that produces the sound effect

; a macro that contains the code to graphically splat a single fly

; expand macro for each fly that might be required
          if gkPopulation<1 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident1"
          if gkPopulation<2 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident2"
          if gkPopulation<3 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident3"
          if gkPopulation<4 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident4"
          if gkPopulation<5 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident5"
          if gkPopulation<6 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident6"
          if gkPopulation<7 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident7"
          if gkPopulation<8 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident8"
          if gkPopulation<9 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident9"
          if gkPopulation<10 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident10"
          if gkPopulation<11 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident11"
          if gkPopulation<12 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident12"
          if gkPopulation<13 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident13"
          if gkPopulation<14 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident14"
          if gkPopulation<15 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident15"
          if gkPopulation<16 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident16"
          if gkPopulation<17 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident17"
          if gkPopulation<18 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident18"
          if gkPopulation<19 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident19"
          if gkPopulation<20 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident20"
          if gkPopulation<21 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident21"
          if gkPopulation<22 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident22"
          if gkPopulation<23 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident23"
          if gkPopulation<24 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident24"
          if gkPopulation<25 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident25"
          if gkPopulation<26 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident26"
          if gkPopulation<27 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident27"
          if gkPopulation<28 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident28"
          if gkPopulation<29 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident29"
          if gkPopulation<30 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident30"
          if gkPopulation<31 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident31"
          if gkPopulation<32 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident32"
          if gkPopulation<33 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident33"
          if gkPopulation<34 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident34"
          if gkPopulation<35 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident35"
          if gkPopulation<36 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident36"
          if gkPopulation<37 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident37"
          if gkPopulation<38 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident38"
          if gkPopulation<39 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident39"
          if gkPopulation<40 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident40"
          if gkPopulation<41 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident41"
          if gkPopulation<42 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident42"
          if gkPopulation<43 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident43"
          if gkPopulation<44 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident44"
          if gkPopulation<45 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident45"
          if gkPopulation<46 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident46"
          if gkPopulation<47 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident47"
          if gkPopulation<48 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident48"
          if gkPopulation<49 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident49"
          if gkPopulation<50 goto SKIP
isize     random    4, 20
ialpha    random    80, 180
ired      random    30, 150
Smess     sprintf   "size(%d, %d), colour(%d, 0, 0, %d)", isize, isize, ired, ialpha
          chnset    Smess, "fly_ident50"
SKIP:
          endin

          instr     21                                       ; splat sound effect
idur      scale_i   rnd(1)^2, 0.15, 0.08                     ; random duration
p3        =         idur                                     ; assign to p3
imin      random    8, 10                                    ; minimum frequency for splat filter (in oct)
anoise    dust2     10, 100*gkPopulation                     ; some crackly noise, the density of which is dependent upon the fly population
kcf       random    cpsoct(imin), cpsoct(imin+3)             ; cutoff frequency is a random function moving to a new value every k-cycle
anoise    moogladder anoise, kcf, 0.7                        ; filter the crackly noise using moogladder to give it a bit of squelch
anoise    buthp     anoise, 200                              ; highpass filter to remove some of the lower frequencies
aenv      expon     1, p3, 0.1                               ; amplitude envelope which will give the splat sound a percussive shape
anoise    *=        aenv                                     ; apply envelope
          outch     1, anoise                                ; send this signal to the left channel

anoise    dust2     10, 1000                                 ; repeat for the left channel. Doing both channels completely seperately create a nice stereo effect
kcf       random    cpsoct(imin), cpsoct(imin+3)
anoise    moogladder anoise, kcf, 0.7
anoise    buthp     anoise, 200
aenv      expon     1, p3, 0.1
anoise    *=        aenv
          outch     2, anoise
          endin

          instr     1001                                     ; Print and then hide instructions
kMOUSE_DOWN_LEFT chnget    "MOUSE_DOWN_LEFT"                 ; sense left click
kEscapeTrig trigger   kMOUSE_DOWN_LEFT, 0.5, 0               ; trigger of left click is pressed
krel      release                                            ; release flag - normally 0, 1 at note release
kalpha    transeg   0, 0.2, 4, 255, p3-0.4, 0, 255, 0.2, -4, -1 ; colour alpha channel: fades in, holds, fades out

          if metro(ksmps)==1||krel==1 then                   ; peg updates or interrupt if mouse has been clicked
Smess1    sprintfk  "bounds(%d, %d, 400, 17), fontcolour(0, 0, 0, %d)", (giPanelWidth*0.5) - 200, (giPanelHeight*0.5)-10, kalpha*(1-krel)
          chnset    Smess1, "instructions1"
          endif

ktime     times                                              ; note elapsed time in seconds
          if trigger(ktime,p3-0.2,0)==1||kEscapeTrig==1 then ; if time is up mouse has been clicked...
          event     "i", 1, 0, 3600*24*7                     ; start swarm
          turnoff
          endif

          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
i 1001 0 3  ; Instructions fade up then down (currently not working)
</CsScore>
</CsoundSynthesizer>
