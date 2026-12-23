<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; guns-3.csd: Where was it?
; Step 3 of 3: Build guns and cannons. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "kind"
          chnset    21, "cc_kind"
          chnset    0.7, "snap"
          chnset    22, "cc_snap"
          chnset    0.6, "body"
          chnset    23, "cc_body"
          chnset    0.4, "mech"
          chnset    24, "cc_mech"
          chnset    0.45, "auto"
          chnset    25, "cc_auto"
          chnset    0.183, "km"
          chnset    26, "cc_km"
          chnset    0.4, "city"
          chnset    27, "cc_city"
          chnset    0.3, "room"
          chnset    28, "cc_room"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
ikind     chnget    "kind"
gkkind    init      int(ikind*5+.5)
isnap     chnget    "snap"
gksnap    init      isnap
ibody     chnget    "body"
gkbody    init      ibody
imech     chnget    "mech"
gkmech    init      imech
iauto     chnget    "auto"
gkauto    init      200+iauto*1000
ikm       chnget    "km"
gkkm      init      0.02*150^ikm
icity     chnget    "city"
gkcity    init      icity
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
; SIX WEAPONS: LENGTH OF THE BLAST, ITS PITCH, BRIGHTNESS, LOUDNESS OF THE MACHINE
giguns    ftgen     20, 0, 64, -2, \
          .11, 160, 7000, .8, 0, 0, 0, 0, .2, 115, 10000, .6, 0, 0, 0, 0, \
          .1, 135, 8000, 1, 0, 0, 0, 0, .9, 48, 2200, .1, 0, 0, 0, 0, \
          .35, 85, 4500, .7, 0, 0, 0, 0, .3, 900, 9000, 0, 0, 0, 0, 0, \
          0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0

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

; ONE SHOT. P4 LEVEL, P5 WEAPON, P6 PLACE
          instr     10
ilen      table     p5*8, 20
ifrq      table     p5*8+1, 20
ibri      table     p5*8+2, 20
anoi      rand      1, 2
          if        p5 == 5 then      ; A LASER: ONLY A FALLING TONE. THERE IS NO AIR IN SPACE
kf        expon     3200, ilen, 130
aenv      expon     1, ilen, .01
al1       vco2      .5, kf
al2       poscil    .6, kf*1.51
aout      =         (al1+al2)*aenv
          else
ashk      linseg    0, .0002, 1, .0016, -.8, .0015, 0, 1, 0 ; THE SHOCK: UP, DOWN, AND OVER
asnp      expon     1, .014, .001
abl       expon     1, ilen, .001
kfb       expon     ifrq*2.6, ilen*.4, ifrq*.6
atum      poscil    abl, kfb
agas      butterlp  anoi, ibri*.55
agas      =         agas*abl
aout      =         ashk*i(gksnap)*1.2+anoi*asnp*i(gksnap)*.9+(atum*1.1+agas*1.3)*i(gkbody)
aout      =         tanh(aout*2.4)
          endif
imec      table     p5*8+3, 20        ; THE MACHINE: A SPRING, A SLIDE, A BOLT
ac1       mpulse    1, 0, .045
ac2       mpulse    .7, 0, .082
ac3       mpulse    .35, 0, .31
aclk      =         ac1+ac2+ac3
am1       mode      aclk, 2350, 32
am2       mode      aclk, 3720, 40
am3       mode      aclk, 1240, 18
aout      =         aout+(am1*.02+am2*.03+am3*.01)*imec*i(gkmech)*2
aend      linseg    1, p3-.01, 1, .01, 0
aout      =         aout*p4*aend
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; THE WORLD: AIR, STREETS AND HILLS
          opcode    World, aa, aa
aiL, aiR  xin
klev      =         1/(1+gkkm*4)
kcf       =         18000/(1+gkkm*9)
aL        butterlp  aiL, kcf
aR        butterlp  aiR, kcf
ae1       vdelay3   aL+aR, 90+gkkm*60, 1500 ; WALLS AND HILLS
ae2       vdelay3   aL+aR, 210+gkkm*140, 1500
ae3       vdelay3   aL+aR, 390+gkkm*230, 1500
ae1       butterlp  ae1, 3500
ae2       butterlp  ae2, 2200
ae3       butterlp  ae3, 1400
arL, arR  reverbsc  aL+ae2*.3, aR+ae3*.3, .72+gkroom*.22, 5500-gkkm*1200
aoL       =         (aL+(ae1*.5+ae3*.3)*gkcity+arL*(.12+gkroom*.8))*(klev*.75+.25)
aoR       =         (aR+(ae2*.45+ae3*.25)*gkcity+arR*(.12+gkroom*.8))*(klev*.75+.25)
          xout      aoL, aoR
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .9
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ikind     =         i(gkkind)
idur      table     ikind*8, 20
          event_i   "i", 10, 0, idur+.7, iamp, ikind, .5
kph       init      1
kph       =         kph-gkauto/60*ksmps/sr
          if        ikind == 2 && kph <= 0 then ; AS LONG AS YOU HOLD THE KEY
kv        random    .85, 1
          event     "i", 10, 0, idur+.4, iamp*kv, ikind, .5
kph       =         kph+1
          endif
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kkind     Control   "kind", 3
gkkind    =         int(kkind*5+.5)
ksnap     Control   "snap", 4
gksnap    =         ksnap
kbody     Control   "body", 5
gkbody    =         kbody
kmech     Control   "mech", 6
gkmech    =         kmech
kauto     Control   "auto", 7
gkauto    =         200+kauto*1000
kkm       Control   "km", 8
gkkm      =         0.02*150^kkm
kcity     Control   "city", 9
gkcity    =         kcity
kroom     Control   "room", 10
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
aL, aR    World     aL, aR
          outs      tanh(aL), tanh(aR)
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
