<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; sidechain-3.csd: Order something else
; Step 3 of 3: Build a sidechainer. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "src"
          chnset    21, "cc_src"
          chnset    1, "mix"
          chnset    22, "cc_mix"
          chnset    0.492, "bpm"
          chnset    23, "cc_bpm"
          chnset    0, "trig"
          chnset    24, "cc_trig"
          chnset    0.5, "kick"
          chnset    25, "cc_kick"
          chnset    0.9, "depth"
          chnset    26, "cc_depth"
          chnset    0.133, "wait"
          chnset    27, "cc_wait"
          chnset    0.635, "rel"
          chnset    28, "cc_rel"
          chnset    0.5, "curve"
          chnset    14, "cc_curve"
          chnset    0, "what"
          chnset    15, "cc_what"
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
itrig     chnget    "trig"
gktrig    init      int(itrig*3+.5)
ikick     chnget    "kick"
gkkick    init      ikick
idepth    chnget    "depth"
gkdepth   init      idepth
iwait     chnget    "wait"
gkwait    init      iwait*150
irel      chnget    "rel"
gkrel     init      30*30^irel
icurve    chnget    "curve"
gkcurve   init      icurve
iwhat     chnget    "what"
gkwhat    init      int(iwhat*3+.5)

; THE FUNCTION TABLES
gisrc     ftgen     1, 0, 4, -2, 0, 2, 3, 4 ; THE NUMBERS OF THE RECORDINGS
gidru     ftgen     2, 0, 0, 1, "drumloop.aif", 0, 0, 0
gigui     ftgen     3, 0, 0, 1, "guitar.aif", 0, 0, 0
gispe     ftgen     4, 0, 0, 1, "speech1.aiff", 0, 0, 0
gigan     ftgen     5, 0, 4, -2, 1, 1.1, 1.3, 2.4 ; THEIR LEVELS
gitrg     ftgen     20, 0, 64, -2, \
          1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, \
          0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, \
          1, 0, 0, 1, 0, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 0, \
          0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
gaK       init      0                 ; THE KICK TRAVELS HERE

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

; THE KICK THAT GIVES THE ORDERS
          instr     10
kfall     expon     1, .045, .01
aamp      expon     1, .28, .01
abeat     poscil    aamp, 50*(1+4*kfall)
gaK       =         gaK+tanh(abeat*1.5)*.7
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
gkbpm     =         60+kbpm*120
ktrig     Control   "trig", 6
gktrig    =         int(ktrig*3+.5)
kkick     Control   "kick", 7
gkkick    =         kkick
kdepth    Control   "depth", 8
gkdepth   =         kdepth
kwait     Control   "wait", 9
gkwait    =         kwait*150
krel      Control   "rel", 10
gkrel     =         30*30^krel
kcurve    Control   "curve", 11
gkcurve   =         kcurve
kwhat     Control   "what", 12
gkwhat    =         int(kwhat*3+.5)
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
ktick     metro     gkbpm/15          ; SIXTEENTH NOTES
kn        init      -1
kgo       =         0
          if        ktick == 1 then
kn        =         (kn+1)%16
kgo       table     kn+gktrig*16, 20
          if        kgo > 0 then
          event     "i", 10, 0, .5
          endif
          endif
ksince    init      9
ksince    =         (kgo > 0 ? 0 : ksince+ksmps/sr) ; TIME SINCE THE LAST ORDER
          if        gktrig == 3 then  ; THE DRUM LOOP GIVES THE ORDERS
adrum     poscil3   1, sr/ftlen(2), 2
adlow     butterlp  adrum, 120
kdl       rms       adlow, 20
khit      trigger   kdl, .08, 0
ksince    =         (khit == 1 ? 0 : ksince)
gaK       =         gaK+adrum*.8
          endif
kx        limit     (ksince-gkwait/1000)/(gkrel/1000), 0, 1
kshape    =         kx^(.4+gkcurve*2.6) ; HOW THE SOUND COMES BACK
kduck     portk     1-(1-kshape)*gkdepth, .002
kloud     =         (gkwhat == 0 || gkwhat == 2 ? kduck : 1)
kcf       =         (gkwhat == 1 || gkwhat == 2 ? 150*(100^kduck) : 18000)
afL       moogladder aL, kcf, .25
afR       moogladder aR, kcf, .25
kwid      =         (gkwhat == 3 ? kduck : 1)
aside     delay     (afL+afR)*.5, .012
awL       =         (afL+aside*kwid*.6)*kloud+gaK*gkkick
awR       =         (afR-aside*kwid*.6)*kloud+gaK*gkkick
gaK       =         0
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
