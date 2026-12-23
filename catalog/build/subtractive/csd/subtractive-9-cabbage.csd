<Cabbage>
form caption("Build a subtractive synthesizer 9") size(742, 764), colour(20, 22, 42), pluginId("Vb60")
label bounds(14, 12, 460, 20) text("Stereo, drive and space") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Oscillators Wave 1", "Oscillators Pulse width", "Oscillators Wave 2", "Oscillators Octave 2", "Oscillators Detune 2", "Mixer Osc 1", "Mixer Osc 2", "Mixer Sub", "Mixer Noise", "Mixer Color", "Filter Type", "Filter Cutoff", "Filter Resonance", "Filter Key track", "Filter Envelope", "Filter envelope Attack", "Filter envelope Decay", "Filter envelope Sustain", "Filter envelope Release", "Amp envelope Attack", "Amp envelope Decay", "Amp envelope Sustain", "Amp envelope Release", "LFO Wave", "LFO Rate", "LFO To pitch", "LFO To width", "LFO To cutoff", "Space Drive", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("wave") range(0, 1, 0, 1, 0.001) text("Wave 1") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_wave") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("pw") range(0, 1, 1, 1, 0.001) text("Pulse width") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_pw") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("wave2") range(0, 1, 0, 1, 0.001) text("Wave 2") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_wave2") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("oct2") range(0, 1, 0.25, 1, 0.001) text("Octave 2") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_oct2") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("det") range(0, 1, 0.57, 1, 0.001) text("Detune 2") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_det") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("mix1") range(0, 1, 0.7, 1, 0.001) text("Osc 1") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_mix1") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("mix2") range(0, 1, 0.6, 1, 0.001) text("Osc 2") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_mix2") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("sub") range(0, 1, 0.3, 1, 0.001) text("Sub") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_sub") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("noi") range(0, 1, 0, 1, 0.001) text("Noise") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_noi") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("color") range(0, 1, 0.5, 1, 0.001) text("Color") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_color") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("ftype") range(0, 1, 0, 1, 0.001) text("Type") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_ftype") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 164, 88, 88) channel("cut") range(0, 1, 0.52, 1, 0.001) text("Cutoff") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 252, 44, 22) channel("cc_cut") range(0, 127, 17, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 164, 88, 88) channel("res") range(0, 1, 0.35, 1, 0.001) text("Resonance") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 252, 44, 22) channel("cc_res") range(0, 127, 18, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 282, 88, 88) channel("track") range(0, 1, 0.4, 1, 0.001) text("Key track") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 370, 44, 22) channel("cc_track") range(0, 127, 19, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 282, 88, 88) channel("famt") range(0, 1, 0.8, 1, 0.001) text("Envelope") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 370, 44, 22) channel("cc_famt") range(0, 127, 70, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 282, 88, 88) channel("fa") range(0, 1, 0.125, 1, 0.001) text("Attack") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 370, 44, 22) channel("cc_fa") range(0, 127, 71, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 282, 88, 88) channel("fd") range(0, 1, 0.583, 1, 0.001) text("Decay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 370, 44, 22) channel("cc_fd") range(0, 127, 72, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 282, 88, 88) channel("fs") range(0, 1, 0.2, 1, 0.001) text("Sustain") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 370, 44, 22) channel("cc_fs") range(0, 127, 73, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 282, 88, 88) channel("fr") range(0, 1, 0.543, 1, 0.001) text("Release") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 370, 44, 22) channel("cc_fr") range(0, 127, 74, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 282, 88, 88) channel("aa") range(0, 1, 0.125, 1, 0.001) text("Attack") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 370, 44, 22) channel("cc_aa") range(0, 127, 75, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 400, 88, 88) channel("ad") range(0, 1, 0.543, 1, 0.001) text("Decay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 488, 44, 22) channel("cc_ad") range(0, 127, 76, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 400, 88, 88) channel("as") range(0, 1, 0.75, 1, 0.001) text("Sustain") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 488, 44, 22) channel("cc_as") range(0, 127, 77, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 400, 88, 88) channel("ar") range(0, 1, 0.518, 1, 0.001) text("Release") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 488, 44, 22) channel("cc_ar") range(0, 127, 78, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 400, 88, 88) channel("lwave") range(0, 1, 0, 1, 0.001) text("Wave") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 488, 44, 22) channel("cc_lwave") range(0, 127, 79, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 400, 88, 88) channel("lrate") range(0, 1, 0.769, 1, 0.001) text("Rate") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 488, 44, 22) channel("cc_lrate") range(0, 127, 80, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 400, 88, 88) channel("lpit") range(0, 1, 0.04, 1, 0.001) text("To pitch") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 488, 44, 22) channel("cc_lpit") range(0, 127, 81, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 400, 88, 88) channel("lpw") range(0, 1, 0, 1, 0.001) text("To width") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 488, 44, 22) channel("cc_lpw") range(0, 127, 82, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 518, 88, 88) channel("lcut") range(0, 1, 0, 1, 0.001) text("To cutoff") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 606, 44, 22) channel("cc_lcut") range(0, 127, 83, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 518, 88, 88) channel("drive") range(0, 1, 0.071, 1, 0.001) text("Drive") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 606, 44, 22) channel("cc_drive") range(0, 127, 84, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 518, 88, 88) channel("cho") range(0, 1, 0.3, 1, 0.001) text("Chorus") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 606, 44, 22) channel("cc_cho") range(0, 127, 85, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 518, 88, 88) channel("del") range(0, 1, 0.15, 1, 0.001) text("Delay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 606, 44, 22) channel("cc_del") range(0, 127, 86, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 518, 88, 88) channel("dtime") range(0, 1, 0.368, 1, 0.001) text("Delay time") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 606, 44, 22) channel("cc_dtime") range(0, 127, 87, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 518, 88, 88) channel("rev") range(0, 1, 0.25, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 606, 44, 22) channel("cc_rev") range(0, 127, 88, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 656, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; subtractive-9.csd: Stereo, drive and space
; Step 9 of 9: Build a subtractive synthesizer. Classic style.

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
iwave     chnget    "wave"
gkwave    init      int(iwave*3+.5)
ipw       chnget    "pw"
gkpw      init      0.05+ipw*0.45
iwave2    chnget    "wave2"
gkwave2   init      int(iwave2*3+.5)
ioct2     chnget    "oct2"
gkoct2    init      int(ioct2*4+.5)
idet      chnget    "det"
gkdet     init      -50+idet*100
imix1     chnget    "mix1"
gkmix1    init      imix1
imix2     chnget    "mix2"
gkmix2    init      imix2
isub      chnget    "sub"
gksub     init      isub
inoi      chnget    "noi"
gknoi     init      inoi
icolor    chnget    "color"
gkcolor   init      int(icolor*2+.5)
iftype    chnget    "ftype"
gkftype   init      int(iftype*4+.5)
icut      chnget    "cut"
gkcut     init      40*400^icut
ires      chnget    "res"
gkres     init      ires
itrack    chnget    "track"
gktrack   init      itrack
ifamt     chnget    "famt"
gkfamt    init      -5+ifamt*10
ifa       chnget    "fa"
gkfa      init      0.002*1500^ifa
ifd       chnget    "fd"
gkfd      init      0.02*250^ifd
ifs       chnget    "fs"
gkfs      init      ifs
ifr       chnget    "fr"
gkfr      init      0.02*250^ifr
iaa       chnget    "aa"
gkaa      init      0.002*1500^iaa
iad       chnget    "ad"
gkad      init      0.02*250^iad
ias       chnget    "as"
gkas      init      ias
iar       chnget    "ar"
gkar      init      0.02*250^iar
ilwave    chnget    "lwave"
gklwave   init      int(ilwave*4+.5)
ilrate    chnget    "lrate"
gklrate   init      0.05*400^ilrate
ilpit     chnget    "lpit"
gklpit    init      ilpit*2
ilpw      chnget    "lpw"
gklpw     init      ilpw
ilcut     chnget    "lcut"
gklcut    init      ilcut*3
idrive    chnget    "drive"
gkdrive   init      1+idrive*7
icho      chnget    "cho"
gkcho     init      icho
idel      chnget    "del"
gkdel     init      idel
idtime    chnget    "dtime"
gkdtime   init      30+idtime*870
irev      chnget    "rev"
gkrev     init      irev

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

; ONE OSCILLATOR WITH A CHOICE OF FOUR WAVES
          opcode    Wave, a, kki
kcps, kpw, iwave xin
          if        iwave == 0 then
aout      vco2      1, kcps           ; SAWTOOTH: ALL HARMONICS
          elseif    iwave == 1 then
aout      vco2      1, kcps, 2, kpw   ; PULSE: THE WIDTH CHANGES THE HARMONICS
          elseif    iwave == 2 then
aout      vco2      1.6, kcps, 12     ; TRIANGLE: SOFT, ODD HARMONICS ONLY
          else
aout      poscil    1.2, kcps         ; SINE: NO HARMONICS TO FILTER
          endif
          xout      aout
          endop

; NOISE IN THREE COLORS
          opcode    Noise, a, i
icolor    xin
awhite    rand      1, 2, 1
          if        icolor == 0 then
aout      =         awhite
          elseif    icolor == 1 then
aout      pinker                      ; 3 DB SOFTER WITH EVERY OCTAVE
          else
aout      tone      awhite, 60        ; 6 DB SOFTER WITH EVERY OCTAVE
aout      =         aout*12
          endif
          xout      aout
          endop

; FIVE FILTERS
          opcode    Filter, a, akki
ain, kcf, kres, itype xin
          if        itype == 0 then
aout      moogladder ain, kcf, kres*.95 ; 24 DB PER OCTAVE, ROUND
aout      =         aout*(1+kres*1.5) ; THE BASS GETS WEAK WITH RESONANCE: GIVE IT BACK
          elseif    itype == 1 then
aout      diode_ladder ain, kcf, kres*15 ; THE FILTER OF THE TB-303
aout      =         aout*(1+kres*2)
          else
kq        =         .6+kres*12
ahp, alp, abp, abr statevar ain, kcf, kq
aout      =         (itype == 2 ? alp : (itype == 3 ? abp : ahp))
          endif
          xout      aout
          endop

; ONE LFO WITH FIVE SHAPES, FROM -1 TO 1
          opcode    Lfo, k, ki
krate, ishape xin
kphs      phasor    krate
          if        ishape == 0 then
kout      =         sin(kphs*6.2832)
          elseif    ishape == 1 then
kout      =         1-4*abs(kphs-.5)
          elseif    ishape == 2 then
kout      =         (kphs < .5 ? 1 : -1)
          elseif    ishape == 3 then
kout      =         1-2*kphs
          else
kout      randh     1, krate, 2       ; A NEW RANDOM VALUE FOR EACH CYCLE
          endif
          xout      kout
          endop

; CHORUS, STEREO DELAY AND REVERB FOR THE WHOLE INSTRUMENT
          opcode    Space, aa, aakkkk
aL, aR, kcho, kdel, kms, krev xin
alfo      poscil    2.5, .4
alfo2     poscil    2.5, .53
ac1       vdelay3   aL, 14+alfo, 50
ac2       vdelay3   aR, 17+alfo2, 50
aL        =         aL+ac2*kcho       ; THE CHORUS CROSSES THE SIDES
aR        =         aR+ac1*kcho
adL       init      0
adR       init      0
ams       interp    kms
abL       delayr    1.1
atL       deltap3   ams/1000
          delayw    aL+adR*.45
abR       delayr    1.1
atR       deltap3   ams/1000
          delayw    aR+adL*.45
adL       tone      atL, 4500
adR       tone      atR, 4500
aL        =         aL+adL*kdel
aR        =         aR+adR*kdel
arL, arR  reverbsc  aL, aR, .85, 8000
aL        =         aL+arL*krev
aR        =         aR+arR*krev
          xout      aL, aR
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .3
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
iwave     =         i(gkwave)
iwave2    =         i(gkwave2)
ivel      =         iamp/.3
klfo      Lfo       gklrate, i(gklwave)
kpit      =         kcps*semitone(klfo*gklpit) ; LFO TO PITCH: VIBRATO
kpw       limit     gkpw+klfo*gklpw*.4, .04, .96 ; LFO TO PULSE WIDTH
kcps2     =         kpit*powoftwo(gkoct2-2)*cent(gkdet)
aosc1     Wave      kpit, kpw, iwave
aosc2     Wave      kcps2, kpw, iwave2
asub      vco2      1, kpit*.5, 10
anoise    Noise     i(gkcolor)
amid      =         asub*gksub+anoise*gknoi
amixL     =         (aosc1*gkmix1+aosc2*gkmix2*.5+amid)*.7 ; MORE OF OSCILLATOR 1
amixR     =         (aosc1*gkmix1*.5+aosc2*gkmix2+amid)*.7 ; MORE OF OSCILLATOR 2
kfenv     madsr     i(gkfa), i(gkfd), i(gkfs), i(gkfr)
kcf       =         gkcut*(icps/261.6)^gktrack*powoftwo(kfenv*gkfamt*(.4+.6*ivel)+klfo*gklcut) ; LFO TO CUTOFF
kcf       limit     kcf, 20, 18000
afilL     Filter    amixL, kcf, gkres, i(gkftype)
afilR     Filter    amixR, kcf*1.02, gkres, i(gkftype)
kenv      madsr     i(gkaa), i(gkad), i(gkas), i(gkar)
gaL       =         gaL+afilL*kenv*iamp
gaR       =         gaR+afilR*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kwave     Control   "wave", 3
gkwave    =         int(kwave*3+.5)
kpw       Control   "pw", 4
gkpw      =         0.05+kpw*0.45
kwave2    Control   "wave2", 5
gkwave2   =         int(kwave2*3+.5)
koct2     Control   "oct2", 6
gkoct2    =         int(koct2*4+.5)
kdet      Control   "det", 7
gkdet     =         -50+kdet*100
kmix1     Control   "mix1", 8
gkmix1    =         kmix1
kmix2     Control   "mix2", 9
gkmix2    =         kmix2
ksub      Control   "sub", 10
gksub     =         ksub
knoi      Control   "noi", 11
gknoi     =         knoi
kcolor    Control   "color", 12
gkcolor   =         int(kcolor*2+.5)
kftype    Control   "ftype", 13
gkftype   =         int(kftype*4+.5)
kcut      Control   "cut", 14
gkcut     =         40*400^kcut
kres      Control   "res", 15
gkres     =         kres
ktrack    Control   "track", 16
gktrack   =         ktrack
kfamt     Control   "famt", 17
gkfamt    =         -5+kfamt*10
kfa       Control   "fa", 18
gkfa      =         0.002*1500^kfa
kfd       Control   "fd", 19
gkfd      =         0.02*250^kfd
kfs       Control   "fs", 20
gkfs      =         kfs
kfr       Control   "fr", 21
gkfr      =         0.02*250^kfr
kaa       Control   "aa", 22
gkaa      =         0.002*1500^kaa
kad       Control   "ad", 23
gkad      =         0.02*250^kad
kas       Control   "as", 24
gkas      =         kas
kar       Control   "ar", 25
gkar      =         0.02*250^kar
klwave    Control   "lwave", 26
gklwave   =         int(klwave*4+.5)
klrate    Control   "lrate", 27
gklrate   =         0.05*400^klrate
klpit     Control   "lpit", 28
gklpit    =         klpit*2
klpw      Control   "lpw", 29
gklpw     =         klpw
klcut     Control   "lcut", 30
gklcut    =         klcut*3
kdrive    Control   "drive", 31
gkdrive   =         1+kdrive*7
kcho      Control   "cho", 32
gkcho     =         kcho
kdel      Control   "del", 33
gkdel     =         kdel
kdtime    Control   "dtime", 34
gkdtime   =         30+kdtime*870
krev      Control   "rev", 35
gkrev     =         krev
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         tanh(gaL*gkdrive)/sqrt(gkdrive) ; SATURATION FOR ALL NOTES TOGETHER
aR        =         tanh(gaR*gkdrive)/sqrt(gkdrive)
aL, aR    Space     aL*gkvolume*gkvolume*2, aR*gkvolume*gkvolume*2, gkcho, gkdel, gkdtime, gkrev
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
