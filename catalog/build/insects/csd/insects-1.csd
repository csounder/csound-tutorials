<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; insects-1.csd: Wings
; Step 1 of 4: Build bees, crickets and cicadas. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.75, "kind"
          chnset    21, "cc_kind"
          chnset    0.4, "nerv"
          chnset    22, "cc_nerv"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
ikind     chnget    "kind"
gkkind    init      int(ikind*4+.5)
inerv     chnget    "nerv"
gknerv    init      inerv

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

; WINGS. THE KIND DECIDES HOW FAST THEY BEAT
          opcode    Wings, a, ki
krel, iseed xin
kbase     =         (gkkind == 1 ? 170 : (gkkind == 2 ? 480 : 225))
kwob      jspline   gknerv*.12, 1, 6
kdrift    jspline   .03, .1, .5
kfrq      =         kbase*krel*(1+kwob+kdrift)*(1+iseed*.03)
aw1       vco2      1, kfrq
aw2       vco2      .6, kfrq*2.01, 2, .3
arough    rand      .25, 2
abuzz     =         (aw1+aw2)*(.85+arough)
aout      resonx    abuzz, kfrq*4, kfrq*4, 1, 1
aout      =         aout*.25+abuzz*.12
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .5
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
krel      =         kcps/261.626      ; MIDDLE C IS THE NORMAL SIZE
abee      Wings     krel, 0
kenv      madsr     .1, .1, 1, .2
gaL       =         gaL+abee*kenv*iamp
gaR       =         gaR+abee*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kkind     Control   "kind", 3
gkkind    =         int(kkind*4+.5)
knerv     Control   "nerv", 4
gknerv    =         knerv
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
