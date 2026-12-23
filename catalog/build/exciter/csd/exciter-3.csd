<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; exciter-3.csd: Sharper attacks
; Step 3 of 3: Build an aural exciter. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    1, "src"
          chnset    21, "cc_src"
          chnset    1, "mix"
          chnset    22, "cc_mix"
          chnset    0.57, "tune"
          chnset    23, "cc_tune"
          chnset    0.31, "drive"
          chnset    24, "cc_drive"
          chnset    0.4, "amt"
          chnset    25, "cc_amt"
          chnset    0.5, "odd"
          chnset    26, "cc_odd"
          chnset    0.504, "btune"
          chnset    27, "cc_btune"
          chnset    0, "bamt"
          chnset    28, "cc_bamt"
          chnset    0, "snap"
          chnset    14, "cc_snap"
          chnset    0, "solo"
          chnset    15, "cc_solo"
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
itune     chnget    "tune"
gktune    init      1000*9^itune
idrive    chnget    "drive"
gkdrive   init      1+idrive*29
iamt      chnget    "amt"
gkamt     init      iamt
iodd      chnget    "odd"
gkodd     init      iodd
ibtune    chnget    "btune"
gkbtune   init      40*5^ibtune
ibamt     chnget    "bamt"
gkbamt    init      ibamt
isnap     chnget    "snap"
gksnap    init      isnap
isolo     chnget    "solo"
gksolo    init      int(isolo*1+.5)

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

; NEW HARMONICS FROM THE UPPER PART
          opcode    Highs, a, a
ain       xin
aup       butterhp  ain, gktune
aup       butterhp  aup, gktune
abend     =         tanh(aup*gkdrive) ; ODD HARMONICS
aeven     =         abs(aup*gkdrive)  ; EVEN HARMONICS
aeven     =         tanh(aeven)
anew      =         abend*gkodd+aeven*(1-gkodd)
anew      butterhp  anew, gktune*1.3  ; KEEP ONLY WHAT IS ABOVE
aout      =         anew*.25
          xout      aout
          endop

; THE LOW NOTE THAT IS NOT THERE
          opcode    Lows, a, a
ain       xin
alow      butterlp  ain, gkbtune
alow      butterlp  alow, gkbtune
aharm     =         tanh(alow*8)*.4+abs(alow)*1.2 ; THE 2ND AND 3RD HARMONIC
aharm     dcblock2  aharm
aharm     butterhp  aharm, gkbtune
aharm     butterlp  aharm, gkbtune*5
          xout      aharm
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
ktune     Control   "tune", 5
gktune    =         1000*9^ktune
kdrive    Control   "drive", 6
gkdrive   =         1+kdrive*29
kamt      Control   "amt", 7
gkamt     =         kamt
kodd      Control   "odd", 8
gkodd     =         kodd
kbtune    Control   "btune", 9
gkbtune   =         40*5^kbtune
kbamt     Control   "bamt", 10
gkbamt    =         kbamt
ksnap     Control   "snap", 11
gksnap    =         ksnap
ksolo     Control   "solo", 12
gksolo    =         int(ksolo*1+.5)
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
anL       Highs     aL
anR       Highs     aR
abL       Lows      aL
abR       Lows      aR
afast     follow2   (aL+aR)*.5, .001, .05
aslow     follow2   (aL+aR)*.5, .025, .05
kahead    downsamp  (afast-aslow)/(afast+.001)
klift     portk     1+limit(kahead, 0, 1)*gksnap*3, .002
awL       =         aL*klift*(1-gksolo)+anL*gkamt*2*klift+abL*gkbamt*1.5
awR       =         aR*klift*(1-gksolo)+anR*gkamt*2*klift+abR*gkbamt*1.5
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
