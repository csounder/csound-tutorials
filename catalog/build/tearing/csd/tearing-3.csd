<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; tearing-3.csd: In both hands
; Step 3 of 3: Build tearing paper, cardboard and cloth. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "mat"
          chnset    21, "cc_mat"
          chnset    0.602, "time"
          chnset    22, "cc_time"
          chnset    0.3, "jerk"
          chnset    23, "cc_jerk"
          chnset    0.455, "size"
          chnset    24, "cc_size"
          chnset    0.567, "rise"
          chnset    25, "cc_rise"
          chnset    0.5, "rough"
          chnset    26, "cc_rough"
          chnset    0, "hand"
          chnset    27, "cc_hand"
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
imat      chnget    "mat"
gkmat     init      int(imat*4+.5)
itime     chnget    "time"
gktime    init      0.05*80^itime
ijerk     chnget    "jerk"
gkjerk    init      ijerk
isize     chnget    "size"
gksize    init      0.4*7.5^isize
irise     chnget    "rise"
gkrise    init      -1+irise*3
irough    chnget    "rough"
gkrough   init      irough
ihand     chnget    "hand"
gkhand    init      int(ihand*1+.5)
idist     chnget    "dist"
gkdist    init      idist
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
; EACH MATERIAL: FIBERS IN A SECOND, PITCH, WIDTH, BODY IN HZ, LEVEL OF THE BODY
gitear    ftgen     20, 0, 64, -2, 2600, 3300, 4200, 900, .25, 0, 0, 0, 700, 1300, 1800, 210, 1, 0, 0, 0, 1300, 1700, 2000, 420, .35, 0, 0, 0, 3600, 4600, 4500, 1900, .5, 0, 0, 0, 420, 3000, 4800, 600, .5, 0, 0, 0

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

; FIBERS BREAK
          opcode    Tear, a, kkk
kv, krise, ksz xin
kden      table     gkmat*8, 20
kfr       table     gkmat*8+1, 20
kwd       table     gkmat*8+2, 20
kbf       table     gkmat*8+3, 20
kbl       table     gkmat*8+4, 20
kup       =         powoftwo(krise)
adu       dust2     1, kden*kv+1
anoi      rand      1, 2
aev       follow2   abs(adu), .0001, .0008+.002*gkrough
abt       =         adu*1.5+anoi*aev*.9
a1        butterbp  abt, limit(kfr*kup/ksz^.4, 80, 15000), kwd
a2        reson     abt, limit(kbf*kup/ksz^.6, 40, 9000), kbf*.5, 1
aout      =         (a1*1.8+a2*kbl*2.4)*(.3+kv*.7)
          xout      aout
          endop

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
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
kx        linseg    0, i(gktime), 1, 1, 1
kj        randomi   0, 1, 5/gktime+3, 3
kjk       =         1-gkjerk+gkjerk*(kj > .45 ? 1.3 : .05) ; THE HAND STOPS AND PULLS AGAIN
          if        gkhand == 0 then
kv        =         (kx < 1 ? sin(kx*3.14159)^.4 : 0)*kjk
kri       =         kx*gkrise
          else
kv        =         kjk*(.6+.4*kj)
kph       phasor    1/gktime
kri       =         kph*gkrise
          endif
kv        portk     kv, .006
kgo       =         (gkhand == 0 ? (kx < 1 ? 1 : 0) : 1)
kgo       portk     kgo, .005
kenv      linsegr   0, .004, 1, 1, 1, .03, 0
atr       Tear      kv, kri, 261.626/kcps*gksize
at2       Tear      kv*.8, kri*.9, 261.626/kcps*gksize*1.1
gaL       =         gaL+(atr*(1-kx*.5)+at2*.3)*kgo*kenv*iamp
gaR       =         gaR+(at2*(1-kx*.5)+atr*.3)*kgo*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kmat      Control   "mat", 3
gkmat     =         int(kmat*4+.5)
ktime     Control   "time", 4
gktime    =         0.05*80^ktime
kjerk     Control   "jerk", 5
gkjerk    =         kjerk
ksize     Control   "size", 6
gksize    =         0.4*7.5^ksize
krise     Control   "rise", 7
gkrise    =         -1+krise*3
krough    Control   "rough", 8
gkrough   =         krough
khand     Control   "hand", 9
gkhand    =         int(khand*1+.5)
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
