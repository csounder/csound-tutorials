<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-ambillage-bells1.csd: Ambillage: Bells, Few
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; a modification and simplification of Steven Yi's 'cyclic bells'

          chn_a     "reverbsendl", 3
          chn_a     "reverbsendr", 3

          seed      0

gi_hit_probability =         0.20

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

          if (key == 93) then   ; ascii 93 ']'
          if gkGain < 3 then
gkGain    *=        1.2
          endif
          kgoto ee
          endif
          if (key == 91) then   ; ascii 91 '['
gkGain    /=        1.2
          kgoto ee
          endif

          if (key == 117) then  ; ascii 117 'u' ;; transpose UP
          if gkBase < (10000) then
gkBase    *=        (16/15)
          endif
          kgoto ee
          endif
          if (key == 121) then  ; ascii 121 'y' ;; transpose DOWN
          if gkBase < (18) then
gkBase    /=        (16/15)
          endif
          kgoto ee
          endif

          if (key == 113) then  ; ascii 113 'q'
gkMute    =         (gkMute == 0) ? 1 : 0
          schedulek 41, 0, 8, 1, gkMute
kcnt      +=        1
          kgoto ee
          endif

          if (key == 122) then  ; ascii 122 'z'
kcnt      +=        1
          schedulek 41, 0, 8, 1, 1 ; gkMute
          schedulek "exit", 8.1, 0
          kgoto ee
          endif

          if (key == 120) then  ; ascii 120 'x'
kcnt      +=        1
          schedulek 1, 0, 5.0, 11, .1
          schedulek "exit", 5.01, 0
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
; else
; gkLevelc = kLevel
          endif
          endin

          instr     99, exit
          event_i   "e", 0      ; exitnow
          endin

          instr     1           ; event generator
iTableNum =         p4
iBaseAmp  =         p5
kcount    init      5 * kr
kdur      init      4 * kr
kHit      init      0
kIndex    init      0
          if (kcount < kdur) kgoto counterup
kHit      rnd31     .5, 0
kHit      =         kHit + .5
          if (kHit > gi_hit_probability) kgoto nohit
kpch1     table     0, iTableNum
kpch2     table     kIndex, iTableNum
          event     "i", 2, 0, 10, kpch1, kpch1
          event     "i", 2, 0, 10, kpch2, kpch2
kdur      =         (kHit * 3) + 3
kdur      =         kdur * kr
nohit:
kIndex    =         kIndex + 1
          if (kIndex < 5) kgoto noZeroing
kIndex    =         0
noZeroing:
kcount    =         0
counterup:
kcount    =         kcount + 1
          endin

          instr     2           ; bell
ipch1     =         cpspch(p4)
ipch2     =         cpspch(p5)
kpch      line      ipch1*i(gkBase), p3, ipch2*i(gkBase)
kpch      =         kpch*rnd(.5)
iamp      =         .02+rnd(.05)
kc1       =         2+rnd(7)
kc2       =         1+rnd(5)
kvdepth   =         .3*rnd(.3)
kvrate    =         3.3*rnd(3)
asig      fmbell    iamp, kpch, kc1, kc2, kvdepth, kvrate

kpan      rspline   -1, 1, 0.5, 4
aL, aR    pan2      asig, kpan

aL        =         aL*gkGain*gkLevel
aR        =         aR*gkGain*gkLevel

          outs      aL*30, aR*30

          chnmix    aL*.6*rnd(.2), "reverbsendl"
          chnmix    aR*.5*rnd(.21), "reverbsendr"

gkfb      =         rnd(.32)
gkcf      =         rnd(6000)

          endin

          instr     3
arevl     chnget    "reverbsendl"
arevr     chnget    "reverbsendr"
          denorm    arevl, arevr
kfb       init      .67
kcf       init      2000
al, ar    reverbsc  arevl, arevr, kfb+gkfb, kcf+gkcf
          outs      al*30, ar*30
          chnclear  "reverbsendl", "reverbsendr"
          endin
</CsInstruments>
<CsScore>
f 1 0 65536 10 1
f 10 0 8 -2 10.04 10.06 10.09 10.01 10.07 0 0 0
f 11 0 8 -2 10.07 10.08 10.04 10.02 10.06 0 0 0
f 12 0 8 -2 10.02 10.01 10.11 10.05 10.03 0 0 0

i 1         0.00 36 10 .1
i 1         0.23 36 11 .1
i 1         0.49 36 12 .1
i 1         0.79 36 12 .1
i 3         0.00 36
i "control" 0    36
</CsScore>
</CsoundSynthesizer>
