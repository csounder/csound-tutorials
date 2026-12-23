<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; transient-3.csd: Only a part of it
; Step 3 of 3: Build a transient shaper. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.333, "src"
          chnset    21, "cc_src"
          chnset    1, "mix"
          chnset    22, "cc_mix"
          chnset    0.8, "atk"
          chnset    23, "cc_atk"
          chnset    0.5, "sus"
          chnset    24, "cc_sus"
          chnset    0.564, "speed"
          chnset    25, "cc_speed"
          chnset    0, "where"
          chnset    26, "cc_where"
          chnset    0.354, "split"
          chnset    27, "cc_split"
          chnset    0.3, "clip"
          chnset    28, "cc_clip"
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
iatk      chnget    "atk"
gkatk     init      -1+iatk*2
isus      chnget    "sus"
gksus     init      -1+isus*2
ispeed    chnget    "speed"
gkspeed   init      1*40^ispeed
iwhere    chnget    "where"
gkwhere   init      int(iwhere*2+.5)
isplit    chnget    "split"
gksplit   init      100*50^isplit
iclip     chnget    "clip"
gkclip    init      iclip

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

; TWO FOLLOWERS: THEIR DIFFERENCE SAYS WHETHER A NOTE BEGINS OR ENDS
          opcode    Shape, a, a
ain       xin
af1       follow2   ain, .0005, .06
af2       follow2   ain, i(gkspeed)/1000, .06
as1       follow2   ain, .002, .03
as2       follow2   ain, .002, .4
krise     downsamp  (af1-af2)/(af1+.0005)
kfall     downsamp  (as2-as1)/(as2+.0005)
krise     limit     krise, 0, 1
kfall     limit     kfall, 0, 1
kdb       =         krise*gkatk*18+kfall*gksus*18
kgain     portk     ampdb(kdb), .001
aout      =         ain*kgain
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
katk      Control   "atk", 5
gkatk     =         -1+katk*2
ksus      Control   "sus", 6
gksus     =         -1+ksus*2
kspeed    Control   "speed", 7
gkspeed   =         1*40^kspeed
kwhere    Control   "where", 8
gkwhere   =         int(kwhere*2+.5)
ksplit    Control   "split", 9
gksplit   =         100*50^ksplit
kclip     Control   "clip", 10
gkclip    =         kclip
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
alL       butterlp  aL, gksplit
alR       butterlp  aR, gksplit
ahL       =         aL-alL
ahR       =         aR-alR
          if        gkwhere == 0 then
awL       Shape     aL
awR       Shape     aR
          elseif    gkwhere == 1 then
as1       Shape     alL
as2       Shape     alR
awL       =         as1+ahL
awR       =         as2+ahR
          else
as1       Shape     ahL
as2       Shape     ahR
awL       =         as1+alL
awR       =         as2+alR
          endif
kc        =         1+gkclip*4
awL       =         tanh(awL*kc)/(kc^.7)
awR       =         tanh(awR*kc)/(kc^.7)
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
