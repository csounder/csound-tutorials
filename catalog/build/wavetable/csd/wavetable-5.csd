<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; wavetable-5.csd: Three voices, a filter and space
; Step 5 of 5: Build a wavetable and scanned synthesizer. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.2, "pos"
          chnset    21, "cc_pos"
          chnset    0.8, "eamt"
          chnset    22, "cc_eamt"
          chnset    0.659, "etime"
          chnset    23, "cc_etime"
          chnset    0.15, "lamt"
          chnset    24, "cc_lamt"
          chnset    0.379, "lrate"
          chnset    25, "cc_lrate"
          chnset    0.3, "uni"
          chnset    26, "cc_uni"
          chnset    0, "kind"
          chnset    27, "cc_kind"
          chnset    0.4, "stiff"
          chnset    28, "cc_stiff"
          chnset    0.3, "damp"
          chnset    14, "cc_damp"
          chnset    0.278, "hit"
          chnset    15, "cc_hit"
          chnset    0.837, "cut"
          chnset    16, "cc_cut"
          chnset    0.2, "res"
          chnset    17, "cc_res"
          chnset    0.278, "att"
          chnset    18, "cc_att"
          chnset    0.596, "dec"
          chnset    19, "cc_dec"
          chnset    0.6, "sus"
          chnset    70, "cc_sus"
          chnset    0.525, "rel"
          chnset    71, "cc_rel"
          chnset    0.3, "cho"
          chnset    72, "cc_cho"
          chnset    0.15, "del"
          chnset    73, "cc_del"
          chnset    0.368, "dtime"
          chnset    74, "cc_dtime"
          chnset    0.25, "rev"
          chnset    75, "cc_rev"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
ipos      chnget    "pos"
gkpos     init      ipos
ieamt     chnget    "eamt"
gkeamt    init      -1+ieamt*2
ietime    chnget    "etime"
gketime   init      0.02*500^ietime
ilamt     chnget    "lamt"
gklamt    init      ilamt
ilrate    chnget    "lrate"
gklrate   init      0.05*240^ilrate
iuni      chnget    "uni"
gkuni     init      iuni*40
ikind     chnget    "kind"
gkkind    init      int(ikind*1+.5)
istiff    chnget    "stiff"
gkstiff   init      istiff
idamp     chnget    "damp"
gkdamp    init      idamp
ihit      chnget    "hit"
gkhit     init      0.05+ihit*0.9
icut      chnget    "cut"
gkcut     init      100*160^icut
ires      chnget    "res"
gkres     init      ires
iatt      chnget    "att"
gkatt     init      0.001*4000^iatt
idec      chnget    "dec"
gkdec     init      0.02*300^idec
isus      chnget    "sus"
gksus     init      isus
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
; EIGHT FRAMES OF ONE WAVETABLE, FROM SOFT TO WILD
giw1      ftgen     1, 0, 4096, 10, 1
giw2      ftgen     2, 0, 4096, 10, 1, .5, .2, .1
giw3      ftgen     3, 0, 4096, 10, 1, .6, .5, .4, .3, .2, .1
giw4      ftgen     4, 0, 4096, 10, 1, .2, .8, .1, .6, .1, .4, .1, .3
giw5      ftgen     5, 0, 4096, 10, .8, .1, .2, .9, .7, .2, .1, .3, .5, .3
giw6      ftgen     6, 0, 4096, 10, .6, 0, 0, .3, .2, .8, .9, .6, .2, .1, .3, .4
giw7      ftgen     7, 0, 4096, 10, .5, 0, .2, 0, 0, .1, .3, .5, .8, .9, .7, .4, .2
giw8      ftgen     8, 0, 4096, 10, .4, 0, 0, .3, 0, 0, 0, .4, 0, 0, .5, .6, .7, .8, .7, .6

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

; READS BETWEEN TWO FRAMES OF THE WAVETABLE
          opcode    Frames, a, kk
kcps, kpos xin
kf        limit     kpos*7, 0, 6.999
keven     =         2*int((kf+1)/2)   ; THE NEAREST FRAME WITH AN EVEN NUMBER
kodd      =         2*int(kf/2)+1     ; AND THE NEAREST ODD ONE
kmix      =         abs(kf-keven)     ; HOW FAR WE ARE FROM THE EVEN ONE
aeven     oscilikt  1, kcps, keven+1
aodd      oscilikt  1, kcps, kodd+1
aout      =         aeven*(1-kmix)+aodd*kmix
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
iamp      ampmidi   .35
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
          if        i(gkkind) == 1 then
ihit      =         int(i(gkhit)*127)
ipos      ftgentmp  0, 0, 128, -7, 0, ihit, 1, 128-ihit, 0
imass     ftgentmp  0, 0, 128, -7, 1, 128, 1
istif     ftgentmp  0, 0, 128, -7, 0, 64, .02+i(gkstiff)^2*.6, 64, 0
idamp     ftgentmp  0, 0, 128, -7, 1-i(gkdamp)^2*.02, 128, 1-i(gkdamp)^2*.02
ivel      ftgentmp  0, 0, 128, -7, 0, 128, 0
aL        scantable 1, kcps, ipos, imass, istif, idamp, ivel
aL        dcblock2  aL
aR        delay     aL, .009
          else
kpenv     expsegr   1, i(gketime), .01, .1, .01
klfo      poscil    gklamt*.5, gklrate
kpos      =         gkpos+gkeamt*kpenv+klfo ; KNOB, ENVELOPE AND LFO
kpos      mirror    kpos, 0, 1        ; TURN AROUND AT THE ENDS
a1        Frames    kcps, kpos
a2        Frames    kcps*cent(gkuni), kpos*.93
a3        Frames    kcps*cent(-gkuni), 1-(1-kpos)*.93
aL        =         a1+a2*.9
aR        =         a1+a3*.9
          endif
aL        moogladder aL, gkcut, gkres*.9
aR        moogladder aR, gkcut, gkres*.9
kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
gaL       =         gaL+aL*kenv*iamp*.8
gaR       =         gaR+aR*kenv*iamp*.8
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kpos      Control   "pos", 3
gkpos     =         kpos
keamt     Control   "eamt", 4
gkeamt    =         -1+keamt*2
ketime    Control   "etime", 5
gketime   =         0.02*500^ketime
klamt     Control   "lamt", 6
gklamt    =         klamt
klrate    Control   "lrate", 7
gklrate   =         0.05*240^klrate
kuni      Control   "uni", 8
gkuni     =         kuni*40
kkind     Control   "kind", 9
gkkind    =         int(kkind*1+.5)
kstiff    Control   "stiff", 10
gkstiff   =         kstiff
kdamp     Control   "damp", 11
gkdamp    =         kdamp
khit      Control   "hit", 12
gkhit     =         0.05+khit*0.9
kcut      Control   "cut", 13
gkcut     =         100*160^kcut
kres      Control   "res", 14
gkres     =         kres
katt      Control   "att", 15
gkatt     =         0.001*4000^katt
kdec      Control   "dec", 16
gkdec     =         0.02*300^kdec
ksus      Control   "sus", 17
gksus     =         ksus
krel      Control   "rel", 18
gkrel     =         0.02*300^krel
kcho      Control   "cho", 19
gkcho     =         kcho
kdel      Control   "del", 20
gkdel     =         kdel
kdtime    Control   "dtime", 21
gkdtime   =         30+kdtime*870
krev      Control   "rev", 22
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
