<Cabbage>
form caption("Build an FM synthesizer 6") size(742, 646), colour(20, 22, 42), pluginId("Yxbx")
label bounds(14, 12, 460, 20) text("Two of everything, and space") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Operator 2 Ratio", "Operator 2 Fine", "Operator 2 Index", "Operator 2 Decay", "Operator 2 Sustain", "Operator 2 Touch", "Operator 2 Feedback", "Four operators Algorithm", "Four operators Ratio 3", "Four operators Ratio 4", "Four operators Index 4", "Four operators Decay 4", "Envelope Attack", "Envelope Decay", "Envelope Sustain", "Envelope Release", "Life Vibrato", "Life Detune", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("ratio") range(0, 1, 0.037, 1, 0.001) text("Ratio") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_ratio") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("fine") range(0, 1, 0.5, 1, 0.001) text("Fine") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_fine") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("index") range(0, 1, 0.333, 1, 0.001) text("Index") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_index") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("md") range(0, 1, 0.683, 1, 0.001) text("Decay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_md") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("ms") range(0, 1, 0.2, 1, 0.001) text("Sustain") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_ms") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("touch") range(0, 1, 0.7, 1, 0.001) text("Touch") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_touch") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("fb") range(0, 1, 0, 1, 0.001) text("Feedback") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_fb") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("algo") range(0, 1, 0, 1, 0.001) text("Algorithm") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_algo") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("ratio3") range(0, 1, 0, 1, 0.001) text("Ratio 3") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_ratio3") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("ratio4") range(0, 1, 1, 1, 0.001) text("Ratio 4") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_ratio4") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("index4") range(0, 1, 0.188, 1, 0.001) text("Index 4") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_index4") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 164, 88, 88) channel("d4") range(0, 1, 0.422, 1, 0.001) text("Decay 4") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 252, 44, 22) channel("cc_d4") range(0, 127, 17, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 164, 88, 88) channel("att") range(0, 1, 0.1, 1, 0.001) text("Attack") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 252, 44, 22) channel("cc_att") range(0, 127, 18, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 282, 88, 88) channel("dec") range(0, 1, 0.827, 1, 0.001) text("Decay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 370, 44, 22) channel("cc_dec") range(0, 127, 19, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 282, 88, 88) channel("sus") range(0, 1, 0.3, 1, 0.001) text("Sustain") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 370, 44, 22) channel("cc_sus") range(0, 127, 70, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 282, 88, 88) channel("rel") range(0, 1, 0.565, 1, 0.001) text("Release") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 370, 44, 22) channel("cc_rel") range(0, 127, 71, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 282, 88, 88) channel("vib") range(0, 1, 0.1, 1, 0.001) text("Vibrato") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 370, 44, 22) channel("cc_vib") range(0, 127, 72, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 282, 88, 88) channel("det") range(0, 1, 0.25, 1, 0.001) text("Detune") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 370, 44, 22) channel("cc_det") range(0, 127, 73, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 282, 88, 88) channel("cho") range(0, 1, 0.3, 1, 0.001) text("Chorus") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 370, 44, 22) channel("cc_cho") range(0, 127, 74, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 282, 88, 88) channel("del") range(0, 1, 0.15, 1, 0.001) text("Delay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 370, 44, 22) channel("cc_del") range(0, 127, 75, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 400, 88, 88) channel("dtime") range(0, 1, 0.368, 1, 0.001) text("Delay time") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 488, 44, 22) channel("cc_dtime") range(0, 127, 76, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 400, 88, 88) channel("rev") range(0, 1, 0.25, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 488, 44, 22) channel("cc_rev") range(0, 127, 77, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 538, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; fm-6.csd: Two of everything, and space
; Step 6 of 6: Build an FM synthesizer. Classic style.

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
ialgo     chnget    "algo"
gkalgo    init      int(ialgo*3+.5)
iratio3   chnget    "ratio3"
gkratio3  init      int(iratio3*7+.5)
iratio4   chnget    "ratio4"
gkratio4  init      int(iratio4*7+.5)
iindex4   chnget    "index4"
gkindex4  init      iindex4*8
id4       chnget    "d4"
gkd4      init      0.02*400^id4
iatt      chnget    "att"
gkatt     init      0.002*1000^iatt
idec      chnget    "dec"
gkdec     init      0.05*200^idec
isus      chnget    "sus"
gksus     init      isus
irel      chnget    "rel"
gkrel     init      0.02*200^irel
ivib      chnget    "vib"
gkvib     init      ivib*40
idet      chnget    "det"
gkdet     init      idet*12
icho      chnget    "cho"
gkcho     init      icho
idel      chnget    "del"
gkdel     init      idel
idtime    chnget    "dtime"
gkdtime   init      30+idtime*870
irev      chnget    "rev"
gkrev     init      irev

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

; FOUR OPERATORS IN FOUR ALGORITHMS
          opcode    Four, a, kkkkkkki
kcps, kr2, kr3, kr4, kidx, kidx4, kfb, ialg xin
anone     =         0
a4        Oper      kcps*kr4, anone, kfb*1.5
          if        ialg == 0 then    ; TWO PAIRS: 2 INTO 1, 4 INTO 3
a2        Oper      kcps*kr2, anone, 0
a1        Oper      kcps, a2*kidx, 0
a3        Oper      kcps*kr3, a4*kidx4, 0
aout      =         a1*.65+a3*.45
          elseif    ialg == 1 then    ; A STACK: 4 INTO 3 INTO 2 INTO 1
a3        Oper      kcps*kr3, a4*kidx4, 0
a2        Oper      kcps*kr2, a3*kidx4*.5, 0
aout      Oper      kcps, a2*kidx, 0
          elseif    ialg == 2 then    ; THREE INTO ONE
a2        Oper      kcps*kr2, anone, 0
a3        Oper      kcps*kr3, anone, 0
aout      Oper      kcps, a2*kidx+a3*kidx*.3+a4*kidx4*.5, 0
          else                        ; ONE INTO THREE
a1        Oper      kcps, a4*kidx4, 0
a2        Oper      kcps*kr2, a4*kidx4, 0
a3        Oper      kcps*kr3, a4*kidx4, 0
aout      =         (a1+a2*.6+a3*.5)*.6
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
iamp      ampmidi   .3
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ivel      =         iamp/.3
kr3       table     gkratio3, 2
kr4       table     gkratio4, 2
kvib      poscil    gkvib, 5
kdel      linseg    0, .3, 0, .6, 1, 1, 1 ; THE VIBRATO WAITS A LITTLE
kfrq      =         kcps*cent(kvib*kdel)
kidx      madsr     .002, i(gkmd), i(gkms), .3
kidx      =         kidx*gkindex*(1-gktouch*(1-ivel))
kidx4     expsegr   1, i(gkd4), .01, 1, .005, .1, .001
kidx4     =         kidx4*gkindex4*(1-gktouch*(1-ivel))
aL        Four      kfrq*cent(gkdet), gkratio+gkfine, kr3, kr4, kidx, kidx4, gkfb, i(gkalgo)
aR        Four      kfrq*cent(-gkdet), gkratio+gkfine, kr3, kr4, kidx, kidx4, gkfb, i(gkalgo)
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
kalgo     Control   "algo", 10
gkalgo    =         int(kalgo*3+.5)
kratio3   Control   "ratio3", 11
gkratio3  =         int(kratio3*7+.5)
kratio4   Control   "ratio4", 12
gkratio4  =         int(kratio4*7+.5)
kindex4   Control   "index4", 13
gkindex4  =         kindex4*8
kd4       Control   "d4", 14
gkd4      =         0.02*400^kd4
katt      Control   "att", 15
gkatt     =         0.002*1000^katt
kdec      Control   "dec", 16
gkdec     =         0.05*200^kdec
ksus      Control   "sus", 17
gksus     =         ksus
krel      Control   "rel", 18
gkrel     =         0.02*200^krel
kvib      Control   "vib", 19
gkvib     =         kvib*40
kdet      Control   "det", 20
gkdet     =         kdet*12
kcho      Control   "cho", 21
gkcho     =         kcho
kdel      Control   "del", 22
gkdel     =         kdel
kdtime    Control   "dtime", 23
gkdtime   =         30+kdtime*870
krev      Control   "rev", 24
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
