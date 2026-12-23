<Cabbage>
form caption("Build an additive synthesizer 6") size(742, 528), colour(20, 22, 42), pluginId("Uw1c")
label bounds(14, 12, 460, 20) text("Space") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Spectrum Partials", "Spectrum Slope", "Spectrum Even ones", "Spectrum Stretch", "Envelope Attack", "Envelope Decay", "Envelope High decay", "Envelope Release", "Envelope Touch", "Life Drift", "Life Spread", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("num") range(0, 1, 0.652, 1, 0.001) text("Partials") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_num") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("slope") range(0, 1, 0.4, 1, 0.001) text("Slope") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_slope") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("even") range(0, 1, 1, 1, 0.001) text("Even ones") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_even") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("str") range(0, 1, 0, 1, 0.001) text("Stretch") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_str") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("att") range(0, 1, 0.233, 1, 0.001) text("Attack") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_att") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("dec") range(0, 1, 0.771, 1, 0.001) text("Decay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_dec") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("damp") range(0, 1, 0.4, 1, 0.001) text("High decay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_damp") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("rel") range(0, 1, 0.565, 1, 0.001) text("Release") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_rel") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("hard") range(0, 1, 0.4, 1, 0.001) text("Touch") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_hard") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("drift") range(0, 1, 0.25, 1, 0.001) text("Drift") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_drift") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("spread") range(0, 1, 0.6, 1, 0.001) text("Spread") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_spread") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 164, 88, 88) channel("cho") range(0, 1, 0.3, 1, 0.001) text("Chorus") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 252, 44, 22) channel("cc_cho") range(0, 127, 17, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 164, 88, 88) channel("del") range(0, 1, 0.15, 1, 0.001) text("Delay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 252, 44, 22) channel("cc_del") range(0, 127, 18, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 282, 88, 88) channel("dtime") range(0, 1, 0.368, 1, 0.001) text("Delay time") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 370, 44, 22) channel("cc_dtime") range(0, 127, 19, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 282, 88, 88) channel("rev") range(0, 1, 0.25, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 370, 44, 22) channel("cc_rev") range(0, 127, 70, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 420, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; additive-6.csd: Space
; Step 6 of 6: Build an additive synthesizer. Classic style.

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
inum      chnget    "num"
gknum     init      1+inum*23
islope    chnget    "slope"
gkslope   init      islope*3
ieven     chnget    "even"
gkeven    init      ieven
istr      chnget    "str"
gkstr     init      istr*0.03
iatt      chnget    "att"
gkatt     init      0.002*1000^iatt
idec      chnget    "dec"
gkdec     init      0.1*120^idec
idamp     chnget    "damp"
gkdamp    init      idamp*1.5
irel      chnget    "rel"
gkrel     init      0.02*200^irel
ihard     chnget    "hard"
gkhard    init      ihard*1.5
idrift    chnget    "drift"
gkdrift   init      idrift*12
ispread   chnget    "spread"
gkspread  init      ispread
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

; ONE PARTIAL, WHICH CALLS THE NEXT ONE UNTIL ALL ARE PLAYING
          opcode    Partials, a, kii
kcps, inum, imax xin
kamp      =         inum^(-gkslope)   ; THE HIGHER, THE SOFTER
kamp      =         (int(inum) % 2 == 0 ? kamp*gkeven : kamp) ; EVEN HARMONICS HAVE THEIR OWN LEVEL
kfrq      =         kcps*inum
kamp      =         (kfrq > 17000 ? 0 : kamp) ; NOTHING ABOVE THE RANGE
asig      poscil    kamp, kfrq
anext     init      0
          if        inum < imax then
anext     Partials  kcps, inum+1, imax
          endif
asum      =         asig+anext
          xout      asum
          endop

; ONE PARTIAL WITH ITS OWN DECAY, WHICH CALLS THE NEXT ONE
          opcode    Struck, a, kiii
kcps, inum, imax, ivel xin
kamp      =         inum^(-gkslope-(1-ivel)*i(gkhard)) ; A SOFT TOUCH HAS FEWER HIGHS
kamp      =         (int(inum) % 2 == 0 ? kamp*gkeven : kamp)
kfrq      =         kcps*inum
kamp      =         (kfrq > 17000 ? 0 : kamp)
idec      =         i(gkdec)/inum^i(gkdamp) ; THE HIGHER, THE SHORTER
kdec      expon     1, idec, .001
asig      poscil    kamp*kdec, kfrq
anext     init      0
          if        inum < imax then
anext     Struck    kcps, inum+1, imax, ivel
          endif
asum      =         asig+anext
          xout      asum
          endop

; ONE PARTIAL OF A STIFF STRING, WHICH CALLS THE NEXT ONE
          opcode    Stiff, a, kiii
kcps, inum, imax, ivel xin
kamp      =         inum^(-gkslope-(1-ivel)*i(gkhard)) ; A SOFT TOUCH HAS FEWER HIGHS
kamp      =         (int(inum) % 2 == 0 ? kamp*gkeven : kamp)
kfrq      =         kcps*inum*sqrt(1+gkstr*gkstr*inum*inum) ; STIFFNESS MAKES THE PARTIALS SHARP
kamp      =         (kfrq > 17000 ? 0 : kamp)
idec      =         i(gkdec)/inum^i(gkdamp) ; THE HIGHER, THE SHORTER
kdec      expon     1, idec, .001
asig      poscil    kamp*kdec, kfrq
anext     init      0
          if        inum < imax then
anext     Stiff     kcps, inum+1, imax, ivel
          endif
asum      =         asig+anext
          xout      asum
          endop

; ONE PARTIAL THAT WANDERS AND HAS ITS OWN PLACE, WHICH CALLS THE NEXT ONE
          opcode    Alive, aa, kiii
kcps, inum, imax, ivel xin
kamp      =         inum^(-gkslope-(1-ivel)*i(gkhard))
kamp      =         (int(inum) % 2 == 0 ? kamp*gkeven : kamp)
kwan      randi     gkdrift, .4+inum*.1, 2 ; EVERY PARTIAL WANDERS BY ITSELF
kfrq      =         kcps*inum*sqrt(1+gkstr*gkstr*inum*inum)*cent(kwan)
kamp      =         (kfrq > 17000 ? 0 : kamp)
idec      =         i(gkdec)/inum^i(gkdamp)
kdec      expon     1, idec, .001
asig      poscil    kamp*kdec, kfrq
kpan      =         .5+sin(inum*2.4)*.5*gkspread ; ITS PLACE FROM LEFT TO RIGHT
aL        =         asig*sqrt(1-kpan)*1.4
aR        =         asig*sqrt(kpan)*1.4
anL       init      0
anR       init      0
          if        inum < imax then
anL, anR  Alive     kcps, inum+1, imax, ivel
          endif
aL        =         aL+anL
aR        =         aR+anR
          xout      aL, aR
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
iamp      ampmidi   .25
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ivel      =         iamp/.25
aL, aR    Alive     kcps, 1, int(i(gknum)), ivel
kenv      madsr     i(gkatt), .1, 1, i(gkrel)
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
knum      Control   "num", 3
gknum     =         1+knum*23
kslope    Control   "slope", 4
gkslope   =         kslope*3
keven     Control   "even", 5
gkeven    =         keven
kstr      Control   "str", 6
gkstr     =         kstr*0.03
katt      Control   "att", 7
gkatt     =         0.002*1000^katt
kdec      Control   "dec", 8
gkdec     =         0.1*120^kdec
kdamp     Control   "damp", 9
gkdamp    =         kdamp*1.5
krel      Control   "rel", 10
gkrel     =         0.02*200^krel
khard     Control   "hard", 11
gkhard    =         khard*1.5
kdrift    Control   "drift", 12
gkdrift   =         kdrift*12
kspread   Control   "spread", 13
gkspread  =         kspread
kcho      Control   "cho", 14
gkcho     =         kcho
kdel      Control   "del", 15
gkdel     =         kdel
kdtime    Control   "dtime", 16
gkdtime   =         30+kdtime*870
krev      Control   "rev", 17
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
