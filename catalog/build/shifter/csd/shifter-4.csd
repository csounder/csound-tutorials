<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; shifter-4.csd: Again and again
; Step 4 of 4: Build a pitch shifter. Classic style.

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
          chnset    0.646, "semi"
          chnset    23, "cc_semi"
          chnset    0.5, "cents"
          chnset    24, "cc_cents"
          chnset    0.598, "win"
          chnset    25, "cc_win"
          chnset    0, "kind"
          chnset    26, "cc_kind"
          chnset    0, "fb"
          chnset    27, "cc_fb"
          chnset    0.27, "fbt"
          chnset    28, "cc_fbt"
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
isemi     chnget    "semi"
gksemi    init      -24+isemi*48
icents    chnget    "cents"
gkcents   init      -50+icents*100
iwin      chnget    "win"
gkwin     init      10*20^iwin
ikind     chnget    "kind"
gkkind    init      int(ikind*2+.5)
ifb       chnget    "fb"
gkfb      init      ifb*0.95
ifbt      chnget    "fbt"
gkfbt     init      10+ifbt*890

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

; CHANGES THE PITCH WITH TWO PLAYBACK HEADS THAT TAKE TURNS
          opcode    Heads, a, akk
ain, kratio, kwin xin
kw        limit     kwin, .005, .2
aph1      phasor    (1-kratio)/kw   ; THE HEAD MOVES, AND THEN IT JUMPS BACK
aph2      =         frac(aph1+.5)
abuf      delayr    .25
a1        deltap3   .002+aph1*kw
a2        deltap3   .002+aph2*kw
          delayw    ain
aout      =         a1*sin(aph1*3.14159)^2+a2*sin(aph2*3.14159)^2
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
ksemi     Control   "semi", 5
gksemi    =         -24+ksemi*48
kcents    Control   "cents", 6
gkcents   =         -50+kcents*100
kwin      Control   "win", 7
gkwin     =         10*20^kwin
kkind     Control   "kind", 8
gkkind    =         int(kkind*2+.5)
kfb       Control   "fb", 9
gkfb      =         kfb*0.95
kfbt      Control   "fbt", 10
gkfbt     =         10+kfbt*890
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
afb       init      0
ain       =         (aL+aR)*.5+afb
kratio    =         semitone(gksemi+gkcents/100)
fana      pvsanal   ain, 2048, 256, 2048, 1
fup       pvscale   fana, kratio
fkeep     pvscale   fana, kratio, 1    ; 1 KEEPS THE FORMANTS
aup       pvsynth   fup
akeep     pvsynth   fkeep
ahead     Heads     ain, kratio, gkwin/1000
awL       =         (gkkind == 0 ? ahead : (gkkind == 1 ? aup : akeep))
afb       vdelay3   awL*gkfb, a(gkfbt), 1000
afb       =         tanh(afb)
awR       delay     awL, .011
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
