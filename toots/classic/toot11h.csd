<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; toot11h.csd - Sort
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

</CsScore>
</CsoundSynthesizer>
