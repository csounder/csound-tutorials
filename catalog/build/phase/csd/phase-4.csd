<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; phase-4.csd: Feedback FM
; Step 4 of 5: Build a phase distortion synthesizer. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "wave"
          chnset    21, "cc_wave"
          chnset    0.8, "bend"
          chnset    22, "cc_bend"
          chnset    0.568, "btime"
          chnset    23, "cc_btime"
          chnset    0.2, "bsus"
          chnset    24, "cc_bsus"
          chnset    0.333, "peak"
          chnset    25, "cc_peak"
          chnset    0, "fb"
          chnset    26, "cc_fb"
          chnset    0.6, "fbkey"
          chnset    27, "cc_fbkey"
          chnset    0.278, "att"
          chnset    14, "cc_att"
          chnset    0.596, "dec"
          chnset    15, "cc_dec"
          chnset    0.6, "sus"
          chnset    16, "cc_sus"
          chnset    0.525, "rel"
          chnset    17, "cc_rel"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
iwave     chnget    "wave"
gkwave    init      int(iwave*2+.5)
ibend     chnget    "bend"
gkbend    init      ibend
ibtime    chnget    "btime"
gkbtime   init      0.02*400^ibtime
ibsus     chnget    "bsus"
gkbsus    init      ibsus
ipeak     chnget    "peak"
gkpeak    init      1+ipeak*15
ifb       chnget    "fb"
gkfb      init      ifb*1.5
ifbkey    chnget    "fbkey"
gkfbkey   init      ifbkey
iatt      chnget    "att"
gkatt     init      0.001*4000^iatt
idec      chnget    "dec"
gkdec     init      0.02*300^idec
isus      chnget    "sus"
gksus     init      isus
irel      chnget    "rel"
gkrel     init      0.02*300^irel

; THE FUNCTION TABLES
gicos     ftgen     1, 0, 16384, 11, 1 ; ONE PERIOD OF A COSINE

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

; ONE LINE OF A PHASE DISTORTION SYNTHESIZER
          opcode    Line, a, kki
kcps, kbend, iwave xin
aph       phasor    kcps
          if        iwave == 0 then   ; SAW
abent     pdhalf    aph, -kbend*.96
aout      tablei    abent, 1, 1, 0, 1
          elseif    iwave == 1 then   ; PULSE: FAST, WAIT, FAST, WAIT
abent     pdclip    aph, kbend*.96, 0
aout      tablei    abent, 1, 1, 0, 1
          else                        ; RESONANT: A FASTER COSINE THAT FADES IN EVERY PERIOD
ares      =         cos(aph*6.28318*(1+kbend*(gkpeak-1)))
aout      =         1-(1-ares)*(1-aph)
          endif
aout      dcblock2  aout
          xout      aout
          endop

; A SINE THAT LISTENS TO ITSELF
          opcode    Selfish, a, kk
kcps, kfb xin
          setksmps  1
alast     init      0
aold      init      0
aph       phasor    kcps
aout      =         sin(6.28318*aph+kfb*(alast+aold)*.5) ; THE MEAN OF THE LAST TWO SAMPLES KEEPS IT CALM
aold      =         alast
alast     =         aout
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .3
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
kb        expsegr   1, i(gkbtime), .001, .1, .001
kbend     =         gkbend*(gkbsus+(1-gkbsus)*kb) ; THE BEND FALLS LIKE A FILTER ENVELOPE
kfb       =         gkfb*(1-gkfbkey*limit((octcps(kcps)-7)*.25, 0, .9))
aself     Selfish   kcps, kfb*(.4+.6*kb)
aline     Line      kcps, kbend, i(gkwave)
asig      =         aline*.6+aself*limit(gkfb*4, 0, 1)*.6
kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
gaL       =         gaL+asig*kenv*iamp
gaR       =         gaR+asig*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kwave     Control   "wave", 3
gkwave    =         int(kwave*2+.5)
kbend     Control   "bend", 4
gkbend    =         kbend
kbtime    Control   "btime", 5
gkbtime   =         0.02*400^kbtime
kbsus     Control   "bsus", 6
gkbsus    =         kbsus
kpeak     Control   "peak", 7
gkpeak    =         1+kpeak*15
kfb       Control   "fb", 8
gkfb      =         kfb*1.5
kfbkey    Control   "fbkey", 9
gkfbkey   =         kfbkey
katt      Control   "att", 11
gkatt     =         0.001*4000^katt
kdec      Control   "dec", 12
gkdec     =         0.02*300^kdec
ksus      Control   "sus", 13
gksus     =         ksus
krel      Control   "rel", 14
gkrel     =         0.02*300^krel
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
