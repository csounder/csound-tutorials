<Cabbage>
form caption("Build a physical model 5") size(742, 528), colour(20, 22, 42), pluginId("Pl1u")
label bounds(14, 12, 460, 20) text("A tube under the bar, and space") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Object Material", "Object Ring", "Object High modes", "Exciter Played with", "Exciter Hardness", "Exciter Position", "Exciter Force", "Resonator Tube", "Resonator Tuning", "Envelope Damping", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("mat") range(0, 1, 0, 1, 0.001) text("Material") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_mat") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("ring") range(0, 1, 0.596, 1, 0.001) text("Ring") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_ring") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("high") range(0, 1, 0.467, 1, 0.001) text("High modes") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_high") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("how") range(0, 1, 0, 1, 0.001) text("Played with") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_how") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("hardx") range(0, 1, 0.6, 1, 0.001) text("Hardness") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_hardx") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("pos") range(0, 1, 0.583, 1, 0.001) text("Position") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_pos") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("force") range(0, 1, 0.6, 1, 0.001) text("Force") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_force") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("tube") range(0, 1, 0.4, 1, 0.001) text("Tube") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_tube") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("tlen") range(0, 1, 0.5, 1, 0.001) text("Tuning") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_tlen") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("rel") range(0, 1, 0.686, 1, 0.001) text("Damping") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_rel") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("cho") range(0, 1, 0.3, 1, 0.001) text("Chorus") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_cho") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 164, 88, 88) channel("del") range(0, 1, 0.15, 1, 0.001) text("Delay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 252, 44, 22) channel("cc_del") range(0, 127, 17, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 164, 88, 88) channel("dtime") range(0, 1, 0.368, 1, 0.001) text("Delay time") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 252, 44, 22) channel("cc_dtime") range(0, 127, 18, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 282, 88, 88) channel("rev") range(0, 1, 0.25, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 370, 44, 22) channel("cc_rev") range(0, 127, 19, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 420, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; physical-5.csd: A tube under the bar, and space
; Step 5 of 5: Build a physical model. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1


gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
imat      chnget    "mat"
gkmat     init      int(imat*4+.5)
iring     chnget    "ring"
gkring    init      0.05*300^iring
ihigh     chnget    "high"
gkhigh    init      ihigh*1.5
ihow      chnget    "how"
gkhow     init      int(ihow*3+.5)
ihardx    chnget    "hardx"
gkhardx   init      ihardx
ipos      chnget    "pos"
gkpos     init      0.02+ipos*0.48
iforce    chnget    "force"
gkforce   init      iforce
itube     chnget    "tube"
gktube    init      itube
itlen     chnget    "tlen"
gktlen    init      -1+itlen*2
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

; THE FUNCTION TABLES
; FIVE MATERIALS: THE RATIOS OF TEN MODES
gimt      ftgen     1, 0, 8, -2, 2, 3, 4, 5, 6 ; THE NUMBERS OF THE TABLES
giwood    ftgen     2, 0, 16, -2, 1, 2.756, 5.404, 8.933, 13.34, 18.64, 24.8, 31.9, 39.9, 48.8 ; A BAR
giglas    ftgen     3, 0, 16, -2, 1, 2.32, 4.25, 6.63, 9.38, 12.22, 15.2, 18.4, 21.9, 25.7 ; A GLASS
giplat    ftgen     4, 0, 16, -2, 1, 1.47, 2.09, 2.56, 3.39, 4.12, 5.07, 5.92, 6.7, 7.93 ; A PLATE
giskin    ftgen     5, 0, 16, -2, 1, 1.594, 2.136, 2.296, 2.653, 2.918, 3.156, 3.501, 3.6, 3.652 ; A DRUM SKIN
gistri    ftgen     6, 0, 16, -2, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 ; A STRING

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

; ONE MODE OF THE OBJECT, WHICH CALLS THE NEXT ONE
          opcode    Modes, a, akiii
aex, kcps, inum, imax, itab xin
irat      table     inum, itab
kfrq      =         kcps*irat
kfrq      limit     kfrq, 20, 14000
iring     =         i(gkring)/irat^i(gkhigh) ; HIGH MODES STOP EARLIER
kqual     =         kfrq*iring*.4546  ; FROM SECONDS TO Q
kplace    =         sin((inum+1)*3.14159*gkpos) ; WHERE YOU HIT IT
amode     mode      aex, kfrq, kqual
aout      =         amode*kfrq/sr*6.28*kplace/(1+inum*.15)
anext     init      0
          if        inum < imax-1 then
anext     Modes     aex, kcps, inum+1, imax, itab
          endif
asum      =         aout+anext
          xout      asum
          endop

; FOUR WAYS TO PLAY IT
          opcode    Touch, a, i
ivel      xin
          if        i(gkhow) == 0 then ; MALLET
icon      =         .0003+.008*(1-i(gkhardx)*(.3+.7*ivel))^2
aout      linseg    0, icon*.5, 1, icon*.5, 0, 1, 0
aout      =         aout*aout*(.0006/icon)*1.5
          elseif    i(gkhow) == 1 then ; RUB: A STEADY, SOFT NOISE
anoi      rand      1, 2
anoi      tone      anoi, 500+8000*gkhardx
krub      linsegr   0, .4, 1, 1, 1, .2, 0
aout      =         anoi*krub*gkforce*.012
          elseif    i(gkhow) == 2 then ; SCRAPE: MANY SMALL HITS, ONE AFTER ANOTHER
kspd      linsegr   .3, .3, 1, 1, .6, .2, 0
aout      mpulse    .35, 1/(8+90*gkforce*kspd)
          else                        ; RAIN: HITS AT RANDOM TIMES
aout      dust      .6, 3+60*gkforce
          endif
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
ivel      =         iamp/.5
itab      table     i(gkmat), 1
aex       Touch     ivel
aL        Modes     aex, kcps, 0, 10, itab
aR        Modes     aex, kcps*1.002, 0, 10, itab
ktun      =         kcps*semitone(gktlen)
atube     reson     (aL+aR)*.5, ktun, ktun*.06, 1 ; THE TUBE ANSWERS TO THE LOWEST MODE
aL        =         aL+atube*gktube*.8
aR        =         aR+atube*gktube*.8
kenv      madsr     .0001, .1, 1, i(gkrel)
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
kmat      Control   "mat", 3
gkmat     =         int(kmat*4+.5)
kring     Control   "ring", 4
gkring    =         0.05*300^kring
khigh     Control   "high", 5
gkhigh    =         khigh*1.5
khow      Control   "how", 6
gkhow     =         int(khow*3+.5)
khardx    Control   "hardx", 7
gkhardx   =         khardx
kpos      Control   "pos", 8
gkpos     =         0.02+kpos*0.48
kforce    Control   "force", 9
gkforce   =         kforce
ktube     Control   "tube", 10
gktube    =         ktube
ktlen     Control   "tlen", 11
gktlen    =         -1+ktlen*2
krel      Control   "rel", 12
gkrel     =         0.02*300^krel
kcho      Control   "cho", 13
gkcho     =         kcho
kdel      Control   "del", 14
gkdel     =         kdel
kdtime    Control   "dtime", 15
gkdtime   =         30+kdtime*870
krev      Control   "rev", 16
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
