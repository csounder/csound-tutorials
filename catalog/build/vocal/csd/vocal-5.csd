<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; vocal-5.csd: A choir
; Step 5 of 5: Build a vocal synthesizer. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "vow"
          chnset    21, "cc_vow"
          chnset    0.4, "vow2"
          chnset    22, "cc_vow2"
          chnset    0.567, "move"
          chnset    23, "cc_move"
          chnset    0.286, "size"
          chnset    24, "cc_size"
          chnset    0.6, "bright"
          chnset    25, "cc_bright"
          chnset    0.15, "breath"
          chnset    26, "cc_breath"
          chnset    0.438, "vib"
          chnset    27, "cc_vib"
          chnset    0.48, "vrate"
          chnset    28, "cc_vrate"
          chnset    0.392, "att"
          chnset    14, "cc_att"
          chnset    0.54, "rel"
          chnset    15, "cc_rel"
          chnset    0.6, "sing"
          chnset    16, "cc_sing"
          chnset    0.3, "cho"
          chnset    17, "cc_cho"
          chnset    0.15, "del"
          chnset    18, "cc_del"
          chnset    0.368, "dtime"
          chnset    19, "cc_dtime"
          chnset    0.25, "rev"
          chnset    70, "cc_rev"
          chnset    1, "learn"        ; 1 = NOT LEARNING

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
