<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; looper-3.csd: Another speed
; Step 3 of 3: Build a looper. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.667, "src"
          chnset    21, "cc_src"
          chnset    1, "mix"
          chnset    22, "cc_mix"
          chnset    0.5, "mode"
          chnset    23, "cc_mode"
          chnset    0.667, "beats"
          chnset    24, "cc_beats"
          chnset    0.492, "bpm"
          chnset    25, "cc_bpm"
          chnset    1, "keep"
          chnset    26, "cc_keep"
          chnset    0.333, "speed"
          chnset    27, "cc_speed"
          chnset    1, "live"
          chnset    28, "cc_live"
          chnset    1, "loop"
          chnset    14, "cc_loop"
          chnset    1, "fade"
          chnset    15, "cc_fade"
          chnset    0, "wipe"
          chnset    16, "cc_wipe"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
isrc      chnget    "src"
gksrc     init      int(isrc*3+.5)
imix      chnget    "mix"
gkmix     init      imix
imode     chnget    "mode"
gkmode    init      int(imode*2+.5)
ibeats    chnget    "beats"
gkbeats   init      int(ibeats*3+.5)
ibpm      chnget    "bpm"
gkbpm     init      60+ibpm*120
ikeep     chnget    "keep"
gkkeep    init      ikeep
ispeed    chnget    "speed"
gkspeed   init      int(ispeed*3+.5)
ilive     chnget    "live"
gklive    init      ilive
iloop     chnget    "loop"
gkloop    init      iloop
ifade     chnget    "fade"
gkfade    init      400*40^ifade
iwipe     chnget    "wipe"
gkwipe    init      int(iwipe*1+.5)

; THE FUNCTION TABLES
gisrc     ftgen     1, 0, 4, -2, 0, 2, 3, 4 ; THE NUMBERS OF THE RECORDINGS
gidru     ftgen     2, 0, 0, 1, "drumloop.aif", 0, 0, 0
gigui     ftgen     3, 0, 0, 1, "guitar.aif", 0, 0, 0
gispe     ftgen     4, 0, 0, 1, "speech1.aiff", 0, 0, 0
gigan     ftgen     5, 0, 4, -2, 1, 1.1, 1.3, 2.4 ; THEIR LEVELS
gilen     ftgen     20, 0, 4, -2, 1, 2, 4, 8 ; BEATS
gilop     ftgen     21, 0, 524288, -7, 0, 524288, 0 ; THE TAPE: ALMOST TWELVE SECONDS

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

; FOUR SOUNDS TO WORK WITH. MIDDLE C PLAYS A RECORDING AT ITS OWN SPEED
          opcode    Source, a, k
kcps      xin
isrc      =         i(gksrc)
          if        isrc == 0 then    ; A SYNTHESIZER
a1        vco2      .5, kcps
a2        vco2      .5, kcps*1.004
kcf       expsegr   5000, .5, 900, .3, 300
aout      moogladder a1+a2, kcf, .3
          else                        ; A RECORDING IN A LOOP
ifn       table     isrc, 1
aph       phasor    kcps/261.626*ftsr(ifn)/ftlen(ifn)
aout      table3    aph, ifn, 1
          endif
ilev      table     isrc, 5
aout      =         aout*ilev
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .8
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
asrc      Source    kcps
kenv      madsr     .003, .1, 1, .08
gaL       =         gaL+asrc*kenv*iamp
gaR       =         gaR+asrc*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
ksrc      Control   "src", 3
gksrc     =         int(ksrc*3+.5)
kmix      Control   "mix", 4
gkmix     =         kmix
kmode     Control   "mode", 5
gkmode    =         int(kmode*2+.5)
kbeats    Control   "beats", 6
gkbeats   =         int(kbeats*3+.5)
kbpm      Control   "bpm", 7
gkbpm     =         60+kbpm*120
kkeep     Control   "keep", 8
gkkeep    =         kkeep
kspeed    Control   "speed", 9
gkspeed   =         int(kspeed*3+.5)
klive     Control   "live", 10
gklive    =         klive
kloop     Control   "loop", 11
gkloop    =         kloop
kfade     Control   "fade", 12
gkfade    =         400*40^kfade
kwipe     Control   "wipe", 13
gkwipe    =         int(kwipe*1+.5)
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
kbt       table     gkbeats, 20
kn        limit     kbt*60/gkbpm*sr, 1000, 524000 ; LENGTH OF THE LOOP IN SAMPLES
ain       =         (aL+aR)*.5
aph       phasor    sr/kn             ; ONE ROUND
apos      =         aph*kn
aold      tablei    apos, 21
kovr      portk     (gkmode == 2 ? 1 : 0), .01
krec      portk     (gkmode == 1 ? 1 : 0), .01
kkeep     =         (1-krec)*(1-(1-gkkeep)*kovr*.5)
kkeep     =         (gkwipe == 1 ? 0 : kkeep)
anew      =         aold*kkeep+ain*(krec+kovr)
          tablew    anew, apos, 21
krat      =         (gkspeed == 0 ? .5 : (gkspeed == 1 ? 1 : (gkspeed == 2 ? 2 : -1)))
aph2      phasor    sr/kn*krat
aoth      table3    aph2*kn, 21
aply      =         (gkspeed == 1 ? aold : aoth)
aply      butterlp  aply, gkfade
adL       delay     aply, .011
awL       =         ain*gklive+aply*gkloop*(1-krec)
awR       =         ain*gklive+adL*gkloop*(1-krec)
aL        =         aL*(1-gkmix)+awL*gkmix
aR        =         aR*(1-gkmix)+awR*gkmix
          outs      tanh(aL), tanh(aR) ; TANH KEEPS THE PEAKS FROM CLIPPING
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
