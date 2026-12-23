<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; vector-1.csd: Walk between two waves
; Step 1 of 5: Build a vector synthesizer. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.5, "x"
          chnset    21, "cc_x"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
ix        chnget    "x"
gkx       init      ix

; THE FUNCTION TABLES
; EIGHT WAVES
giw1      ftgen     1, 0, 8192, 10, 1 ; SINE
giw2      ftgen     2, 0, 8192, 10, 1, .5, .333, .25, .2, .167, .143, .125, .111, .1, .09, .083 ; SAWTOOTH
giw3      ftgen     3, 0, 8192, 10, 1, 0, .333, 0, .2, 0, .143, 0, .111, 0, .09 ; SQUARE
giw4      ftgen     4, 0, 8192, 10, 1, .8, 0, .6, 0, 0, 0, .5 ; ORGAN
giw5      ftgen     5, 0, 8192, 10, .3, .5, 1, .6, .2, .1, .1, .3, .4, .2 ; VOICE
giw6      ftgen     6, 0, 8192, 10, 1, 0, 0, .4, 0, 0, .3, 0, 0, 0, 0, .3, 0, 0, 0, .15 ; GLASS
giw7      ftgen     7, 0, 8192, 10, .6, .1, .2, .1, .5, .1, .1, .6, .1, .1, .5, .1, .1, .3 ; DIGITAL
giw8      ftgen     8, 0, 8192, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1 ; PULSE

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
iamp      ampmidi   .25
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
aA        poscil    1, kcps, 1
aB        poscil    1, kcps, 2
kx        port      gkx, .02
amix      =         aA*sqrt(1-kx)+aB*sqrt(kx)
kenv      madsr     .02, .1, .9, .3
gaL       =         gaL+amix*kenv*iamp
gaR       =         gaR+amix*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kx        Control   "x", 3
gkx       =         kx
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
