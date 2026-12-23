<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; owlwolf-4.csd: The pack and the night
; Step 4 of 4: Build an owl and a wolf. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "who"
          chnset    21, "cc_who"
          chnset    0.25, "breath"
          chnset    22, "cc_breath"
          chnset    0.5, "dark"
          chnset    23, "cc_dark"
          chnset    0.455, "top"
          chnset    24, "cc_top"
          chnset    0.596, "lng"
          chnset    25, "cc_lng"
          chnset    0.4, "wav"
          chnset    26, "cc_wav"
          chnset    0.6, "wolves"
          chnset    27, "cc_wolves"
          chnset    0.2, "night"
          chnset    28, "cc_night"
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
iwho      chnget    "who"
gkwho     init      int(iwho*2+.5)
ibreath   chnget    "breath"
gkbreath  init      ibreath
idark     chnget    "dark"
gkdark    init      idark
itop      chnget    "top"
gktop     init      3+itop*11
ilng      chnget    "lng"
gklng     init      0.5*12^ilng
iwav      chnget    "wav"
gkwav     init      iwav
iwolves   chnget    "wolves"
gkwolves  init      1+iwolves*5
inight    chnget    "night"
gknight   init      inight
idist     chnget    "dist"
gkdist    init      idist
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
gicos     ftgen     1, 0, 16384, 11, 1  ; COSINE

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

; ONE HOOT. P4 LEVEL, P5 PITCH, P6 PLACE
          instr     10
kmove     linseg    .94, .06, 1.02, p3-.06, .95
aenv      linseg    0, .05, 1, p3-.15, .8, .1, 0
a1        poscil    1, p5*kmove
a2        poscil    .12*(1.2-gkdark), p5*kmove*2
a3        poscil    .1*(1.2-gkdark), p5*kmove*3
anoi      pinker
abr       reson     anoi, p5*kmove, 60, 1
aout      =         (a1+a2+a3)*.6+abr*gkbreath*1.4
aout      =         aout*aenv*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; ONE HOWL. P4 LEVEL, P5 PITCH, P6 PLACE, P7 WAVER
          instr     11
itop      =         p5*semitone(i(gktop))
kf        transeg   p5*.7, .5, -3, itop, p3*.5, 0, itop*.97, p3*.5-.5, 2, p5*.75
kwav      jspline   .012+.03*gkwav, .7, 4
kvib      poscil    .008*gkwav, 5.2
kbreak    linseg    1, .22+p7, 1, .01, 1.06, .06, 1, 1, 1 ; THE VOICE BREAKS
kfrq      =         kf*(1+kwav+kvib)*kbreak
asrc      gbuzz     1, kfrq, 18, 1, .45*(1.3-gkdark*.7), 1
kopen     linseg    0, p3*.3, 1, p3*.4, 1, p3*.3, 0 ; THE MOUTH: FROM U TO A AND BACK
a1        reson     asrc, 380+280*kopen, 130, 1
a2        reson     asrc, 800+350*kopen, 160, 1
a3        reson     asrc, 2500, 250, 1
anoi      pinker
abr       reson     anoi, 900+500*kopen, 500, 1
aenv      linseg    0, .25, .8, p3*.5, 1, p3*.5-.25, 0
aout      =         (asrc*.25+a1*1.6+a2+a3*.3+abr*gkbreath*.5)*aenv*p4*.8
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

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

; THE CRICKETS FAR AWAY
          opcode    Night, a, 0
kp1       phasor    3.1
kp2       phasor    2.7
a1        poscil    (frac(kp1*6) < .5 && kp1 < .5 ? 1 : 0), 4500
a2        poscil    (frac(kp2*6) < .5 && kp2 < .5 ? .7 : 0), 4170
anoi      pinker
aout      =         (a1+a2)*.012+tone(anoi, 300)*.05
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .5
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
          if        i(gkwho) == 0 then
iow       =         350*icps/261.626
          event_i   "i", 10, 0, .18, iamp*.7, iow, .5
          event_i   "i", 10, .25, .16, iamp*.7, iow, .5
          event_i   "i", 10, .7, .5, iamp, iow, .5
          event_i   "i", 10, 1.55, .38, iamp*.85, iow*.99, .5
          event_i   "i", 10, 2.2, .38, iamp*.8, iow*.99, .5
          elseif    i(gkwho) == 1 then
          event_i   "i", 11, 0, i(gklng)+1.5, iamp, icps, .5, 0
          else
inum      =         int(i(gkwolves)+.5)
ik        =         0
          while     ik < inum do
ioff      random    -4, 4
iwhen     random    0, 2.5
ipan      random    0, 1
ilen      random    1, 2.5
          event_i   "i", 11, (ik == 0 ? 0 : iwhen), i(gklng)+ilen, iamp*(ik == 0 ? 1 : .55), icps*semitone(ik == 0 ? 0 : ioff), (ik == 0 ? .5 : ipan), .2
ik        =         ik+1
          od
          endif
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kwho      Control   "who", 3
gkwho     =         int(kwho*2+.5)
kbreath   Control   "breath", 4
gkbreath  =         kbreath
kdark     Control   "dark", 5
gkdark    =         kdark
ktop      Control   "top", 6
gktop     =         3+ktop*11
klng      Control   "lng", 7
gklng     =         0.5*12^klng
kwav      Control   "wav", 8
gkwav     =         kwav
kwolves   Control   "wolves", 9
gkwolves  =         1+kwolves*5
knight    Control   "night", 10
gknight   =         knight
kdist     Control   "dist", 11
gkdist    =         kdist
kroom     Control   "room", 12
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
aL, aR    Place     aL, aR
anight    Night
          outs      tanh(aL+anight*gknight*2), tanh(aR+anight*gknight*2)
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
