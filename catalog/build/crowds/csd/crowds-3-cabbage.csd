<Cabbage>
form caption("Build applause and a roaring crowd 3") size(742, 410), colour(20, 22, 42), pluginId("J2cw")
label bounds(14, 12, 460, 20) text("The stadium") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Crowd People", "Crowd Claps", "Crowd Voices", "Crowd Excited", "Crowd Together", "Crowd Whistles", "Crowd Mood", "Time Rises", "Time Ends", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("people") range(0, 1, 0.67, 1, 0.001) text("People") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_people") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("clap") range(0, 1, 0.8, 1, 0.001) text("Claps") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_clap") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("voice") range(0, 1, 0.3, 1, 0.001) text("Voices") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_voice") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("joy") range(0, 1, 0.5, 1, 0.001) text("Excited") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_joy") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("sync") range(0, 1, 0, 1, 0.001) text("Together") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_sync") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("whist") range(0, 1, 0.2, 1, 0.001) text("Whistles") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_whist") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("talk") range(0, 1, 0.5, 1, 0.001) text("Mood") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_talk") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("att") range(0, 1, 0.602, 1, 0.001) text("Rises") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_att") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("rel") range(0, 1, 0.685, 1, 0.001) text("Ends") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_rel") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("dist") range(0, 1, 0.15, 1, 0.001) text("Distance") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_dist") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("room") range(0, 1, 0.2, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_room") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; crowds-3.csd: The stadium
; Step 3 of 3: Build applause and a roaring crowd. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1


gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
ipeople   chnget    "people"
gkpeople  init      1*5000^ipeople
iclap     chnget    "clap"
gkclap    init      iclap
ivoice    chnget    "voice"
gkvoice   init      ivoice
ijoy      chnget    "joy"
gkjoy     init      ijoy
isync     chnget    "sync"
gksync    init      isync
iwhist    chnget    "whist"
gkwhist   init      iwhist
italk     chnget    "talk"
gktalk    init      int(italk*2+.5)
iatt      chnget    "att"
gkatt     init      0.05*100^iatt
irel      chnget    "rel"
gkrel     init      0.2*40^irel
idist     chnget    "dist"
gkdist    init      idist
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
gisin     ftgen     1, 0, 16384, 10, 1  ; SINE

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

; ONE PERSON CLAPS. P4 LEVEL, P5 PITCH, P6 PLACE
          instr     10
acl       linseg    0, .0006, 1, .004, 0, 1, 0
aen       expon     1, .05, .001
anoi      rand      1, 2
aex       =         acl*anoi+anoi*aen*.2
a1        reson     aex, 1150*p5, 450, 1
a2        reson     aex, 2350*p5, 900, 1
aout      =         (a1*2+a2*1.3+aex*.3)*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; THE PEOPLE CLOSE TO YOU: EIGHT OF THEM, EACH WITH A TEMPO AND TWO HANDS
          opcode    Person, 0, kki
klev, kjoy, inum xin
ipt       =         .8+frac(inum*.618)*.5
ipl       =         .08+frac(inum*.382+.2)*.84
kwt       init      frac(inum*.77)*.4
kwt       =         kwt-ksmps/sr
kon       =         (gkpeople > inum ? 1 : 0)
          if        kwt <= 0 then
kv        random    .5, 1
          event     "i", 10, 0, .12, klev*kv*kon, ipt, ipl
krn       random    .88, 1.12
kfr       =         2.4+kjoy*2.2+frac(inum*.29)*.9
kwt       =         krn/kfr
          if        gksync > .01 then ; THEY LISTEN TO EACH OTHER
know      times
kbt       =         2.15
knx       =         (1-frac(know*kbt))/kbt
kwt       =         kwt*(1-gksync)+(knx < .12 ? knx+1/kbt : knx)*gksync+(krn-1)*(1-gksync)*.2
          endif
          endif
          if        inum < 7 then
          Person    klev, kjoy, inum+1
          endif
          endop

; THE PEOPLE WHOM YOU CANNOT COUNT
          opcode    Mass, a, k
kseed     xin
kmn       limit     gkpeople-8, 0, 5000
adu       dust      1, limit(kmn*3.6, .01, 9000)
aev       follow2   adu, .0004, .007
anoi      rand      1, 2
a1        butterbp  anoi*aev, 1500, 1900
aout      =         a1*limit(kmn/60, 0, 1)*1.3
kby       randomi   .75, 1.2, 1.5, 3
aout      =         aout*kby
          xout      aout
          endop

; VOICES. MANY THROATS ARE NOISE THROUGH A MOUTH
          opcode    Throats, a, k
krel      xin
anoi      pinker
awh       rand      1, 2
kop       jspline   .25, .2, .9
kup       =         gkjoy+kop
          if        gktalk == 0 then  ; EVERYBODY TALKS
kf1       randomi   350, 650, 4, 3
kf2       randomi   900, 1700, 5, 3
klv       randomi   .4, 1, 6, 3
          elseif    gktalk == 1 then  ; "YEAH"
kf1       =         560+260*kup
kf2       =         1250+500*kup
klv       =         .7+.5*kup
          else                        ; "BOO"
kf1       =         310
kf2       =         720
klv       =         .9
          endif
asrc      =         anoi*2+awh*.15
a1        reson     asrc, kf1*krel, 170, 1
a2        reson     asrc, kf2*krel, 260, 1
a3        reson     asrc, 2700*krel, 500, 1
abz       buzz      .35, (gktalk == 2 ? 150 : 260+120*kup)*krel*(1+kop*.1), 12, 1
a4        reson     abz, kf1*krel, 200, 1
aout      =         (a1*1.1+a2*.8+a3*.25*gkjoy+a4*.25)*klv
aout      =         aout*limit(log(gkpeople+1)/6, .1, 1.3)
          xout      aout
          endop

; SOMEBODY WHISTLES. P4 LEVEL, P5 PITCH, P6 PLACE
          instr     11
kf        linseg    p5*.7, p3*.3, p5, p3*.25, p5*.95, p3*.45, p5*1.25
aen       linseg    0, .03, 1, p3-.08, 1, .05, 0
a1        poscil    aen, kf
anoi      rand      aen*.25, 2
abr       reson     anoi, kf, 160, 1
aout      =         (a1+abr)*p4*.22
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

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
kenv      linsegr   0, i(gkatt), 1, 1, 1, i(gkrel), 0
          Person    iamp*.45*kenv*gkclap, gkjoy, 0
amL       Mass      1
amR       Mass      2
avL       Throats   (kcps/261.626)^.3
avR       Throats   (kcps/261.626)^.3*1.03
kwait     init      .05
kwait     =         kwait-ksmps/sr
          if        gkwhist > .01 && kwait <= 0 then
kwv       random    .4, 1
kwf       random    1700, 3000
kwl       random    .25, .7
kwp       random    .05, .95
          event     "i", 11, 0, kwl, iamp*kwv*gkwhist*kenv, kwf, kwp
krs       random    .2, 2.4
kwait     =         krs/(gkwhist+.1)*(1.4-gkjoy)
          endif
gaL       =         gaL+(amL*gkclap+avL*gkvoice*1.3)*kenv*iamp
gaR       =         gaR+(amR*gkclap+avR*gkvoice*1.3)*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kpeople   Control   "people", 3
gkpeople  =         1*5000^kpeople
kclap     Control   "clap", 4
gkclap    =         kclap
kvoice    Control   "voice", 5
gkvoice   =         kvoice
kjoy      Control   "joy", 6
gkjoy     =         kjoy
ksync     Control   "sync", 7
gksync    =         ksync
kwhist    Control   "whist", 8
gkwhist   =         kwhist
ktalk     Control   "talk", 9
gktalk    =         int(ktalk*2+.5)
katt      Control   "att", 10
gkatt     =         0.05*100^katt
krel      Control   "rel", 11
gkrel     =         0.2*40^krel
kdist     Control   "dist", 12
gkdist    =         kdist
kroom     Control   "room", 13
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
