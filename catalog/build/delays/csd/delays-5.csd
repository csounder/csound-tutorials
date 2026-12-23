<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; delays-5.csd: Make room
; Step 5 of 5: Build a delay. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.667, "src"
          chnset    21, "cc_src"
          chnset    0.6, "mix"
          chnset    22, "cc_mix"
          chnset    0.243, "time"
          chnset    23, "cc_time"
          chnset    0.429, "fb"
          chnset    24, "cc_fb"
          chnset    1, "pong"
          chnset    25, "cc_pong"
          chnset    0.45, "tone"
          chnset    26, "cc_tone"
          chnset    0.3, "low"
          chnset    27, "cc_low"
          chnset    0.2, "wow"
          chnset    28, "cc_wow"
          chnset    0.3, "sat"
          chnset    14, "cc_sat"
          chnset    0, "duck"
          chnset    15, "cc_duck"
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
itime     chnget    "time"
gktime    init      20+itime*1480
ifb       chnget    "fb"
gkfb      init      ifb*1.05
ipong     chnget    "pong"
gkpong    init      ipong
itone     chnget    "tone"
gktone    init      itone
ilow      chnget    "low"
gklow     init      ilow
iwow      chnget    "wow"
gkwow     init      iwow
isat      chnget    "sat"
gksat     init      isat
iduck     chnget    "duck"
gkduck    init      iduck

; THE FUNCTION TABLES
gisrc     ftgen     1, 0, 4, -2, 0, 2, 3, 4 ; THE NUMBERS OF THE RECORDINGS
gidru     ftgen     2, 0, 0, 1, "drumloop.aif", 0, 0, 0
gigui     ftgen     3, 0, 0, 1, "guitar.aif", 0, 0, 0
gispe     ftgen     4, 0, 0, 1, "speech1.aiff", 0, 0, 0
gigan     ftgen     5, 0, 4, -2, 1, 1.1, 1.3, 2.4 ; THEIR LEVELS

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

; WHAT A TAPE DOES TO THE SOUND ON EVERY ROUND
          opcode    Tape, a, a
ain       xin
kdrv      =         1+gksat*4
aout      =         tanh(ain*kdrv)/(1+gksat*2)
aout      tone      aout, 14000*(.06^gktone)
aout      atone     aout, 20+gklow*600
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
ktime     Control   "time", 5
gktime    =         20+ktime*1480
kfb       Control   "fb", 6
gkfb      =         kfb*1.05
kpong     Control   "pong", 7
gkpong    =         kpong
ktone     Control   "tone", 8
gktone    =         ktone
klow      Control   "low", 9
gklow     =         klow
kwow      Control   "wow", 10
gkwow     =         kwow
ksat      Control   "sat", 11
gksat     =         ksat
kduck     Control   "duck", 12
gkduck    =         kduck
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
kwob      poscil    gkwow*1.5, .7
kflu      randi     gkwow*.4, 6, 2
ams       interp    portk(gktime, .1)+kwob+kflu ; A MOTOR IS NEVER PERFECT
ain       =         (aL+aR)*.5
awR       init      0
abuf      delayr    2
arL       deltap3   ams/1000
awL       Tape      arL
          delayw    ain+(awR*gkpong+awL*(1-gkpong))*gkfb
abuf      delayr    2
arR       deltap3   ams/1000
awR       Tape      arR
          delayw    ain*(1-gkpong)+(awL*gkpong+awR*(1-gkpong))*gkfb
kloud     rms       ain, 10
kduck     portk     1-limit(kloud*12, 0, 1)*gkduck, .08
awL       =         awL*kduck
awR       =         awR*kduck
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
