<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-jagwani-live-grains.csd: Live Granular
; Aman Jagwani. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE KNOBS
gkPitchratio init      1                     ; Pitch, 0 to 4
gkSgain   init      1                        ; S gain, 0 to 1
gkTime    init      1                        ; Stretch, 0 to 4
gkRgain   init      .6                       ; R gain, 0 to 1
gkGlobalamp init      1                      ; Global, 0 to 1
gkDuration init      0.02                    ; Grain duration, 0.001 to 0.2
gkGrainrate init      100                    ; Grain rate, 0 to 1000
gkReverbamt init      0.5                    ; Reverb, 0 to 1
; Initialize the global variables.

gife      ftgen     0, 0, 16384, 20, 1, 1
          instr     1
a1        diskin2   "drumloop.aif", 1, 0, 1  ; THE LIVE INPUT
aOwnR_1   =         a1
a2        diskin2   "drumloop.aif", 1, 0, 1  ; THE LIVE INPUT
aOwnR_2   =         a2

ain       =         (a1+a2)*0.5
gifw      ftgen     0, 0, 2*sr, 2, 0
aph       phasor    sr/(ftlen(gifw))
          tablew    ain, aph, gifw, 1

kpitch    =         gkPitchratio
ktime     =         gkTime
ksyncgain =         gkSgain
ksyncgain init      1
krgain    =         gkRgain
krgain    init      0
kglob     =         gkGlobalamp
kgd       =         gkDuration
kgd       init      0.02 //  grain duration
kds       =         gkGrainrate
kds       init      100
ktime     init      1
kpitch    init      1
kpr       =         ktime/(kds*kgd)       //  pointer rate

kprandom  rspline   -2, 2, 1, 5
ilen      nsamp     gifw
ilens     =         ilen/sr
klstartl  rspline   0, 1, 0.4, 10
klendl    rspline   0, 2, 0.3, 11
klstartr  rspline   0, 1, 0.4, 10
klendr    rspline   0, 2, 0.3, 11

asig1     syncloop  ksyncgain*0.3, kds, kpitch, 0.02, kpr, 0, 2, gifw, gife, 4

asigl     syncloop  krgain*0.3, kds, kpitch, kgd, kprandom, klstartl, klendl, gifw, gife, 4
asigr     syncloop  krgain*0.3, kds, kpitch, kgd, kprandom, klstartr, klendr, gifw, gife, 4

          outs      ((asig1+asigl)*kglob)*2.2, ((asig1+asigr)*kglob)*2.2
          chnmix    asig1+asigl, "reverbsend"
          chnmix    asig1+asigr, "reverbsend"
          endin

          instr     100 //reverbsc
krevamt   =         gkReverbamt
arev      chnget    "reverbsend"
kfb       init      0.8
kcf       init      8000
arev      butterhp  arev, 300
al, ar    reverbsc  arev, arev, kfb, kcf
          outs      (al*krevamt)*2.2, (ar*0.8*krevamt)*2.2
          chnclear  "reverbsend"
          endin
</CsInstruments>
<CsScore>
i 1   0 14
i 100 0 14
e
</CsScore>
</CsoundSynthesizer>
