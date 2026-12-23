<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; wind-1.csd: Air that moves
; Step 1 of 4: Build the wind. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.5, "force"
          chnset    21, "cc_force"
          chnset    0.6, "gust"
          chnset    22, "cc_gust"
          chnset    0.436, "grate"
          chnset    23, "cc_grate"
          chnset    0.664, "att"
          chnset    28, "cc_att"
          chnset    0.735, "rel"
          chnset    14, "cc_rel"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
iforce    chnget    "force"
gkforce   init      iforce
igust     chnget    "gust"
gkgust    init      igust
igrate    chnget    "grate"
gkgrate   init      0.05*40^igrate
iatt      chnget    "att"
gkatt     init      0.05*120^iatt
irel      chnget    "rel"
gkrel     init      0.1*80^irel

; ONE CONTROLLER: A KNOB ON THE SCREEN AND A MIDI CC SHARE ONE CHANNEL
          opcode    Control, k, Si
Sname, inum xin
Scc       sprintf   "cc_%s", Sname
kcc       chnget    Scc               ; THE CC NUMBER OF THIS CONTROL
klearn    chnget    "learn"
          if        gknewcc == 1 then
          if        klearn == inum then ; MIDI LEARN: THIS CONTROL IS WAITING
kcc       =         gkcc
          chnset    kcc, Scc
          chnset    k(1), "learn"
          endif
          if        gkcc == kcc then
          chnset    gkccval/127, Sname
          endif
          endif
kval      chnget    Sname
isv       chnget    Sname
kval      portk     kval, .03, isv    ; NO STEPS WHEN YOU TURN IT
          xout      kval
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .5
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
kslow     jspline   1, gkgrate*.5, gkgrate*1.5
kfast     jspline   .35, gkgrate*3, gkgrate*7
kwind     limit     gkforce*(1+(kslow+kfast)*gkgust), 0, 1.6 ; HOW HARD IT BLOWS NOW
anoi      pinker
anoi      =         anoi*1.7
abody     butterbp  anoi, 250+900*kwind, 300+500*kwind
aout      =         abody*kwind*2.2
aenv      linsegr   0, i(gkatt), 1, 1, 1, i(gkrel), 0
gaL       =         gaL+aout*aenv*iamp
gaR       =         gaR+aout*aenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kforce    Control   "force", 3
gkforce   =         kforce
kgust     Control   "gust", 4
gkgust    =         kgust
kgrate    Control   "grate", 5
gkgrate   =         0.05*40^kgrate
katt      Control   "att", 10
gkatt     =         0.05*120^katt
krel      Control   "rel", 11
gkrel     =         0.1*80^krel
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
          outs      tanh(gaL*gkvolume*gkvolume*2), tanh(gaR*gkvolume*gkvolume*2) ; TANH KEEPS A FULL CHORD FROM CLIPPING
gaL       =         0
gaR       =         0
          endin

</CsInstruments>
<CsScore>
; THE CONTROLS AND THE OUTPUT ARE ALWAYS ON
i 90 0 z
i 95 0 z
</CsScore>
</CsoundSynthesizer>
