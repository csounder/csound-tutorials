<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-fm-pan-udo.csd: FM and a Pan of Your Own
; Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    pan_sqrt, aa, ak
asig, kpanl xin

kpanr     =         sqrt(1-kpanl)  ; Use square root of 1-kpan for the right side
kpanl     =         sqrt(kpanl)    ; Take the square root for the left side
          xout      asig * kpanl, asig * kpanr
          endop

          instr     222

icps      =         cpsmidinn(p4)
iamp      =         20000*p5/127

kamp      =         0.787402       ; controller 1, 0 to 1
kamp      port      kamp, .1
kcar      =         0.5            ; controller 2, .5 to 4
kcar      port      kcar, .01
kmod      =         0.5            ; controller 3, .5 to 4
kmod      port      kmod, .01
kindx     =         20             ; controller 4, 1 to 20
kindx     port      kindx, .8
kpan      =         0.503937       ; controller 5, 0 to 1
kpan      port      kpan, .01

asig      foscil    kamp*iamp, icps, kcar, 1+(kmod), kindx, 1
a1, a2    pan_sqrt  asig, kpan
kmgate    madsr     .01, .01, .8, .2
          outs      (a1*kmgate)/32768, (a2*kmgate)/32768

          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
f 2 0 1024 7 -1 1024 1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 222 0   0.66 48 100
i 222 0.6 0.66 55 80
i 222 1.2 0.66 60 90
i 222 1.8 0.66 63 85
i 222 2.4 0.66 67 95
i 222 3   0.66 72 110
i 222 3.6 0.66 70 90
i 222 4.2 1.32 67 80
i 222 5.4 3    48 85
i 222 5.4 3    60 85
i 222 5.4 3    63 85
i 222 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
