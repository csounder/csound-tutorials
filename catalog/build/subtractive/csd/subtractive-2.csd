<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; subtractive-2.csd: Choose the wave
; Step 2 of 9: Build a subtractive synthesizer. Classic style.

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

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .3
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
iwave     =         i(gkwave)
aosc      Wave      kcps, gkpw, iwave
kenv      madsr     .005, .1, .8, .2
aout      =         aosc*kenv*iamp
gaL       =         gaL+aout
gaR       =         gaR+aout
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
