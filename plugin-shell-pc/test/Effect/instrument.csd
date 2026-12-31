<CsoundSynthesizer>
<CsOptions>
-n -d -m0 -M0
</CsOptions>
<CsInstruments>
; cook-analogecho.csd: Bucket-Brigade Reverb
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
nchnls_i  =         2
0dbfs     =         1

; STUDIO: THE FIRST VALUES OF THE FADERS (0 TO 1), AND THEIR CC NUMBERS
          chnset    0.5, "p4"
          chnset    31, "cc_p4"
          chnset    0.5, "p5"
          chnset    102, "cc_p5"
          chnset    0.5, "p6"
          chnset    103, "cc_p6"
          chnset    0.5, "p7"
          chnset    104, "cc_p7"
          chnset    0, "x_sr"
          chnset    105, "cc_x_sr"
          chnset    0.5, "x_in"
          chnset    106, "cc_x_in"
          chnset    1, "x_mx"
          chnset    107, "cc_x_mx"
          chnset    0, "x_lc"
          chnset    108, "cc_x_lc"
          chnset    1, "x_hc"
          chnset    23, "cc_x_hc"
          chnset    0.5, "x_wi"
          chnset    109, "cc_x_wi"
          chnset    0.5, "x_pa"
          chnset    10, "cc_x_pa"
          chnset    0.8, "x_vo"
          chnset    1, "cc_x_vo"
          chnset    1, "learn"        ; 1 = NOT LEARNING
          massign   0, 0
          pgmassign 0, 0
gkcc      init      0
gkccval   init      0
gknewcc   init      0
giDrbLive init      1                         ; 1 = THE LIVE INPUT, 0 = THE LOOPS
iStV      chnget    "x_sr"
gkx_sr    init      int(iStV*3+.5)
iStV      chnget    "x_in"
gkx_in    init      -24+iStV*48
iStV      chnget    "x_mx"
gkx_mx    init      0+iStV*100
iStV      chnget    "x_lc"
gkx_lc    init      20*exp(iStV*4.60517)
iStV      chnget    "x_hc"
gkx_hc    init      500*exp(iStV*3.68888)
iStV      chnget    "x_wi"
gkx_wi    init      0+iStV*200
iStV      chnget    "x_pa"
gkx_pa    init      -100+iStV*200
iStV      chnget    "x_vo"
gkx_vo    init      -40+iStV*50
giDrbG    init      1
giDrbTab  init      29101
giDrbLen  init      1
; THE SOUND THAT GOES INTO THE EFFECT: THE LIVE INPUT, OR A LOOP FROM A TABLE. ALL THAT LISTEN HEAR THE SAME MOMENT
          opcode    DrbIn2, aa, 0
aL        init      0
aR        init      0
          if        giDrbLive == 1 then
aL        inch      1
aR        inch      2
          else
istart    times
istart    =         istart*sr
aone      init      1
acnt      integ     aone
andx      =         acnt-1+istart
andx      wrap      andx, 0, giDrbLen
aL        tableikt  andx, giDrbTab+gkx_sr
aR        =         aL
          endif
kgn       =         ampdb(gkx_in)*giDrbG
          xout      aL*kgn, aR*kgn
          endop
          opcode    DrbIn, a, 0
aL, aR    DrbIn2
          xout      (aL+aR)*.5
          endop
          opcode    StudioOut, a, ak
ain, kx   xin
          xout      ain
          endop

; ONE FADER: THE SCREEN AND A MIDI CC SHARE ONE CHANNEL
          opcode    StControl, k, Si
Sname, inum xin
Scc       sprintf   "cc_%s", Sname
kcc       chnget    Scc
klearn    chnget    "learn"
          if        gknewcc == 1 then
          if        klearn == inum then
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
kval      portk     kval, .02, isv
          xout      kval
          endop


          instr     1     ; MN3011 BBD Reverb
aStRel    linsegr   0, .02, 1, .05, 0         ; NEW SETTINGS BEGIN WITH A SHORT CROSSFADE
kStCut    =         20000


ilevl     =         p4    ; Output level
idelay    =         p5/4  ; Delay factor
ifdbk     =         p6    ; Feedback
iecho     =         p7    ; Reverb amount

afdbk     init      0

ain DrbIn                                     ; THE LIVE INPUT

ain       =         ain + afdbk*ifdbk

atemp     delayr    1
atap1     deltapi   .0396*idelay
atap2     deltapi   .0662*idelay
atap3     deltapi   .1194*idelay
atap4     deltapi   .1726*idelay
atap5     deltapi   .2790*idelay
atap6     deltapi   .3328*idelay
          delayw    ain

afdbk     butterlp  atap6, 7000
abbd      sum       atap1, atap2, atap3, atap4, atap5, atap6

abbd      butterlp  abbd, 7000

          outall StudioOut(((ain + abbd*iecho)*ilevl)*aStRel, kStCut)

          endin

          instr     9971                      ; STUDIO: STARTS THE EFFECT AGAIN WHEN A FADER OF ITS P-FIELDS MOVES
kv        chnget    "p4"
kp4       =         0+kv*2
kv        chnget    "p5"
kp5       =         0+kv*4
kv        chnget    "p6"
kp6       =         0+kv*0.5
kv        chnget    "p7"
kp7       =         0+kv*0.5
kp3       init      -1
kwt       init      1                         ; 1 = START NOW
kst       init      0
kal       init      0
ktm       init      0
kch       changed   kp4, kp5, kp6, kp7
          if kch == 1 && ktm > .01 then
kwt       =         .08                       ; WAIT UNTIL THE FADER RESTS
          endif
ktm       =         ktm+ksmps/sr
          if kwt > 0 then
kwt       =         (kwt == 1 ? 0 : kwt-ksmps/sr)
          if kwt <= 0 then
kst       =         1
kwt       =         0
          endif
          endif
          if kst == 1 then
          turnoff2  1+.1+kal*.1, 4, 1
kal       =         1-kal
          event     "i", 1+.1+kal*.1, 0, kp3, kp4, kp5, kp6, kp7
kst       =         0
ktm       =         0
          endif
          endin

          instr     9982                      ; STUDIO: READS THE FADERS AND THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kv        StControl "p4", 2
kv        StControl "p5", 3
kv        StControl "p6", 4
kv        StControl "p7", 5
kv        StControl "x_sr", 6
gkx_sr    =         int(kv*3+.5)
kv        StControl "x_in", 7
gkx_in    =         -24+kv*48
kv        StControl "x_mx", 8
gkx_mx    =         0+kv*100
kv        StControl "x_lc", 9
gkx_lc    =         20*exp(kv*4.60517)
kv        StControl "x_hc", 10
gkx_hc    =         500*exp(kv*3.68888)
kv        StControl "x_wi", 11
gkx_wi    =         0+kv*200
kv        StControl "x_pa", 12
gkx_pa    =         -100+kv*200
kv        StControl "x_vo", 13
gkx_vo    =         -40+kv*50
          endin

          instr     29999                     ; STUDIO: THE OUTPUT OF THE EFFECT PASSES THROUGH HERE
aInL, aInR monitor
aL        =         (aInL)*1                  ; THE LEVEL OF THE EFFECT
aR        =         (aInR)*1
aDyL, aDyR DrbIn2                             ; THE DRY SOUND
          if gkx_lc > 21 then                           ; LOW CUT AND HIGH CUT
aL        butterhp  aL, gkx_lc
aR        butterhp  aR, gkx_lc
          endif
          if gkx_hc < 19500 then
aL        butterlp  aL, gkx_hc
aR        butterlp  aR, gkx_hc
          endif
kmx       =         gkx_mx*.01                ; MIX
aL        =         aL*kmx+aDyL*(1-kmx)
aR        =         aR*kmx+aDyR*(1-kmx)
kwi       =         gkx_wi*.01                ; WIDTH
aMid      =         (aL+aR)*.5
aSid      =         (aL-aR)*.5*kwi
kvo       =         ampdb(gkx_vo)
kpa       =         gkx_pa*.01
aL        =         (aMid+aSid)*kvo*(kpa > 0 ? 1-kpa : 1)
aR        =         (aMid-aSid)*kvo*(kpa < 0 ? 1+kpa : 1)
aL        clip      aL, 0, 2, .6              ; A SOFT CEILING FOR WILD FEEDBACK
aR        clip      aR, 0, 2, .6
          outc      aL-aInL, aR-aInR          ; THE NEW SOUND TAKES THE PLACE OF THE OLD ONE
          endin
</CsInstruments>
<CsScore>
i 9982 0 36000000
i 9971 0 36000000
i 29999 0 36000000
f 0 36000000
</CsScore>
</CsoundSynthesizer>
