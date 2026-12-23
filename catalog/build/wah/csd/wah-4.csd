<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; wah-4.csd: Let it talk
; Step 4 of 4: Build a wah-wah. Classic style.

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
          chnset    0.4, "pedal"
          chnset    23, "cc_pedal"
          chnset    0.316, "q"
          chnset    24, "cc_q"
          chnset    0, "mode"
          chnset    25, "cc_mode"
          chnset    0.589, "rate"
          chnset    26, "cc_rate"
          chnset    0.8, "depth"
          chnset    27, "cc_depth"
          chnset    0.368, "sens"
          chnset    28, "cc_sens"
          chnset    0.546, "back"
          chnset    14, "cc_back"
          chnset    0, "talk"
          chnset    15, "cc_talk"
          chnset    0.2, "dirt"
          chnset    16, "cc_dirt"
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
ipedal    chnget    "pedal"
gkpedal   init      ipedal
iq        chnget    "q"
gkq       init      1+iq*19
imode     chnget    "mode"
gkmode    init      int(imode*2+.5)
irate     chnget    "rate"
gkrate    init      0.2*50^irate
idepth    chnget    "depth"
gkdepth   init      -1+idepth*2
isens     chnget    "sens"
gksens    init      1+isens*19
iback     chnget    "back"
gkback    init      20*40^iback
italk     chnget    "talk"
gktalk    init      italk
idirt     chnget    "dirt"
gkdirt    init      idirt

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

; THE FILTER OF THE PEDAL, FROM 350 TO 2200 HZ
          opcode    Wah, a, ak
ain, kpos xin
kfc       =         350*(6.3^limit(kpos, 0, 1))
alow, ahigh, aband svfilter ain, kfc, gkq
aout      =         aband*2.5/sqrt(gkq)+alow*.15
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
kpedal    Control   "pedal", 5
gkpedal   =         kpedal
kq        Control   "q", 6
gkq       =         1+kq*19
kmode     Control   "mode", 7
gkmode    =         int(kmode*2+.5)
krate     Control   "rate", 8
gkrate    =         0.2*50^krate
kdepth    Control   "depth", 9
gkdepth   =         -1+kdepth*2
ksens     Control   "sens", 10
gksens    =         1+ksens*19
kback     Control   "back", 11
gkback    =         20*40^kback
ktalk     Control   "talk", 12
gktalk    =         ktalk
kdirt     Control   "dirt", 13
gkdirt    =         kdirt
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
ain       =         (aL+aR)*.5
klfo      poscil    .5*gkdepth, gkrate
kloud     rms       (aL+aR)*.5, 30
kup       portk     limit(kloud*gksens, 0, 1), .008
kenv      init      0
kfall     =         .001^(1/(kr*gkback/1000)) ; HOW MUCH IS LEFT AFTER EACH K-CYCLE
kenv      =         (kup > kenv ? kup : kenv*kfall)
kmove     =         (gkmode == 1 ? klfo : (gkmode == 2 ? kenv*gkdepth : 0))
kpos      portk     gkpedal+kmove, .01
kdr       =         1+gkdirt*20
adr       =         tanh(ain*kdr)/sqrt(kdr)
awah      Wah       adr, kpos
kf1       =         300+500*limit(kpos, 0, 1)
kf2       =         800+1500*limit(kpos, 0, 1)
a1        reson     adr, kf1, 60, 1
a2        reson     adr, kf2, 110, 1
atalk     =         a1*2.2+a2*2
awL       =         awah*(1-gktalk)+atalk*gktalk
awR       =         awL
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
