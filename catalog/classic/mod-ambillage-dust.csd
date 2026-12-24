<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-ambillage-dust.csd: Ambillage: Dust
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaDelL    init      0
gaDelR    init      0

gaRvbL    init      0
gaRvbR    init      0

gkBase    init      65.84065

gkGain    init      0.1
gkBase    init      1
gkLevel   init      1
gkMute    init      0

          instr     9, control

kk        init      0
kcnt      init      0
key       init      0

          if kk == 1 goto new
key, kPress sense
          if changed(kPress) != 1 goto ee
          if (kPress != 1) goto ee

new:

          if (key == 93) then       ; ascii 93 ']'
          if gkGain < 3 then
gkGain    *=        1.2
          endif
          kgoto ee
          endif
          if (key == 91) then       ; ascii 91 '['
gkGain    /=        1.2
          kgoto ee
          endif

          if (key == 117) then      ; ascii 117 'u' ;; transpose UP
          if gkBase < (10000) then
gkBase    *=        (16/15)
          endif
          kgoto ee
          endif
          if (key == 121) then      ; ascii 121 'y' ;; transpose DOWN
          if gkBase < (18) then
gkBase    /=        (16/15)
          endif
          kgoto ee
          endif

          if (key == 113) then      ; ascii 113 'q'
gkMute    =         (gkMute == 0) ? 1 : 0
          schedulek 41, 0, 8, 1, gkMute
kcnt      +=        1
          kgoto ee
          endif

          if (key == 122) then      ; ascii 122 'z'
kcnt      +=        1
          schedulek 41, 0, 1, 1, 1  ; gkMute
          schedulek 50, 0, 1, 1, 1
          schedulek 60, 0, 1, 1, 1
          schedulek "exit", 8.1, 0
          kgoto ee
          endif

          if (key == 120) then      ; ascii 120 'x'
kcnt      +=        1
          schedulek 1, 0, 3.0, 11, .1
          schedulek "exit", 3.01, 0
          kgoto ee
          endif

ee:

          endin

          instr     41, fader
; ; kLevel init 1
; ; p3 = duration of fade
; ; p4 = who to fade
; ; p5 = fade/unfade
kLevel    linseg    p5, p3, (p5 == 0) ? 1 : 0
kk        lastcycle
          if kk==1 then
kLevel    =         (p5 == 0) ? 1 : 0
          endif
          if p4==1 then
gkLevel   =         kLevel
          endif
          endin

          instr     99, exit
          event_i   "e", 0          ; exitnow
          endin

          instr     Dust
iGain     init      .34
kdens     rspline   .3, 11, .1, 4
asig      dust2     iGain, kdens*gkBase

kfco      rspline   200, 5000, .1, 2
kres      rspline   0, .58, .2, 12
kdist     rspline   0, 2, .2, 2
asig      lpf18     asig, 100+kfco, 0+kres, 0+kdist

kpan      rspline   -1, 1, .1, 6
kgainL    rspline   0, 2.3, .001, .12
kgainR    rspline   0, 2.7, .002, .13
aL        =         asig * kpan * kgainL
aR        =         asig * (1-kpan) * kgainR

aL        =         aL*gkGain*gkLevel
aR        =         aR*gkGain*gkLevel

          outs      aL*7.9, aR*7.9

kDelL     rspline   .1, .35, 0.3, 1
kDelR     rspline   .1, .34, 0.4, 2
gaDelL    +=        aL * kDelL
gaDelR    +=        aR * kDelR

kVerbL    rspline   .1, .43, 0.1, 3
kVerbR    rspline   .1, .45, 0.2, 4
gaRvbL    +=        aL * kVerbL
gaRvbR    +=        aR * kVerbR

          endin

          instr     Delay           ; Based on Scott Daughtry's Ghost Bell Delay
iTimeL    =         .6
iTimeR    =         .7
          denorm    gaDelL, gaDelR
aDelL     multitap  gaDelL, iTimeL, .95, iTimeL*3, .70, iTimeL*5, .43, iTimeL*7, .15
aDelR     multitap  gaDelR, iTimeR, .83, iTimeR*4, .57, iTimeR*6, .31, iTimeR*8, .05
          outs      aDelL*7.9, aDelR*7.9
          clear     gaDelL, gaDelR
          endin

          instr     Reverb
          denorm    gaRvbL, gaRvbR
aL, aR    reverbsc  gaRvbL, gaRvbR, .984, 18000
          outs      aL*7.9, aR*7.9
          clear     gaRvbL, gaRvbR
          endin
</CsInstruments>
<CsScore>
i "Dust"    0 36
i "Delay"   0 36
i "Reverb"  0 36
i "control" 0 36
e
</CsScore>
</CsoundSynthesizer>
