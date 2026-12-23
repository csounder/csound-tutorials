<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; waveshaping-2.csd: Choose the curve
; Step 2 of 5: Build a waveshaping synthesizer. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "curve"
          chnset    21, "cc_curve"
          chnset    0.304, "drive"
          chnset    22, "cc_drive"
          chnset    0.1, "bias"
          chnset    23, "cc_bias"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
icurve    chnget    "curve"
gkcurve   init      int(icurve*4+.5)
idrive    chnget    "drive"
gkdrive   init      0.5+idrive*11.5
ibias     chnget    "bias"
gkbias    init      ibias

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

; FIVE CURVES
          opcode    Shape, a, ai
ain, icurve xin
          if        icurve == 0 then
aout      =         tanh(ain)         ; SOFT
          elseif    icurve == 1 then
aout      =         sin(ain*1.5708)   ; FOLD: WHAT IS TOO LOUD COMES BACK DOWN
          elseif    icurve == 2 then
aout      limit     ain, -1, 1        ; HARD: CUT OFF AT THE EDGE
          elseif    icurve == 3 then
aout      =         tanh(abs(ain))*2-1 ; RECTIFY: ONE OCTAVE HIGHER
          else
aout      =         tanh(int(ain*4)/4) ; STAIRCASE: ONLY A FEW LEVELS
          endif
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .3
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
asin      poscil    gkdrive, kcps
ashp      Shape     asin+gkbias*2, i(gkcurve)
ashp      dcblock2  ashp              ; THE BIAS LEAVES AN OFFSET: TAKE IT AWAY
kenv      madsr     .01, .1, .8, .3
gaL       =         gaL+ashp*kenv*iamp
gaR       =         gaR+ashp*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kcurve    Control   "curve", 3
gkcurve   =         int(kcurve*4+.5)
kdrive    Control   "drive", 4
gkdrive   =         0.5+kdrive*11.5
kbias     Control   "bias", 5
gkbias    =         kbias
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
