<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; vocoder-3.csd: Sixteen bands
; Step 3 of 5: Build a vocoder. Classic style.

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
          chnset    0.333, "q"
          chnset    25, "cc_q"
          chnset    0.438, "fol"
          chnset    26, "cc_fol"
          chnset    0.5, "shift"
          chnset    27, "cc_shift"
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
iq        chnget    "q"
gkq       init      2+iq*18
ifol      chnget    "fol"
gkfol     init      2*100^ifol
ishift    chnget    "shift"
gkshift   init      -12+ishift*24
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

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .3
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
awords    Words
acar      vco2      1, kcps
aout      Bands     awords, acar, 0, 16
aout      =         aout*22*sqrt(gkq/8)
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
kq        Control   "q", 7
gkq       =         2+kq*18
kfol      Control   "fol", 8
gkfol     =         2*100^kfol
kshift    Control   "shift", 9
gkshift   =         -12+kshift*24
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
