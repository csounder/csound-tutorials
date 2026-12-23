<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; bbcut-4.csd: bbcut
; Step 4 of 4: Build a breakbeat cutter. Classic style.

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
          chnset    0.421, "bpm"
          chnset    23, "cc_bpm"
          chnset    0.5, "cuts"
          chnset    24, "cc_cuts"
          chnset    0.5, "order"
          chnset    25, "cc_order"
          chnset    0.2, "roll"
          chnset    26, "cc_roll"
          chnset    0.1, "back"
          chnset    27, "cc_back"
          chnset    0, "mode"
          chnset    28, "cc_mode"
          chnset    0.333, "rep"
          chnset    14, "cc_rep"
          chnset    0.2, "stut"
          chnset    15, "cc_stut"
          chnset    0, "sspd"
          chnset    16, "cc_sspd"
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
gkbpm     init      60+ibpm*140
icuts     chnget    "cuts"
gkcuts    init      int(icuts*2+.5)
iorder    chnget    "order"
gkorder   init      iorder
iroll     chnget    "roll"
gkroll    init      iroll
iback     chnget    "back"
gkback    init      iback
imode     chnget    "mode"
gkmode    init      int(imode*1+.5)
irep      chnget    "rep"
gkrep     init      int(irep*3+.5)
istut     chnget    "stut"
gkstut    init      istut
isspd     chnget    "sspd"
gksspd    init      int(isspd*2+.5)

; THE FUNCTION TABLES
gisrc     ftgen     1, 0, 4, -2, 0, 2, 3, 4 ; THE NUMBERS OF THE RECORDINGS
gidru     ftgen     2, 0, 0, 1, "drumloop.aif", 0, 0, 0
gigui     ftgen     3, 0, 0, 1, "guitar.aif", 0, 0, 0
gispe     ftgen     4, 0, 0, 1, "speech1.aiff", 0, 0, 0
gigan     ftgen     5, 0, 4, -2, 1, 1.1, 1.3, 2.4 ; THEIR LEVELS
gicut     ftgen     11, 0, 4, -2, 4, 8, 16, 16 ; NUMBER OF PIECES
gaC       init      0                 ; THE PIECES COME HERE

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

; PLAYS ONE PIECE OF THE LOOP
          instr     10
idir      =         p5
ist       =         (idir > 0 ? p4 : p4+p3*sr)
aline     line      ist, 1, ist+sr*idir
apc       table3    aline, 2, 0, 0, 1   ; THE END IS FOLLOWED BY THE BEGINNING
aenv      linseg    0, .002, 1, p3-.008, 1, .006, 0
gaC       =         gaC+apc*aenv*p6
          endin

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
gkbpm     =         60+kbpm*140
kcuts     Control   "cuts", 6
gkcuts    =         int(kcuts*2+.5)
korder    Control   "order", 7
gkorder   =         korder
kroll     Control   "roll", 8
gkroll    =         kroll
kback     Control   "back", 9
gkback    =         kback
kmode     Control   "mode", 10
gkmode    =         int(kmode*1+.5)
krep      Control   "rep", 11
gkrep     =         int(krep*3+.5)
kstut     Control   "stut", 12
gkstut    =         kstut
ksspd     Control   "sspd", 13
gksspd    =         int(ksspd*2+.5)
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
kopen     rms       aL+aR, 10
kopen     portk     (kopen > .0005 ? 1 : 0), .02
kn        table     gkcuts, 11
kph       phasor    gkbpm/240
kpiece    =         int(kph*kn)
kls       =         240/gkbpm/kn      ; LENGTH OF ONE PIECE
          if        changed2(kpiece) == 1 then
kd1       random    0, 1
kd2       random    0, 1
kd3       random    0, 1
kpk       random    0, kn
kplay     =         (kd1 < gkorder ? int(kpk) : kpiece) ; ANOTHER PIECE, OR THE RIGHT ONE
kdir      =         (kd2 < gkback ? -1 : 1)
          if        kd3 < gkroll then ; A ROLL: THE SAME PIECE, TWO, THREE OR FOUR TIMES
knum      =         2+int(kpk)%3
ki        =         0
          while     ki < knum do
          event     "i", 10, ki*kls/knum, kls/knum, kplay/kn*ftlen(2), kdir, .4+.4*(ki+1)/knum
ki        =         ki+1
          od
          else
          event     "i", 10, 0, kls, kplay/kn*ftlen(2), kdir, .8
          endif
          endif
          if        changed2(gkbpm, gkcuts, gkrep, gkstut, gksspd) == 1 then
          reinit    Again
          endif
Again:
isub      table     i(gkcuts), 11
acut      bbcutm    (aL+aR)*.5, i(gkbpm)/60, isub*2, 4, 1, i(gkrep)+1, i(gksspd)+2, i(gkstut), 1
          rireturn
          if        gkmode == 0 then
awL       =         gaC*kopen*gkvolume*gkvolume*2
          else
awL       =         acut
          endif
awR       =         awL
gaC       =         0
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
