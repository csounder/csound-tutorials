<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-ambillage-crackles.csd: Ambillage: Snares
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          chn_a     "reverbsendl", 3
          chn_a     "reverbsendr", 3

          seed      0

gkBase    init      3

gkspeed   init      (1)
gklastspeed init      (1)

gkGain    init      0.4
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

          if (key == 61) then                      ; ascii '='
gklastspeed =         gkspeed
gkspeed   *=        1.1
          kgoto ee
          endif

          if (key == 45) then                      ; ascii '-'
gklastspeed =         gkspeed
gkspeed   /=        1.1
          kgoto ee
          endif

          if (key == 93) then                      ; ascii 93 ']'
          if gkGain < 3 then
gkGain    *=        1.2
          endif
          kgoto ee
          endif
          if (key == 91) then                      ; ascii 91 '['
gkGain    /=        1.2
          kgoto ee
          endif

          if (key == 117) then                     ; ascii 117 'u' ;; transpose UP
          if gkBase < (10000) then
gkBase    *=        (16/15)
          endif
          kgoto ee
          endif
          if (key == 121) then                     ; ascii 121 'y' ;; transpose DOWN
          if gkBase < (18) then
gkBase    /=        (16/15)
          endif
          kgoto ee
          endif

          if (key == 113) then                     ; ascii 113 'q'
gkMute    =         (gkMute == 0) ? 1 : 0
          schedulek 41, 0, 8, 1, gkMute
kcnt      +=        1
          kgoto ee
          endif

          if (key == 122) then                     ; ascii 122 'z'
kcnt      +=        1
          schedulek 41, 0, 8, 1, 1                 ; gkMute
          schedulek "exit", 8.1, 0
          kgoto ee
          endif

          if (key == 120) then                     ; ascii 120 'x'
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
          event_i   "e", 0                         ; exitnow
          endin

          instr     111                            ; trigger lo drum hits
krate     init      400
ktrigger  metrobpm  krate*gkspeed                  ; rate of drum strikes
kdrum     random    116, 120.999                   ; randomly choose drum to strike
          schedkwhen ktrigger, 0, 0, kdrum, 0, 0.1 ; strike a drum
          endin

          instr     116                            ; SOUND 4 - CLOSED HI-HAT
p3        =         0.01                           ; DEFINE DURATION FOR THIS SOUND
aenv      expon     0.1+rnd(0.3), p3+rnd(.2), 0.001 ; AMPLITUDE ENVELOPE - PERCUSSIVE DECAY
asig      noise     aenv+rnd(.2), 0                ; CREATE SOUND FOR CLOSED HI-HAT
asig      buthp     asig, (1000+rnd(5000))*gkBase  ; HIGHPASS FILTER SOUND

kpan      rspline   -1, 1, 0.1, 2
aL, aR    pan2      asig*.6, kpan

aL        =         aL*gkGain*gkLevel
aR        =         aR*gkGain*gkLevel

          outs      (aL*7.2)*0.724, (aR*7.2)*0.724

          chnmix    aL*rnd(.52), "reverbsendl"
          chnmix    aR*rnd(.41), "reverbsendr"

          endin

          instr     117                            ; SOUND 5 - OPEN HI-HAT
p3        =         .3                             ; DEFINE DURATION FOR THIS SOUND
aenv      expon     0.1+rnd(.3), p3+rnd(.5), 0.001 ; AMPLITUDE ENVELOPE - PERCUSSIVE DECAY
asig      noise     aenv, 0                        ; CREATE SOUND FOR CLOSED HI-HAT
asig      buthp     asig, (2000+rnd(3000))*gkBase  ; HIGHPASS FILTER SOUND

kpan      rspline   -1, 1, 0.1, 2
aL, aR    pan2      asig*.6, kpan

aL        =         aL*gkGain*gkLevel
aR        =         aR*gkGain*gkLevel

          outs      (aL*7.2)*0.724, (aR*7.2)*0.724

          chnmix    aL*rnd(.62), "reverbsendl"
          chnmix    aR*rnd(.41), "reverbsendr"

          endin

          instr     118                            ; SOUND 6 - snare-ish
p3        =         .6                             ; DEFINE DURATION FOR THIS SOUND
asig      tambourine .1+rnd(.4), p3+rnd(.5), 3000+rnd(7000), 0.1+rnd(0.5), 0, (10+rnd(20))*i(gkBase), \
                      (50+rnd(100))*i(gkBase), (80+rnd(100))*i(gkBase)

kpan      rspline   -1, 1, 0.1, 2
aL, aR    pan2      asig*.6, kpan

aL        =         aL*gkGain*gkLevel
aR        =         aR*gkGain*gkLevel

          outs      (aL*7.2)*0.724, (aR*7.2)*0.724

          chnmix    aL*rnd(.22), "reverbsendl"
          chnmix    aR*rnd(.31), "reverbsendr"

          endin

          instr     119                            ; SOUND 7
p3        =         .7                             ; DEFINE DURATION FOR THIS SOUND
asig      tambourine .1+rnd(.4), p3+rnd(.4), 2000+rnd(6000), 0.1+rnd(0.5), 0, (40+rnd(50))*i(gkBase), \
                      (70+rnd(200))*i(gkBase), (90+rnd(300))*i(gkBase)

kpan      rspline   -1, 1, 0.1, 2
aL, aR    pan2      asig*.6, kpan

aL        =         aL*gkGain*gkLevel
aR        =         aR*gkGain*gkLevel

          outs      (aL*7.2)*0.724, (aR*7.2)*0.724

          chnmix    aL*rnd(.52), "reverbsendl"
          chnmix    aR*rnd(.41), "reverbsendr"

          endin

          instr     120                            ; SOUND 8
p3        =         .7                             ; DEFINE DURATION FOR THIS SOUND
asig      tambourine .1+rnd(.4), p3+rnd(.3), 1000+rnd(5000), 0.1+rnd(0.5), 0, (80+rnd(50))*i(gkBase), \
                      (130+rnd(200))*i(gkBase), (390+rnd(300))*i(gkBase)

kpan      rspline   -1, 1, 0.1, 2
aL, aR    pan2      asig*.6, kpan

aL        =         aL*gkGain*gkLevel
aR        =         aR*gkGain*gkLevel

          outs      (aL*7.2)*0.724, (aR*7.2)*0.724

          chnmix    aL*rnd(.42), "reverbsendl"
          chnmix    aR*rnd(.51), "reverbsendr"

          endin

          instr     1000
arevl     chnget    "reverbsendl"
arevr     chnget    "reverbsendr"
          denorm    arevl, arevr
kfb       init      .8
kcf       init      8000
al, ar    reverbsc  arevl, arevr, .98, 11000
          outs      (al*7.2)*0.724, (ar*7.2)*0.724
          chnclear  "reverbsendl", "reverbsendr"
          endin
</CsInstruments>
<CsScore>
i 111       0 900
i 1000      0 36
i "control" 0 36
</CsScore>
</CsoundSynthesizer>
