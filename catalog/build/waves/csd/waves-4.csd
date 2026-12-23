<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; waves-4.csd: The whole beach
; Step 4 of 4: Build the sea. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.517, "period"
          chnset    21, "cc_period"
          chnset    0.6, "high"
          chnset    22, "cc_high"
          chnset    0.4, "deep"
          chnset    23, "cc_deep"
          chnset    0.6, "break"
          chnset    24, "cc_break"
          chnset    0.5, "foam"
          chnset    25, "cc_foam"
          chnset    0.3, "stone"
          chnset    26, "cc_stone"
          chnset    0.4, "irreg"
          chnset    27, "cc_irreg"
          chnset    0.684, "rel"
          chnset    28, "cc_rel"
          chnset    0.15, "dist"
          chnset    14, "cc_dist"
          chnset    0.2, "room"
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
iperiod   chnget    "period"
gkperiod  init      3*6.66667^iperiod
ihigh     chnget    "high"
gkhigh    init      ihigh
ideep     chnget    "deep"
gkdeep    init      ideep
ibreak    chnget    "break"
gkbreak   init      ibreak
ifoam     chnget    "foam"
gkfoam    init      ifoam
istone    chnget    "stone"
gkstone   init      istone
iirreg    chnget    "irreg"
gkirreg   init      iirreg
irel      chnget    "rel"
gkrel     init      0.1*80^irel
idist     chnget    "dist"
gkdist    init      idist
iroom     chnget    "room"
gkroom    init      iroom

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

; ONE BEACH. THE PHASE OF THE WAVE GOES FROM 0 TO 1
          opcode    Beach, a, i
iseed     xin
kvar      randomh   1-gkirreg*.4, 1+gkirreg*.4, 1/gkperiod
kph       phasor    kvar/gkperiod, frac(iseed+.2)
kcome     =         (kph < .35 ? (kph/.35)^2.5 : exp(-(kph-.35)*7)) ; IT GROWS SLOWLY AND FALLS QUICKLY
kbrk      =         (kph > .33 ? exp(-(kph-.33)*13) : 0)
kbrk      portk     kbrk, .04
krun      =         (kph > .36 ? sin(limit((kph-.36)/.5, 0, 1)*3.14159) : 0) ; UP AND BACK
anoi      pinker
awhi      rand      1, 2
aswell    butterlp  anoi, 180+900*kcome
aswell    =         aswell*kcome*2.4
akrach    butterbp  awhi, 700+900*kbrk, 1400 ; THE WAVE FALLS OVER
afoam     butterhp  awhi, 2500+3500*krun
afoam     =         afoam*krun*.35
kback     =         (kph > .55 ? sin(limit((kph-.55)/.42, 0, 1)*3.14159) : 0) ; IT GOES BACK
acl       dust      1, 260*kback+.01
apeb      reson     acl, 2100, 500, 1
apb2      reson     acl, 3400, 700, 1
adeep     tone      anoi, 60
adeep     =         adeep*2.5
aout      =         (aswell+akrach*kbrk*gkbreak*.9+afoam*gkfoam+(apeb+apb2)*kback*gkstone*5+adeep*gkdeep)*1.7
aout      =         aout*(.3+gkhigh)
          xout      aout
          endop

; FAR AWAY MEANS SOFTER, DARKER, AND MORE ECHO THAN SOUND
          opcode    Place, aa, aa
aL, aR    xin
kcf       =         18000*(.06^gkdist)
adL       butterlp  aL, kcf
adR       butterlp  aR, kcf
klev      =         1-gkdist*.75
arL, arR  reverbsc  aL, aR, .7+gkroom*.24, 9000-gkdist*5000
aoL       =         adL*klev+arL*gkroom*(.4+gkdist*.6)
aoR       =         adR*klev+arR*gkroom*(.4+gkdist*.6)
          xout      aoL, aoR
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .6
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
asL       Beach     0
asR       Beach     .37
asM       Beach     .68
aenv      linsegr   0, .6, 1, 1, 1, i(gkrel), 0
gaL       =         gaL+(asL+asM*.6)*aenv*.8*iamp
gaR       =         gaR+(asR+asM*.6)*aenv*.8*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kperiod   Control   "period", 3
gkperiod  =         3*6.66667^kperiod
khigh     Control   "high", 4
gkhigh    =         khigh
kdeep     Control   "deep", 5
gkdeep    =         kdeep
kbreak    Control   "break", 6
gkbreak   =         kbreak
kfoam     Control   "foam", 7
gkfoam    =         kfoam
kstone    Control   "stone", 8
gkstone   =         kstone
kirreg    Control   "irreg", 9
gkirreg   =         kirreg
krel      Control   "rel", 10
gkrel     =         0.1*80^krel
kdist     Control   "dist", 11
gkdist    =         kdist
kroom     Control   "room", 12
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
aL, aR    Place     aL, aR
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
