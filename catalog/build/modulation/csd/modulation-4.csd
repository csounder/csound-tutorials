<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; modulation-4.csd: Phaser
; Step 4 of 4: Build a chorus, flanger and phaser. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "src"
          chnset    21, "cc_src"
          chnset    0.6, "mix"
          chnset    22, "cc_mix"
          chnset    0, "kind"
          chnset    23, "cc_kind"
          chnset    0.504, "rate"
          chnset    24, "cc_rate"
          chnset    0.5, "depth"
          chnset    25, "cc_depth"
          chnset    1, "wide"
          chnset    26, "cc_wide"
          chnset    0.816, "fb"
          chnset    27, "cc_fb"
          chnset    0.667, "stages"
          chnset    28, "cc_stages"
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
ikind     chnget    "kind"
gkkind    init      int(ikind*2+.5)
irate     chnget    "rate"
gkrate    init      0.03*266.667^irate
idepth    chnget    "depth"
gkdepth   init      idepth
iwide     chnget    "wide"
gkwide    init      iwide
ifb       chnget    "fb"
gkfb      init      -0.95+ifb*1.9
istages   chnget    "stages"
gkstages  init      int(istages*3+.5)

; THE FUNCTION TABLES
gisrc     ftgen     1, 0, 4, -2, 0, 2, 3, 4 ; THE NUMBERS OF THE RECORDINGS
gidru     ftgen     2, 0, 0, 1, "drumloop.aif", 0, 0, 0
gigui     ftgen     3, 0, 0, 1, "guitar.aif", 0, 0, 0
gispe     ftgen     4, 0, 0, 1, "speech1.aiff", 0, 0, 0
gigan     ftgen     5, 0, 4, -2, 1, 1.1, 1.3, 2.4 ; THEIR LEVELS
gistg     ftgen     6, 0, 4, -2, 4, 6, 8, 12 ; NUMBER OF STAGES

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

; A FLANGER: A DELAY OF LESS THAN 10 MS, WITH FEEDBACK
          opcode    Flanger, a, ak
ain, kph xin
aph       phasor    gkrate, i(kph)
alfo      =         .5-.5*cos(aph*6.28318)
adel      =         .0003+alfo*gkdepth*.009
aout      flanger   ain, adel, gkfb, .02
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
kkind     Control   "kind", 5
gkkind    =         int(kkind*2+.5)
krate     Control   "rate", 6
gkrate    =         0.03*266.667^krate
kdepth    Control   "depth", 7
gkdepth   =         kdepth
kwide     Control   "wide", 8
gkwide    =         kwide
kfb       Control   "fb", 9
gkfb      =         -0.95+kfb*1.9
kstages   Control   "stages", 10
gkstages  =         int(kstages*3+.5)
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
ain       =         (aL+aR)*.5
          if        gkkind == 0 then
abuf      delayr    .06
al1       poscil    gkdepth*3, gkrate
al2       poscil    gkdepth*3, gkrate*1.13, -1, .33
al3       poscil    gkdepth*3, gkrate*.89, -1, .66
at1       deltap3   (14+al1)/1000
at2       deltap3   (19+al2)/1000
at3       deltap3   (24+al3)/1000
          delayw    ain
awL       =         at1+at2*.7+at3*(1-gkwide)*.7
awR       =         at3+at2*.7+at1*(1-gkwide)*.7
          elseif    gkkind == 1 then
awL       Flanger   ain, 0
awR       Flanger   ain, .25
awR       =         awL*(1-gkwide)+awR*gkwide
          else
klf       poscil    gkdepth*2, gkrate
klf2      poscil    gkdepth*2, gkrate, -1, .25*i(gkwide)
          if        changed2(gkstages, gkwide) == 1 then
          reinit    Again
          endif
Again:
iord      table     i(gkstages), 6
awL       phaser1   ain, 700*powoftwo(klf), iord, gkfb*.9
awR       phaser1   ain, 700*powoftwo(klf2), iord, gkfb*.9
          rireturn
          endif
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
