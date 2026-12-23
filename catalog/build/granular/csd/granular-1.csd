<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; granular-1.csd: One grain after another
; Step 1 of 5: Build a granular synthesizer. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.661, "dens"
          chnset    24, "cc_dens"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
idens     chnget    "dens"
gkdens    init      2*60^idens

; THE FUNCTION TABLES
gisam     ftgen     1, 0, 4, -2, 2, 3, 4, 5 ; THE NUMBERS OF THE SAMPLES
gisan     ftgen     2, 0, 0, 1, "santur1.aiff", 0, 0, 0
gispe     ftgen     3, 0, 0, 1, "speech1.aiff", 0, 0, 0
giper     ftgen     4, 0, 0, 1, "perotin.aif", 0, 0, 0
giflu     ftgen     5, 0, 0, 1, "stoneflute.aif", 0, 0, 0
giwin     ftgen     6, 0, 4, -2, 7, 8, 9, 10 ; THE NUMBERS OF THE SHAPES
gibell    ftgen     7, 0, 1024, 20, 6, 1 ; BELL
gisoft    ftgen     8, 0, 1024, 20, 2, 1 ; SOFT
gifall    ftgen     9, 0, 1024, 7, 0, 20, 1, 1004, 0 ; FALLING
girise    ftgen     10, 0, 1024, 7, 0, 1004, 1, 20, 0 ; RISING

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

; ONE GRAIN IS ONE VERY SHORT NOTE
          instr     10
ifn       =         p4
ipos      =         p5
irat      =         p6
ipan      =         p7
iwin      =         p8
ilen      =         ftlen(ifn)
awin      poscil    p9, 1/p3, iwin    ; THE SHAPE OF THE GRAIN
aread     line      ipos*ftsr(ifn), 1, (ipos+irat)*ftsr(ifn)
agr       table3    aread, ifn, 0, 0, 1
gaL       =         gaL+agr*awin*sqrt(1-ipan)
gaR       =         gaR+agr*awin*sqrt(ipan)
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .5
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
krat      =         kcps/261.6
ktick     metro     gkdens
kenv      madsr     .05, .1, 1, .3
          schedkwhen ktick, 0, 0, 10, 0, .1, 2, .5, krat, .5, 7, kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kdens     Control   "dens", 6
gkdens    =         2*60^kdens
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
