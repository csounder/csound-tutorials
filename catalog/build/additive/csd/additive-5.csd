<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; additive-5.csd: Drift and stereo
; Step 5 of 6: Build an additive synthesizer. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.652, "num"
          chnset    21, "cc_num"
          chnset    0.4, "slope"
          chnset    22, "cc_slope"
          chnset    1, "even"
          chnset    23, "cc_even"
          chnset    0, "str"
          chnset    24, "cc_str"
          chnset    0.233, "att"
          chnset    25, "cc_att"
          chnset    0.771, "dec"
          chnset    26, "cc_dec"
          chnset    0.4, "damp"
          chnset    27, "cc_damp"
          chnset    0.565, "rel"
          chnset    28, "cc_rel"
          chnset    0.4, "hard"
          chnset    14, "cc_hard"
          chnset    0.25, "drift"
          chnset    15, "cc_drift"
          chnset    0.6, "spread"
          chnset    16, "cc_spread"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
inum      chnget    "num"
gknum     init      1+inum*23
islope    chnget    "slope"
gkslope   init      islope*3
ieven     chnget    "even"
gkeven    init      ieven
istr      chnget    "str"
gkstr     init      istr*0.03
iatt      chnget    "att"
gkatt     init      0.002*1000^iatt
idec      chnget    "dec"
gkdec     init      0.1*120^idec
idamp     chnget    "damp"
gkdamp    init      idamp*1.5
irel      chnget    "rel"
gkrel     init      0.02*200^irel
ihard     chnget    "hard"
gkhard    init      ihard*1.5
idrift    chnget    "drift"
gkdrift   init      idrift*12
ispread   chnget    "spread"
gkspread  init      ispread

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

; ONE PARTIAL, WHICH CALLS THE NEXT ONE UNTIL ALL ARE PLAYING
          opcode    Partials, a, kii
kcps, inum, imax xin
kamp      =         inum^(-gkslope)   ; THE HIGHER, THE SOFTER
kamp      =         (int(inum) % 2 == 0 ? kamp*gkeven : kamp) ; EVEN HARMONICS HAVE THEIR OWN LEVEL
kfrq      =         kcps*inum
kamp      =         (kfrq > 17000 ? 0 : kamp) ; NOTHING ABOVE THE RANGE
asig      poscil    kamp, kfrq
anext     init      0
          if        inum < imax then
anext     Partials  kcps, inum+1, imax
          endif
asum      =         asig+anext
          xout      asum
          endop

; ONE PARTIAL WITH ITS OWN DECAY, WHICH CALLS THE NEXT ONE
          opcode    Struck, a, kiii
kcps, inum, imax, ivel xin
kamp      =         inum^(-gkslope-(1-ivel)*i(gkhard)) ; A SOFT TOUCH HAS FEWER HIGHS
kamp      =         (int(inum) % 2 == 0 ? kamp*gkeven : kamp)
kfrq      =         kcps*inum
kamp      =         (kfrq > 17000 ? 0 : kamp)
idec      =         i(gkdec)/inum^i(gkdamp) ; THE HIGHER, THE SHORTER
kdec      expon     1, idec, .001
asig      poscil    kamp*kdec, kfrq
anext     init      0
          if        inum < imax then
anext     Struck    kcps, inum+1, imax, ivel
          endif
asum      =         asig+anext
          xout      asum
          endop

; ONE PARTIAL OF A STIFF STRING, WHICH CALLS THE NEXT ONE
          opcode    Stiff, a, kiii
kcps, inum, imax, ivel xin
kamp      =         inum^(-gkslope-(1-ivel)*i(gkhard)) ; A SOFT TOUCH HAS FEWER HIGHS
kamp      =         (int(inum) % 2 == 0 ? kamp*gkeven : kamp)
kfrq      =         kcps*inum*sqrt(1+gkstr*gkstr*inum*inum) ; STIFFNESS MAKES THE PARTIALS SHARP
kamp      =         (kfrq > 17000 ? 0 : kamp)
idec      =         i(gkdec)/inum^i(gkdamp) ; THE HIGHER, THE SHORTER
kdec      expon     1, idec, .001
asig      poscil    kamp*kdec, kfrq
anext     init      0
          if        inum < imax then
anext     Stiff     kcps, inum+1, imax, ivel
          endif
asum      =         asig+anext
          xout      asum
          endop

; ONE PARTIAL THAT WANDERS AND HAS ITS OWN PLACE, WHICH CALLS THE NEXT ONE
          opcode    Alive, aa, kiii
kcps, inum, imax, ivel xin
kamp      =         inum^(-gkslope-(1-ivel)*i(gkhard))
kamp      =         (int(inum) % 2 == 0 ? kamp*gkeven : kamp)
kwan      randi     gkdrift, .4+inum*.1, 2 ; EVERY PARTIAL WANDERS BY ITSELF
kfrq      =         kcps*inum*sqrt(1+gkstr*gkstr*inum*inum)*cent(kwan)
kamp      =         (kfrq > 17000 ? 0 : kamp)
idec      =         i(gkdec)/inum^i(gkdamp)
kdec      expon     1, idec, .001
asig      poscil    kamp*kdec, kfrq
kpan      =         .5+sin(inum*2.4)*.5*gkspread ; ITS PLACE FROM LEFT TO RIGHT
aL        =         asig*sqrt(1-kpan)*1.4
aR        =         asig*sqrt(kpan)*1.4
anL       init      0
anR       init      0
          if        inum < imax then
anL, anR  Alive     kcps, inum+1, imax, ivel
          endif
aL        =         aL+anL
aR        =         aR+anR
          xout      aL, aR
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .25
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ivel      =         iamp/.25
aL, aR    Alive     kcps, 1, int(i(gknum)), ivel
kenv      madsr     i(gkatt), .1, 1, i(gkrel)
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
knum      Control   "num", 3
gknum     =         1+knum*23
kslope    Control   "slope", 4
gkslope   =         kslope*3
keven     Control   "even", 5
gkeven    =         keven
kstr      Control   "str", 6
gkstr     =         kstr*0.03
katt      Control   "att", 7
gkatt     =         0.002*1000^katt
kdec      Control   "dec", 8
gkdec     =         0.1*120^kdec
kdamp     Control   "damp", 9
gkdamp    =         kdamp*1.5
krel      Control   "rel", 10
gkrel     =         0.02*200^krel
khard     Control   "hard", 11
gkhard    =         khard*1.5
kdrift    Control   "drift", 12
gkdrift   =         kdrift*12
kspread   Control   "spread", 13
gkspread  =         kspread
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
