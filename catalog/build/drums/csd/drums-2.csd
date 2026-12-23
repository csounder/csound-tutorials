<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; drums-2.csd: The snare
; Step 2 of 5: Build a drum machine. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.428, "ktune"
          chnset    21, "cc_ktune"
          chnset    0.572, "kdec"
          chnset    22, "cc_kdec"
          chnset    0.4, "kclk"
          chnset    23, "cc_kclk"
          chnset    0.404, "stune"
          chnset    24, "cc_stune"
          chnset    0.462, "sdec"
          chnset    25, "cc_sdec"
          chnset    0.6, "snap"
          chnset    26, "cc_snap"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
iktune    chnget    "ktune"
gkktune   init      30*3^iktune
ikdec     chnget    "kdec"
gkkdec    init      0.05*30^ikdec
ikclk     chnget    "kclk"
gkkclk    init      ikclk
istune    chnget    "stune"
gkstune   init      120*2.91667^istune
isdec     chnget    "sdec"
gksdec    init      0.05*16^isdec
isnap     chnget    "snap"
gksnap    init      isnap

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

; KICK: A SINE THAT FALLS, AND A CLICK
          instr     11
p3        =         i(gkkdec)*3
kfall     expon     1, .045, .01
kfrq      =         i(gkktune)*(1+4*kfall)
aamp      expon     1, i(gkkdec), .05
askin     poscil    aamp, kfrq
aclick    expon     1, .004, .001
anoise    rand      aclick, 2
aout      =         tanh((askin+anoise*i(gkkclk)*.5)*1.6)*p4*.8
aend      linseg    1, p3-.02, 1, .02, 0
gaL       =         gaL+aout*aend
gaR       =         gaR+aout*aend
          endin

; SNARE: TWO MODES OF THE SKIN, AND THE NOISE OF THE WIRES
          instr     12
p3        =         i(gksdec)*3
aenv      expon     1, i(gksdec), .05
abody     expon     1, .06, .05
a1        poscil    abody, i(gkstune)
a2        poscil    abody*.6, i(gkstune)*1.78
anoise    rand      1, 2
anoise    butterhp  anoise, 1400
anoise    butterlp  anoise, 9000
aout      =         ((a1+a2)*(1-i(gksnap)*.6)+anoise*aenv*i(gksnap)*1.1)*p4*.55
aend      linseg    1, p3-.02, 1, .02, 0
gaL       =         gaL+aout*aend
gaR       =         gaR+aout*aend
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   1
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
inote     =         int(12*(octcps(icps)-8)+60.5) ; THE NUMBER OF THE KEY
ikey      =         inote%12          ; C IS 0
ivel      =         iamp
          if        ikey == 0 then
          event_i   "i", 11, 0, 1, ivel
          elseif    ikey == 2 || ikey == 1 then
          event_i   "i", 12, 0, 1, ivel
          endif
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kktune    Control   "ktune", 3
gkktune   =         30*3^kktune
kkdec     Control   "kdec", 4
gkkdec    =         0.05*30^kkdec
kkclk     Control   "kclk", 5
gkkclk    =         kkclk
kstune    Control   "stune", 6
gkstune   =         120*2.91667^kstune
ksdec     Control   "sdec", 7
gksdec    =         0.05*16^ksdec
ksnap     Control   "snap", 8
gksnap    =         ksnap
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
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
