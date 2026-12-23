<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; reverb-5.csd: Before and around the room
; Step 5 of 5: Build a reverb. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.333, "src"
          chnset    21, "cc_src"
          chnset    0.6, "mix"
          chnset    22, "cc_mix"
          chnset    0.533, "time"
          chnset    23, "cc_time"
          chnset    0.375, "size"
          chnset    24, "cc_size"
          chnset    0.4, "damp"
          chnset    25, "cc_damp"
          chnset    0.1, "pre"
          chnset    26, "cc_pre"
          chnset    0.3, "mod"
          chnset    27, "cc_mod"
          chnset    0.3, "low"
          chnset    28, "cc_low"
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
gktime    init      0.2*75^itime
isize     chnget    "size"
gksize    init      0.4+isize*1.6
idamp     chnget    "damp"
gkdamp    init      idamp
ipre      chnget    "pre"
gkpre     init      ipre*150
imod      chnget    "mod"
gkmod     init      imod
ilow      chnget    "low"
gklow     init      ilow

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

; ONE LINE: A DELAY, A LOSS, AND A SOFT WALL
          opcode    Line, a, akkk
ain, kdel, kg, kdamp xin
          setksmps  1
alast     init      0
abuf      delayr    .2
atap      deltap3   kdel
          delayw    ain
alast     =         atap*(1-kdamp)+alast*kdamp
aout      =         alast*kg
          xout      aout
          endop

; EIGHT DELAY LINES THAT ALL FEED ONE ANOTHER
          opcode    Room, aa, a
ain       xin
          setksmps  1
arow1       init      0
arow2       init      0
arow3       init      0
arow4       init      0
arow5       init      0
arow6       init      0
arow7       init      0
arow8       init      0
asum      =         (arow1+arow2+arow3+arow4+arow5+arow6+arow7+arow8)*.25 ; THE MATRIX: EACH LINE GETS THE SUM, MINUS ITSELF
kmod      poscil    gkmod*.0004, .6
kmo2      poscil    gkmod*.0004, .47, -1, .5
kg        =         .001^(.05*gksize/gktime)
kd        =         gkdamp*.75
arow1       Line      ain+asum-arow1, .0353*gksize+kmod, kg, kd
arow2       Line      ain+asum-arow2, .0367*gksize, kg, kd
arow3       Line      ain+asum-arow3, .0401*gksize+kmo2, kg, kd
arow4       Line      ain+asum-arow4, .0433*gksize, kg, kd
arow5       Line      ain+asum-arow5, .0479*gksize-kmod, kg, kd
arow6       Line      ain+asum-arow6, .0547*gksize, kg, kd
arow7       Line      ain+asum-arow7, .0601*gksize-kmo2, kg, kd
arow8       Line      ain+asum-arow8, .0673*gksize, kg, kd
aoL       =         arow1+arow3-arow5+arow7
aoR       =         arow2-arow4+arow6+arow8
          xout      aoL, aoR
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
gktime    =         0.2*75^ktime
ksize     Control   "size", 6
gksize    =         0.4+ksize*1.6
kdamp     Control   "damp", 7
gkdamp    =         kdamp
kpre      Control   "pre", 8
gkpre     =         kpre*150
kmod      Control   "mod", 9
gkmod     =         kmod
klow      Control   "low", 10
gklow     =         klow
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
ain       =         (aL+aR)*.18
ain       vdelay3   ain, gkpre, 200
ain       atone     ain, 20+gklow*500
awL, awR  Room      ain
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
