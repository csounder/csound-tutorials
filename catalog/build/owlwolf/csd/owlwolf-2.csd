<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; owlwolf-2.csd: The rhythm
; Step 2 of 4: Build an owl and a wolf. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.25, "breath"
          chnset    22, "cc_breath"
          chnset    0.5, "dark"
          chnset    23, "cc_dark"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
ibreath   chnget    "breath"
gkbreath  init      ibreath
idark     chnget    "dark"
gkdark    init      idark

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

; ONE HOOT. P4 LEVEL, P5 PITCH, P6 PLACE
          instr     10
kmove     linseg    .94, .06, 1.02, p3-.06, .95
aenv      linseg    0, .05, 1, p3-.15, .8, .1, 0
a1        poscil    1, p5*kmove
a2        poscil    .12*(1.2-gkdark), p5*kmove*2
a3        poscil    .1*(1.2-gkdark), p5*kmove*3
anoi      pinker
abr       reson     anoi, p5*kmove, 60, 1
aout      =         (a1+a2+a3)*.6+abr*gkbreath*1.4
aout      =         aout*aenv*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .5
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
iow       =         350*icps/261.626
          event_i   "i", 10, 0, .18, iamp*.7, iow, .5
          event_i   "i", 10, .25, .16, iamp*.7, iow, .5
          event_i   "i", 10, .7, .5, iamp, iow, .5
          event_i   "i", 10, 1.55, .38, iamp*.85, iow*.99, .5
          event_i   "i", 10, 2.2, .38, iamp*.8, iow*.99, .5
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kbreath   Control   "breath", 4
gkbreath  =         kbreath
kdark     Control   "dark", 5
gkdark    =         kdark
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
