<Cabbage>
form caption("Build a sword fight 1") size(742, 292), colour(20, 22, 42), pluginId("Ge87")
label bounds(14, 12, 460, 20) text("Steel") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Steel Blade", "Steel Ring", "Steel Edge", "Movement Swing", "Movement Swing time", "Movement Scrape", "Fight Action", "Fight Speed", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("size") range(0, 1, 0.286, 1, 0.001) text("Blade") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_size") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("ring") range(0, 1, 0.696, 1, 0.001) text("Ring") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_ring") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("edge") range(0, 1, 0.6, 1, 0.001) text("Edge") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_edge") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; swords-1.csd: Steel
; Step 1 of 4: Build a sword fight. Classic style.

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
isize     chnget    "size"
gksize    init      0.4+isize*2.1
iring     chnget    "ring"
gkring    init      0.05*120^iring
iedge     chnget    "edge"
gkedge    init      iedge

; THE FUNCTION TABLES
; THE MODES OF A BAR THAT IS THINNER AT ONE END
giblad    ftgen     20, 0, 16, -2, 1, 2.67, 3.94, 5.31, 7.12, 8.86, 10.9, 13.3, 15.1, 17.8, 20.4, 22.7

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

; TEN MODES OF A THIN BLADE. P4 LEVEL, P5 SIZE, P6 PLACE
          opcode    Blade, a, akii
aex, ksz, inum, iring xin
irat      table     inum, 20
kf        limit     640*irat/ksz, 60, 15000
kq        =         kf*iring*.4546/(1+inum*.25)
amod      mode      aex, kf, kq
aout      =         amod*kf/sr*4*(inum < 3 ? 1 : .45+i(gkedge)*.9)
          if        inum < 11 then
anx       Blade     aex, ksz, inum+1, iring
aout      =         aout+anx
          endif
          xout      aout
          endop

; TWO BLADES MEET
          instr     10
aclk      linseg    0, .0003, 1, .0012, 0, 1, 0
anoi      rand      1, 2
aex       =         aclk+aclk*anoi*.6
ijt       random    .97, 1.03
a1        Blade     aex, p5, 0, i(gkring)
a2        Blade     aex, p5*1.17*ijt, 0, i(gkring)*.8 ; THE OTHER ONE IS NOT THE SAME
aend      linseg    1, p3-.05, 1, .05, 0
aout      =         ((a1+a2*.8)*.2+aex*.25)*p4*aend
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
          event_i   "i", 10, 0, i(gkring)*1.5+.2, iamp, i(gksize)*261.626/icps, .5
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
ksize     Control   "size", 3
gksize    =         0.4+ksize*2.1
kring     Control   "ring", 4
gkring    =         0.05*120^kring
kedge     Control   "edge", 5
gkedge    =         kedge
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
