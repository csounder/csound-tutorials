<Cabbage>
form caption("Build a vocal synthesizer 5") size(742, 528), colour(20, 22, 42), pluginId("Dp9b")
label bounds(14, 12, 460, 20) text("A choir") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Mouth Vowel", "Mouth Second vowel", "Mouth Time to move", "Mouth Size", "Voice Cords", "Voice Breath", "Voice Vibrato", "Voice Rate", "Envelope Attack", "Envelope Release", "Choir Singers", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("vow") range(0, 1, 0, 1, 0.001) text("Vowel") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_vow") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("vow2") range(0, 1, 0.4, 1, 0.001) text("Second vowel") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_vow2") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("move") range(0, 1, 0.567, 1, 0.001) text("Time to move") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_move") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("size") range(0, 1, 0.286, 1, 0.001) text("Size") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_size") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("bright") range(0, 1, 0.6, 1, 0.001) text("Cords") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_bright") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("breath") range(0, 1, 0.15, 1, 0.001) text("Breath") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_breath") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("vib") range(0, 1, 0.438, 1, 0.001) text("Vibrato") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_vib") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("vrate") range(0, 1, 0.48, 1, 0.001) text("Rate") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_vrate") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("att") range(0, 1, 0.392, 1, 0.001) text("Attack") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_att") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("rel") range(0, 1, 0.54, 1, 0.001) text("Release") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_rel") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("sing") range(0, 1, 0.6, 1, 0.001) text("Singers") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_sing") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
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
; vocal-5.csd: A choir
; Step 5 of 5: Build a vocal synthesizer. Classic style.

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
ivow      chnget    "vow"
gkvow     init      ivow
ivow2     chnget    "vow2"
gkvow2    init      ivow2
imove     chnget    "move"
gkmove    init      0.05*80^imove
isize     chnget    "size"
gksize    init      0.8+isize*0.7
ibright   chnget    "bright"
gkbright  init      ibright
ibreath   chnget    "breath"
gkbreath  init      ibreath
ivib      chnget    "vib"
gkvib     init      ivib*80
ivrate    chnget    "vrate"
gkvrate   init      3+ivrate*5
iatt      chnget    "att"
gkatt     init      0.01*200^iatt
irel      chnget    "rel"
gkrel     init      0.02*150^irel
ising     chnget    "sing"
gksing    init      ising
icho      chnget    "cho"
gkcho     init      icho
idel      chnget    "del"
gkdel     init      idel
idtime    chnget    "dtime"
gkdtime   init      30+idtime*870
irev      chnget    "rev"
gkrev     init      irev

; THE FUNCTION TABLES
; FORMANTS OF FIVE VOWELS (A E I O U): FREQUENCY, LEVEL IN DB AND WIDTH, FOR A TENOR
gif1      ftgen     11, 0, 8, -2, 650, 400, 290, 400, 350
gif2      ftgen     12, 0, 8, -2, 1080, 1700, 1870, 800, 600
gif3      ftgen     13, 0, 8, -2, 2650, 2600, 2800, 2600, 2700
gif4      ftgen     14, 0, 8, -2, 2900, 3200, 3250, 2800, 2900
gia2      ftgen     22, 0, 8, -2, -6, -14, -15, -10, -20
gia3      ftgen     23, 0, 8, -2, -7, -12, -18, -12, -17
gia4      ftgen     24, 0, 8, -2, -8, -14, -20, -12, -14
gicos     ftgen     3, 0, 16384, 11, 1  ; COSINE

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

; THE FOUR FORMANTS OF THE MOUTH
          opcode    Mouth, a, ak
ain, kvow xin
kpos      =         kvow*3.999        ; FROM A TO U
kf1       tablei    kpos, 11
kf2       tablei    kpos, 12
kf3       tablei    kpos, 13
kf4       tablei    kpos, 14
ka2       tablei    kpos, 22
ka3       tablei    kpos, 23
ka4       tablei    kpos, 24
a1        reson     ain, kf1*gksize, 80, 1
a2        reson     ain, kf2*gksize, 90, 1
a3        reson     ain, kf3*gksize, 120, 1
a4        reson     ain, kf4*gksize, 130, 1
aout      =         a1+a2*ampdb(ka2)+a3*ampdb(ka3)+a4*ampdb(ka4)
          xout      aout
          endop

; THE CORDS OF ONE SINGER, WITH VIBRATO, A LITTLE UNREST, AND BREATH
          opcode    Cords, a, ki
kcps, isig xin
kdel      linseg    0, .25, 0, .6, 1, 1, 1 ; THE VIBRATO COMES LATE
kvib      poscil    gkvib*kdel, gkvrate*(1+isig*.06)
kjit      jitter    9, 3, 9           ; NOBODY HOLDS A PITCH EXACTLY
kf        =         kcps*cent(kvib+kjit)
abuzz     gbuzz     1, kf, 60, 1, .5+gkbright*.45, 3
anoise    rand      .5, 2
apuff     poscil    .5, kf
abr       =         anoise*(.5+apuff) ; THE BREATH COMES IN PUFFS TOO
aout      =         abuzz+abr*gkbreath*.6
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
kgo       linseg    0, i(gkmove), 1, 1, 1
kv        =         gkvow+(gkvow2-gkvow)*kgo
a1        Cords     kcps, 0
a2        Cords     kcps*cent(9), 1
a3        Cords     kcps*cent(-8), 2
a4        Cords     kcps*cent(-14), 3
aL        Mouth     a1+(a2+a4*.4)*gksing, kv
aR        Mouth     a1+(a3+a4*.7)*gksing, kv*.97
kenv      madsr     i(gkatt), .1, .9, i(gkrel)
gaL       =         gaL+aL*kenv*iamp*3
gaR       =         gaR+aR*kenv*iamp*3
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kvow      Control   "vow", 3
gkvow     =         kvow
kvow2     Control   "vow2", 4
gkvow2    =         kvow2
kmove     Control   "move", 5
gkmove    =         0.05*80^kmove
ksize     Control   "size", 6
gksize    =         0.8+ksize*0.7
kbright   Control   "bright", 7
gkbright  =         kbright
kbreath   Control   "breath", 8
gkbreath  =         kbreath
kvib      Control   "vib", 9
gkvib     =         kvib*80
kvrate    Control   "vrate", 10
gkvrate   =         3+kvrate*5
katt      Control   "att", 11
gkatt     =         0.01*200^katt
krel      Control   "rel", 12
gkrel     =         0.02*150^krel
ksing     Control   "sing", 13
gksing    =         ksing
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
