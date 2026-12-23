<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; beasts-1.csd: Folds that slam
; Step 1 of 4: Build a roaring monster. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.487, "growl"
          chnset    22, "cc_growl"
          chnset    0.5, "air"
          chnset    23, "cc_air"
          chnset    0.63, "len"
          chnset    27, "cc_len"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
igrowl    chnget    "growl"
gkgrowl   init      12*7.5^igrowl
iair      chnget    "air"
gkair     init      iair
ilen      chnget    "len"
gklen     init      0.4*15^ilen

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
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ilen      =         i(gklen)
kpush     linseg    0, ilen*.12, 1, ilen*.4, .85, ilen*.48, 0, 1, 0 ; THE LUNGS
kjit      jspline   .25, 3, 15
kgrw      =         gkgrowl*kcps/261.626*(.6+.7*kpush)*(1+kjit)
apls      mpulse    1, 1/kgrw
apls      butterlp  apls, 2500
anoi      rand      1, 2
asrc      =         apls*14*(1-gkair*.6)+anoi*gkair*.35
aout      =         asrc*kpush*.6
gaL       =         gaL+aout*iamp
gaR       =         gaR+aout*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kgrowl    Control   "growl", 4
gkgrowl   =         12*7.5^kgrowl
kair      Control   "air", 5
gkair     =         kair
klen      Control   "len", 9
gklen     =         0.4*15^klen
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
