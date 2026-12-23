<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; noise-6.csd: Two noises and space
; Step 6 of 6: Build a noise synthesizer. Classic style.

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
          chnset    0, "ftype"
          chnset    25, "cc_ftype"
          chnset    1, "follow"
          chnset    26, "cc_follow"
          chnset    0.5, "sweep"
          chnset    27, "cc_sweep"
          chnset    0.537, "stime"
          chnset    28, "cc_stime"
          chnset    0, "ring"
          chnset    14, "cc_ring"
          chnset    0.286, "rfreq"
          chnset    15, "cc_rfreq"
          chnset    0.3, "gust"
          chnset    16, "cc_gust"
          chnset    0.41, "grate"
          chnset    17, "cc_grate"
          chnset    0.361, "att"
          chnset    18, "cc_att"
          chnset    0.653, "dec"
          chnset    19, "cc_dec"
          chnset    0.8, "sus"
          chnset    70, "cc_sus"
          chnset    0.564, "rel"
          chnset    71, "cc_rel"
          chnset    0.3, "cho"
          chnset    72, "cc_cho"
          chnset    0.15, "del"
          chnset    73, "cc_del"
          chnset    0.368, "dtime"
          chnset    74, "cc_dtime"
          chnset    0.25, "rev"
          chnset    75, "cc_rev"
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
iftype    chnget    "ftype"
gkftype   init      int(iftype*3+.5)
ifollow   chnget    "follow"
gkfollow  init      int(ifollow*1+.5)
isweep    chnget    "sweep"
gksweep   init      -4+isweep*8
istime    chnget    "stime"
gkstime   init      0.02*400^istime
iring     chnget    "ring"
gkring    init      iring
irfreq    chnget    "rfreq"
gkrfreq   init      0.1+irfreq*4.9
igust     chnget    "gust"
gkgust    init      igust
igrate    chnget    "grate"
gkgrate   init      0.05*160^igrate
iatt      chnget    "att"
gkatt     init      0.001*4000^iatt
idec      chnget    "dec"
gkdec     init      0.02*400^idec
isus      chnget    "sus"
gksus     init      isus
irel      chnget    "rel"
gkrel     init      0.02*300^irel
icho      chnget    "cho"
gkcho     init      icho
idel      chnget    "del"
gkdel     init      idel
idtime    chnget    "dtime"
gkdtime   init      30+idtime*870
irev      chnget    "rev"
gkrev     init      irev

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

; THE FILTERS FOR THE NOISE
          opcode    Band, a, ak
ain, kfc xin
kfc       limit     kfc, 30, 16000
kbw       =         kfc*gkwidth
klev      =         sqrt(1+.8/gkwidth)*4
          if        gkftype == 0 then
aout      butterbp  ain, kfc, kbw
aout      butterbp  aout, kfc, kbw
aout      =         aout*klev
          elseif    gkftype == 1 then ; A SECOND BAND, ONE FIFTH ABOVE
a1        butterbp  ain, kfc, kbw
a2        butterbp  ain, kfc*1.5, kbw*1.5
aout      =         (a1+a2)*klev*.7
          elseif    gkftype == 2 then
aout      moogladder ain, kfc, .3
aout      =         aout*2
          else
aout      butterhp  ain, kfc
          endif
          xout      aout
          endop

; THE LAST STEP AS ONE OPCODE: CALL IT TWICE AND GET TWO DIFFERENT NOISES
          opcode    Storm, a, k
kcps      xin
anoise    Noise
kgst      randi     1, gkgrate, 2
ksw       expsegr   1, i(gkstime), .001, .1, .001
kfc       =         (gkfollow == 1 ? kcps : 1000)*powoftwo(ksw*gksweep+kgst*gkgust*.5)
aflt      Band      anoise, kfc
amod      poscil    1, kfc*gkrfreq
aflt      =         aflt*(1-gkring)+aflt*amod*gkring*1.4
aout      =         aflt*(1-gkgust*.6*(1-kgst)*.5)
          xout      aout
          endop

; CHORUS, STEREO DELAY AND REVERB FOR THE WHOLE INSTRUMENT
          opcode    Space, aa, aakkkk
aL, aR, kcho, kdel, kms, krev xin
alfo      poscil    2.5, .4
alfo2     poscil    2.5, .53
ac1       vdelay3   aL, 14+alfo, 50
ac2       vdelay3   aR, 17+alfo2, 50
aL        =         aL+ac2*kcho       ; THE CHORUS CROSSES THE SIDES
aR        =         aR+ac1*kcho
adL       init      0
adR       init      0
ams       interp    kms
abL       delayr    1.1
atL       deltap3   ams/1000
          delayw    aL+adR*.45
abR       delayr    1.1
atR       deltap3   ams/1000
          delayw    aR+adL*.45
adL       tone      atL, 4500
adR       tone      atR, 4500
aL        =         aL+adL*kdel
aR        =         aR+adR*kdel
arL, arR  reverbsc  aL, aR, .85, 8000
aL        =         aL+arL*krev
aR        =         aR+arR*krev
          xout      aL, aR
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .5
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
aL        Storm     kcps
aR        Storm     kcps*1.003
kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
gaL       =         gaL+aL*kenv*iamp
gaR       =         gaR+aR*kenv*iamp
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
kftype    Control   "ftype", 7
gkftype   =         int(kftype*3+.5)
kfollow   Control   "follow", 8
gkfollow  =         int(kfollow*1+.5)
ksweep    Control   "sweep", 9
gksweep   =         -4+ksweep*8
kstime    Control   "stime", 10
gkstime   =         0.02*400^kstime
kring     Control   "ring", 11
gkring    =         kring
krfreq    Control   "rfreq", 12
gkrfreq   =         0.1+krfreq*4.9
kgust     Control   "gust", 13
gkgust    =         kgust
kgrate    Control   "grate", 14
gkgrate   =         0.05*160^kgrate
katt      Control   "att", 15
gkatt     =         0.001*4000^katt
kdec      Control   "dec", 16
gkdec     =         0.02*400^kdec
ksus      Control   "sus", 17
gksus     =         ksus
krel      Control   "rel", 18
gkrel     =         0.02*300^krel
kcho      Control   "cho", 19
gkcho     =         kcho
kdel      Control   "del", 20
gkdel     =         kdel
kdtime    Control   "dtime", 21
gkdtime   =         30+kdtime*870
krev      Control   "rev", 22
gkrev     =         krev
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
aL, aR    Space     aL, aR, gkcho, gkdel, gkdtime, gkrev
          outs      tanh(aL), tanh(aR) ; TANH KEEPS A FULL CHORD FROM CLIPPING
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
