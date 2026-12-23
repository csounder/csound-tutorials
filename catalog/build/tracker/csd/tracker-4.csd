<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; tracker-4.csd: Side by side
; Step 4 of 4: Build a pitch tracker. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    1, "src"
          chnset    21, "cc_src"
          chnset    0.6, "mix"
          chnset    22, "cc_mix"
          chnset    0.333, "inst"
          chnset    23, "cc_inst"
          chnset    0.5, "oct"
          chnset    24, "cc_oct"
          chnset    0.525, "gli"
          chnset    25, "cc_gli"
          chnset    0, "grid"
          chnset    26, "cc_grid"
          chnset    0.458, "sens"
          chnset    27, "cc_sens"
          chnset    0.5, "bri"
          chnset    28, "cc_bri"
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
iinst     chnget    "inst"
gkinst    init      int(iinst*3+.5)
ioct      chnget    "oct"
gkoct     init      int(ioct*4+.5)
igli      chnget    "gli"
gkgli     init      1*300^igli
igrid     chnget    "grid"
gkgrid    init      int(igrid*3+.5)
isens     chnget    "sens"
gksens    init      0.002*50^isens
ibri      chnget    "bri"
gkbri     init      ibri

; THE FUNCTION TABLES
gisrc     ftgen     1, 0, 4, -2, 0, 2, 3, 4 ; THE NUMBERS OF THE RECORDINGS
gidru     ftgen     2, 0, 0, 1, "drumloop.aif", 0, 0, 0
gigui     ftgen     3, 0, 0, 1, "guitar.aif", 0, 0, 0
gispe     ftgen     4, 0, 0, 1, "speech1.aiff", 0, 0, 0
gigan     ftgen     5, 0, 4, -2, 1, 1.1, 1.3, 2.4 ; THEIR LEVELS
giscl     ftgen     20, 0, 64, -2, \
          1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, \
          1, 0, 1, 1, 0, 1, 0, 1, 1, 0, 1, 0, 0, 0, 0, 0, \
          1, 0, 0, 1, 0, 1, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0 ; SEMITONES, MINOR, PENTATONIC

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

; HOW HIGH IS IT? A PITCH THAT YOU CAN TRUST
          opcode    Pitch, kk, a
ain       xin
alow      butterlp  ain, 1200
kraw, kdb ptrack    alow, 512
kloud     rms       ain, 20
kgood     init      180
          if        kraw > 60 && kraw < 1000 && kloud > .008 then
kgood     =         kraw              ; ONLY WHEN IT IS LOUD ENOUGH AND MAKES SENSE
          endif
kpit      mediank   kgood, 9, 17      ; THE MIDDLE OF THE LAST VALUES: ERRORS DISAPPEAR
          xout      kpit, kloud
          endop

; MOVES A PITCH TO THE NEAREST NOTE OF A SCALE
          opcode    Snap, k, kkk
kfrq, kgrid, kkey xin
knote     =         69+12*log2(limit(kfrq, 20, 9999)/440)
kbest     =         knote
          if        kgrid > 0 then
kdist     =         99
ki        =         -3
          while     ki <= 3 do
ktry      =         int(knote+.5)+ki
kin       table     ((ktry-kkey+1200)%12)+(kgrid-1)*16, 20 ; IS THIS NOTE IN THE SCALE?
          if        kin > 0 && abs(ktry-knote) < kdist then
kdist     =         abs(ktry-knote)
kbest     =         ktry
          endif
ki        =         ki+1
          od
          endif
          xout      kbest
          endop

; FOUR SYNTHESIZERS THAT FOLLOW
          opcode    Follow, a, kkk
kfrq, klev, ktrig xin
          if        gkinst == 0 then
aout      poscil    klev, kfrq
          elseif    gkinst == 1 then
aosc      vco2      klev, kfrq
aout      moogladder aosc, 300+gkbri*6000*limit(klev*3, 0, 1), .3
          elseif    gkinst == 2 then  ; A STRING THAT YOUR VOICE KEEPS PLUCKING
anoise    rand      klev, 2
aout      streson   anoise*.12, kfrq, .9+gkbri*.09
          else
acar      poscil    klev, kfrq
amod      poscil    kfrq*3.5*(gkbri*3+.2)*klev, kfrq*3.5
aout      poscil    klev, kfrq+amod
          endif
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
kinst     Control   "inst", 5
gkinst    =         int(kinst*3+.5)
koct      Control   "oct", 6
gkoct     =         int(koct*4+.5)
kgli      Control   "gli", 7
gkgli     =         1*300^kgli
kgrid     Control   "grid", 8
gkgrid    =         int(kgrid*3+.5)
ksens     Control   "sens", 9
gksens    =         0.002*50^ksens
kbri      Control   "bri", 10
gkbri     =         kbri
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
ain       =         (aL+aR)*.5
kpit, kloud Pitch   ain
knote     Snap      kpit, gkgrid, 0
kfrq      =         cpsmidinn(knote+12*(gkoct-2))
kfrq      portk     kfrq, gkgli/1000, 200
kopen     portk     (kloud > gksens ? 1 : 0), .02
awL       Follow    kfrq*1.004, kloud*2.5*kopen, 0
awR       Follow    kfrq*.996, kloud*2.5*kopen, 0
adL       delay     awL, .24
adR       delay     awR, .36
awL       =         awL+adR*.35
awR       =         awR+adL*.35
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
