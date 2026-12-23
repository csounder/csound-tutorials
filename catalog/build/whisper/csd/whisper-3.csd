<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; whisper-3.csd: Right behind you
; Step 3 of 3: Build a whisper. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "say"
          chnset    21, "cc_say"
          chnset    0.477, "speed"
          chnset    22, "cc_speed"
          chnset    0.6, "close"
          chnset    23, "cc_close"
          chnset    0.417, "size"
          chnset    24, "cc_size"
          chnset    0.6, "sharp"
          chnset    25, "cc_sharp"
          chnset    0, "many"
          chnset    26, "cc_many"
          chnset    0.6, "circle"
          chnset    27, "cc_circle"
          chnset    0.438, "rel"
          chnset    28, "cc_rel"
          chnset    0.15, "dist"
          chnset    14, "cc_dist"
          chnset    0.2, "room"
          chnset    15, "cc_room"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
isay      chnget    "say"
gksay     init      int(isay*3+.5)
ispeed    chnget    "speed"
gkspeed   init      0.3*10^ispeed
iclose    chnget    "close"
gkclose   init      iclose
isize     chnget    "size"
gksize    init      0.8+isize*0.6
isharp    chnget    "sharp"
gksharp   init      isharp
imany     chnget    "many"
gkmany    init      1+imany*5
icircle   chnget    "circle"
gkcircle  init      icircle
irel      chnget    "rel"
gkrel     init      0.05*60^irel
idist     chnget    "dist"
gkdist    init      idist
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
; FORMANTS OF THE SOUNDS WE NEED: F1, F2, F3, THE LEVEL OF THE AIR, THE HISS, ITS PITCH, LENGTH IN MS
gisnd     ftgen     20, 0, 128, -2, \
          500, 1500, 2500, 0, 0, 0, 70, 0, 640, 1190, 2390, 1, 0, 0, 130, 0, \
          450, 880, 2300, 1, 0, 0, 170, 0, 270, 2290, 3010, 1, 0, 0, 150, 0, \
          300, 870, 2240, .9, 0, 0, 150, 0, 530, 1840, 2480, 1, 0, 0, 130, 0, \
          390, 1990, 2550, 1, 0, 0, 100, 0, 300, 1700, 2600, 0, .7, 6500, 150, 0, \
          300, 1900, 2500, .2, .6, 2000, 60, 0, 400, 1700, 2600, .1, .8, 4300, 50, 0, \
          300, 1200, 2300, .35, .1, 1000, 80, 0, 480, 1300, 1700, .9, 0, 0, 170, 0, \
          500, 1500, 2500, .7, .1, 1500, 80, 0, 300, 1300, 2500, .15, .2, 5500, 90, 0, \
          320, 1000, 2600, .7, 0, 0, 80, 0, 0, 0, 0, 0, 0, 0, 0, 0
; 0 PAUSE 1 U 2 O 3 EE 4 OO 5 E 6 I 7 S 8 K 9 T 10 M 11 ER 12 H 13 TH 14 L
gisay     ftgen     21, 0, 64, -2, \
          8, 1, 10, 0, 8, 14, 2, 7, 11, 0, 0, 0, 0, 0, -1, 0, \
          12, 4, 0, 6, 7, 0, 13, 5, 11, 0, 0, 0, 0, -1, 0, 0, \
          7, 3, 8, 11, 6, 9, 7, 0, 7, 3, 8, 11, 6, 9, 7, -1, \
          0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1
gispe     ftgen     22, 0, 0, 1, "speech1.aiff", 0, 0, 0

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

; A MOUTH FOR AIR
          opcode    Airmouth, a, akkk
ain, k1, k2, k3 xin
a1        reson     ain, k1*gksize, 110, 1
a2        reson     ain, k2*gksize, 130, 1
a3        reson     ain, k3*gksize, 190, 1
aout      =         a1*.6+a2+a3*.8
          xout      aout
          endop

; READS THE SENTENCE, ONE SOUND AFTER THE OTHER
          opcode    Speaker, a, i
iseed     xin
kn        init      0
kt        init      -iseed*900
kph       table     gksay*16+kn, 21
          if        kph < 0 then
kn        =         0
kt        =         -700              ; A PAUSE, AND AGAIN
kph       =         0
          endif
kln       table     kph*8+6, 20
kt        =         kt+1000*ksmps/sr*gkspeed*(1+iseed*.1)
          if        kt > kln then
kt        =         0
kn        =         kn+1
          endif
kp2       =         (kt < 0 ? 0 : kph)
kf1       table     kp2*8, 20
kf2       table     kp2*8+1, 20
kf3       table     kp2*8+2, 20
kav       table     kp2*8+3, 20
khs       table     kp2*8+4, 20
khf       table     kp2*8+5, 20
kf1       portk     kf1, .025, 500
kf2       portk     kf2, .025, 1500
kf3       portk     kf3, .025, 2500
kav       portk     kav, .012
khs       portk     khs, .007
anoi      rand      1, 2
avow      Airmouth  anoi*kav, kf1, kf2, kf3
ahis      butterbp  anoi, khf+200, 2200
aout      =         avow*2.2+ahis*khs*gksharp*.8
          xout      aout
          endop

; TAKES THE VOICE OUT OF A RECORDING: ONLY THE AIR REMAINS
          opcode    Hush, a, i
iseed     xin
aspe      poscil3   3, gkspeed*sr/ftlen(22), 22, frac(iseed*.23)
anoi      rand      1, 2
fvox      pvsanal   aspe, 1024, 256, 1024, 1
fair      pvsanal   anoi, 1024, 256, 1024, 1
fhsh      pvsfilter fair, fvox, 1, 30
aout      pvsynth   fhsh
aout      butterhp  aout, 500
          xout      aout
          endop

; SEVERAL PEOPLE, WHO DO NOT WAIT FOR EACH OTHER
          opcode    Crowd, aa, i
inum      xin
          if        gksay == 3 then
awsp      Hush      inum
          else
awsp      Speaker   inum
          endif
kon       limit     gkmany-inum, 0, 1
ka        jspline   gkcircle*.5, .08, .4
kpan      =         .5+(inum == 0 ? ka*.7 : (inum%2 == 0 ? .35 : -.35)+ka*.3)
kpan      limit     kpan, 0, 1
knear     =         1/(1+inum*.35)
aoL       =         awsp*kon*knear*sqrt(1-kpan)
aoR       =         awsp*kon*knear*sqrt(kpan)
          if        inum < 5 then
anL, anR  Crowd     inum+1
aoL       =         aoL+anL
aoR       =         aoR+anR
          endif
          xout      aoL, aoR
          endop

; FAR AWAY MEANS SOFTER, DARKER, AND MORE ECHO THAN SOUND
          opcode    Place, aa, aa
aL, aR    xin
kcf       =         18000*(.06^gkdist)
adL       butterlp  aL, kcf
adR       butterlp  aR, kcf
klev      =         1-gkdist*.75
arL, arR  reverbsc  aL, aR, .7+gkroom*.24, 9000-gkdist*5000
aoL       =         adL*klev+arL*gkroom*(.4+gkdist*.6)
aoR       =         adR*klev+arR*gkroom*(.4+gkdist*.6)
          xout      aoL, aoR
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
aL, aR    Crowd     0
alo       butterlp  aL, 250
alr       butterlp  aR, 250
aL        =         aL+alo*gkclose*3
aR        =         aR+alr*gkclose*3
kenv      madsr     .03, .1, 1, i(gkrel)
gaL       =         gaL+aL*kenv*iamp
gaR       =         gaR+aR*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
ksay      Control   "say", 3
gksay     =         int(ksay*3+.5)
kspeed    Control   "speed", 4
gkspeed   =         0.3*10^kspeed
kclose    Control   "close", 5
gkclose   =         kclose
ksize     Control   "size", 6
gksize    =         0.8+ksize*0.6
ksharp    Control   "sharp", 7
gksharp   =         ksharp
kmany     Control   "many", 8
gkmany    =         1+kmany*5
kcircle   Control   "circle", 9
gkcircle  =         kcircle
krel      Control   "rel", 10
gkrel     =         0.05*60^krel
kdist     Control   "dist", 11
gkdist    =         kdist
kroom     Control   "room", 12
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
aL, aR    Place     aL, aR
          outs      tanh(aL), tanh(aR)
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
