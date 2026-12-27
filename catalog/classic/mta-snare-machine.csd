<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-snare-machine.csd: mta-snare-machine
; From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE KNOBS
gkTrig    init      1                               ; Trig all
gkDur     init      1000                            ; Master duration, 1 to 2000
gkStop    init      0                               ; Stop all
gkRate    init      1                               ; Master rate, 0.9 to 1.7
gkTrans1  init      0.2                             ; Transpose 1, 0.0001 to 1
gkVol     init      0.7                             ; Master volume, 0 to 1
gkVol1    init      2                               ; Volume 1, 0 to 3
gkVerb    init      0.5                             ; Master reverb, 0 to 0.6
gkTrans2  init      0.1                             ; Transpose 2, 0.0001 to 1
gkVol2    init      2.5                             ; Volume 2, 0 to 3
gkTrans3  init      0.1                             ; Transpose 3, 0.001 to 3
gkVol3    init      3.6                             ; Volume 3, 0 to 4
gkTrans4  init      0.3                             ; Transpose 4, 0.001 to 4
gkVol4    init      3.9                             ; Volume 4, 0 to 5
gkTrans5  init      1                               ; Transpose 5, 0.01 to 7
gkVol5    init      4.6                             ; Volume 5, 0 to 6
          chn_a     "reverbsendl", 3
          chn_a     "reverbsendr", 3

          seed      0

          instr     Trigger
kTrigAll  =         gkTrig
          if changed(kTrigAll) == 1 then
          event     "i", 111, 0.0, i(gkDur)
          endif
          endin

          instr     Stop
kStopAll  =         gkStop
          if changed(kStopAll) == 1 then
          turnoff2  111, 0.0, 0
          turnoff2  116, 0.0, 0
          turnoff2  117, 0.0, 0
          turnoff2  118, 0.0, 0
          turnoff2  119, 0.0, 0
          turnoff2  120, 0.0, 0
          endif
          endin

          instr     111                             ; trigger drum hits
krate     init      333
ktrigger  metrobpm  krate * gkRate                  ; rate of drum strikes
kdrum     random    116, 120.999                    ; randomly choose drum to strike
          schedkwhen ktrigger, 0, 0, kdrum, 0, 0.1  ; strike a drum
          endin

          instr     116                             ; drum 1
p3        =         0.01                            ; DURATION FOR THIS SOUND
aenv      expon     0.1+rnd(0.3), p3+rnd(.2), 0.001 ; AMPLITUDE ENVELOPE - PERCUSSIVE DECAY
asig      noise     aenv+rnd(.2), 0                 ; CREATE SOUND
asig      buthp     asig, (1000+rnd(5000))*gkTrans1 ; HIGHPASS FILTER SOUND
kpan      rspline   -1, 1, 0.1, 2
aL, aR    pan2      asig, kpan
aL        =         aL*gkVol*gkVol1
aR        =         aR*gkVol*gkVol1
          outs      aL, aR
          chnmix    aL*rnd(.52)*gkVerb, "reverbsendl"
          chnmix    aR*rnd(.41)*gkVerb, "reverbsendr"
          endin

          instr     117                             ; drum 2
p3        =         .3                              ; DURATION FOR THIS SOUND
aenv      expon     0.1+rnd(.3), p3+rnd(.5), 0.001  ; AMPLITUDE ENVELOPE - PERCUSSIVE DECAY
asig      noise     aenv, 0                         ; CREATE SOUND
asig      buthp     asig, (2000+rnd(3000))*gkTrans2 ; HIGHPASS FILTER SOUND
kpan      rspline   -1, 1, 0.1, 2
aL, aR    pan2      asig, kpan
aL        =         aL*gkVol*gkVol2
aR        =         aR*gkVol*gkVol2
          outs      aL, aR
          chnmix    aL*rnd(.62)*gkVerb, "reverbsendl"
          chnmix    aR*rnd(.41)*gkVerb, "reverbsendr"
          endin

          instr     118                             ; drum 3
p3        =         .6                              ; DURATION FOR THIS SOUND
asig      tambourine .1+rnd(.4), p3+rnd(.5), 3000+rnd(7000), 0.1+rnd(0.5), 0, 10+rnd(20)*i(gkTrans3), \
                      50+rnd(100)*i(gkTrans3), 80+rnd(100)*i(gkTrans3)
kpan      rspline   -1, 1, 0.1, 2
aL, aR    pan2      asig, kpan
aL        =         aL*gkVol*gkVol3
aR        =         aR*gkVol*gkVol3
          outs      aL, aR
          chnmix    aL*rnd(.22)*gkVerb, "reverbsendl"
          chnmix    aR*rnd(.31)*gkVerb, "reverbsendr"
          endin

          instr     119                             ; drum 4
p3        =         .7                              ; DURATION FOR THIS SOUND
asig      tambourine .1+rnd(.4), p3+rnd(.4), 2000+rnd(6000), 0.1+rnd(0.5), 0, 40+rnd(50)*i(gkTrans4), \
                      70+rnd(200)*i(gkTrans4), 90+rnd(300)*i(gkTrans4)
kpan      rspline   -1, 1, 0.1, 2
aL, aR    pan2      asig, kpan
aL        =         aL*gkVol*gkVol4
aR        =         aR*gkVol*gkVol4
          outs      aL, aR
          chnmix    aL*rnd(.52)*gkVerb, "reverbsendl"
          chnmix    aR*rnd(.41)*gkVerb, "reverbsendr"
          endin

          instr     120                             ; drum 5
p3        =         .7                              ; DURATION FOR THIS SOUND
asig      tambourine .1+rnd(.4), p3+rnd(.3), 1000+rnd(5000), 0.1+rnd(0.5), 0, (80+rnd(50))*i(gkTrans5), \
                      (130+rnd(200))*i(gkTrans5), (390+rnd(300))*i(gkTrans5)
kpan      rspline   -1, 1, 0.1, 2
aL, aR    pan2      asig*0.6, kpan
aL        =         aL * gkVol*gkVol5
aR        =         aR * gkVol*gkVol5
          outs      aL, aR
          chnmix    aL * rnd(.42) * gkVerb, "reverbsendl"
          chnmix    aR * rnd(.51) * gkVerb, "reverbsendr"
          endin

          instr     Reverb
arevl     chnget    "reverbsendl"
arevr     chnget    "reverbsendr"
          denorm    arevl, arevr
kfb       init      .8
kcf       init      8000
al, ar    reverbsc  arevl, arevr, .98, 11000
          outs      al, ar
          chnclear  "reverbsendl", "reverbsendr"
          endin

          instr     1999                            ; the end
          event_i   "e", 0, 0
          endin
</CsInstruments>
<CsScore>
i 1999      14 1
i "Trigger" 0  14
i "Stop"    0  14
i "Reverb"  0  14
e
</CsScore>
</CsoundSynthesizer>
