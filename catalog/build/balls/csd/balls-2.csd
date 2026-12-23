<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; balls-2.csd: Down the stairs of time
; Step 2 of 3: Build bouncing balls. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "kind"
          chnset    21, "cc_kind"
          chnset    0.674, "drop"
          chnset    22, "cc_drop"
          chnset    0.708, "jump"
          chnset    23, "cc_jump"
          chnset    0.6, "hard"
          chnset    24, "cc_hard"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
ikind     chnget    "kind"
gkkind    init      int(ikind*5+.5)
idrop     chnget    "drop"
gkdrop    init      0.1*40^idrop
ijump     chnget    "jump"
gkjump    init      0.3+ijump*0.65
ihard     chnget    "hard"
gkhard    init      ihard

; THE FUNCTION TABLES
; EACH BALL: BODY IN HZ, ITS LENGTH, CLICK IN HZ, HOW MUCH CLICK
giball    ftgen     20, 0, 32, -2, 92, .13, 620, .35, 1080, .02, 3900, 1, 210, .05, 1300, .6, 3400, .03, 6900, 1.2, 900, .018, 4300, 1, 48, .25, 380, .5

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

; ONE BOUNCE. P4 LEVEL, P5 KIND, P6 PLACE, P7 SIZE
          instr     10
ifb       table     p5*4, 20
iln       table     p5*4+1, 20
ifc       table     p5*4+2, 20
icl       table     p5*4+3, 20
kf        expon     ifb*1.35*p7, iln*.5, ifb*p7
aen       expon     1, iln*2.2, .001
abd       poscil    aen, kf
acl       linseg    0, .0003, 1, .0012+.004*(1-i(gkhard)), 0, 1, 0
anoi      rand      1, 2
am1       mode      acl, ifc*p7, 9
am2       mode      acl, ifc*2.31*p7, 12
arg       poscil    aen*aen*(p5 == 0 ? .35 : .05), ifb*8.4*p7 ; THE AIR INSIDE A BASKETBALL RINGS
aout      =         (abd+arg+((am1+am2*.7)*ifc/sr*2+acl*anoi*.4)*icl*(.4+i(gkhard)*.9))*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
iv        =         sqrt(2*9.81*i(gkdrop)) ; THE SPEED WHEN IT HITS THE FLOOR
iw        =         0
ilv       =         1
ik        =         0
          while     ik < 40 && ilv > .015 do
          event_i   "i", 10, iw, .6, iamp*ilv, i(gkkind), .5+ik*.008, icps/261.626
iv        =         iv*i(gkjump)      ; IT LOSES THE SAME PART EVERY TIME
iw        =         iw+2*iv/9.81      ; SO LONG IS IT IN THE AIR
ilv       =         ilv*i(gkjump)^1.4
ik        =         ik+1
          od
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kkind     Control   "kind", 3
gkkind    =         int(kkind*5+.5)
kdrop     Control   "drop", 4
gkdrop    =         0.1*40^kdrop
kjump     Control   "jump", 5
gkjump    =         0.3+kjump*0.65
khard     Control   "hard", 6
gkhard    =         khard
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
