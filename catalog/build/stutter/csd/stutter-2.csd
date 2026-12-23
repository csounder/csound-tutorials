<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; stutter-2.csd: Repeat the moment
; Step 2 of 3: Build a stutter edit. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.333, "src"
          chnset    21, "cc_src"
          chnset    1, "mix"
          chnset    22, "cc_mix"
          chnset    0.492, "bpm"
          chnset    23, "cc_bpm"
          chnset    0.333, "on"
          chnset    24, "cc_on"
          chnset    0.4, "chance"
          chnset    25, "cc_chance"
          chnset    0.5, "len"
          chnset    26, "cc_len"
          chnset    0.889, "gate"
          chnset    16, "cc_gate"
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
ion       chnget    "on"
gkon      init      int(ion*3+.5)
ichance   chnget    "chance"
gkchance  init      ichance
ilen      chnget    "len"
gklen     init      int(ilen*4+.5)
igate     chnget    "gate"
gkgate    init      0.1+igate*0.9

; THE FUNCTION TABLES
gisrc     ftgen     1, 0, 4, -2, 0, 2, 3, 4 ; THE NUMBERS OF THE RECORDINGS
gidru     ftgen     2, 0, 0, 1, "drumloop.aif", 0, 0, 0
gigui     ftgen     3, 0, 0, 1, "guitar.aif", 0, 0, 0
gispe     ftgen     4, 0, 0, 1, "speech1.aiff", 0, 0, 0
gigan     ftgen     5, 0, 4, -2, 1, 1.1, 1.3, 2.4 ; THEIR LEVELS
gilen     ftgen     11, 0, 8, -2, 1, .5, .25, .125, .0625 ; NOTE LENGTHS IN BEATS
gibuf     ftgen     12, 0, 262144, -7, 0, 262144, 0 ; THE MEMORY: ALMOST SIX SECONDS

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
kon       Control   "on", 6
gkon      =         int(kon*3+.5)
kchance   Control   "chance", 7
gkchance  =         kchance
klen      Control   "len", 8
gklen     =         int(klen*4+.5)
kgate     Control   "gate", 13
gkgate    =         0.1+kgate*0.9
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
ilen      =         262144
aw        phasor    sr/ilen           ; THE RECORDING HEAD NEVER STOPS
          tablew    (aL+aR)*.5, aw, 12, 1
kwr       downsamp  aw
kbeat     phasor    gkbpm/60
kold      init      0
ktick     =         (kbeat < kold ? 1 : 0)
kold      =         kbeat
kcount    init      0
kon       init      0
kstart    init      0
          if        ktick == 1 then
kcount    =         (kcount+1)%4
kdice     random    0, 1
kon       =         (gkon == 3 || (gkon == 1 && kcount == 3) || (gkon == 2 && kdice < gkchance) ? 1 : 0)
kstart    =         kwr*ilen          ; REMEMBER WHERE THE BEAT BEGAN
          endif
klen      table     gklen, 11
kls       =         klen*60/gkbpm     ; LENGTH OF ONE PIECE IN SECONDS
kpos      =         frac(kbeat/klen)*kls ; TIME SINCE THE PIECE BEGAN
kgate     portk     (kpos < kls*gkgate ? 1 : 0), .001
apos      =         a(kstart)+a(kpos*sr)
arep      table3    apos, 12, 0, 0, 1
kx        portk     kon, .003
awL       =         aL*(1-kx)+arep*kgate*kx
awR       =         aR*(1-kx)+arep*kgate*kx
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
