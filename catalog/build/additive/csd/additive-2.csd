<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; additive-2.csd: A stack of harmonics
; Step 2 of 6: Build an additive synthesizer. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.652, "num"
          chnset    21, "cc_num"
          chnset    0.4, "slope"
          chnset    22, "cc_slope"
          chnset    1, "even"
          chnset    23, "cc_even"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
inum      chnget    "num"
gknum     init      1+inum*23
islope    chnget    "slope"
gkslope   init      islope*3
ieven     chnget    "even"
gkeven    init      ieven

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

; ONE PARTIAL, WHICH CALLS THE NEXT ONE UNTIL ALL ARE PLAYING
          opcode    Partials, a, kii
kcps, inum, imax xin
kamp      =         inum^(-gkslope)   ; THE HIGHER, THE SOFTER
kamp      =         (int(inum) % 2 == 0 ? kamp*gkeven : kamp) ; EVEN HARMONICS HAVE THEIR OWN LEVEL
kfrq      =         kcps*inum
kamp      =         (kfrq > 17000 ? 0 : kamp) ; NOTHING ABOVE THE RANGE
asig      poscil    kamp, kfrq
anext     init      0
          if        inum < imax then
anext     Partials  kcps, inum+1, imax
          endif
asum      =         asig+anext
          xout      asum
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .25
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
asig      Partials  kcps, 1, int(i(gknum))
kenv      madsr     .01, .1, .8, .4
gaL       =         gaL+asig*kenv*iamp*.6
gaR       =         gaR+asig*kenv*iamp*.6
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
knum      Control   "num", 3
gknum     =         1+knum*23
kslope    Control   "slope", 4
gkslope   =         kslope*3
keven     Control   "even", 5
gkeven    =         keven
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
