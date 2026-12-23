<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; dynamics-5.csd: The ducker
; Step 5 of 5: Build a compressor, a limiter and a ducker. Classic style.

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
          chnset    0.52, "thr"
          chnset    23, "cc_thr"
          chnset    0.158, "rat"
          chnset    24, "cc_rat"
          chnset    0.3, "knee"
          chnset    25, "cc_knee"
          chnset    0.634, "att"
          chnset    26, "cc_att"
          chnset    0.54, "rel"
          chnset    27, "cc_rel"
          chnset    0.267, "gain"
          chnset    28, "cc_gain"
          chnset    0.95, "ceil"
          chnset    14, "cc_ceil"
          chnset    0, "duck"
          chnset    15, "cc_duck"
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
ithr      chnget    "thr"
gkthr     init      -50+ithr*50
irat      chnget    "rat"
gkrat     init      1+irat*19
iknee     chnget    "knee"
gkknee    init      iknee*20
iatt      chnget    "att"
gkatt     init      0.1*1000^iatt
irel      chnget    "rel"
gkrel     init      10*100^irel
igain     chnget    "gain"
gkgain    init      igain*30
iceil     chnget    "ceil"
gkceil    init      -20+iceil*20
iduck     chnget    "duck"
gkduck    init      iduck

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

; ATTACK AND RELEASE FOR A NUMBER OF DECIBELS
          opcode    Hand, k, kkk
kwant, katt, krel xin
know      init      0
kc        =         (kwant < know ? exp(-1000*ksmps/(sr*katt)) : exp(-1000*ksmps/(sr*krel)))
know      =         kwant+(know-kwant)*kc
          xout      know
          endop

; LOOKS FIVE MILLISECONDS AHEAD, AND NOTHING GETS PAST
          opcode    Limiter, aa, aa
aiL, aiR  xin
aboth     =         abs(aiL)+abs(aiR)
aboth     =         aboth*.55
apk       follow2   aboth, .0001, .03
kpeak     downsamp  apk
kceil     =         ampdb(gkceil)
kwant     =         (kpeak > kceil ? kceil/kpeak : 1)
kg        init      1
kg        =         (kwant < kg ? kg+(kwant-kg)*.5 : kg+(kwant-kg)*.004)
adL       delay     aiL, .005
adR       delay     aiR, .005
aoL       =         adL*a(kg)
aoR       =         adR*a(kg)
aoL       limit     aoL, -kceil, kceil
aoR       limit     aoR, -kceil, kceil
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
kthr      Control   "thr", 5
gkthr     =         -50+kthr*50
krat      Control   "rat", 6
gkrat     =         1+krat*19
kknee     Control   "knee", 7
gkknee    =         kknee*20
katt      Control   "att", 8
gkatt     =         0.1*1000^katt
krel      Control   "rel", 9
gkrel     =         10*100^krel
kgain     Control   "gain", 10
gkgain    =         kgain*30
kceil     Control   "ceil", 11
gkceil    =         -20+kceil*20
kduck     Control   "duck", 12
gkduck    =         kduck
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
ain       =         (aL+aR)*.5
apeak     follow2   ain, .0005, .02
klev      downsamp  apeak
kdb       =         dbamp(klev+.00001)
kover     =         kdb-gkthr         ; HOW FAR ABOVE THE THRESHOLD?
khalf     =         gkknee/2
          if        kover <= -khalf then
kred      =         0
          elseif    kover < khalf then ; A SOFT KNEE: THE RATIO COMES IN SLOWLY
kred      =         (1/gkrat-1)*(kover+khalf)^2/(2*gkknee+.0001)
          else
kred      =         kover*(1/gkrat-1)
          endif
khand     Hand      kred, gkatt, gkrel
kgain     =         ampdb(khand+gkgain)
aspk      poscil3   gkduck*1.6, sr/ftlen(4), 4 ; THE SPEAKER
kvox      rms       aspk, 10
kback     =         (kvox > .01 ? -14*gkduck : 0)
krad      Hand      kback, 30, 500
awL, awR  Limiter   aL*kgain*ampdb(krad)+aspk, aR*kgain*ampdb(krad)+aspk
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
