<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; waveshaping-5.csd: Two voices, a tone control and space
; Step 5 of 5: Build a waveshaping synthesizer. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "curve"
          chnset    21, "cc_curve"
          chnset    0.304, "drive"
          chnset    22, "cc_drive"
          chnset    0.1, "bias"
          chnset    23, "cc_bias"
          chnset    0.233, "att"
          chnset    24, "cc_att"
          chnset    0.546, "dec"
          chnset    25, "cc_dec"
          chnset    0.35, "sus"
          chnset    26, "cc_sus"
          chnset    0.6, "touch"
          chnset    27, "cc_touch"
          chnset    0.5, "h2"
          chnset    28, "cc_h2"
          chnset    0.35, "h3"
          chnset    14, "cc_h3"
          chnset    0.2, "h4"
          chnset    15, "cc_h4"
          chnset    0.3, "h5"
          chnset    16, "cc_h5"
          chnset    0.4, "cheb"
          chnset    17, "cc_cheb"
          chnset    0.511, "rel"
          chnset    18, "cc_rel"
          chnset    0.3, "det"
          chnset    19, "cc_det"
          chnset    0.792, "tone"
          chnset    70, "cc_tone"
          chnset    0.3, "cho"
          chnset    71, "cc_cho"
          chnset    0.15, "del"
          chnset    72, "cc_del"
          chnset    0.368, "dtime"
          chnset    73, "cc_dtime"
          chnset    0.25, "rev"
          chnset    74, "cc_rev"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
icurve    chnget    "curve"
gkcurve   init      int(icurve*4+.5)
idrive    chnget    "drive"
gkdrive   init      0.5+idrive*11.5
ibias     chnget    "bias"
gkbias    init      ibias
iatt      chnget    "att"
gkatt     init      0.002*1000^iatt
idec      chnget    "dec"
gkdec     init      0.05*160^idec
isus      chnget    "sus"
gksus     init      isus
itouch    chnget    "touch"
gktouch   init      itouch
ih2       chnget    "h2"
gkh2      init      ih2
ih3       chnget    "h3"
gkh3      init      ih3
ih4       chnget    "h4"
gkh4      init      ih4
ih5       chnget    "h5"
gkh5      init      ih5
icheb     chnget    "cheb"
gkcheb    init      icheb
irel      chnget    "rel"
gkrel     init      0.02*200^irel
idet      chnget    "det"
gkdet     init      idet*20
itone     chnget    "tone"
gktone    init      300*53.3333^itone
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

; FIVE CURVES
          opcode    Shape, a, ai
ain, icurve xin
          if        icurve == 0 then
aout      =         tanh(ain)         ; SOFT
          elseif    icurve == 1 then
aout      =         sin(ain*1.5708)   ; FOLD: WHAT IS TOO LOUD COMES BACK DOWN
          elseif    icurve == 2 then
aout      limit     ain, -1, 1        ; HARD: CUT OFF AT THE EDGE
          elseif    icurve == 3 then
aout      =         tanh(abs(ain))*2-1 ; RECTIFY: ONE OCTAVE HIGHER
          else
aout      =         tanh(int(ain*4)/4) ; STAIRCASE: ONLY A FEW LEVELS
          endif
          xout      aout
          endop

; THE WHOLE DESIGN OF THE LAST STEP, AS ONE OPCODE
          opcode    Voice, a, kk
kcps, kdrv xin
asin      poscil    a(kdrv), kcps
ashp      Shape     asin+gkbias*2*kdrv/gkdrive, i(gkcurve)
aone      poscil    1, kcps
achb      chebyshevpoly aone, 0, 1, gkh2, gkh3, gkh4, gkh5
achb      =         achb/(1+gkh2+gkh3+gkh4+gkh5)*limit(kdrv, 0, 1)
aout      =         ashp*(1-gkcheb)+achb*gkcheb*1.5
aout      dcblock2  aout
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
kdrv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
kdrv      =         kdrv*gkdrive*(1-gktouch*(1-ivel))+.05
aL        Voice     kcps*cent(gkdet), kdrv
aR        Voice     kcps*cent(-gkdet), kdrv
aL        butterlp  aL, gktone
aR        butterlp  aR, gktone
kenv      madsr     .005, .1, 1, i(gkrel)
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
kcurve    Control   "curve", 3
gkcurve   =         int(kcurve*4+.5)
kdrive    Control   "drive", 4
gkdrive   =         0.5+kdrive*11.5
kbias     Control   "bias", 5
gkbias    =         kbias
katt      Control   "att", 6
gkatt     =         0.002*1000^katt
kdec      Control   "dec", 7
gkdec     =         0.05*160^kdec
ksus      Control   "sus", 8
gksus     =         ksus
ktouch    Control   "touch", 9
gktouch   =         ktouch
kh2       Control   "h2", 10
gkh2      =         kh2
kh3       Control   "h3", 11
gkh3      =         kh3
kh4       Control   "h4", 12
gkh4      =         kh4
kh5       Control   "h5", 13
gkh5      =         kh5
kcheb     Control   "cheb", 14
gkcheb    =         kcheb
krel      Control   "rel", 15
gkrel     =         0.02*200^krel
kdet      Control   "det", 16
gkdet     =         kdet*20
ktone     Control   "tone", 17
gktone    =         300*53.3333^ktone
kcho      Control   "cho", 18
gkcho     =         kcho
kdel      Control   "del", 19
gkdel     =         kdel
kdtime    Control   "dtime", 20
gkdtime   =         30+kdtime*870
krev      Control   "rev", 21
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
