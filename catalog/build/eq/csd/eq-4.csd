<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; eq-4.csd: An equalizer that listens
; Step 4 of 4: Build a parametric equalizer. Classic style.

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
          chnset    0.367, "f1"
          chnset    23, "cc_f1"
          chnset    0.5, "g1"
          chnset    24, "cc_g1"
          chnset    0.454, "f2"
          chnset    25, "cc_f2"
          chnset    0.75, "g2"
          chnset    26, "cc_g2"
          chnset    0.436, "q2"
          chnset    27, "cc_q2"
          chnset    0.516, "f3"
          chnset    28, "cc_f3"
          chnset    0.5, "g3"
          chnset    14, "cc_g3"
          chnset    0.326, "q3"
          chnset    15, "cc_q3"
          chnset    0, "hp"
          chnset    16, "cc_hp"
          chnset    1, "lp"
          chnset    17, "cc_lp"
          chnset    0, "dyn"
          chnset    18, "cc_dyn"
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
if1       chnget    "f1"
gkf1      init      40*20^if1
ig1       chnget    "g1"
gkg1      init      -18+ig1*36
if2       chnget    "f2"
gkf2      init      150*40^if2
ig2       chnget    "g2"
gkg2      init      -18+ig2*36
iq2       chnget    "q2"
gkq2      init      0.3*40^iq2
if3       chnget    "f3"
gkf3      init      800*17.5^if3
ig3       chnget    "g3"
gkg3      init      -18+ig3*36
iq3       chnget    "q3"
gkq3      init      0.3*40^iq3
ihp       chnget    "hp"
gkhp      init      20*30^ihp
ilp       chnget    "lp"
gklp      init      1000*20^ilp
idyn      chnget    "dyn"
gkdyn     init      idyn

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

; THE WHOLE EQUALIZER
          opcode    Equalizer, a, akkk
ain, kg1, kg2, kg3 xin
a1        butterhp  ain, gkhp
a1        pareq     a1, gkf1, ampdb(kg1), .7, 1
a1        pareq     a1, gkf2, ampdb(kg2), gkq2
a1        pareq     a1, gkf3, ampdb(kg3), gkq3
aout      butterlp  a1, gklp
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
kf1       Control   "f1", 5
gkf1      =         40*20^kf1
kg1       Control   "g1", 6
gkg1      =         -18+kg1*36
kf2       Control   "f2", 7
gkf2      =         150*40^kf2
kg2       Control   "g2", 8
gkg2      =         -18+kg2*36
kq2       Control   "q2", 9
gkq2      =         0.3*40^kq2
kf3       Control   "f3", 10
gkf3      =         800*17.5^kf3
kg3       Control   "g3", 11
gkg3      =         -18+kg3*36
kq3       Control   "q3", 12
gkq3      =         0.3*40^kq3
khp       Control   "hp", 13
gkhp      =         20*30^khp
klp       Control   "lp", 14
gklp      =         1000*20^klp
kdyn      Control   "dyn", 15
gkdyn     =         kdyn
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
kloud     rms       (aL+aR)*.5, 15
kact      portk     limit(kloud*8, 0, 1), .03
kact      =         1-gkdyn+gkdyn*kact
awL       Equalizer aL, gkg1*kact, gkg2*kact, gkg3*kact
awR       Equalizer aR, gkg1*kact, gkg2*kact, gkg3*kact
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
