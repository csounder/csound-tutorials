<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; electricity-1.csd: The hum
; Step 1 of 4: Build electricity: hum, sizzle and a Tesla coil. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.6, "volts"
          chnset    22, "cc_volts"
          chnset    1, "mains"
          chnset    23, "cc_mains"
          chnset    0.5, "buzz"
          chnset    24, "cc_buzz"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
ivolts    chnget    "volts"
gkvolts   init      ivolts
imains    chnget    "mains"
gkmains   init      int(imains*1+.5)
ibuzz     chnget    "buzz"
gkbuzz    init      ibuzz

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

; A TRANSFORMER
          opcode    Hum, a, 0
kfr       =         (gkmains == 0 ? 50 : 60)
a1        poscil    .35, kfr*2        ; THE IRON IS PULLED TWICE IN EVERY PERIOD
a2        poscil    .16, kfr*4
a3        poscil    .1*gkbuzz, kfr*6
ab        vco2      .3*gkbuzz*gkvolts, kfr*2, 2, .06
ab        butterbp  ab, 1400, 1800
aout      =         (a1+a2+a3)*(.4+gkvolts*.6)+ab*1.4
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .6
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
aout      Hum
kenv      madsr     .02, .1, 1, .05
gaL       =         gaL+aout*kenv*iamp
gaR       =         gaR+aout*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kvolts    Control   "volts", 4
gkvolts   =         kvolts
kmains    Control   "mains", 5
gkmains   =         int(kmains*1+.5)
kbuzz     Control   "buzz", 6
gkbuzz    =         kbuzz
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
