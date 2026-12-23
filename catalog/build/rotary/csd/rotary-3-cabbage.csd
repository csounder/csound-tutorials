<Cabbage>
form caption("Build a tremolo and a rotary speaker 3") size(742, 410), colour(20, 22, 42), pluginId("O82s")
label bounds(14, 12, 460, 20) text("A horn on a motor") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Sound Source", "Output Effect", "Movement Kind", "Movement Rate", "Movement Depth", "Movement Wave", "Rotary speaker Motor", "Rotary speaker Heavy", "Rotary speaker Horn from", "Rotary speaker Microphones", "Rotary speaker Drive")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("src") range(0, 1, 0, 1, 0.001) text("Source") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_src") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("mix") range(0, 1, 1, 1, 0.001) text("Effect") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_mix") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("kind") range(0, 1, 1, 1, 0.001) text("Kind") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_kind") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("rate") range(0, 1, 0.763, 1, 0.001) text("Rate") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_rate") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("depth") range(0, 1, 0.7, 1, 0.001) text("Depth") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_depth") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("wave") range(0, 1, 0, 1, 0.001) text("Wave") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_wave") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("fast") range(0, 1, 1, 1, 0.001) text("Motor") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_fast") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("heavy") range(0, 1, 0.635, 1, 0.001) text("Heavy") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_heavy") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("split") range(0, 1, 0.517, 1, 0.001) text("Horn from") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_split") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("mic") range(0, 1, 0.8, 1, 0.001) text("Microphones") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_mic") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("drive") range(0, 1, 0.3, 1, 0.001) text("Drive") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_drive") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; rotary-3.csd: A horn on a motor
; Step 3 of 3: Build a tremolo and a rotary speaker. Classic style.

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
ikind     chnget    "kind"
gkkind    init      int(ikind*2+.5)
irate     chnget    "rate"
gkrate    init      0.3*40^irate
idepth    chnget    "depth"
gkdepth   init      idepth
iwave     chnget    "wave"
gkwave    init      iwave
ifast     chnget    "fast"
gkfast    init      int(ifast*2+.5)
iheavy    chnget    "heavy"
gkheavy   init      0.1*50^iheavy
isplit    chnget    "split"
gksplit   init      300*6.66667^isplit
imic      chnget    "mic"
gkmic     init      imic
idrive    chnget    "drive"
gkdrive   init      idrive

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

; ONE ROTOR, HEARD BY ONE MICROPHONE
          opcode    Rotor, a, akkkk
ain, kph, kdep, klev, kcol xin
kx        =         cos(kph*6.28318)  ; 1 WHEN IT LOOKS AT YOU
adel      interp    2+kdep*(1-kx)
aout      vdelay3   ain, adel, 20     ; IT COMES AND GOES: DOPPLER
aout      =         aout*(1-klev*(1-kx)*.5)
adark     butterlp  aout, 2500
aout      =         aout*(1-kcol*(1-kx)*.5)+adark*kcol*(1-kx)*.5 ; DULLER WHEN IT LOOKS AWAY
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
kkind     Control   "kind", 5
gkkind    =         int(kkind*2+.5)
krate     Control   "rate", 6
gkrate    =         0.3*40^krate
kdepth    Control   "depth", 7
gkdepth   =         kdepth
kwave     Control   "wave", 8
gkwave    =         kwave
kfast     Control   "fast", 9
gkfast    =         int(kfast*2+.5)
kheavy    Control   "heavy", 10
gkheavy   =         0.1*50^kheavy
ksplit    Control   "split", 11
gksplit   =         300*6.66667^ksplit
kmic      Control   "mic", 12
gkmic     =         kmic
kdrive    Control   "drive", 13
gkdrive   =         kdrive
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
klfo      poscil    1, gkrate
klfo      =         tanh(klfo*(1+gkwave*12))/tanh(1+gkwave*12)
k1        =         1-gkdepth*(.5+.5*klfo)
k2        =         1-gkdepth*(.5-.5*klfo) ; WHEN ONE GOES UP, THE OTHER GOES DOWN
ain       =         (aL+aR)*.5
alow      butterlp  ain, gksplit
ahigh     =         ain-alow
kgoal     =         (gkfast == 0 ? 0 : (gkfast == 1 ? .8 : 6.7))
kgoa2     =         (gkfast == 0 ? 0 : (gkfast == 1 ? .7 : 5.8))
khorn     portk     kgoal, gkheavy*.5, 6.7
kdrum     portk     kgoa2, gkheavy, 5.8 ; THE DRUM IS HEAVIER
kp1       phasor    khorn
kp2       phasor    -kdrum
kdr       =         1+gkdrive*6
ain       =         tanh(ain*kdr)/(1+gkdrive*2)
alow      butterlp  ain, gksplit
ahigh     =         ain-alow
ah1       Rotor     ahigh, kp1, .55*gkdepth, .75*gkdepth, 1
ah2       Rotor     ahigh, frac(kp1+.3*gkmic), .55*gkdepth, .75*gkdepth, 1
al1       Rotor     alow, kp2, .25*gkdepth, .4*gkdepth, 0
al2       Rotor     alow, frac(kp2+1+.3*gkmic), .25*gkdepth, .4*gkdepth, 0
          if        gkkind == 0 then
awL       =         aL*k1
awR       =         aR*k1
          elseif    gkkind == 1 then
awL       =         alow*k1+ahigh*k2
awR       =         awL
          else
awL       =         ah1+al1
awR       =         ah2+al2
          endif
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
