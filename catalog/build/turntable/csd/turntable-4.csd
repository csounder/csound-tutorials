<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; turntable-4.csd: Vinyl
; Step 4 of 4: Build a turntable. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.667, "rec"
          chnset    21, "cc_rec"
          chnset    0, "start"
          chnset    22, "cc_start"
          chnset    0.5, "rpm"
          chnset    23, "cc_rpm"
          chnset    1, "motor"
          chnset    24, "cc_motor"
          chnset    0.607, "brake"
          chnset    25, "cc_brake"
          chnset    0, "scr"
          chnset    26, "cc_scr"
          chnset    0.538, "srate"
          chnset    27, "cc_srate"
          chnset    0.4, "sdist"
          chnset    28, "cc_sdist"
          chnset    0.5, "hand"
          chnset    14, "cc_hand"
          chnset    1, "cut"
          chnset    15, "cc_cut"
          chnset    0.2, "dust"
          chnset    16, "cc_dust"
          chnset    0.1, "warp"
          chnset    17, "cc_warp"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
irec      chnget    "rec"
gkrec     init      int(irec*3+.5)
istart    chnget    "start"
gkstart   init      istart*0.95
irpm      chnget    "rpm"
gkrpm     init      -50+irpm*100
imotor    chnget    "motor"
gkmotor   init      int(imotor*1+.5)
ibrake    chnget    "brake"
gkbrake   init      0.05*60^ibrake
iscr      chnget    "scr"
gkscr     init      int(iscr*5+.5)
israte    chnget    "srate"
gksrate   init      0.5*28^israte
isdist    chnget    "sdist"
gksdist   init      isdist
ihand     chnget    "hand"
gkhand    init      ihand
icut      chnget    "cut"
gkcut     init      icut
idust     chnget    "dust"
gkdust    init      idust
iwarp     chnget    "warp"
gkwarp    init      iwarp

; THE FUNCTION TABLES
gipic     ftgen     1, 0, 4, -2, 2, 3, 4, 5 ; THE NUMBERS OF THE RECORDINGS
gispe     ftgen     2, 0, 0, 1, "speech1.aiff", 0, 0, 0
giper     ftgen     3, 0, 0, 1, "perotin.aif", 0, 0, 0
gidru     ftgen     4, 0, 0, 1, "drumloop.aif", 0, 0, 0
gigui     ftgen     5, 0, 0, 1, "guitar.aif", 0, 0, 0
gilev     ftgen     6, 0, 4, -2, 2.4, 1.8, 1, 1.3 ; THEIR LEVELS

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
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ifn       table     i(gkrec), 1
ilev      table     i(gkrec), 6
ilen      =         ftlen(ifn)
kgoal     =         (gkmotor == 1 ? 1+gkrpm/100 : 0)
kspd      init      0
kc        =         exp(-3*ksmps/(sr*gkbrake))
kspd      =         kgoal+(kspd-kgoal)*kc ; THE PLATE IS HEAVY: IT NEEDS TIME
kwarp     poscil    gkwarp*.03, .5556 ; ONE TURN OF THE RECORD
kspd2     =         kspd*(1+kwarp)
kph       phasor    gksrate
kwave     =         sin(kph*6.28318)  ; FORWARD AND BACK
          if        gkscr == 0 then
khand     =         0
kheld     =         0
          elseif    gkscr == 4 then   ; SCRIBBLE: VERY SHORT AND FAST
khand     poscil    gksdist*.03, gksrate*3
kheld     =         1
          elseif    gkscr == 5 then   ; YOUR OWN HAND
khand     portk     (gkhand-.5)*gksdist*2, .03
kheld     =         1
          else
khand     =         kwave*gksdist*.16
kheld     =         1
          endif
krun      init      i(gkstart)*ilen/ftsr(ifn)
kheld     portk     kheld, .02
krun      =         krun+kspd2*(1-kheld)*ksmps/sr ; THE HAND STOPS THE RECORD, NOT THE MOTOR
kplace    =         krun+khand
kplace    wrap      kplace, 0, ilen/ftsr(ifn)
kold      init      0
kjump     =         (abs(kplace-kold) > .5 ? 1 : 0)
kold      =         kplace
; THE OTHER HAND IS ON THE CROSSFADER
          if        gkscr == 2 then   ; CHIRP: CLOSED WHEN THE HAND TURNS AROUND
kcut      =         (abs(cos(kph*6.28318)) > .35 ? 1 : 0)
          elseif    gkscr == 3 then   ; TRANSFORMER: OPENS AND CLOSES FOUR TIMES
kcut      =         (frac(kph*8) < .5 ? 1 : 0)
          else
kcut      =         1
          endif
kcut      portk     kcut*gkcut, .002
aplace    interp    kplace
aout      table3    aplace*ftsr(ifn), ifn
aout      dcblock2  aout*ilev
aout      =         aout*kcut
adust     dust2     gkdust*.25, 14*gkdust+1
adust     butterbp  adust*4, 2500, 2500
asurf     pinker
asurf     butterhp  asurf*gkdust*.015, 400
aout      =         aout+adust+asurf
aout      butterhp  aout, 40
aout      pareq     aout, 9000, 1-gkdust*.5, .7, 2
kenv      madsr     .01, .1, 1, .1
gaL       =         gaL+aout*kenv*iamp
gaR       =         gaR+aout*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
krec      Control   "rec", 3
gkrec     =         int(krec*3+.5)
kstart    Control   "start", 4
gkstart   =         kstart*0.95
krpm      Control   "rpm", 5
gkrpm     =         -50+krpm*100
kmotor    Control   "motor", 6
gkmotor   =         int(kmotor*1+.5)
kbrake    Control   "brake", 7
gkbrake   =         0.05*60^kbrake
kscr      Control   "scr", 8
gkscr     =         int(kscr*5+.5)
ksrate    Control   "srate", 9
gksrate   =         0.5*28^ksrate
ksdist    Control   "sdist", 10
gksdist   =         ksdist
khand     Control   "hand", 11
gkhand    =         khand
kcut      Control   "cut", 12
gkcut     =         kcut
kdust     Control   "dust", 13
gkdust    =         kdust
kwarp     Control   "warp", 14
gkwarp    =         kwarp
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
          outs      tanh(aL), tanh(aR)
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
