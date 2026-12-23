<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; ghosts-4.csd: The house
; Step 4 of 4: Build a ghost. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.417, "wail"
          chnset    21, "cc_wail"
          chnset    0.508, "wander"
          chnset    22, "cc_wander"
          chnset    0.5, "breath"
          chnset    23, "cc_breath"
          chnset    0.3, "word"
          chnset    24, "cc_word"
          chnset    0.4, "cold"
          chnset    25, "cc_cold"
          chnset    0.3, "back"
          chnset    26, "cc_back"
          chnset    0.7, "float"
          chnset    27, "cc_float"
          chnset    0.684, "att"
          chnset    28, "cc_att"
          chnset    0.776, "rel"
          chnset    14, "cc_rel"
          chnset    0.6, "room"
          chnset    15, "cc_room"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
iwail     chnget    "wail"
gkwail    init      iwail*12
iwander   chnget    "wander"
gkwander  init      0.05*60^iwander
ibreath   chnget    "breath"
gkbreath  init      ibreath
iword     chnget    "word"
gkword    init      iword
icold     chnget    "cold"
gkcold    init      icold
iback     chnget    "back"
gkback    init      iback
ifloat    chnget    "float"
gkfloat   init      ifloat
iatt      chnget    "att"
gkatt     init      0.05*80^iatt
irel      chnget    "rel"
gkrel     init      0.1*80^irel
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
gicos     ftgen     1, 0, 16384, 11, 1  ; COSINE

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
iamp      ampmidi   .4
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
kw        jspline   gkwail, gkwander*.4, gkwander*1.5
kvib      poscil    .25, 5.5+kw*.05
kfrq      =         kcps*semitone(kw+kvib)
asrc      gbuzz     1, kfrq, 20, 1, .5, 1
anoi      rand      1, 2
amix      =         asrc*(1-gkbreath)+anoi*gkbreath*.7
km        =         limit(gkword+jspline:k(.3, .1, .6), 0, 1) ; THE MOUTH MOVES TOO: FROM U TO A
a1        reson     amix, 300+450*km, 70, 1
a2        reson     amix, 750+500*km, 90, 1
a3        reson     amix, 2400+300*km, 160, 1
avox      =         (a1+a2*.7+a3*.35)*5
kring     =         7+90*gkcold      ; COLD: THE PARTIALS LOSE THEIR ORDER
aring     poscil    1, kring
avox      =         avox*(1-gkcold*.6)+avox*aring*gkcold*1.2
ablk      phasor    -2.2              ; BACKWARD: SWELLS THAT BREAK OFF
abk       =         avox*ablk*ablk*1.6
avox      =         avox*(1-gkback)+abk*gkback
kx        jspline   gkfloat*.5, .1, .5
aenv      linsegr   0, i(gkatt), 1, 1, 1, i(gkrel), 0
gaL       =         gaL+avox*aenv*sqrt(.5-kx)*1.3*iamp
gaR       =         gaR+avox*aenv*sqrt(.5+kx)*1.3*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kwail     Control   "wail", 3
gkwail    =         kwail*12
kwander   Control   "wander", 4
gkwander  =         0.05*60^kwander
kbreath   Control   "breath", 5
gkbreath  =         kbreath
kword     Control   "word", 6
gkword    =         kword
kcold     Control   "cold", 7
gkcold    =         kcold
kback     Control   "back", 8
gkback    =         kback
kfloat    Control   "float", 9
gkfloat   =         kfloat
katt      Control   "att", 10
gkatt     =         0.05*80^katt
krel      Control   "rel", 11
gkrel     =         0.1*80^krel
kroom     Control   "room", 12
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
arL, arR  reverbsc  aR, aL, .94, 3500 ; THE ECHO COMES FROM THE OTHER SIDE
adL       delay     aL, .35           ; AND THE VOICE COMES LATE
adR       delay     aR, .35
aL        =         adL*(1-gkroom*.6)+arL*gkroom
aR        =         adR*(1-gkroom*.6)+arR*gkroom
          outs      tanh(aL), tanh(aR)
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
