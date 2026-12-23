<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; vector-5.csd: Two walkers, a filter and space
; Step 5 of 5: Build a vector synthesizer. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.5, "x"
          chnset    21, "cc_x"
          chnset    0.5, "y"
          chnset    22, "cc_y"
          chnset    0, "wa"
          chnset    23, "cc_wa"
          chnset    0.143, "wb"
          chnset    24, "cc_wb"
          chnset    0.714, "wc"
          chnset    25, "cc_wc"
          chnset    0.571, "wd"
          chnset    26, "cc_wd"
          chnset    0.28, "det"
          chnset    27, "cc_det"
          chnset    0, "path"
          chnset    28, "cc_path"
          chnset    0.384, "lrate"
          chnset    14, "cc_lrate"
          chnset    0.6, "lsize"
          chnset    15, "cc_lsize"
          chnset    1, "x0"
          chnset    16, "cc_x0"
          chnset    0, "y0"
          chnset    17, "cc_y0"
          chnset    0.629, "wtime"
          chnset    18, "cc_wtime"
          chnset    0.807, "cut"
          chnset    19, "cc_cut"
          chnset    0.2, "res"
          chnset    70, "cc_res"
          chnset    0.423, "att"
          chnset    71, "cc_att"
          chnset    0.647, "rel"
          chnset    72, "cc_rel"
          chnset    0.3, "cho"
          chnset    73, "cc_cho"
          chnset    0.15, "del"
          chnset    74, "cc_del"
          chnset    0.368, "dtime"
          chnset    75, "cc_dtime"
          chnset    0.25, "rev"
          chnset    76, "cc_rev"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
ix        chnget    "x"
gkx       init      ix
iy        chnget    "y"
gky       init      iy
iwa       chnget    "wa"
gkwa      init      int(iwa*7+.5)
iwb       chnget    "wb"
gkwb      init      int(iwb*7+.5)
iwc       chnget    "wc"
gkwc      init      int(iwc*7+.5)
iwd       chnget    "wd"
gkwd      init      int(iwd*7+.5)
idet      chnget    "det"
gkdet     init      idet*25
ipath     chnget    "path"
gkpath    init      int(ipath*3+.5)
ilrate    chnget    "lrate"
gklrate   init      0.02*400^ilrate
ilsize    chnget    "lsize"
gklsize   init      ilsize
ix0       chnget    "x0"
gkx0      init      ix0
iy0       chnget    "y0"
gky0      init      iy0
iwtime    chnget    "wtime"
gkwtime   init      0.02*500^iwtime
icut      chnget    "cut"
gkcut     init      100*160^icut
ires      chnget    "res"
gkres     init      ires
iatt      chnget    "att"
gkatt     init      0.002*2000^iatt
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
; EIGHT WAVES
giw1      ftgen     1, 0, 8192, 10, 1 ; SINE
giw2      ftgen     2, 0, 8192, 10, 1, .5, .333, .25, .2, .167, .143, .125, .111, .1, .09, .083 ; SAWTOOTH
giw3      ftgen     3, 0, 8192, 10, 1, 0, .333, 0, .2, 0, .143, 0, .111, 0, .09 ; SQUARE
giw4      ftgen     4, 0, 8192, 10, 1, .8, 0, .6, 0, 0, 0, .5 ; ORGAN
giw5      ftgen     5, 0, 8192, 10, .3, .5, 1, .6, .2, .1, .1, .3, .4, .2 ; VOICE
giw6      ftgen     6, 0, 8192, 10, 1, 0, 0, .4, 0, 0, .3, 0, 0, 0, 0, .3, 0, 0, 0, .15 ; GLASS
giw7      ftgen     7, 0, 8192, 10, .6, .1, .2, .1, .5, .1, .1, .6, .1, .1, .5, .1, .1, .3 ; DIGITAL
giw8      ftgen     8, 0, 8192, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1 ; PULSE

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

; FOUR WAVES IN THE CORNERS OF A SQUARE
          opcode    Square, a, kkk
kcps, kx, ky xin
kx        limit     kx, 0, 1
ky        limit     ky, 0, 1
aA        poscil    1, kcps*cent(-gkdet), i(gkwa)+1
aB        poscil    1, kcps*cent(gkdet*.4), i(gkwb)+1
aC        poscil    1, kcps*cent(-gkdet*.3), i(gkwc)+1
aD        poscil    1, kcps*cent(gkdet), i(gkwd)+1
aout      =         aA*sqrt((1-kx)*(1-ky))+aB*sqrt(kx*(1-ky))+aC*sqrt((1-kx)*ky)+aD*sqrt(kx*ky)
          xout      aout
          endop

; A WALK AROUND THE POINT THAT YOU CHOSE
          opcode    Walk, kk, i
iph       xin
kph       phasor    gklrate, iph
ka        =         kph*6.2832
          if        gkpath == 0 then  ; CIRCLE
kx        =         cos(ka)
ky        =         sin(ka)
          elseif    gkpath == 1 then  ; FIGURE EIGHT
kx        =         sin(ka)
ky        =         sin(ka*2)
          elseif    gkpath == 2 then  ; LEFT AND RIGHT
kx        =         sin(ka)
ky        =         0
          else                        ; RANDOM
kx        randi     1, gklrate*4, 2
ky        randi     1, gklrate*3.3, 2
          endif
kx        =         gkx+kx*gklsize*.5
ky        =         gky+ky*gklsize*.5
          xout      kx, ky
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
iph       random    0, 1
kxL, kyL  Walk      iph
kxR, kyR  Walk      frac(iph+.5)
khome     linseg    0, i(gkwtime), 1, 1, 1
aL        Square    kcps*cent(3), gkx0+(kxL-gkx0)*khome, gky0+(kyL-gky0)*khome
aR        Square    kcps*cent(-3), gkx0+(kxR-gkx0)*khome, gky0+(kyR-gky0)*khome
aL        moogladder aL, gkcut, gkres*.9
aR        moogladder aR, gkcut, gkres*.9
kenv      madsr     i(gkatt), .1, .9, i(gkrel)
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
kx        Control   "x", 3
gkx       =         kx
ky        Control   "y", 4
gky       =         ky
kwa       Control   "wa", 5
gkwa      =         int(kwa*7+.5)
kwb       Control   "wb", 6
gkwb      =         int(kwb*7+.5)
kwc       Control   "wc", 7
gkwc      =         int(kwc*7+.5)
kwd       Control   "wd", 8
gkwd      =         int(kwd*7+.5)
kdet      Control   "det", 9
gkdet     =         kdet*25
kpath     Control   "path", 10
gkpath    =         int(kpath*3+.5)
klrate    Control   "lrate", 11
gklrate   =         0.02*400^klrate
klsize    Control   "lsize", 12
gklsize   =         klsize
kx0       Control   "x0", 13
gkx0      =         kx0
ky0       Control   "y0", 14
gky0      =         ky0
kwtime    Control   "wtime", 15
gkwtime   =         0.02*500^kwtime
kcut      Control   "cut", 16
gkcut     =         100*160^kcut
kres      Control   "res", 17
gkres     =         kres
katt      Control   "att", 18
gkatt     =         0.002*2000^katt
krel      Control   "rel", 19
gkrel     =         0.02*300^krel
kcho      Control   "cho", 20
gkcho     =         kcho
kdel      Control   "del", 21
gkdel     =         kdel
kdtime    Control   "dtime", 22
gkdtime   =         30+kdtime*870
krev      Control   "rev", 23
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
