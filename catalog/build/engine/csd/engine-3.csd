<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; engine-3.csd: It drives past
; Step 3 of 3: Build an engine. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.5, "kind"
          chnset    21, "cc_kind"
          chnset    0.25, "gas"
          chnset    22, "cc_gas"
          chnset    0.5, "load"
          chnset    23, "cc_load"
          chnset    0.4, "idle"
          chnset    24, "cc_idle"
          chnset    0.286, "pipe"
          chnset    25, "cc_pipe"
          chnset    0.5, "muff"
          chnset    26, "cc_muff"
          chnset    0.3, "intake"
          chnset    27, "cc_intake"
          chnset    0, "pass"
          chnset    28, "cc_pass"
          chnset    0.579, "time"
          chnset    14, "cc_time"
          chnset    0.304, "fast"
          chnset    15, "cc_fast"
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
gkkind    init      int(ikind*4+.5)
igas      chnget    "gas"
gkgas     init      igas
iload     chnget    "load"
gkload    init      iload
iidle     chnget    "idle"
gkidle    init      iidle
ipipe     chnget    "pipe"
gkpipe    init      0.4+ipipe*2.1
imuff     chnget    "muff"
gkmuff    init      imuff
iintake   chnget    "intake"
gkintake  init      iintake
ipass     chnget    "pass"
gkpass    init      int(ipass*1+.5)
itime     chnget    "time"
gktime    init      1.5*8^itime
ifast     chnget    "fast"
gkfast    init      2+ifast*23

; THE FUNCTION TABLES
; CYLINDERS, IDLE TURNS PER MINUTE, HIGHEST TURNS, LENGTH OF THE PIPE IN METERS
gieng     ftgen     20, 0, 32, -2, 2, 950, 9000, .9, 4, 850, 6500, 1.7, 8, 650, 6200, 2.4, 6, 480, 2600, 3.6, 1, 1500, 11000, .45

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

; SOMETHING PASSES BY. THE PHASE GOES FROM 0 TO 1, AND AT .5 IT IS IN FRONT OF YOU
          opcode    Pass, aa, akk
ain, kph, kfast xin
kx        =         (kph*2-1)*kfast
kdis      =         sqrt(kx*kx+1)
adel      interp    kdis*18+1
aout      vdelay3   ain, adel, 900    ; THE WAY OF THE SOUND GETS SHORTER, THEN LONGER
aout      butterlp  aout, 16000/(1+kdis*.35)
kpan      =         .5+.5*kx/kdis
aoL       =         aout*sqrt(1-kpan)/(.5+kdis*.5)
aoR       =         aout*sqrt(kpan)/(.5+kdis*.5)
          xout      aoL, aoR
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
kcyl      table     gkkind*4, 20
klow      table     gkkind*4+1, 20
khigh     table     gkkind*4+2, 20
kgas      portk     gkgas, .25        ; IT HAS A FLYWHEEL
kun       jspline   gkidle*.035*(1.2-kgas), 2, 9
krpm      =         klow*((khigh/klow)^kgas)*(1+kun)*kcps/261.626
kfir      =         krpm/120*kcyl     ; EACH CYLINDER FIRES IN EVERY SECOND TURN
kph       phasor    krpm/120
kcy       =         int(kph*kcyl)
kold      init      -1
kv        init      1
          if        kcy != kold then
kv        random    1-gkidle*.4, 1    ; EVERY CYLINDER HAS ITS OWN MOOD
kold      =         kcy
          endif
apls      mpulse    kv, 1/kfir
aenv      follow2   apls, .0003, .004+.006*(1-kgas)
anoi      rand      1, 2
asrc      =         aenv*(1+anoi*(.3+gkload*.7))*(.6+kgas*.5+gkload*.5)
klen      table     gkkind*4+3, 20
kdl       =         klen*gkpipe/340   ; THE WAY THROUGH THE PIPE
afb       init      0
abuf      delayr    .06
atp       deltap3   limit(kdl, .001, .05)
abk       butterlp  atp, 2500*(1-gkmuff*.75)
          delayw    asrc-abk*.72      ; THE OPEN END SENDS IT BACK UPSIDE DOWN
aexh      butterlp  atp, 4200*(1-gkmuff*.8)
aexh      dcblock2  aexh
aexh      =         tanh(aexh*(1.5+gkload*4)*2)*.55
kfan      =         krpm/60*7
afan      reson     anoi, kfan*3, 400, 2
abox      butterbp  aexh, 95, 60      ; THE BODY OF THE CAR
ahiss     butterbp  anoi, 1500+2500*kgas, 2000
aout      =         aexh+abox*.9+(afan*.05+ahiss*.07*kgas)*gkintake
kenv      madsr     .05, .1, 1, .3
kph       linseg    0, i(gktime), 1, 1, 1
aL, aR    Pass      aout, kph, gkfast
aL        =         aL*gkpass+aout*.7*(1-gkpass)
aR        =         aR*gkpass+aout*.7*(1-gkpass)
gaL       =         gaL+aL*kenv*1.3*iamp
gaR       =         gaR+aR*kenv*1.3*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kkind     Control   "kind", 3
gkkind    =         int(kkind*4+.5)
kgas      Control   "gas", 4
gkgas     =         kgas
kload     Control   "load", 5
gkload    =         kload
kidle     Control   "idle", 6
gkidle    =         kidle
kpipe     Control   "pipe", 7
gkpipe    =         0.4+kpipe*2.1
kmuff     Control   "muff", 8
gkmuff    =         kmuff
kintake   Control   "intake", 9
gkintake  =         kintake
kpass     Control   "pass", 10
gkpass    =         int(kpass*1+.5)
ktime     Control   "time", 11
gktime    =         1.5*8^ktime
kfast     Control   "fast", 12
gkfast    =         2+kfast*23
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
          outs      tanh(gaL*gkvolume*gkvolume*2), tanh(gaR*gkvolume*gkvolume*2) ; TANH KEEPS A FULL CHORD FROM CLIPPING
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
