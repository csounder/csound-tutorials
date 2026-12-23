<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; toot11.csd - Carry, Tempo, and Sort
; from An Instrument Design TOOTorial by Dr. Richard Boulanger
; CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr 6
ifunc     =         p11                      ; select the basic waveform
irel      =         0.01                     ; set vibrato release time
idel1     =         p3 - (p10 * p3)          ; calculate initial delay
isus      =         p3 - (idel1 + irel)      ; calculate remaining duration

iamp      =         ampdbfs(p4)
iscale    =         iamp * .333              ; p4=amp
inote     =         cpspch(p5)               ; p5=freq

k3        linseg    0, idel1, p9, isus, p9, irel, 0    ; p6=attack time
k2        oscil     k3, p8, 1                ; p7=release time
k1        linen     iscale, p6, p3, p7       ; p8=vib rate

a3        oscil     k1, inote*.999+k2, ifunc     ; p9=vib depth
a2        oscil     k1, inote*1.001+k2, ifunc    ; p10=vibrato portion (0-1)
a1        oscil     k1, inote+k2, ifunc          ; p11=waveform

          outall    a1+a2+a3
          endin

          instr 11
asig1     pluck     ampdbfs(p4)/2, p5, p5, 0, 1
asig2     pluck     ampdbfs(p4)/2, p5*1.003, p5*1.003, 0, 1
          outall    asig1 + asig2
          endin

</CsInstruments>
<CsScore>
f1   0    2048 10   1                                                     ; Sine
f2   0    2048 10   1    .5   .3   .25  .2   .167 .14  .125 .111          ; Sawtooth
f3   0    2048 10   1    0    .3   0    .2   0    .14  0    .111          ; Square
f4   0    2048 10   1    1    1    1    .7   .5   .3   .1                 ; Pulse

; ---- toot11a: Carry
;ins strt dur  dBFS freq
i11  0    1    0    200            ; with carry
i11  1    .    .    300
i11  2    .    .    400
s
f0   1                   ; one second of silence
s
;ins strt dur  dBFS freq
i11  0    1    0    200            ; written out
i11  1    1    0    300
i11  2    1    0    400
s
f0   1                   ; one second of silence
s
; ---- toot11b: The + sign
;ins strt dur  dBFS freq
i11  0    1    0    200            ; with +
i .  +    .    .    300
i .  .    .    .    500
s
f0   1                   ; one second of silence
s
;ins strt dur  dBFS freq
i11  0    1    0    200            ; written out
i11  1    1    0    300
i11  2    1    0    500
s
f0   1                   ; one second of silence
s
; ---- toot11c: Carrying empty p-fields
;ins strt dur  dBFS freq
i11  0    1    0    100            ; carried
i11  +    2
i11
s
f0   1                   ; one second of silence
s
;ins strt dur  dBFS freq
i11  0    1    0    100            ; written out
i11  1    2    0    100
i11  3    2    0    100
s
f0   1                   ; one second of silence
s
; ---- toot11d: Ramping
;ins strt dur  dBFS freq
i11  0    1    0    200            ; with ramps
i .  +    .    <    <
i .  .    .    <    400
i .  .    .    <    <
i .  .    4    -20  200
s
f0   1                   ; one second of silence
s
;ins strt dur  dBFS freq
i11  0    1    0    200            ; written out
i11  1    1    -5   300
i11  2    1    -10  400
i11  3    1    -15  300
i11  4    4    -20  200
s
f0   1                   ; one second of silence
s
; ---- toot11e: Tempo
;ins strt dur  dBFS freq
i11  0    .5   0    200            ; durations cut in half
i .  +    .    <    <
i .  .    .    <    400
i .  .    .    <    <
i .  .    2    -20  200
s
f0   1                   ; one second of silence
s
t    0    120                     ; double time via tempo
;ins strt dur  dBFS freq
i11  0    1    0    200
i .  +    .    <    <
i .  .    .    <    400
i .  .    .    <    <
i .  .    4    -20  200
s
f0   1                   ; one second of silence
s
; ---- toot11f: Time-warping
t    0 60   4 400   8 60          ; accelerando, then ritard
;ins strt dur  dBFS freq
i11  0    1    -20  200
i .  +    .    <    500
i .  .    .    0    800
i .  .    .    <    500
i .  .    .    -20  200
i .  .    .    0    1000
i .  .    .    <    600
i .  .    .    -20  200
i .  .    8    0    100
s
f0   1                   ; one second of silence
s
; ---- toot11g: Sections and extra time
;ins strt dur  dBFS freq
i11  0    2    0    100
f0   4                             ; the f0 statement
s                                  ; the section statement
i11  0    1    0    800
i .  +    .    .    400
i .  .    .    .    100
f0   5
s
i11  0    4    0    50
s
f0   1                   ; one second of silence
s
; ---- toot11h: Sort
;ins strt dur  dBFS freq
i11  0    1    -20  100            ; the plucked strings
i .  +    .    <    <
i .  .    .    <    <
i .  .    .    0    800
i .  .    .    <    <
i .  .    .    <    <
i .  .    .    -20  100
i .  .    .    0    1000
i .  .    .    <    <
i .  .    .    <    <
i .  .    .    <    <
i .  .    .    -20  <
i .  .    8    0    50

;ins strt dur  dBFS freq      atk  rel  vibrt vbdpt vibpt waveform
i6   0    2    -4   9.00      .03  .1   6     5     .4    1
i6   2    2    -4   9.02      .03  .1   6     5     .4    2
i6   4    2    -4   9.04      .03  .1   6     5     .4    3
i6   6    4    -4   9.05      .05  .1   6     5     .4    4

e

</CsScore>
</CsoundSynthesizer>
