<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; granular-5.csd: Fill the room
; Step 5 of 5: Build a granular synthesizer. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "smp"
          chnset    21, "cc_smp"
          chnset    0.2, "pos"
          chnset    22, "cc_pos"
          chnset    0.367, "scan"
          chnset    23, "cc_scan"
          chnset    0.661, "dens"
          chnset    24, "cc_dens"
          chnset    0.66, "gsize"
          chnset    25, "cc_gsize"
          chnset    0, "shape"
          chnset    26, "cc_shape"
          chnset    0.619, "jpos"
          chnset    27, "cc_jpos"
          chnset    0.004, "jpit"
          chnset    28, "cc_jpit"
          chnset    0.5, "jtim"
          chnset    14, "cc_jtim"
          chnset    0.8, "width"
          chnset    15, "cc_width"
          chnset    0, "rprob"
          chnset    16, "cc_rprob"
          chnset    0.344, "att"
          chnset    17, "cc_att"
          chnset    0.596, "rel"
          chnset    18, "cc_rel"
          chnset    0.3, "cho"
          chnset    19, "cc_cho"
          chnset    0.15, "del"
          chnset    70, "cc_del"
          chnset    0.368, "dtime"
          chnset    71, "cc_dtime"
          chnset    0.25, "rev"
          chnset    72, "cc_rev"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
ismp      chnget    "smp"
gksmp     init      int(ismp*3+.5)
ipos      chnget    "pos"
gkpos     init      ipos
iscan     chnget    "scan"
gkscan    init      -1+iscan*3
idens     chnget    "dens"
gkdens    init      2*60^idens
igsize    chnget    "gsize"
gkgsize   init      5*80^igsize
ishape    chnget    "shape"
gkshape   init      int(ishape*3+.5)
ijpos     chnget    "jpos"
gkjpos    init      0.1*10000^ijpos
ijpit     chnget    "jpit"
gkjpit    init      ijpit*12
ijtim     chnget    "jtim"
gkjtim    init      ijtim
iwidth    chnget    "width"
gkwidth   init      iwidth
irprob    chnget    "rprob"
gkrprob   init      irprob
iatt      chnget    "att"
gkatt     init      0.005*800^iatt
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
gisam     ftgen     1, 0, 4, -2, 2, 3, 4, 5 ; THE NUMBERS OF THE SAMPLES
gisan     ftgen     2, 0, 0, 1, "santur1.aiff", 0, 0, 0
gispe     ftgen     3, 0, 0, 1, "speech1.aiff", 0, 0, 0
giper     ftgen     4, 0, 0, 1, "perotin.aif", 0, 0, 0
giflu     ftgen     5, 0, 0, 1, "stoneflute.aif", 0, 0, 0
giwin     ftgen     6, 0, 4, -2, 7, 8, 9, 10 ; THE NUMBERS OF THE SHAPES
gibell    ftgen     7, 0, 1024, 20, 6, 1 ; BELL
gisoft    ftgen     8, 0, 1024, 20, 2, 1 ; SOFT
gifall    ftgen     9, 0, 1024, 7, 0, 20, 1, 1004, 0 ; FALLING
girise    ftgen     10, 0, 1024, 7, 0, 1004, 1, 20, 0 ; RISING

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

; ONE GRAIN IS ONE VERY SHORT NOTE
          instr     10
ifn       =         p4
ipos      =         p5
irat      =         p6
ipan      =         p7
iwin      =         p8
ilen      =         ftlen(ifn)
awin      poscil    p9, 1/p3, iwin    ; THE SHAPE OF THE GRAIN
aread     line      ipos*ftsr(ifn), 1, (ipos+irat)*ftsr(ifn)
agr       table3    aread, ifn, 0, 0, 1
gaL       =         gaL+agr*awin*sqrt(1-ipan)
gaR       =         gaR+agr*awin*sqrt(ipan)
          endin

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
ifn       table     i(gksmp), 1
ilen      =         ftlen(ifn)/ftsr(ifn)
krat      =         kcps/261.6
kwalk     init      0
kwalk     =         kwalk+gkscan*ksmps/sr ; SCAN 1 IS THE NORMAL SPEED, 0 STANDS STILL
kpos      =         gkpos*ilen+kwalk
kpos      wrap      kpos, 0, ilen
kwin      table     gkshape, 6
kenv      madsr     i(gkatt), .1, 1, i(gkrel)
ktick     metro     gkdens
kp        random    -gkjpos/1000, gkjpos/1000
kp        wrap      kpos+kp, 0, ilen
kt        random    -gkjpit, gkjpit
kd        random    0, gkjtim/gkdens
kpr       random    0, 1
ks        random    .5-gkwidth*.5, .5+gkwidth*.5 ; A PLACE FOR EACH GRAIN
kdir      =         (kpr < gkrprob ? -1 : 1)
          schedkwhen ktick, 0, 0, 10, kd, gkgsize/1000, ifn, kp, krat*semitone(kt)*kdir, ks, kwin, kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
ksmp      Control   "smp", 3
gksmp     =         int(ksmp*3+.5)
kpos      Control   "pos", 4
gkpos     =         kpos
kscan     Control   "scan", 5
gkscan    =         -1+kscan*3
kdens     Control   "dens", 6
gkdens    =         2*60^kdens
kgsize    Control   "gsize", 7
gkgsize   =         5*80^kgsize
kshape    Control   "shape", 8
gkshape   =         int(kshape*3+.5)
kjpos     Control   "jpos", 9
gkjpos    =         0.1*10000^kjpos
kjpit     Control   "jpit", 10
gkjpit    =         kjpit*12
kjtim     Control   "jtim", 11
gkjtim    =         kjtim
kwidth    Control   "width", 12
gkwidth   =         kwidth
krprob    Control   "rprob", 13
gkrprob   =         krprob
katt      Control   "att", 14
gkatt     =         0.005*800^katt
krel      Control   "rel", 15
gkrel     =         0.02*300^krel
kcho      Control   "cho", 16
gkcho     =         kcho
kdel      Control   "del", 17
gkdel     =         kdel
kdtime    Control   "dtime", 18
gkdtime   =         30+kdtime*870
krev      Control   "rev", 19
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
