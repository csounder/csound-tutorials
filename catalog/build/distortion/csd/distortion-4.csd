<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; distortion-4.csd: The loudspeaker
; Step 4 of 4: Build a distortion. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.667, "src"
          chnset    21, "cc_src"
          chnset    0.6, "mix"
          chnset    22, "cc_mix"
          chnset    0.469, "drive"
          chnset    23, "cc_drive"
          chnset    0.25, "kind"
          chnset    24, "cc_kind"
          chnset    0.3, "bias"
          chnset    25, "cc_bias"
          chnset    0.3, "tight"
          chnset    26, "cc_tight"
          chnset    0.5, "bass"
          chnset    27, "cc_bass"
          chnset    0.5, "mid"
          chnset    28, "cc_mid"
          chnset    0.5, "treb"
          chnset    14, "cc_treb"
          chnset    0.5, "cab"
          chnset    15, "cc_cab"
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
idrive    chnget    "drive"
gkdrive   init      1*200^idrive
ikind     chnget    "kind"
gkkind    init      int(ikind*4+.5)
ibias     chnget    "bias"
gkbias    init      ibias
itight    chnget    "tight"
gktight   init      itight
ibass     chnget    "bass"
gkbass    init      -15+ibass*30
imid      chnget    "mid"
gkmid     init      -15+imid*30
itreb     chnget    "treb"
gktreb    init      -15+itreb*30
icab      chnget    "cab"
gkcab     init      icab

; THE FUNCTION TABLES
gisrc     ftgen     1, 0, 4, -2, 0, 2, 3, 4 ; THE NUMBERS OF THE RECORDINGS
gidru     ftgen     2, 0, 0, 1, "drumloop.aif", 0, 0, 0
gigui     ftgen     3, 0, 0, 1, "guitar.aif", 0, 0, 0
gispe     ftgen     4, 0, 0, 1, "speech1.aiff", 0, 0, 0
gigan     ftgen     5, 0, 4, -2, 1, 1.1, 1.3, 2.4 ; THEIR LEVELS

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

; FIVE CURVES
          opcode    Curve, a, a
ain       xin
ax        =         ain*gkdrive
          if        gkkind == 0 then  ; HARD
aout      limit     ax, -1, 1
          elseif    gkkind == 1 then  ; SOFT
aout      =         tanh(ax)
          elseif    gkkind == 2 then  ; TUBE: THE TWO HALVES OF THE WAVE ARE NOT TREATED ALIKE
aout      =         tanh(ax+gkbias)-tanh(ax*.5-gkbias)*.35
          elseif    gkkind == 3 then  ; FUZZ: NEARLY A SQUARE WAVE
aout      =         tanh(ax*8+gkbias*3)
          else                        ; FOLDING
aout      =         sin(ax*1.57)
          endif
aout      dcblock2  aout
aout      =         aout*.5
          xout      aout
          endop

; BASS, MIDDLE AND TREBLE
          opcode    Tone, a, a
ain       xin
a1        pareq     ain, 150, ampdb(gkbass), .7, 1
a2        pareq     a1, 800, ampdb(gkmid), .7, 0
aout      pareq     a2, 3500, ampdb(gktreb), .7, 2
          xout      aout
          endop

; A GUITAR LOUDSPEAKER
          opcode    Speaker, a, a
ain       xin
a1        butterhp  ain, 75
a1        pareq     a1, 110, 1.8, 1.2, 0
a1        pareq     a1, 2800, 2, 1.5, 0
a1        butterlp  a1, 4800
a1        butterlp  a1, 5500
aout      =         ain*(1-gkcab)+a1*gkcab
          xout      aout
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
kdrive    Control   "drive", 5
gkdrive   =         1*200^kdrive
kkind     Control   "kind", 6
gkkind    =         int(kkind*4+.5)
kbias     Control   "bias", 7
gkbias    =         kbias
ktight    Control   "tight", 8
gktight   =         ktight
kbass     Control   "bass", 9
gkbass    =         -15+kbass*30
kmid      Control   "mid", 10
gkmid     =         -15+kmid*30
ktreb     Control   "treb", 11
gktreb    =         -15+ktreb*30
kcab      Control   "cab", 12
gkcab     =         kcab
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
aiL       atone     aL, 20+gktight*500
aiR       atone     aR, 20+gktight*500
awL       Curve     aiL
awR       Curve     aiR
awL       Tone      awL
awR       Tone      awR
awL       Speaker   awL
awR       Speaker   awR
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
