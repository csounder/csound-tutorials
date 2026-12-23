<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; horns-3.csd: Traffic jam
; Step 3 of 3: Build horns, honks and beeps. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "kind"
          chnset    21, "cc_kind"
          chnset    0.6, "press"
          chnset    22, "cc_press"
          chnset    0.5, "tune"
          chnset    23, "cc_tune"
          chnset    0.4, "rough"
          chnset    24, "cc_rough"
          chnset    0, "beat"
          chnset    25, "cc_beat"
          chnset    0.6, "jam"
          chnset    26, "cc_jam"
          chnset    0.5, "anger"
          chnset    27, "cc_anger"
          chnset    0.15, "dist"
          chnset    28, "cc_dist"
          chnset    0.2, "room"
          chnset    14, "cc_room"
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
gkkind    init      int(ikind*6+.5)
ipress    chnget    "press"
gkpress   init      ipress
itune     chnget    "tune"
gktune    init      -12+itune*24
irough    chnget    "rough"
gkrough   init      irough
ibeat     chnget    "beat"
gkbeat    init      int(ibeat*1+.5)
ijam      chnget    "jam"
gkjam     init      1+ijam*5
ianger    chnget    "anger"
gkanger   init      ianger
idist     chnget    "dist"
gkdist    init      idist
iroom     chnget    "room"
gkroom    init      iroom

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

; ONE HORN. P4 LEVEL, P5 KIND, P6 TUNING, P7 PLACE
          instr     10
itn       =         p6*semitone(i(gktune))
irg       =         i(gkrough)
aenv      linseg    0, .012, 1, p3-.05, 1, .038, 0
kup       expon     .94, .05, 1       ; THE MEMBRANE NEEDS A MOMENT
          if        p5 == 0 then      ; CAR: TWO NOTES, A MAJOR THIRD
a1        vco2      .5, 415*itn*kup, 2, .32
a2        vco2      .5, 520*itn*kup, 2, .28
aout      =         tanh((a1+a2)*(1+irg*4))
aout      butterbp  aout, 1900, 2600
aout      =         aout*1.5
          elseif    p5 == 1 then      ; TRUCK: AIR THROUGH LONG TRUMPETS
a1        vco2      .4, 155*itn*kup
a2        vco2      .4, 196*itn*kup
a3        vco2      .4, 233*itn*kup
anoi      rand      irg*.12, 2
aout      =         tanh((a1+a2+a3)*(1.3+irg*3)+anoi)
aout      butterlp  aout, 2400
          elseif    p5 == 2 then      ; BICYCLE: A LITTLE BELL, STRUCK TWENTY TIMES
kst       linseg    26, .5, 12, 1, 12
acl       mpulse    1, 1/kst
kon       linseg    1, .38, 1, .01, 0, 1, 0
acl       =         acl*kon
a1        mode      acl, 2150*itn, 900
a2        mode      acl, 2163*itn, 900
a3        mode      acl, 5620*itn, 700
aout      =         (a1+a2*.8+a3*1.2)*.035
aenv      linseg    1, p3-.1, 1, .1, 0
          elseif    p5 == 3 then      ; A RUBBER BALL AND A BRASS HORN: AH-OO-GAH
kgl       linseg    .75, .12, 1.25, .16, .8, p3-.28, .7
a1        vco2      .7, 290*itn*kgl, 2, .2
aout      butterbp  a1, 900*kgl, 500
aout      =         tanh(aout*(2+irg*6))
          elseif    p5 == 4 then      ; A TRUCK BACKS UP
kgt       =         (frac(line:k(0, 1, 1)*1.05) < .5 ? 1 : 0)
kgt       portk     kgt, .003
a1        vco2      .5, 1240*itn, 10
aout      butterlp  a1, 4500
aout      =         aout*kgt
          elseif    p5 == 5 then      ; YOUR SOUP IS READY
kgt       =         (frac(line:k(0, 1, 1)*1.4) < .55 ? 1 : 0)
kgt       portk     kgt, .003
a1        poscil    .6, 2000*itn
aout      =         a1*kgt
          else                        ; WRONG ANSWER
a1        vco2      .5, 98*itn
a2        vco2      .5, 104*itn
aout      =         tanh((a1+a2)*(2+irg*4))
aout      butterlp  aout, 3000
          endif
aout      =         aout*aenv*p4*.8
gaL       =         gaL+aout*sqrt(1-p7)
gaR       =         gaR+aout*sqrt(p7)
          endin

; FAR AWAY MEANS SOFTER, DARKER, AND MORE ECHO THAN SOUND
          opcode    Place, aa, aa
aL, aR    xin
kcf       =         18000*(.06^gkdist)
adL       butterlp  aL, kcf
adR       butterlp  aR, kcf
klev      =         1-gkdist*.75
arL, arR  reverbsc  aL, aR, .7+gkroom*.24, 9000-gkdist*5000
aoL       =         adL*klev+arL*gkroom*(.4+gkdist*.6)
aoR       =         adR*klev+arR*gkroom*(.4+gkdist*.6)
          xout      aoL, aoR
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .5
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ilen      =         (i(gkkind) == 2 ? 1.6 : (i(gkkind) == 3 ? .75 : (i(gkkind) == 4 ? 2.86 : (i(gkkind) == 5 ? 2.14 : .25+i(gkpress)*.9))))
          event_i   "i", 10, 0, ilen, iamp, i(gkkind), icps/261.626, .5
kwait     init      .6
kwait     =         kwait-ksmps/sr
          if        gkbeat == 1 && kwait <= 0 then
kc        random    0, gkjam
kci       =         int(kc)
kpt       =         1+(kci*37%11-5)*.035
kln       random    .1, .35+gkanger*1.3
kv        random    .3, 1
kk        random    0, 1
          event     "i", 10, 0, kln, iamp*kv*.7, (kk < .18 ? 1 : 0), kpt, frac(kci*.382+.1)
krs       random    .15, 1.9
kwait     =         krs*(1.25-gkanger)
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
gkkind    =         int(kkind*6+.5)
kpress    Control   "press", 4
gkpress   =         kpress
ktune     Control   "tune", 5
gktune    =         -12+ktune*24
krough    Control   "rough", 6
gkrough   =         krough
kbeat     Control   "beat", 7
gkbeat    =         int(kbeat*1+.5)
kjam      Control   "jam", 8
gkjam     =         1+kjam*5
kanger    Control   "anger", 9
gkanger   =         kanger
kdist     Control   "dist", 10
gkdist    =         kdist
kroom     Control   "room", 11
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
aL, aR    Place     aL, aR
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
