<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-ambillage-drums.csd: Ambillage: Drums
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; inspired by Iain McCurdy's Generative Drum Machine (March 2024)

giSine    ftgen     0, 0, 2^16, 10, 1            ; a sine wave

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

          if (key == 61) then                    ; ascii '='
gklastspeed =         gkspeed
gkspeed   *=        1.1
          kgoto ee
          endif

          if (key == 45) then                    ; ascii '-'
gklastspeed =         gkspeed
gkspeed   /=        1.1
          kgoto ee
          endif

          if (key == 93) then                    ; ascii 93 ']'
          if gkGain < 3 then
gkGain    *=        1.2
          endif
          kgoto ee
          endif
          if (key == 91) then                    ; ascii 91 '['
gkGain    /=        1.2
          kgoto ee
          endif

          if (key == 117) then                   ; ascii 117 'u' ;; transpose UP
          if gkBase < (10000) then
gkBase    *=        (16/15)
          endif
          kgoto ee
          endif
          if (key == 121) then                   ; ascii 121 'y' ;; transpose DOWN
          if gkBase < (18) then
gkBase    /=        (16/15)
          endif
          kgoto ee
          endif

          if (key == 113) then                   ; ascii 113 'q'
gkMute    =         (gkMute == 0) ? 1 : 0
          schedulek 41, 0, 8, 1, gkMute
kcnt      +=        1
          kgoto ee
          endif

          if (key == 122) then                   ; ascii 122 'z'
kcnt      +=        1
          schedulek 41, 0, 8, 1, 1               ; gkMute
          schedulek "exit", 8.1, 0
          kgoto ee
          endif

          if (key == 120) then                   ; ascii 120 'x'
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
          event_i   "e", 0                       ; exitnow
          endin

          instr     1                            ; trigger lo drum hits
gkRate    =         p4
gkAmp1    =         p5
ktrigger  metrobpm  gkRate*gkspeed               ; rate of drum strikes
kdrum     random    2, 5.999                     ; randomly choose drum to strike
          schedkwhen ktrigger, 0, 0, kdrum, 0, 0.1 ; strike a drum
          endin

          instr     2                            ; sound 1 - low drum
iamp      random    0, 0.34                      ; amplitude randomly chosen from between the given values
p3        =         0.956                        ; define duration for this sound
aenv      expon     1, p3, 0.001                 ; amplitude envelope - percussive decay
icps      exprand   33+rnd(3)                    ; cycles-per-second offset randomly chosen from an exponential distribution
kcps      expon     icps, p3, 33                 ; pitch glissando
aSig      oscil     aenv*0.4*iamp, kcps, giSine  ; oscillator

kpan      rspline   -1, 1, 0.1, 2
aL, aR    pan2      aSig*gkAmp1, kpan

aL        =         aL*gkGain*gkLevel
aR        =         aR*gkGain*gkLevel

          outs      aL*16, aR*16

          endin

          instr     3
          endin

          instr     4
          endin

          instr     5
          endin

          instr     11                           ; trigger mid drum hits
gkRate    =         p4
gkAmp11   =         p5
ktrigger  metrobpm  gkRate*gkspeed               ; rate of drum strikes
kdrum     random    12, 14.999                   ; randomly choose drum to strike
          schedkwhen ktrigger, 0, 0, kdrum, 0, 0.1 ; strike a drum
          endin

          instr     12                           ; sound - mid drum
iamp      random    0, 0.3                       ; amplitude randomly chosen from between the given values
p3        =         0.01                         ; define duration for this sound
aenv      expon     1, p3, 0.001                 ; amplitude envelope - percussive decay
icps      exprand   600+rnd(100)                 ; cycles-per-second offset randomly chosen from an exponential distribution
kcps      expon     icps, p3, 600                ; pitch glissando
aSig      poscil    aenv*0.4*iamp, kcps, giSine  ; oscillator

kpan      rspline   -1, 1, 0.1, 2
aL, aR    pan2      aSig*gkAmp11, kpan

aL        =         aL*gkGain*gkLevel
aR        =         aR*gkGain*gkLevel

          outs      aL*16, aR*16

          endin

          instr     13
          endin

          instr     14
          endin

          instr     21                           ; trigger - hi drum hits
giRate    =         p4
gkAmp21   =         p5

imet      =         giRate
imov      =         p3/5
krate     linseg    imet, imov, imet*8, imov, imet*2, imov, imet*7, imov, imet*3, imov, imet*.9, imov, imet*.1
ktrigger  metrobpm  krate*gkspeed                ; rate of drum strikes
kdrum     random    22, 27.999                   ; randomly choose drum to strike
          schedkwhen ktrigger, 0, 0, kdrum, 0, 0.1 ; strike a drum
          endin

          instr     22                           ; sound - hi drum
iamp      random    0, 0.4                       ; amplitude randomly chosen from between the given values
p3        =         0.01                         ; define duration for this sound
aenv      expon     1, p3, 0.001                 ; amplitude envelope - percussive decay
icps      exprand   3200+rnd(500)                ; cycles-per-second offset randomly chosen from an exponential distribution
kcps      expon     icps+2000, p3, 100           ; pitch glissando
aSig      oscil     aenv*0.5*iamp, kcps, giSine  ; oscillator

kpan      rspline   -1, 1, 0.1, 2
aL, aR    pan2      aSig*gkAmp21, kpan

aL        =         aL*gkGain*gkLevel
aR        =         aR*gkGain*gkLevel

          outs      aL*16, aR*16

          endin

          instr     23
          endin

          instr     24
          endin

          instr     25
          endin

          instr     26
          endin

          instr     27
          endin

          instr     111                          ; trigger hats and snare hits
gkRate    =         p4
gkAmp111  =         p5
ktrigger  metrobpm  gkRate*gkspeed               ; rate of drum strikes
kdrum     random    116, 130.999                 ; randomly choose drum to strike
          schedkwhen ktrigger, 0, 0, kdrum, 0, 0.1 ; strike a drum
          endin

          instr     116                          ; SOUND 4 - CLOSED HI-HAT
p3        =         0.01                         ; DEFINE DURATION FOR THIS SOUND
aenv      expon     0.1+rnd(0.3), p3+rnd(.2), 0.001 ; AMPLITUDE ENVELOPE - PERCUSSIVE DECAY
aSig      noise     aenv+rnd(.2), 0              ; CREATE SOUND FOR CLOSED HI-HAT
aSig      buthp     aSig, 1000+rnd(5000)         ; HIGHPASS FILTER SOUND

kpan      rspline   -1, 1, 0.1, 2
aL, aR    pan2      aSig*gkAmp111, kpan

aL        =         aL*gkGain*gkLevel
aR        =         aR*gkGain*gkLevel

          outs      aL*16, aR*16

          endin

          instr     117
          endin

          instr     118
          endin

          instr     119                          ; SOUND 5 - OPEN HI-HAT
p3        =         .3                           ; DEFINE DURATION FOR THIS SOUND
aenv      expon     0.1+rnd(.3), p3+rnd(.5), 0.001 ; AMPLITUDE ENVELOPE - PERCUSSIVE DECAY
aSig      noise     aenv, 0                      ; CREATE SOUND FOR CLOSED HI-HAT
aSig      buthp     aSig, 2000+rnd(3000)         ; HIGHPASS FILTER SOUND

kpan      rspline   -1, 1, 0.1, 2
aL, aR    pan2      aSig*gkAmp111, kpan

aL        =         aL*gkGain*gkLevel
aR        =         aR*gkGain*gkLevel

          outs      aL*16, aR*16

          endin

          instr     120
          endin

          instr     121
          endin

          instr     122                          ; SOUND 6 - snare-ish
p3        =         .6                           ; DEFINE DURATION FOR THIS SOUND
aSig      tambourine .1+rnd(.4), p3+rnd(.35), 3000+rnd(7000), 0.1+rnd(0.5), 0, 2000+rnd(2000), 3000+rnd(3000), 4000+rnd(4000)

kpan      rspline   -1, 1, 0.1, 2
aL, aR    pan2      aSig*gkAmp111, kpan

aL        =         aL*gkGain*gkLevel
aR        =         aR*gkGain*gkLevel

          outs      aL*16, aR*16

          endin

          instr     123
          endin

          instr     124
          endin

          instr     125
          endin

          instr     126                          ; SOUND 7
p3        =         .5                           ; DEFINE DURATION FOR THIS SOUND
aSig      tambourine .1+rnd(.4), p3+rnd(.4), 2000+rnd(6000), 0.1+rnd(0.5), 0, 4000+rnd(400), 700+rnd(2000), 900+rnd(3000)

kpan      rspline   -1, 1, 0.1, 2
aL, aR    pan2      aSig*gkAmp111, kpan

aL        =         aL*gkGain*gkLevel
aR        =         aR*gkGain*gkLevel

          outs      aL*16, aR*16

          endin

          instr     127
          endin

          instr     128
          endin

          instr     129
          endin

          instr     130                          ; SOUND 8
p3        =         .4                           ; DEFINE DURATION FOR THIS SOUND
aSig      tambourine .1+rnd(.4), p3+rnd(.3), 1000+rnd(8000), 0.1+rnd(0.5), 0, 8000+rnd(50), 1390+rnd(2000), 3900+rnd(3000)

kpan      rspline   -1, 1, 0.1, 2
aL, aR    pan2      aSig*gkAmp111, kpan

aL        =         aL*gkGain*gkLevel
aR        =         aR*gkGain*gkLevel

          outs      aL*16, aR*16

          endin
</CsInstruments>
<CsScore>
i 1         00 36 400 0.9  ; start low drum trigger instr
i 11        10 16 220 0.7  ; start mid drum trigger instr
i 21        20 20 102 0.6  ; start hi drum trigger instr
i 111       30 15 426 0.21
i 11        42 16 210 0.7
i 11        49 20 218 0.7
i 21        54 6  130 0.7
i "control" 00 36
</CsScore>
</CsoundSynthesizer>
