<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; blasters-1.csd: A wire on a tower
; Step 1 of 3: Build lasers, laser cannons and light sabers. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.667, "act"
          chnset    21, "cc_act"
          chnset    0.398, "size"
          chnset    22, "cc_size"
          chnset    0.5, "zap"
          chnset    23, "cc_zap"
          chnset    0.507, "time"
          chnset    24, "cc_time"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
iact      chnget    "act"
gkact     init      int(iact*3+.5)
isize     chnget    "size"
gksize    init      0.4*10^isize
izap      chnget    "zap"
gkzap     init      1+izap*6
itime     chnget    "time"
gktime    init      0.05*30^itime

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

; A LASER. P4 LEVEL, P5 SIZE, P6 PLACE, P7 PITCH
          instr     10
iln       =         p3-.25
kx        linseg    0, iln, 1, 1, 1
itp       =         5200*p7/p5^.5
kf        =         itp*powoftwo(-gkzap*kx^.45) ; HIGH TONES RUN FASTER ALONG A WIRE, SO THEY ARRIVE FIRST
kf        limit     kf, 25, 15000
a1        poscil    1, kf
a2        vco2      .35, kf*1.5
a3        poscil    .4, kf*.5
aen       expon     1, iln, .01
acl       linseg    0, .0004, 1, .003, 0, 1, 0
anoi      rand      1, 2
ast       linseg    0, .001, .4, .02, 0, 1, 0
abd       expon     1, iln*1.4, .001
kbf       expon     180/p5, iln, 38/p5
asb       poscil    abd, kbf
ans       butterlp  anoi*abd, 2600/p5
ihv       =         (p5 > 1.6 ? 1 : (p5-.4)*.5)
aout      =         tanh(((a1+a2+a3)*aen*.6+ast*anoi+(asb*1.3+ans*.9)*ihv)*1.7)
aeo       linseg    1, p3-.02, 1, .02, 0
aout      =         aout*aeo*p4*.8
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
          event_i   "i", 10, 0, i(gktime)*i(gksize)^.6*(i(gkact) == 1 ? 2.2 : 1)+.25, iamp, i(gksize)*(i(gkact) == 1 ? 2.6 : 1), .5, icps/261.626
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kact      Control   "act", 3
gkact     =         int(kact*3+.5)
ksize     Control   "size", 4
gksize    =         0.4*10^ksize
kzap      Control   "zap", 5
gkzap     =         1+kzap*6
ktime     Control   "time", 6
gktime    =         0.05*30^ktime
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
