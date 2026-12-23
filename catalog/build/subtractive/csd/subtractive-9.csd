<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; subtractive-9.csd: Stereo, drive and space
; Step 9 of 9: Build a subtractive synthesizer. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "wave"
          chnset    21, "cc_wave"
          chnset    1, "pw"
          chnset    22, "cc_pw"
          chnset    0, "wave2"
          chnset    23, "cc_wave2"
          chnset    0.25, "oct2"
          chnset    24, "cc_oct2"
          chnset    0.57, "det"
          chnset    25, "cc_det"
          chnset    0.7, "mix1"
          chnset    26, "cc_mix1"
          chnset    0.6, "mix2"
          chnset    27, "cc_mix2"
          chnset    0.3, "sub"
          chnset    28, "cc_sub"
          chnset    0, "noi"
          chnset    14, "cc_noi"
          chnset    0.5, "color"
          chnset    15, "cc_color"
          chnset    0, "ftype"
          chnset    16, "cc_ftype"
          chnset    0.52, "cut"
          chnset    17, "cc_cut"
          chnset    0.35, "res"
          chnset    18, "cc_res"
          chnset    0.4, "track"
          chnset    19, "cc_track"
          chnset    0.8, "famt"
          chnset    70, "cc_famt"
          chnset    0.125, "fa"
          chnset    71, "cc_fa"
          chnset    0.583, "fd"
          chnset    72, "cc_fd"
          chnset    0.2, "fs"
          chnset    73, "cc_fs"
          chnset    0.543, "fr"
          chnset    74, "cc_fr"
          chnset    0.125, "aa"
          chnset    75, "cc_aa"
          chnset    0.543, "ad"
          chnset    76, "cc_ad"
          chnset    0.75, "as"
          chnset    77, "cc_as"
          chnset    0.518, "ar"
          chnset    78, "cc_ar"
          chnset    0, "lwave"
          chnset    79, "cc_lwave"
          chnset    0.769, "lrate"
          chnset    80, "cc_lrate"
          chnset    0.04, "lpit"
          chnset    81, "cc_lpit"
          chnset    0, "lpw"
          chnset    82, "cc_lpw"
          chnset    0, "lcut"
          chnset    83, "cc_lcut"
          chnset    0.071, "drive"
          chnset    84, "cc_drive"
          chnset    0.3, "cho"
          chnset    85, "cc_cho"
          chnset    0.15, "del"
          chnset    86, "cc_del"
          chnset    0.368, "dtime"
          chnset    87, "cc_dtime"
          chnset    0.25, "rev"
          chnset    88, "cc_rev"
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
