<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; noise-3.csd: Give it a pitch
; Step 3 of 6: Build a noise synthesizer. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "kind"
          chnset    21, "cc_kind"
          chnset    0.593, "dens"
          chnset    22, "cc_dens"
          chnset    0.647, "nrate"
          chnset    23, "cc_nrate"
          chnset    0.515, "width"
          chnset    24, "cc_width"
          chnset    1, "follow"
          chnset    26, "cc_follow"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
ikind     chnget    "kind"
gkkind    init      int(ikind*4+.5)
idens     chnget    "dens"
gkdens    init      5*1000^idens
inrate    chnget    "nrate"
gknrate   init      100*300^inrate
iwidth    chnget    "width"
gkwidth   init      0.002*2000^iwidth
ifollow   chnget    "follow"
gkfollow  init      int(ifollow*1+.5)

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

; FIVE KINDS OF NOISE
          opcode    Noise, a, 0
          if        gkkind == 0 then
aout      rand      .6, 2, 1          ; WHITE
          elseif    gkkind == 1 then
aout      pinker                      ; PINK: EACH OCTAVE HAS THE SAME ENERGY
aout      =         aout*1.5
          elseif    gkkind == 2 then
awh       rand      1, 2, 1
aout      tone      awh, 60           ; BROWN: A LOW RUMBLE
aout      =         aout*12
          elseif    gkkind == 3 then
aout      dust2     1, gkdens         ; CRACKLE: SINGLE CLICKS AT RANDOM TIMES
aout      =         aout*1.5
          else
aout      randh     .6, gknrate, 2, 1 ; DIGITAL: EACH NUMBER STAYS FOR A WHILE
          endif
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .5
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
anoise    Noise
kfc       =         (gkfollow == 1 ? kcps : 1000)
kq        =         1/gkwidth         ; THE WIDTH IS A PART OF THE CENTER
aflt      butterbp  anoise, kfc, kfc*gkwidth
aflt      butterbp  aflt, kfc, kfc*gkwidth
aflt      =         aflt*sqrt(1+kq*.8)*4 ; A NARROW BAND IS SOFT: MAKE IT LOUDER
kenv      madsr     .01, .2, .8, .3
gaL       =         gaL+aflt*kenv*iamp
gaR       =         gaR+aflt*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kkind     Control   "kind", 3
gkkind    =         int(kkind*4+.5)
kdens     Control   "dens", 4
gkdens    =         5*1000^kdens
knrate    Control   "nrate", 5
gknrate   =         100*300^knrate
kwidth    Control   "width", 6
gkwidth   =         0.002*2000^kwidth
kfollow   Control   "follow", 8
gkfollow  =         int(kfollow*1+.5)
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
