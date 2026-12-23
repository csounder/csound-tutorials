<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; fm-6.csd: Two of everything, and space
; Step 6 of 6: Build an FM synthesizer. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.037, "ratio"
          chnset    21, "cc_ratio"
          chnset    0.5, "fine"
          chnset    22, "cc_fine"
          chnset    0.333, "index"
          chnset    23, "cc_index"
          chnset    0.683, "md"
          chnset    24, "cc_md"
          chnset    0.2, "ms"
          chnset    25, "cc_ms"
          chnset    0.7, "touch"
          chnset    26, "cc_touch"
          chnset    0, "fb"
          chnset    27, "cc_fb"
          chnset    0, "algo"
          chnset    28, "cc_algo"
          chnset    0, "ratio3"
          chnset    14, "cc_ratio3"
          chnset    1, "ratio4"
          chnset    15, "cc_ratio4"
          chnset    0.188, "index4"
          chnset    16, "cc_index4"
          chnset    0.422, "d4"
          chnset    17, "cc_d4"
          chnset    0.1, "att"
          chnset    18, "cc_att"
          chnset    0.827, "dec"
          chnset    19, "cc_dec"
          chnset    0.3, "sus"
          chnset    70, "cc_sus"
          chnset    0.565, "rel"
          chnset    71, "cc_rel"
          chnset    0.1, "vib"
          chnset    72, "cc_vib"
          chnset    0.25, "det"
          chnset    73, "cc_det"
          chnset    0.3, "cho"
          chnset    74, "cc_cho"
          chnset    0.15, "del"
          chnset    75, "cc_del"
          chnset    0.368, "dtime"
          chnset    76, "cc_dtime"
          chnset    0.25, "rev"
          chnset    77, "cc_rev"
          chnset    1, "learn"        ; 1 = NOT LEARNING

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
