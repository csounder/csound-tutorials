<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; sirens-2.csd: Seven sirens
; Step 2 of 3: Build sirens and alarms. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "kind"
          chnset    21, "cc_kind"
          chnset    0.545, "low"
          chnset    22, "cc_low"
          chnset    0.465, "high"
          chnset    23, "cc_high"
          chnset    0.523, "rate"
          chnset    24, "cc_rate"
          chnset    0.6, "horn"
          chnset    25, "cc_horn"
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
ilow      chnget    "low"
gklow     init      200*7.5^ilow
ihigh     chnget    "high"
gkhigh    init      600*6.66667^ihigh
irate     chnget    "rate"
gkrate    init      0.3*10^irate
ihorn     chnget    "horn"
gkhorn    init      ihorn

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

; SEVEN WAYS TO WAKE YOU
          opcode    Siren, a, k
krel      xin
kt        timeinsts
kt        =         kt*gkrate
klo       =         gklow*krel
khi       =         gkhigh*krel
kamp      =         1
kshp      =         .4
          if        gkkind == 0 then  ; WAIL
kph       =         frac(kt*.22)
kup       =         (kph < .35 ? (kph/.35)^.6 : ((1-kph)/.65)^1.3)
          elseif    gkkind == 1 then  ; YELP
kph       =         frac(kt*3.2)
kup       =         (kph < .5 ? kph*2 : 2-kph*2)
          elseif    gkkind == 2 then  ; HIGH AND LOW, AS IN EUROPE: A FOURTH
kup       =         (frac(kt*.55) < .5 ? 0 : 1)
klo       =         435*krel
khi       =         580*krel
          elseif    gkkind == 3 then  ; AIR RAID: A HEAVY WHEEL
kph       =         frac(kt*.09)
kup       =         (kph < .5 ? 1-exp(-kph*9) : exp(-(kph-.5)*6))
klo       =         150*krel
khi       =         460*krel
          elseif    gkkind == 4 then  ; SMOKE: THREE BEEPS AND A PAUSE
kph       =         frac(kt*.25)*4
kup       =         1
khi       =         3150*krel
kamp      =         (kph < 3 && frac(kph) < .5 ? 1 : 0)
          elseif    gkkind == 5 then  ; ALARM CLOCK: FOUR BEEPS
kph       =         frac(kt)
kup       =         1
khi       =         2048*krel
kamp      =         (kph < .5 && frac(kph*8) < .5 ? 1 : 0)
          else                        ; RED ALERT ON A SPACESHIP
kph       =         frac(kt*.7)
kup       =         kph
klo       =         330*krel
khi       =         880*krel
kamp      =         (kph < .8 ? 1 : 0)
          endif
kf        =         klo*((khi/klo)^kup)
kf        portk     kf, .004, 400
kamp      portk     kamp, .003
a1        vco2      .6, kf, 2, kshp
a2        vco2      .25, kf*2.003, 2, .3
aout      =         (a1+a2*(gkkind == 3 ? 1.4 : .3))*kamp
ahrn      butterbp  aout, 1500, 1700  ; A HORN LOUDSPEAKER ON THE ROOF
ahrn      =         tanh(ahrn*3)*.6
aout      =         aout*(1-gkhorn)+ahrn*gkhorn
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .5
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
asir      Siren     kcps/261.626
kenv      madsr     .03, .1, 1, .1
gaL       =         gaL+asir*kenv*iamp
gaR       =         gaR+asir*kenv*iamp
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
klow      Control   "low", 4
gklow     =         200*7.5^klow
khigh     Control   "high", 5
gkhigh    =         600*6.66667^khigh
krate     Control   "rate", 6
gkrate    =         0.3*10^krate
khorn     Control   "horn", 7
gkhorn    =         khorn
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
