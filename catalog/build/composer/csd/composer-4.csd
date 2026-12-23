<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; composer-4.csd: Two voices in a room
; Step 4 of 4: Build an algorithmic composer. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.35, "bpm"
          chnset    21, "cc_bpm"
          chnset    0.25, "scale"
          chnset    22, "cc_scale"
          chnset    0.389, "range"
          chnset    23, "cc_range"
          chnset    0.25, "leap"
          chnset    24, "cc_leap"
          chnset    0.2, "rest"
          chnset    25, "cc_rest"
          chnset    0.4, "rhythm"
          chnset    26, "cc_rhythm"
          chnset    0.7, "memory"
          chnset    27, "cc_memory"
          chnset    1, "trick"
          chnset    28, "cc_trick"
          chnset    0.6, "bass"
          chnset    14, "cc_bass"
          chnset    0, "inst"
          chnset    15, "cc_inst"
          chnset    0.3, "cho"
          chnset    16, "cc_cho"
          chnset    0.15, "del"
          chnset    17, "cc_del"
          chnset    0.368, "dtime"
          chnset    18, "cc_dtime"
          chnset    0.25, "rev"
          chnset    19, "cc_rev"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
ibpm      chnget    "bpm"
gkbpm     init      40+ibpm*160
iscale    chnget    "scale"
gkscale   init      int(iscale*4+.5)
irange    chnget    "range"
gkrange   init      3+irange*18
ileap     chnget    "leap"
gkleap    init      ileap
irest     chnget    "rest"
gkrest    init      irest
irhythm   chnget    "rhythm"
gkrhythm  init      irhythm
imemory   chnget    "memory"
gkmemory  init      imemory
itrick    chnget    "trick"
gktrick   init      int(itrick*3+.5)
ibass     chnget    "bass"
gkbass    init      ibass
iinst     chnget    "inst"
gkinst    init      int(iinst*3+.5)
icho      chnget    "cho"
gkcho     init      icho
idel      chnget    "del"
gkdel     init      idel
idtime    chnget    "dtime"
gkdtime   init      30+idtime*870
irev      chnget    "rev"
gkrev     init      irev

; THE FUNCTION TABLES
gisca     ftgen     20, 0, 128, -2, \
          0, 2, 4, 5, 7, 9, 11, 0, 7, 0, 0, 0, 0, 0, 0, 0, \
          0, 2, 3, 5, 7, 8, 10, 0, 7, 0, 0, 0, 0, 0, 0, 0, \
          0, 2, 4, 7, 9, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, \
          0, 2, 4, 6, 8, 10, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, \
          0, 1, 2, 3, 4, 5, 6, 7, 8, 8, 9, 10, 11, 0, 0, 0 ; THE NOTES, AND HOW MANY THERE ARE
gimem1    ftgen     30, 0, 16, -2, 0  ; THE MEMORY: PITCHES, LENGTHS, RESTS
gimem2    ftgen     31, 0, 16, -2, .5
gimem3    ftgen     32, 0, 16, -2, 1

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

; ONE NOTE. P4 LEVEL, P5 NUMBER OF THE KEY, P6 PLACE
          instr     10
ifr       =         cpsmidinn(p5)
iin       =         i(gkinst)
          if        iin == 0 then     ; PIANO: A SOFT HAMMER ON TWO SINES AND THEIR HARMONICS
aenv      expon     1, 1.2+200/ifr*2, .01
a1        poscil    aenv, ifr
a2        poscil    aenv*aenv*.5, ifr*2.002
a3        poscil    aenv*aenv*aenv*.3, ifr*3.006
a4        poscil    aenv*aenv*aenv*.15, ifr*5.02
aout      =         (a1+a2+a3+a4)*.6
          elseif    iin == 1 then     ; FLUTE
aenv      linseg    0, .06, 1, p3-.16, .8, .1, 0
kvib      linseg    0, .3, 0, .4, 1, 1, 1
kvib      poscil    kvib*.006, 5
a1        poscil    aenv, ifr*(1+kvib)
a2        poscil    aenv*.25, ifr*2*(1+kvib)
anoi      rand      aenv*.3, 2
abr       reson     anoi, ifr*2, 200, 1
aout      =         (a1+a2+abr*.4)*.55
          elseif    iin == 2 then     ; PLUCK
aout      pluck     .8, ifr, ifr, 0, 1
          else                        ; GLASS
aenv      expon     1, 2.5, .005
a1        poscil    aenv, ifr
a2        poscil    aenv*aenv*.4, ifr*2.76
a3        poscil    aenv*aenv*aenv*.2, ifr*5.4
aout      =         (a1+a2+a3)*.6
          endif
aend      linseg    1, p3-.03, 1, .03, 0
aout      =         aout*aend*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; THE NOTE OF THE SCALE WITH THIS NUMBER, IN ANY OCTAVE
          opcode    Degree, k, k
kdeg      xin
knum      table     gkscale*16+8, 20
kdg       =         kdeg+knum*20
koct      =         int(kdg/knum)-20
kin       =         kdg%knum
kst       table     gkscale*16+kin, 20
knote     =         koct*12+kst
          xout      knote
          endop

; A PHRASE OF 16 NOTES THAT CAN COME BACK
          opcode    Memory, kkk, kk
kpos, kfresh xin
kdeg      init      3
          if        kfresh == 1 then  ; INVENT A NEW NOTE AND WRITE IT DOWN
kd1       random    0, 1
kd2       random    0, 1
kd3       random    0, 1
kd4       random    0, 1
kd5       random    0, 1
kstp      =         (kd1 < gkleap ? 2+int(kd2*4) : 1)
kdir      =         (kd3 < .5+(gkrange*.45-kdeg)/gkrange ? 1 : -1)
kdeg      limit     kdeg+kstp*kdir, 0, gkrange
klen      =         (kd4 > gkrhythm ? .5 : (kd2 < .4 ? .25 : (kd2 < .75 ? 1 : 1.5)))
          tablew    int(kdeg), kpos, 30
          tablew    klen, kpos, 31
          tablew    (kd5 > gkrest ? 1 : 0), kpos, 32
          endif
kout      table     kpos, 30
kol       table     kpos, 31
kon       table     kpos, 32
          xout      kout, kol, kon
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
iroot     =         int(12*(octcps(icps)-8)+60.5)
kpos      init      0
kfresh    init      1
kway      init      0
kshift    init      0
kphr      init      0
kwait     init      0
kwait     =         kwait-ksmps/sr*gkbpm/60
          if        kwait <= 0 then
krd       =         (kway == 1 ? 7-kpos : kpos)
kd, klen, kon Memory krd, kfresh
kdg       =         (kway == 2 ? gkrange-kd : kd)+kshift
          if        kpos == 7 then    ; THE END OF A PHRASE: GO TO THE ROOT OR THE FIFTH, AND BREATHE
kdg       =         (kphr%2 == 1 ? 0 : 4)
klen      =         2
kon       =         1
          endif
kn        Degree    int(kdg)
kv        random    .65, 1
          if        kon == 1 then
          event     "i", 10, 0, klen*60/gkbpm*1.6+.15, iamp*kv, iroot+kn, .42
          endif
          if        kpos%4 == 0 && gkbass > .02 then ; THE SECOND VOICE MOVES AGAINST THE FIRST
kbd       =         (kphr%2 == 1 && kpos == 4 ? 4 : (kpos == 0 ? 0 : 3))-7
kbn       Degree    kbd+kshift
          event     "i", 10, 0, 180/gkbpm, iamp*gkbass*.8, iroot+kbn, .6
kbn       Degree    kbd+kshift+4
          event     "i", 10, 30/gkbpm, 150/gkbpm, iamp*gkbass*.5, iroot+kbn, .7
          endif
kwait     =         kwait+klen
kpos      =         kpos+1
          if        kpos > 7 then     ; WHAT COMES NEXT?
kpos      =         0
kphr      =         kphr+1
kr1       random    0, 1
kr2       random    0, 1
kr3       random    0, 1
kfresh    =         (kr1 < gkmemory ? 0 : 1)
kway      =         (gktrick == 3 ? (kr2 < .5 ? 0 : (kr2 < .75 ? 1 : 2)) : gktrick)
kway      =         (kfresh == 1 ? 0 : kway)
kshift    =         (kfresh == 1 ? 0 : int(kr3*4)-1) ; HIGHER OR LOWER
          endif
          endif
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kbpm      Control   "bpm", 3
gkbpm     =         40+kbpm*160
kscale    Control   "scale", 4
gkscale   =         int(kscale*4+.5)
krange    Control   "range", 5
gkrange   =         3+krange*18
kleap     Control   "leap", 6
gkleap    =         kleap
krest     Control   "rest", 7
gkrest    =         krest
krhythm   Control   "rhythm", 8
gkrhythm  =         krhythm
kmemory   Control   "memory", 9
gkmemory  =         kmemory
ktrick    Control   "trick", 10
gktrick   =         int(ktrick*3+.5)
kbass     Control   "bass", 11
gkbass    =         kbass
kinst     Control   "inst", 12
gkinst    =         int(kinst*3+.5)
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
