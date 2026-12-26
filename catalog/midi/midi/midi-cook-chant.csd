<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; midi-cook-chant.csd: FOF singer, MIDI instrument
; After Steven Cook. From The Csound Catalog. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.5, "pan"
          chnset    10, "cc_pan"
          chnset    0.85, "cutoff"
          chnset    23, "cc_cutoff"
          chnset    0.1, "feedback"
          chnset    24, "cc_feedback"
          chnset    0.15, "delaysend"
          chnset    25, "cc_delaysend"
          chnset    0.4, "delaytime"
          chnset    26, "cc_delaytime"
          chnset    0.35, "delayfb"
          chnset    12, "cc_delayfb"
          chnset    0.3, "chorussend"
          chnset    27, "cc_chorussend"
          chnset    0.25, "reverbsend"
          chnset    28, "cc_reverbsend"
          chnset    0.6, "reverbtime"
          chnset    16, "cc_reverbtime"
          chnset    0.5, "attack"
          chnset    21, "cc_attack"
          chnset    0.5, "release"
          chnset    22, "cc_release"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gaChoL    init      0                 ; THE SENDS TO THE EFFECTS
gaChoR    init      0
gaDelL    init      0
gaDelR    init      0
gaRevL    init      0
gaRevR    init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
gaOutL    init      0
gaOutR    init      0

; THE FUNCTION TABLES
gisine    ftgen     1, 0, 8192, 10, 1   ; SINE
girise    ftgen     3, 0, 1024, 19, .5, .5, 270, .5 ; THE RISE OF EACH GRAIN
gif1      ftgen     11, 0, 1024, -7, 600, 256, 400, 256, 250, 256, 400, 256, 350 ; FORMANTS: A E I O U
gif2      ftgen     12, 0, 1024, -7, 1040, 256, 1620, 256, 1750, 256, 750, 256, 600
gif3      ftgen     13, 0, 1024, -7, 2250, 256, 2400, 256, 2600, 256, 2400, 256, 2400
gif4      ftgen     14, 0, 1024, -7, 2450, 256, 2800, 256, 3050, 256, 2600, 256, 2675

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

; THE DESIGN
          opcode    Voice, a, ikii
iamp, kcps, icps, iside xin
kv        randi     .5, .7, .2+iside*.5
kv        =         kv+.5
kvib      oscili    .006, 5.3, 1
kf        =         kcps*(1+kvib)
k1        tablei    kv, 11, 1
k2        tablei    kv, 12, 1
k3        tablei    kv, 13, 1
k4        tablei    kv, 14, 1
a1        fof       1, kf, k1, 0, 60, .003, .02, .007, 100, 1, 3, 3600
a2        fof       .7, kf, k2, 0, 80, .003, .02, .007, 100, 1, 3, 3600
a3        fof       .5, kf, k3, 0, 100, .003, .02, .007, 100, 1, 3, 3600
a4        fof       .4, kf, k4, 0, 120, .003, .02, .007, 100, 1, 3, 3600
aout      =         (a1+a2+a3+a4)*iamp
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   0.14
kbend     pchbend                     ; -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
iatt      chnget    "attack"          ; A FADER IN THE MIDDLE: AS DESIGNED
irls      chnget    "release"
kenv      madsr     limit(.1*300^(2*iatt-1), 0, 6), .1, 1, limit(.3*30^(2*irls-1), 0, 12) ; ATTACK, DECAY, SUSTAIN, RELEASE
; THE DESIGN, TWICE: A LITTLE FLAT ON THE LEFT, A LITTLE SHARP ON THE RIGHT
aL        Voice     iamp, kcps*0.9984, icps*0.9984, 0
aR        Voice     iamp, kcps*1.0016, icps*1.0016, 1
gaL       =         gaL+aL*kenv
gaR       =         gaR+aR*kenv
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
gkvol     Control   "volume", 2
gkpan     Control   "pan", 3
gkcut     Control   "cutoff", 4
gkfb      Control   "feedback", 5
gkdsend   Control   "delaysend", 6
gkdtime   Control   "delaytime", 7
gkdfb     Control   "delayfb", 8
gkcsend   Control   "chorussend", 9
gkrsend   Control   "reverbsend", 10
gkrtime   Control   "reverbtime", 11
gkatt     Control   "attack", 12
gkrel     Control   "release", 13
          endin

          instr     91                ; WARMTH, MOOG FILTER, VOLUME, PAN AND SENDS
idrive    =         1.8
aL        dcblock2  gaL               ; TAKES AWAY ANY DC OFFSET
aR        dcblock2  gaR
aL        =         tanh(aL*idrive)/idrive ; A LITTLE TANH DISTORTION
aR        =         tanh(aR*idrive)/idrive
kcf       =         40*powoftwo(gkcut*8.9) ; 40 HZ TO 19000 HZ
aL        moogladder aL, kcf, gkfb*.95
aR        moogladder aR, kcf, gkfb*.95
kvol      =         gkvol*gkvol*3     ; A CURVE THAT FEELS EVEN
aL        =         aL*kvol*sqrt(2*(1-gkpan))
aR        =         aR*kvol*sqrt(2*gkpan)
gaChoL    =         gaChoL+aL*gkcsend
gaChoR    =         gaChoR+aR*gkcsend
gaDelL    =         gaDelL+aL*gkdsend
gaDelR    =         gaDelR+aR*gkdsend
gaRevL    =         gaRevL+aL*gkrsend
gaRevR    =         gaRevR+aR*gkrsend
gaOutL    =         aL
gaOutR    =         aR
gaL       =         0
gaR       =         0
          endin

          instr     92                ; GLOBAL CHORUS: FOUR MOVING DELAYS
alfo1     poscil    2.5, .31          ; MILLISECONDS
alfo2     poscil    2.5, .43, -1, .25
alfo3     poscil    2.1, .37, -1, .5
alfo4     poscil    2.1, .53, -1, .75
a1        vdelay3   gaChoL, 12+alfo1, 50
a2        vdelay3   gaChoL, 19+alfo2, 50
a3        vdelay3   gaChoR, 14+alfo3, 50
a4        vdelay3   gaChoR, 22+alfo4, 50
aL        =         (a1+a2*.7+a4*.4)*.7
aR        =         (a3+a4*.7+a2*.4)*.7
gaOutL    =         gaOutL+aL
gaOutR    =         gaOutR+aR
gaDelL    =         gaDelL+aL*gkdsend ; THE CHORUS GOES TO THE DELAY
gaDelR    =         gaDelR+aR*gkdsend
gaRevL    =         gaRevL+aL*gkrsend ; AND TO THE REVERB
gaRevR    =         gaRevR+aR*gkrsend
gaChoL    =         0
gaChoR    =         0
          endin

          instr     93                ; GLOBAL STEREO DELAY WITH FEEDBACK
atime     interp    .02+gkdtime*1.2   ; 20 MS TO 1.22 SECONDS
aL        init      0
aR        init      0
abufL     delayr    2
aLold     deltap3   atime
          delayw    gaDelL+aR*gkdfb*.95 ; THE SIDES CROSS ON EACH REPEAT
abufR     delayr    2
aRold     deltap3   atime
          delayw    gaDelR+aL*gkdfb*.95
aL        tone      aLold, 5000       ; EACH REPEAT IS A LITTLE DARKER
aR        tone      aRold, 5000
gaOutL    =         gaOutL+aL
gaOutR    =         gaOutR+aR
gaRevL    =         gaRevL+aL*gkrsend
gaRevR    =         gaRevR+aR*gkrsend
gaDelL    =         0
gaDelR    =         0
          endin

          instr     94                ; GLOBAL REVERB
aL, aR    reverbsc  gaRevL, gaRevR, .5+gkrtime*.48, 9000
gaOutL    =         gaOutL+aL
gaOutR    =         gaOutR+aR
gaRevL    =         0
gaRevR    =         0
          endin

          instr     95                ; OUTPUT
          outs      tanh(gaOutL), tanh(gaOutR) ; TANH AGAIN: CHORDS NEVER CLIP
          endin

</CsInstruments>
<CsScore>
; THE CONTROLS AND THE EFFECTS ARE ALWAYS ON
i 90 0 z
i 91 0 z
i 92 0 z
i 93 0 z
i 94 0 z
i 95 0 z
</CsScore>
</CsoundSynthesizer>
