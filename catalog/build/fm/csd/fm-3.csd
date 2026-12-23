<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; fm-3.csd: The index gets an envelope
; Step 3 of 6: Build an FM synthesizer. Classic style.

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
iatt      chnget    "att"
gkatt     init      0.002*1000^iatt
idec      chnget    "dec"
gkdec     init      0.05*200^idec
isus      chnget    "sus"
gksus     init      isus
irel      chnget    "rel"
gkrel     init      0.02*200^irel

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
iamp      ampmidi   .3
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ivel      =         iamp/.3
kmod      =         kcps*(gkratio+gkfine)
kidx      madsr     .002, i(gkmd), i(gkms), .3 ; THE ENVELOPE OF THE SPECTRUM
kidx      =         kidx*gkindex*(1-gktouch*(1-ivel)) ; A SOFT TOUCH IS A PURE ONE
amod      poscil    kidx*kmod, kmod
acar      poscil    iamp, kcps+amod
kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
gaL       =         gaL+acar*kenv
gaR       =         gaR+acar*kenv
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
