<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; westcoast-5.csd: A source of uncertainty, and space
; Step 5 of 5: Build a West Coast synthesizer. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.4, "fold"
          chnset    21, "cc_fold"
          chnset    0.575, "sym"
          chnset    22, "cc_sym"
          chnset    0.4, "fenv"
          chnset    23, "cc_fenv"
          chnset    0.161, "ratio"
          chnset    24, "cc_ratio"
          chnset    0.1, "fmi"
          chnset    25, "cc_fmi"
          chnset    0, "ami"
          chnset    26, "cc_ami"
          chnset    0.889, "strike"
          chnset    27, "cc_strike"
          chnset    0.54, "ldec"
          chnset    28, "cc_ldec"
          chnset    0.1, "held"
          chnset    14, "cc_held"
          chnset    0.3, "rnd"
          chnset    15, "cc_rnd"
          chnset    0.626, "rrate"
          chnset    16, "cc_rrate"
          chnset    0.5, "rel"
          chnset    17, "cc_rel"
          chnset    0.3, "cho"
          chnset    18, "cc_cho"
          chnset    0.15, "del"
          chnset    19, "cc_del"
          chnset    0.368, "dtime"
          chnset    70, "cc_dtime"
          chnset    0.25, "rev"
          chnset    71, "cc_rev"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
ifold     chnget    "fold"
gkfold    init      ifold
isym      chnget    "sym"
gksym     init      -1+isym*2
ifenv     chnget    "fenv"
gkfenv    init      ifenv
iratio    chnget    "ratio"
gkratio   init      0.25+iratio*7.75
ifmi      chnget    "fmi"
gkfmi     init      ifmi
iami      chnget    "ami"
gkami     init      iami
istrike   chnget    "strike"
gkstrike  init      0.1+istrike*0.9
ildec     chnget    "ldec"
gkldec    init      0.05*100^ildec
iheld     chnget    "held"
gkheld    init      iheld
irnd      chnget    "rnd"
gkrnd     init      irnd
irrate    chnget    "rrate"
gkrrate   init      0.1*120^irrate
irel      chnget    "rel"
gkrel     init      0.05*100^irel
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

; A SMOOTH FOLDER: THE SINE OF A SINE
          opcode    Folder, a, akk
ain, kfold, ksym xin
aout      =         sin((ain+ksym)*(1.57+kfold*9))
aout      dcblock2  aout
          xout      aout
          endop

; A LOW-PASS GATE: LOUDNESS AND BRIGHTNESS FALL TOGETHER
          opcode    Gate, a, aki
ain, kctl, ivel xin
klag      portk     kctl, .004        ; THE LAMP IN THE VACTROL IS NOT FAST
kcf       =         60+11000*(klag^2.2)*(.4+.6*ivel)
a1        tone      ain, kcf
aout      tone      a1, kcf*1.5
aout      =         aout*sqrt(klag)
          xout      aout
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
iamp      ampmidi   .4
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ivel      =         iamp/.4
kstr      expsegr   1, i(gkldec), .02, i(gkrel), .001
kgate     linsegr   1, 1, 1, i(gkrel), 0
kctl      =         gkstrike*(gkheld*kgate+(1-gkheld)*kstr)
kjump     randh     1, gkrrate, 2     ; JUMPS
kwalk     randi     1, gkrrate*.5, 2  ; WALKS
amod      poscil    1, kcps*gkratio   ; THE MODULATION OSCILLATOR
asine     poscil    1, kcps*(1+a(gkfmi)*2*amod)
asine     =         asine*(1-gkami)+asine*amod*gkami
kfold     =         gkfold*(1-gkfenv)+gkfold*gkfenv*kctl ; THE STRIKE FOLDS IT TOO
kfold     =         kfold+gkrnd*.35*abs(kjump)
asig      Folder    asine, kfold, gksym+kwalk*gkrnd*.4
aout      Gate      asig, kctl, ivel
kpan      =         .5+kwalk*gkrnd*.5
gaL       =         gaL+aout*iamp*2*sqrt(1-kpan)
gaR       =         gaR+aout*iamp*2*sqrt(kpan)
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kfold     Control   "fold", 3
gkfold    =         kfold
ksym      Control   "sym", 4
gksym     =         -1+ksym*2
kfenv     Control   "fenv", 5
gkfenv    =         kfenv
kratio    Control   "ratio", 6
gkratio   =         0.25+kratio*7.75
kfmi      Control   "fmi", 7
gkfmi     =         kfmi
kami      Control   "ami", 8
gkami     =         kami
kstrike   Control   "strike", 9
gkstrike  =         0.1+kstrike*0.9
kldec     Control   "ldec", 10
gkldec    =         0.05*100^kldec
kheld     Control   "held", 11
gkheld    =         kheld
krnd      Control   "rnd", 12
gkrnd     =         krnd
krrate    Control   "rrate", 13
gkrrate   =         0.1*120^krrate
krel      Control   "rel", 14
gkrel     =         0.05*100^krel
kcho      Control   "cho", 15
gkcho     =         kcho
kdel      Control   "del", 16
gkdel     =         kdel
kdtime    Control   "dtime", 17
gkdtime   =         30+kdtime*870
krev      Control   "rev", 18
gkrev     =         krev
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
aL, aR    Space     aL, aR, gkcho, gkdel, gkdtime, gkrev
          outs      tanh(aL), tanh(aR) ; TANH KEEPS A FULL CHORD FROM CLIPPING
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
