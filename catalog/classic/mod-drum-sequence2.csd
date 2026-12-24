<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-drum-sequence2.csd: A Drum Sequencer That Varies
; Sam Marston. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          alwayson  "clock"
          alwayson  "sequencer"
          alwayson  "variation"
          alwayson  "hihatvar"
          seed      0
          instr     1999                 ; the end
          event_i   "e", 0, 45
          endin

          instr     clock

gkTempo   =         130
gkSubdiv  =         4
gkTicks   =         (gkTempo/60)*gkSubdiv
gkMetro   metro     gkTicks
; printk2   gkMetro
; giTicks

; giCnt    cntCreate  16, 1
; gi     count

reset:
gkCount   init      1
          if (gkMetro == 1) then
gkCount   +=        1
          endif
          if (gkCount == gkSubdiv*8+1) then
          reinit    reset
          endif
          rireturn

; printk2 gkCount

; counter going up till isubdiv
; RESET:
; gkcount init 0
; if (kmetro == 1) then
; gkcount += 1
; endif
; if (gkcount == isubdiv*50) then
; reinit RESET
; endif
; rireturn

; isubdiv = 16
; gibpm = 100
; gidur = ((60/gibpm)/isubdiv) // duration of each note at chosen subdiv
; kmetro metro (gibpm/60)*isubdiv //Metro clocking at chosen subdivision (16th notes)

          endin

          instr     sequencer

; if gkCount == 1 then

kKickRnd  rspline   0, 15, 0.1, 1
kKickRnd  =         int(kKickRnd)
kKickRnd  table     kKickRnd, 100

; kKickRnd =  int(kKickRnd)

          if gkCount == 1 then
gkKickTrig =         1
          elseif gkCount == 13 then
gkKickTrig =         1
          elseif gkCount == kKickRnd then
gkKickTrig =         1
          else
gkKickTrig =         0
          endif

kSnareRnd rspline   0, 15, 0.1, 1
kSnareRnd =         int(kSnareRnd)
kSnareRnd table     kSnareRnd, 100
gkSnareRnd =         kSnareRnd

          if gkCount == 9 then
gkSnareTrig =         1
gkSnareVel =         0.7
          elseif gkCount == 25 then
gkSnareTrig =         1
gkSnareVel =         0.7
; elseif gkCount == 28 then
; gkSnareTrig = 1
          elseif gkCount == kSnareRnd then
gkSnareTrig =         1
gkSnareVel random    0.1, 0.4
          else
gkSnareTrig =         0
          endif

; if gkCount
; turnoff
; turnon

          schedkwhen gkKickTrig, 0.2, 4, "Kick", 0, 2

          schedkwhen gkSnareTrig, 0.2, 4, "snare", 0, 2, gkSnareVel

; schedkwhen  gkMetro, 0, 0, "tick", 0, 0.1

          schedkwhen gkMetro, 0, 2, "hihat", 0, 0.2

          endin

          instr     variation

; TRIAD PAIR
gkosctr   oscili    .99, 0.2
gkosctr   =         gkosctr+1.01

; printk2 gkosctr
; giosctr   =    i(gkosctr)

; SCALE DEGREE
gktriad   oscili    5, 0.5
gitriad   =         i(gktriad)
; gksd    table   gkoscsd, gitriad
; printk2 gkosctr

gkoscph   oscili    2, 0.5
gkoscph   =         gkoscph+2
; gioscph   =    i(gkoscph)
; printk2 gkoscph

gksplsd   rspline   0, 4, 4, 8

gkspltr   rspline   1, 2, 0.3, 4

gksplrt   rspline   0, 2, 0.1, 0.5

gksploct  rspline   0, 4, 0.5, 2
; printk2 gksploct

          endin

          instr     tick

; TRIAD PAIR
krndspl   rspline   0, 2, 0.00001, 0.0001
kosctr    oscili    2, 0.1
; indx    =    i(kosctr)
ktriad    table     gkosctr, 10

itriad    =         i(gkosctr)
; print itriad
ifn       =         itriad
; ipchndx    random   0, 4
; kpchndx   rspline  0, 4, 0.01, 0.1

; isdndx    =    i(gkosctr)
; ktriad
ispltr    =         i(gkspltr)
kscaledeg table     gksplsd, ispltr, 0, 0, 1
iscaledeg =         i(kscaledeg)

; ROOT NOTE
ksplrt    rspline   0, 2, 0.05, 0.1
indxrt    =         i(gksplrt)
; print indxrt
iroot     table     indxrt, 20, 0, 0, 1

; OCT TRANSPOSITION
ksploct   rspline   0, 3, 0.001, 0.01
isploct   =         i(gksploct)
ioct      table     isploct, 30

iamp      =         0.5
aEnv      expsegr   0.001, 0.01, 1, 0.3, 0.001, 0.1, 0.001
aTick     oscili    aEnv*iamp, cpsmidinn(iscaledeg+iroot)

          outs      aTick, aTick

          endin

          instr     kick

aEnv      expsegr   0.01, 0.01, 1, 2, 0.01, 0.1, 0.01
iAmp      =         0.2

aPchEnv   expsegr   0.01, 0.01, 1, 0.25, 0.01, 0.1, 0.01

aKick     oscili    aEnv*iAmp, cpsmidinn(30)*(1+(aPchEnv*3))

aDist     distort   aKick, 0.3, 50

          outs      aDist, aDist

          endin

          instr     snare

; if gkCount == gkSnareRnd then
; iAmp = 0.2
; else iAmp = 0.7
; endif

iAmp      =         p4
aEnv      expsegr   0.001, 0.01, 0.5, 0.3, 0.001, 0.1, 0.001
aDEnv     expsegr   0.001, 0.01, 1, 0.2, 0.001, 0.1, 0.001
aPchEnv   expsegr   0.01, 0.01, 1, 0.3, 0.01, 0.1, 0.01
aPink     pinker
aPink     =         aPink*aEnv
aDink     oscili    aDEnv*aDEnv, cpsmidinn(37)*(1+(aPchEnv*3))
aNoise    pinker
aNoiseEnv expsegr   0.001, 0.15, 0.15, 2, 0.001, 0.1, 0.001
aFilt     atone     aNoise*aNoiseEnv, 10000

aSnare    =         aPink+aDink+aFilt

aDist     distort   aSnare, 0.4, 50

          outs      aDist*iAmp, aDist*iAmp

          endin

          instr     hihatvar

gkOscAcc  oscili    0.15, gkTempo/60
gaOscAcc  oscili    0.05, gkTempo/60, 50

          endin

          instr     hihat

iAccVar   =         i(gkOscAcc)+0.3
; iRndLng   random   0.05, 0.2
kRndLng   rspline   0.05, 0.2, 0.05, 0.1
iRndLng   =         i(kRndLng)
kRndLng2  rspline   0.0001, 0.3, 0.001, 0.01
iRndLng2  =         i(kRndLng2)
iLngVar   =         i(gkOscAcc)+iRndLng  ; +iRndLng2
kRndAtt   rspline   0.005, 0.03, 0.005, 0.05
iRndAtt   =         i(kRndAtt)
aEnv      expsegr   0.001, iRndAtt, iAccVar, iLngVar, 0.001, iRndLng2, 0.001
aPink     pinker

aPink     atone     aPink, 5500

aPink     distort   aPink, 0.5, 50

          outs      aPink*aEnv, aPink*aEnv

          endin
</CsInstruments>
<CsScore>
f 50 0 1024 10 1  ; .2 ;.2

; TRIADS

f 1 0 64 -2 0 4 7 12
; f 2 0 64  -2  2 5 8 11 14
f 2 0 64 -2 2 5 9 14

f 10 0 64 -2 1 2

f 20 0 64 -2 60 67

f 30 0 64 -2 12 0 -12

f 100 0 64 -2 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31
f 101 0 64 -2 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32
f 102 0 64 -2 1 5 9 13 17 21 25 29
i 1999 0 45  ; stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
