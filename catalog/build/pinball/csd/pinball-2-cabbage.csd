<Cabbage>
form caption("Build a pinball machine 2") size(742, 292), colour(20, 22, 42), pluginId("Z02l")
label bounds(14, 12, 460, 20) text("You play") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Game Game", "Game Speed", "Machine Year", "Machine Bumpers", "Machine Bells", "Machine Rolling ball", "Machine Score wheels", "Place Arcade", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("year") range(0, 1, 0, 1, 0.001) text("Year") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_year") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("bump") range(0, 1, 0.8, 1, 0.001) text("Bumpers") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_bump") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("bell") range(0, 1, 0.6, 1, 0.001) text("Bells") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_bell") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("score") range(0, 1, 0.5, 1, 0.001) text("Score wheels") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_score") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; pinball-2.csd: You play
; Step 2 of 3: Build a pinball machine. Classic style.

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
iyear     chnget    "year"
gkyear    init      int(iyear*1+.5)
ibump     chnget    "bump"
gkbump    init      ibump
ibell     chnget    "bell"
gkbell    init      ibell
iscore    chnget    "score"
gkscore   init      iscore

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

; A COIL PULLS: BUMPER OR FLIPPER. P4 LEVEL, P5 SIZE, P6 PLACE
          instr     10
acl       linseg    0, .0005, 1, .003, 0, .012, 0, .0005, .6, .002, 0, 1, 0
anoi      rand      1, 2
aen       expon     1, .09, .001
ath       poscil    aen, 95/p5
a1        mode      acl, 230/p5, 12
a2        mode      acl, 610/p5, 18
a3        mode      acl, 1750/p5, 22
aout      =         (ath*.6+(a1+a2+a3)*.02+acl*anoi*.4)*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; A BELL OR A CHIP. P4 LEVEL, P5 FREQUENCY, P6 PLACE
          instr     11
          if        i(gkyear) == 0 then
acl       mpulse    1, 0
a1        mode      acl, p5, 420
a2        mode      acl, p5*2.76, 500
aout      =         (a1+a2*.7)*p5/sr*5
          else
kst       =         int(line:k(0, 1, 1)*22)
kfr       =         p5*(kst%3 == 0 ? 1 : (kst%3 == 1 ? 1.26 : 1.5))
a1        vco2      .5, kfr, 10
aen       expon     1, p3, .01
aout      =         a1*aen
          endif
aen2      linseg    1, p3-.03, 1, .03, 0
aout      =         aout*aen2*p4*.6
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; THE SCORE WHEELS TURN. P4 LEVEL, P5 HOW MANY
          instr     12
ktk       metro     13
kn        init      0
          if        ktk == 1 && kn < p5 then
kn        =         kn+1
          event     "i", 10, 0, .1, p4*.35, .45, .5
          event     "i", 11, .01, .25, p4*.4, (kn%2 == 0 ? 1568 : 1319), .5
          endif
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .6
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
inote     =         int(12*(octcps(icps)-8)+60.5)
ikey      =         inote%12
          if        ikey < 3 then     ; C: BUMPER
          event_i   "i", 10, 0, .3, iamp*i(gkbump), 1, .3
          event_i   "i", 11, .012, .7, iamp*i(gkbell), 1050, .35
          elseif    ikey < 5 then     ; D#, E: FLIPPER
          event_i   "i", 10, 0, .3, iamp*.8, 1.7, .5
          elseif    ikey < 9 then     ; F TO G#: BELLS
          event_i   "i", 11, 0, .9, iamp*i(gkbell), 784*semitone(ikey*2-10), .6
          else                        ; A TO B: SCORE
          event_i   "i", 12, 0, 1.2, iamp*i(gkscore), 8
          endif
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kyear     Control   "year", 5
gkyear    =         int(kyear*1+.5)
kbump     Control   "bump", 6
gkbump    =         kbump
kbell     Control   "bell", 7
gkbell    =         kbell
kscore    Control   "score", 9
gkscore   =         kscore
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
