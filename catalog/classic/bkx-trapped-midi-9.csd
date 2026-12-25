<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-trapped-midi-9.csd: Trapped for Keyboard: Shaking Chord
; Richard Boulanger. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvb     init      0
gadel     init      0

          instr     1

; p4 = DELAY SEND FACTOR
; p5 = FREQ
; p6 = AMP
; p7 = REVERB SEND FACTOR
; p8 = RAND AMP
; p9 = RAND FREQ

icps      =         cpsmidinn(p4)

ip3       =         6.72441   ; controller 26, 2 to 8
kp4       init      0.787402  ; controller 22, 0 to 1
ifreq     =         icps * .25
ip6       =         0.503937  ; controller 21, 0 to 1
kp7       init      0.267717  ; controller 23, 0 to 1
kp8       init      6.69291   ; controller 24, 0 to 10
kp9       init      142.52    ; controller 25, 100 to 400

k2        randh     kp8, kp9, .1
k3        randh     kp8 * .98, kp9 * .91, .2
k4        randh     kp8 * 1.2, kp9 * .96, .3
k5        randh     kp8 * .9, kp9 * 1.3

kenv      linen     (ip6*p5/127), ip3 *.2, ip3, ip3 * .8

a1        oscil     kenv, ifreq + k2, 1, .2
a2        oscil     kenv * .91, (ifreq + .004) + k3, 2, .3
a3        oscil     kenv * .85, (ifreq + .006) + k4, 3, .5
a4        oscil     kenv * .95, (ifreq + .009) + k5, 4, .8

amix      =         a1 + a2 + a3 + a4

kgate     linseg    0, .001, 1, ip3 * .998, 1, .001, 0
kmgate    linsegr   0, .1, 1, 2, 0
kg        =         kgate * kmgate
          outs      ((a1 + a3) * kg)*.41, ((a2 + a4) * kg)*.41
garvb     =         garvb + ((amix * kp7) * kg)
gadel     =         gadel + ((amix * kp4) * kg)
          endin

          instr     98
asig      delay     gadel, .08
          outs      asig*.41, asig*.41
gadel     =         0
          endin

          instr     99
k1        oscil     .5, p4, 1
k2        =         .5 + k1
k3        =         1 - k2
asig      reverb    garvb, 2.1
          outs      (asig * k2)*.41, ((asig * k3) * (-1))*.41
garvb     =         0
          endin
</CsInstruments>
<CsScore>
; TRAPPED IN CONVERT
; Richard Boulanger
; i9: p4=delsnd,p5=frq,p6=amp,p7=rvbsnd,p8=rndamp,p9=rndfrq
; i98: p2=strt,p3=dur
; i99: p4=pancps
; FUNCTIONS
f 1 0 8192 10 1
f 2 0 8192 10 10 8 0 6 0 4 0 1
f 3 0 8192 10 10 0 5 5 0 4 3 0 1
f 4 0 8192 10 10 0 9 0 0 8 0 7 0 4 0 2 0 1

i 98 0 30
i 99 0 30 4

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0.0  5 36 100
i 1 5.5  5 43 90
i 1 11.0 5 48 95
i 1 16.5 5 60 85
i 1 22.0 5 36 80
i 1 22.0 5 43 80
</CsScore>
</CsoundSynthesizer>
