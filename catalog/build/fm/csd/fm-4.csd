<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; fm-4.csd: Feedback
; Step 4 of 6: Build an FM synthesizer. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.037, "ratio"
          chnset    21, "cc_ratio"
          chnset    0.5, "fine"
          chnset    22, "cc_fine"
          chnset    0.333, "index"
          chnset    23, "cc_index"
          chnset    0.683, "md"
          chnset    24, "cc_md"
          chnset    0.2, "ms"
          chnset    25, "cc_ms"
          chnset    0.7, "touch"
          chnset    26, "cc_touch"
          chnset    0, "fb"
          chnset    27, "cc_fb"
          chnset    0.1, "att"
          chnset    18, "cc_att"
          chnset    0.827, "dec"
          chnset    19, "cc_dec"
          chnset    0.3, "sus"
          chnset    70, "cc_sus"
          chnset    0.565, "rel"
          chnset    71, "cc_rel"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
iratio    chnget    "ratio"
gkratio   init      0.5+iratio*13.5
ifine     chnget    "fine"
gkfine    init      -0.05+ifine*0.1
iindex    chnget    "index"
gkindex   init      iindex*12
imd       chnget    "md"
gkmd      init      0.02*400^imd
ims       chnget    "ms"
gkms      init      ims
itouch    chnget    "touch"
gktouch   init      itouch
ifb       chnget    "fb"
gkfb      init      ifb
iatt      chnget    "att"
gkatt     init      0.002*1000^iatt
idec      chnget    "dec"
gkdec     init      0.05*200^idec
isus      chnget    "sus"
gksus     init      isus
irel      chnget    "rel"
gkrel     init      0.02*200^irel

; THE FUNCTION TABLES
gisine    ftgen     1, 0, 16384, 10, 1  ; SINE
giratio   ftgen     2, 0, 8, -2, 1, 2, 3, 4, 5, 7, 9, 14 ; THE RATIOS OF OPERATORS 3 AND 4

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

; ONE OPERATOR: A SINE WHOSE PHASE IS MOVED BY ANOTHER SOUND, AND BY ITSELF
          opcode    Oper, a, kak
kcps, apm, kfb xin
          setksmps  1
aprev     init      0
aprev2    init      0
aphs      phasor    kcps
aout      tablei    aphs+(apm+(aprev+aprev2)*.5*kfb)/6.28319, 1, 1, 0, 1
aprev2    =         aprev             ; THE FEEDBACK USES THE MEAN OF THE LAST TWO SAMPLES
aprev     =         aout
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .3
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ivel      =         iamp/.3
kmod      =         kcps*(gkratio+gkfine)
kidx      madsr     .002, i(gkmd), i(gkms), .3
kidx      =         kidx*gkindex*(1-gktouch*(1-ivel))
anone     =         0
amod      Oper      kmod, anone, gkfb*1.5
acar      Oper      kcps, amod*kidx, 0
kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
gaL       =         gaL+acar*kenv*iamp
gaR       =         gaR+acar*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kratio    Control   "ratio", 3
gkratio   =         0.5+kratio*13.5
kfine     Control   "fine", 4
gkfine    =         -0.05+kfine*0.1
kindex    Control   "index", 5
gkindex   =         kindex*12
kmd       Control   "md", 6
gkmd      =         0.02*400^kmd
kms       Control   "ms", 7
gkms      =         kms
ktouch    Control   "touch", 8
gktouch   =         ktouch
kfb       Control   "fb", 9
gkfb      =         kfb
katt      Control   "att", 15
gkatt     =         0.002*1000^katt
kdec      Control   "dec", 16
gkdec     =         0.05*200^kdec
ksus      Control   "sus", 17
gksus     =         ksus
krel      Control   "rel", 18
gkrel     =         0.02*200^krel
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
