<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; multitap-3.csd: Feedback for all of them
; Step 3 of 3: Build a multitap delay. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.333, "src"
          chnset    21, "cc_src"
          chnset    0.6, "mix"
          chnset    22, "cc_mix"
          chnset    0.492, "bpm"
          chnset    23, "cc_bpm"
          chnset    0.5, "pat"
          chnset    24, "cc_pat"
          chnset    1, "taps"
          chnset    25, "cc_taps"
          chnset    0.5, "fade"
          chnset    26, "cc_fade"
          chnset    0.9, "spread"
          chnset    27, "cc_spread"
          chnset    0.316, "fb"
          chnset    28, "cc_fb"
          chnset    0.7, "climb"
          chnset    14, "cc_climb"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
isrc      chnget    "src"
gksrc     init      int(isrc*3+.5)
imix      chnget    "mix"
gkmix     init      imix
ibpm      chnget    "bpm"
gkbpm     init      60+ibpm*120
ipat      chnget    "pat"
gkpat     init      int(ipat*4+.5)
itaps     chnget    "taps"
gktaps    init      1+itaps*7
ifade     chnget    "fade"
gkfade    init      ifade
ispread   chnget    "spread"
gkspread  init      ispread
ifb       chnget    "fb"
gkfb      init      ifb*0.95
iclimb    chnget    "climb"
gkclimb   init      -1+iclimb*2

; THE FUNCTION TABLES
gisrc     ftgen     1, 0, 4, -2, 0, 2, 3, 4 ; THE NUMBERS OF THE RECORDINGS
gidru     ftgen     2, 0, 0, 1, "drumloop.aif", 0, 0, 0
gigui     ftgen     3, 0, 0, 1, "guitar.aif", 0, 0, 0
gispe     ftgen     4, 0, 0, 1, "speech1.aiff", 0, 0, 0
gigan     ftgen     5, 0, 4, -2, 1, 1.1, 1.3, 2.4 ; THEIR LEVELS
; FIVE PATTERNS WITH EIGHT TAPS, IN SIXTEENTH NOTES
gipat     ftgen     10, 0, 64, -2, 2, 4, 6, 8, 10, 12, 14, 16, 3, 6, 9, 12, 15, 18, 21, 24, 3, 6, 8, 11, 14, 16, 19, 22, 1, 2.2, 3.7, 5.5, 7.6, 10, 12.8, 16, .7, 1.3, 2.6, 3.1, 4.9, 5.2, 6.8, 7.7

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

; FOUR SOUNDS TO WORK WITH. MIDDLE C PLAYS A RECORDING AT ITS OWN SPEED
          opcode    Source, a, k
kcps      xin
isrc      =         i(gksrc)
          if        isrc == 0 then    ; A SYNTHESIZER
a1        vco2      .5, kcps
a2        vco2      .5, kcps*1.004
kcf       expsegr   5000, .5, 900, .3, 300
aout      moogladder a1+a2, kcf, .3
          else                        ; A RECORDING IN A LOOP
ifn       table     isrc, 1
aph       phasor    kcps/261.626*ftsr(ifn)/ftlen(ifn)
aout      table3    aph, ifn, 1
          endif
ilev      table     isrc, 5
aout      =         aout*ilev
          xout      aout
          endop

; EIGHT TAPS ON ONE LINE: EACH ONE CALLS THE NEXT
          opcode    Taps, aa, akii
ain, k16, inum, ion xin
kst       table     gkpat*8+inum, 10
kst       portk     kst*k16, .05, .2
atap      vdelayx   ain, a(limit(kst, .005, 6)), 6.2, 16
kon       =         limit(gktaps-inum, 0, 1)
klev      =         kon*(1-gkfade*.9*inum/8)
kcf       =         1200*powoftwo(gkclimb*(inum-3.5)*.8) ; EVERY TAP HAS ITS OWN COLOR
aflt      butterbp  atap, kcf, kcf*1.2
kcol      =         abs(gkclimb)
atap      =         (atap*(1-kcol)+aflt*kcol*1.6)*klev
ipan      =         (inum%2 == 0 ? -1 : 1)*(1-inum*.09)
kpan      =         .5+ipan*.5*gkspread
aoL       =         atap*sqrt(1-kpan)
aoR       =         atap*sqrt(kpan)
          if        inum < 7 then
anL, anR  Taps      ain, k16, inum+1, ion
aoL       =         aoL+anL
aoR       =         aoR+anR
          endif
          xout      aoL, aoR
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .8
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
asrc      Source    kcps
kenv      madsr     .003, .1, 1, .08
gaL       =         gaL+asrc*kenv*iamp
gaR       =         gaR+asrc*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
ksrc      Control   "src", 3
gksrc     =         int(ksrc*3+.5)
kmix      Control   "mix", 4
gkmix     =         kmix
kbpm      Control   "bpm", 5
gkbpm     =         60+kbpm*120
kpat      Control   "pat", 6
gkpat     =         int(kpat*4+.5)
ktaps     Control   "taps", 7
gktaps    =         1+ktaps*7
kfade     Control   "fade", 8
gkfade    =         kfade
kspread   Control   "spread", 9
gkspread  =         kspread
kfb       Control   "fb", 10
gkfb      =         kfb*0.95
kclimb    Control   "climb", 11
gkclimb   =         -1+kclimb*2
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
afb       init      0
ain       =         (aL+aR)*.5+afb
awL, awR  Taps      ain, 15/gkbpm, 0, 0
awL       =         awL*.6
awR       =         awR*.6
afb       =         tanh((awL+awR)*.7*gkfb)
aL        =         aL*(1-gkmix)+awL*gkmix
aR        =         aR*(1-gkmix)+awR*gkmix
          outs      tanh(aL), tanh(aR) ; TANH KEEPS THE PEAKS FROM CLIPPING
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
