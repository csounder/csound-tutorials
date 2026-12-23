<Cabbage>
form caption("Build vinyl and lo-fi 3") size(742, 410), colour(20, 22, 42), pluginId("No7t")
label bounds(14, 12, 460, 20) text("The narrow window") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Sound Source", "Output Effect", "Machine Medium", "Machine Age", "Machine Wow", "Machine Noise", "Machine Crackle", "Tone Warm", "Tone Sampler", "Tone Pumps")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("src") range(0, 1, 0.333, 1, 0.001) text("Source") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_src") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("mix") range(0, 1, 1, 1, 0.001) text("Effect") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_mix") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("medium") range(0, 1, 0, 1, 0.001) text("Medium") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_medium") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("age") range(0, 1, 0.5, 1, 0.001) text("Age") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_age") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("wow") range(0, 1, 0.4, 1, 0.001) text("Wow") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_wow") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("noise") range(0, 1, 0.4, 1, 0.001) text("Noise") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_noise") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("crack") range(0, 1, 0.4, 1, 0.001) text("Crackle") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_crack") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("sat") range(0, 1, 0.4, 1, 0.001) text("Warm") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_sat") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("bits") range(0, 1, 0.2, 1, 0.001) text("Sampler") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_bits") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("duck") range(0, 1, 0, 1, 0.001) text("Pumps") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_duck") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; lofi-3.csd: The narrow window
; Step 3 of 3: Build vinyl and lo-fi. Classic style.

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
isrc      chnget    "src"
gksrc     init      int(isrc*3+.5)
imix      chnget    "mix"
gkmix     init      imix
imedium   chnget    "medium"
gkmedium  init      int(imedium*4+.5)
iage      chnget    "age"
gkage     init      iage
iwow      chnget    "wow"
gkwow     init      iwow
inoise    chnget    "noise"
gknoise   init      inoise
icrack    chnget    "crack"
gkcrack   init      icrack
isat      chnget    "sat"
gksat     init      isat
ibits     chnget    "bits"
gkbits    init      ibits
iduck     chnget    "duck"
gkduck    init      iduck

; THE FUNCTION TABLES
gisrc     ftgen     1, 0, 4, -2, 0, 2, 3, 4 ; THE NUMBERS OF THE RECORDINGS
gidru     ftgen     2, 0, 0, 1, "drumloop.aif", 0, 0, 0
gigui     ftgen     3, 0, 0, 1, "guitar.aif", 0, 0, 0
gispe     ftgen     4, 0, 0, 1, "speech1.aiff", 0, 0, 0
gigan     ftgen     5, 0, 4, -2, 1, 1.1, 1.3, 2.4 ; THEIR LEVELS
giwin     ftgen     20, 0, 16, -2, 45, 13000, 60, 9500, 250, 4200, 320, 3400, 420, 3800, 0, 0, 0, 0, 0, 0 ; THE WINDOW OF EACH MEDIUM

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

; WHAT YOU HEAR WHEN NOBODY PLAYS
          opcode    Dirt, a, 0
apk       pinker
adu       dust2     gkcrack, 9*gkcrack+.01
apo       dust2     gkcrack*1.4, 1.2*gkcrack+.01
adu       butterbp  adu, 3200, 3000
apo       butterlp  apo, 900
ahm       poscil    .02, 60
ah2       poscil    .012, 180
          if        gkmedium == 1 then
aout      butterhp  apk*.06, 2000     ; TAPE HISS
aout      =         aout*gknoise
          elseif    gkmedium == 2 then
kfad      jspline   .5, .3, 2
asta      dust2     .5, 300
aout      =         (apk*.05+asta*.04)*(.7+kfad)*gknoise+ahm*gknoise ; A STATION FAR AWAY
          elseif    gkmedium == 3 then
aout      =         (apk*.03+ah2)*gknoise
          else
aout      =         apk*.035*gknoise+adu*.8+apo*2+ahm*.3*gknoise
          endif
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
kmedium   Control   "medium", 5
gkmedium  =         int(kmedium*4+.5)
kage      Control   "age", 6
gkage     =         kage
kwow      Control   "wow", 7
gkwow     =         kwow
knoise    Control   "noise", 8
gknoise   =         knoise
kcrack    Control   "crack", 9
gkcrack   =         kcrack
ksat      Control   "sat", 10
gksat     =         ksat
kbits     Control   "bits", 11
gkbits    =         kbits
kduck     Control   "duck", 12
gkduck    =         kduck
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
kw1       poscil    gkwow*1.6, .5556  ; ONCE IN EVERY TURN OF THE RECORD
kw2       jspline   gkwow*.6, .3, 2
kw3       poscil    gkwow*.05, 8.7    ; FLUTTER: THE SMALL WHEELS OF A CASSETTE
kwob      =         (gkmedium == 1 ? kw2+kw3 : (gkmedium == 2 || gkmedium == 3 ? 0 : kw1+kw2*.4))
awL       vdelay3   aL, a(6+kwob), 30
awR       vdelay3   aR, a(6+kwob*.97), 30
klo       table     gkmedium*2, 20
khi       table     gkmedium*2+1, 20
klo       =         klo*(1+gkage*.6)
khi       =         khi*(1-gkage*.55)
kc        =         1+gksat*5
awL       =         tanh(awL*kc)/(kc^.6)
awR       =         tanh(awR*kc)/(kc^.6)
awL       butterhp  awL, klo
awR       butterhp  awR, klo
awL       butterlp  awL, khi
awR       butterlp  awR, khi
awL       butterlp  awL, khi*1.2
awR       butterlp  awR, khi*1.2
          if        gkmedium == 4 then ; THE HORN
awL       pareq     awL, 1100, 3.2, 2
awR       pareq     awR, 1100, 3.2, 2
          endif
kst       =         2^(1-(16-gkbits*10))
awL       =         int(awL/kst+.5)*kst
awR       =         int(awR/kst+.5)*kst
kloud     rms       aL+aR, 15
kpump     portk     1-limit(kloud*5, 0, 1)*gkduck*.7, .09, 1
adL       Dirt
adR       Dirt
awL       =         (awL+adL)*kpump
awR       =         (awR+adR*.8+adL*.2)*kpump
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
