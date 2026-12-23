<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; harmonizer-4.csd: A choir of people
; Step 4 of 4: Build a harmonizer. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    1, "src"
          chnset    21, "cc_src"
          chnset    0.6, "mix"
          chnset    22, "cc_mix"
          chnset    0.667, "v1"
          chnset    23, "cc_v1"
          chnset    0.792, "v2"
          chnset    24, "cc_v2"
          chnset    0.333, "v3"
          chnset    25, "cc_v3"
          chnset    0.5, "l3"
          chnset    26, "cc_l3"
          chnset    0, "mode"
          chnset    27, "cc_mode"
          chnset    0, "key"
          chnset    28, "cc_key"
          chnset    0.4, "hum"
          chnset    14, "cc_hum"
          chnset    0.8, "wide"
          chnset    15, "cc_wide"
          chnset    0.2, "room"
          chnset    16, "cc_room"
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
iv1       chnget    "v1"
gkv1      init      -12+iv1*24
iv2       chnget    "v2"
gkv2      init      -12+iv2*24
iv3       chnget    "v3"
gkv3      init      -24+iv3*36
il3       chnget    "l3"
gkl3      init      il3
imode     chnget    "mode"
gkmode    init      int(imode*2+.5)
ikey      chnget    "key"
gkkey     init      int(ikey*11+.5)
ihum      chnget    "hum"
gkhum     init      ihum
iwide     chnget    "wide"
gkwide    init      iwide
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
gisrc     ftgen     1, 0, 4, -2, 0, 2, 3, 4 ; THE NUMBERS OF THE RECORDINGS
gidru     ftgen     2, 0, 0, 1, "drumloop.aif", 0, 0, 0
gigui     ftgen     3, 0, 0, 1, "guitar.aif", 0, 0, 0
gispe     ftgen     4, 0, 0, 1, "speech1.aiff", 0, 0, 0
gigan     ftgen     5, 0, 4, -2, 1, 1.1, 1.3, 2.4 ; THEIR LEVELS
giscl     ftgen     20, 0, 32, -2, \
          1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, \
          1, 0, 1, 1, 0, 1, 0, 1, 1, 0, 1, 0, 0, 0, 0, 0 ; MAJOR AND MINOR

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

; CHANGES THE PITCH WITH TWO PLAYBACK HEADS THAT TAKE TURNS
          opcode    Heads, a, akk
ain, kratio, kwin xin
kw        limit     kwin, .005, .2
aph1      phasor    (1-kratio)/kw   ; THE HEAD MOVES, AND THEN IT JUMPS BACK
aph2      =         frac(aph1+.5)
abuf      delayr    .25
a1        deltap3   .002+aph1*kw
a2        deltap3   .002+aph2*kw
          delayw    ain
aout      =         a1*sin(aph1*3.14159)^2+a2*sin(aph2*3.14159)^2
          xout      aout
          endop

; HOW HIGH IS IT? A PITCH THAT YOU CAN TRUST
          opcode    Pitch, kk, a
ain       xin
alow      butterlp  ain, 1200
kraw, kdb ptrack    alow, 512
kloud     rms       ain, 20
kgood     init      180
          if        kraw > 60 && kraw < 1000 && kloud > .008 then
kgood     =         kraw              ; ONLY WHEN IT IS LOUD ENOUGH AND MAKES SENSE
          endif
kpit      mediank   kgood, 9, 17      ; THE MIDDLE OF THE LAST VALUES: ERRORS DISAPPEAR
          xout      kpit, kloud
          endop

; HOW FAR IS IT TO THE VOICE ABOVE, INSIDE THE KEY?
          opcode    Above, k, kkk
knote, kfix, kstart xin
kdist     =         kfix
          if        gkmode > 0 then
kbase     =         (int(knote+.5)-gkkey+1200)%12
kwant     =         int(abs(kfix)+.5)
kbest     =         99
ki        =         -1
          while     ki <= 1 do        ; LOOK A SEMITONE BELOW AND ABOVE
kpc       =         (kbase+kwant+ki+24)%12
kin       table     kpc+(gkmode-1)*16, 20
          if        kin > 0 && abs(ki) < kbest then
kbest     =         abs(ki)
kdist     =         kwant+ki
          endif
ki        =         ki+1
          od
          endif
          xout      kdist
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
kv1       Control   "v1", 5
gkv1      =         -12+kv1*24
kv2       Control   "v2", 6
gkv2      =         -12+kv2*24
kv3       Control   "v3", 7
gkv3      =         -24+kv3*36
kl3       Control   "l3", 8
gkl3      =         kl3
kmode     Control   "mode", 9
gkmode    =         int(kmode*2+.5)
kkey      Control   "key", 10
gkkey     =         int(kkey*11+.5)
khum      Control   "hum", 11
gkhum     =         khum
kwide     Control   "wide", 12
gkwide    =         kwide
kroom     Control   "room", 13
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
ain       =         (aL+aR)*.5
kpit, kloud Pitch   ain
knote     =         69+12*log2(limit(kpit, 20, 9999)/440)
kd1       Above     knote, gkv1, 0
kd2       Above     knote, gkv2, 0
kd1       portk     kd1, .02
kd2       portk     kd2, .02
kh1       jspline   gkhum*.35, .5, 4
kh2       jspline   gkhum*.35, .5, 4
kh3       jspline   gkhum*.35, .5, 4
a1        Heads     ain, semitone(kd1+kh1), .06
a2        Heads     ain, semitone(kd2+kh2), .053
a3        Heads     ain, semitone(gkv3+kh3), .08
a1        vdelay3   a1, a(5+gkhum*18+kh1*6), 60
a2        vdelay3   a2, a(5+gkhum*27+kh2*6), 60
awL       =         (a1+a2*(1-gkwide)+a3*gkl3)*.7
awR       =         (a2+a1*(1-gkwide)+a3*gkl3)*.7
arL, arR  reverbsc  awL, awR, .85, 7000
awL       =         awL+arL*gkroom
awR       =         awR+arR*gkroom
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
