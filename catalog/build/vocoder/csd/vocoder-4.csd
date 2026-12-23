<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; vocoder-4.csd: Carriers and consonants
; Step 4 of 5: Build a vocoder. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "mod"
          chnset    21, "cc_mod"
          chnset    0.429, "speed"
          chnset    22, "cc_speed"
          chnset    0, "car"
          chnset    23, "cc_car"
          chnset    0.3, "det"
          chnset    24, "cc_det"
          chnset    0.333, "q"
          chnset    25, "cc_q"
          chnset    0.438, "fol"
          chnset    26, "cc_fol"
          chnset    0.5, "shift"
          chnset    27, "cc_shift"
          chnset    0.4, "hiss"
          chnset    28, "cc_hiss"
          chnset    0, "own"
          chnset    14, "cc_own"
          chnset    0.303, "att"
          chnset    15, "cc_att"
          chnset    0.435, "rel"
          chnset    16, "cc_rel"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
imod      chnget    "mod"
gkmod     init      int(imod*3+.5)
ispeed    chnget    "speed"
gkspeed   init      0.25+ispeed*1.75
icar      chnget    "car"
gkcar     init      int(icar*3+.5)
idet      chnget    "det"
gkdet     init      idet*40
iq        chnget    "q"
gkq       init      2+iq*18
ifol      chnget    "fol"
gkfol     init      2*100^ifol
ishift    chnget    "shift"
gkshift   init      -12+ishift*24
ihiss     chnget    "hiss"
gkhiss    init      ihiss
iown      chnget    "own"
gkown     init      iown
iatt      chnget    "att"
gkatt     init      0.001*2000^iatt
irel      chnget    "rel"
gkrel     init      0.02*200^irel

; THE FUNCTION TABLES
gimod     ftgen     1, 0, 4, -2, 2, 3, 4, 5
gispe     ftgen     2, 0, 0, 1, "speech1.aiff", 0, 0, 0
gihel     ftgen     3, 0, 0, 1, "hellorcb.aif", 0, 0, 0
gidru     ftgen     4, 0, 0, 1, "drumloop.aif", 0, 0, 0
giper     ftgen     5, 0, 0, 1, "perotin.aif", 0, 0, 0
gilev     ftgen     6, 0, 4, -2, 3, 1, 1.2, 2 ; THEIR LEVELS
gicos     ftgen     7, 0, 16384, 11, 1  ; COSINE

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

; THE SOUND THAT GIVES THE WORDS. IT RUNS IN A LOOP FROM THE START OF THE NOTE
          opcode    Words, a, 0
ifn       table     i(gkmod), 1
ilev      table     i(gkmod), 6
aph       phasor    gkspeed*ftsr(ifn)/ftlen(ifn)
aout      table3    aph, ifn, 1
aout      =         aout*ilev
          xout      aout
          endop

; ONE BAND OF THE VOCODER, WHICH CALLS THE NEXT ONE
          opcode    Bands, a, aaii
awords, acar, inum, imax xin
kfc       =         110*(75^(inum/(imax-1))) ; FROM 110 TO 8250 HZ
kfs       limit     kfc*semitone(gkshift), 60, 15000
a1        butterbp  awords, kfc, kfc/gkq
a1        butterbp  a1, kfc, kfc/gkq
kloud     rms       a1, 1000/i(gkfol)/6
a2        butterbp  acar, kfs, kfs/gkq
a2        butterbp  a2, kfs, kfs/gkq
aout      =         a2*kloud
          if        inum < imax-1 then
anext     Bands     awords, acar, inum+1, imax
aout      =         aout+anext
          endif
          xout      aout
          endop

; FOUR CARRIERS
          opcode    Carrier, a, k
kcps      xin
          if        i(gkcar) == 0 then
aout      vco2      .6, kcps*cent(-gkdet)
aou2      vco2      .6, kcps*cent(gkdet)
aout      =         aout+aou2
          elseif    i(gkcar) == 1 then
aout      vco2      1, kcps, 2, .15
          elseif    i(gkcar) == 2 then
aout      rand      1, 2
          else
aout      gbuzz     1, kcps, 40, 1, .85, 7
          endif
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .3
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
awords    Words
acar      Carrier   kcps
ahigh     butterhp  awords, 5000
khiss     rms       ahigh, 60
anoise    rand      1, 2
acar      =         acar+anoise*gkhiss*limit(khiss*60, 0, 1.5)
aout      Bands     awords, acar, 0, 16
aout      =         aout*22*sqrt(gkq/8)+awords*gkown*.8
kenv      madsr     i(gkatt), .1, 1, i(gkrel)
gaL       =         gaL+aout*kenv*iamp
gaR       =         gaR+aout*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kmod      Control   "mod", 3
gkmod     =         int(kmod*3+.5)
kspeed    Control   "speed", 4
gkspeed   =         0.25+kspeed*1.75
kcar      Control   "car", 5
gkcar     =         int(kcar*3+.5)
kdet      Control   "det", 6
gkdet     =         kdet*40
kq        Control   "q", 7
gkq       =         2+kq*18
kfol      Control   "fol", 8
gkfol     =         2*100^kfol
kshift    Control   "shift", 9
gkshift   =         -12+kshift*24
khiss     Control   "hiss", 10
gkhiss    =         khiss
kown      Control   "own", 11
gkown     =         kown
katt      Control   "att", 12
gkatt     =         0.001*2000^katt
krel      Control   "rel", 13
gkrel     =         0.02*200^krel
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
