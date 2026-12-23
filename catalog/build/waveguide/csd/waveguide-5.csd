<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; waveguide-5.csd: Two strings and a body
; Step 5 of 5: Build a waveguide synthesizer. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "how"
          chnset    21, "cc_how"
          chnset    0.6, "hardx"
          chnset    22, "cc_hardx"
          chnset    0.375, "pos"
          chnset    23, "cc_pos"
          chnset    0.738, "dec"
          chnset    24, "cc_dec"
          chnset    0.6, "dark"
          chnset    25, "cc_dark"
          chnset    0, "body"
          chnset    26, "cc_body"
          chnset    0.6, "two"
          chnset    27, "cc_two"
          chnset    0.2, "det"
          chnset    28, "cc_det"
          chnset    0.4, "box"
          chnset    14, "cc_box"
          chnset    0.4, "bsize"
          chnset    15, "cc_bsize"
          chnset    0.477, "rel"
          chnset    16, "cc_rel"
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
ihow      chnget    "how"
gkhow     init      int(ihow*3+.5)
ihardx    chnget    "hardx"
gkhardx   init      ihardx
ipos      chnget    "pos"
gkpos     init      0.02+ipos*0.48
idec      chnget    "dec"
gkdec     init      0.1*200^idec
idark     chnget    "dark"
gkdark    init      idark*0.5
ibody     chnget    "body"
gkbody    init      int(ibody*1+.5)
itwo      chnget    "two"
gktwo     init      itwo
idet      chnget    "det"
gkdet     init      idet*15
ibox      chnget    "box"
gkbox     init      ibox
ibsize    chnget    "bsize"
gkbsize   init      0.6+ibsize*1
irel      chnget    "rel"
gkrel     init      0.02*200^irel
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

; A STRING: A DELAY LINE AS LONG AS ONE PERIOD, WITH A FILTER IN THE LOOP
          opcode    String, a, akkkk
aex, kcps, kdark, kdec, ksign xin
          setksmps  1                 ; THE LOOP MUST WORK SAMPLE BY SAMPLE
alast     init      0
kfb       =         .001^(1/(kcps*kdec)) ; WHAT IS LEFT AFTER ONE ROUND
abuf      delayr    .06
aend      deltap3   1/kcps-kdark/sr   ; THE FILTER TAKES A PART OF A SAMPLE TOO
aloop     =         aend*(1-kdark)+alast*kdark ; THE MEAN OF TWO SAMPLES
alast     =         aend
          delayw    aex+aloop*kfb*ksign
          xout      aend
          endop

; FOUR WAYS TO WAKE A STRING OR A TUBE
          opcode    Excite, a, iii
icps, ivel, ihow xin
anoise    rand      1, 2
          if        ihow == 0 then    ; PICK: ONE PERIOD OF NOISE
anoise    tone      anoise, 300+14000*i(gkhardx)^2*ivel
kburst    linseg    1, 1/icps, 1, .0001, 0, 1, 0
aex       =         anoise*kburst*(1+(1-gkhardx)*2)
          elseif    ihow == 1 then    ; HAMMER: A SHORT BUMP
itouch    =         .0002+.006*(1-i(gkhardx)*ivel)
aex       linseg    0, itouch*.5, 1, itouch*.5, 0, 1, 0
          elseif    ihow == 2 then    ; BREATH: SOFT NOISE THAT DOES NOT STOP
anoise    tone      anoise, 800+5000*gkhardx
kblow     linsegr   0, .08, 1, 1, .8, .1, 0
aex       =         anoise*kblow*.12
          else                        ; BOW: NOISE IN LITTLE JERKS
ajerk     vco2      1, icps, 0
kbow      linsegr   0, .15, 1, 1, 1, .1, 0
aex       =         (ajerk*.06+anoise*.02*gkhardx)*kbow
          endif
          xout      aex
          endop

; THE WOODEN BOX: FIVE RESONANCES THAT STAY WHERE THEY ARE
          opcode    Box, a, a
ain       xin
a1        reson     ain, 105*gkbsize, 25, 1
a2        reson     ain, 205*gkbsize, 40, 1
a3        reson     ain, 390*gkbsize, 60, 1
a4        reson     ain, 620*gkbsize, 90, 1
a5        reson     ain, 1100*gkbsize, 200, 1
aout      =         ain*(1-gkbox*.5)+(a1+a2+a3*.7+a4*.6+a5*.5)*gkbox*2.5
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
apick     Excite    icps, ivel, i(gkhow)
agone     vdelay3   apick, 1000*gkpos/icps, 60
apick     =         (apick-agone)*.5
ksign     =         1-2*gkbody
aone      String    apick, kcps, gkdark, gkdec, ksign
atwo      String    apick, kcps*cent(gkdet), gkdark, gkdec*.8, ksign
aL        Box       aone+atwo*gktwo*.4
aR        Box       aone*.6+atwo*gktwo
kenv      madsr     .001, .1, 1, i(gkrel)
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
khow      Control   "how", 3
gkhow     =         int(khow*3+.5)
khardx    Control   "hardx", 4
gkhardx   =         khardx
kpos      Control   "pos", 5
gkpos     =         0.02+kpos*0.48
kdec      Control   "dec", 6
gkdec     =         0.1*200^kdec
kdark     Control   "dark", 7
gkdark    =         kdark*0.5
kbody     Control   "body", 8
gkbody    =         int(kbody*1+.5)
ktwo      Control   "two", 9
gktwo     =         ktwo
kdet      Control   "det", 10
gkdet     =         kdet*15
kbox      Control   "box", 11
gkbox     =         kbox
kbsize    Control   "bsize", 12
gkbsize   =         0.6+kbsize*1
krel      Control   "rel", 13
gkrel     =         0.02*200^krel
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
