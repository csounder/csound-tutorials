<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; c4x-bohlen-pierce-resonators.csd: Drums on a Bohlen-Pierce Scale
; Christopher Saunders. From The Csound Catalog: Csound for Live: More Devices. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;Create a table of MIDI pitch numbers
; ;Those MIDI pitches become the center fequency of bandpass filters

gipitchtable ftgen     1, 0, 8, -2, 60, 65, 70, 72, 74, 76, 79, 85
gibol     ftgen     223434, 0, 32, -2, 13, 3, 261.625565, 60, 1/1, 27/25, 25/21, 9/7, 7/5, 75/49, 5/3, 9/5, 49/25, 15/7, 7/3, 63/25, 25/9, 3/1
gkrig     init      1

          instr     10
gkxfade   init      1                        ; Mix, 0 to 1

gkbw1     init      3
gkbw2     init      3
gkbw3     init      4
gkbw4     init      4
gkbw5     init      5
gkbw6     init      5
gkbw7     init      6
gkbw8     init      8

gkport    init      0.05                     ; Glide, 0 to 0.5

          endin

          instr     1
ain1      diskin2   "drumsMlp.wav", 1, 0, 1  ; the sound that goes in
ain2      diskin2   "drumsMlp.wav", 1, 0, 1  ; the sound that goes in
; Left Channel
kcf1      table     1, gipitchtable
kbol1     cpstun    gkrig, kcf1, gibol
kcf1      portk     kbol1, gkport
al1       reson     ain1, kcf1, gkbw1
kcf2      table     2, gipitchtable
kbol2     cpstun    gkrig, kcf2, gibol
kcf2      portk     kbol2, gkport
al2       reson     ain1, kcf2, gkbw2
kcf3      table     3, gipitchtable
kbol3     cpstun    gkrig, kcf3, gibol
kcf3      portk     kbol3, gkport
al3       reson     ain1, kcf3, gkbw3
kcf4      table     4, gipitchtable
kbol4     cpstun    gkrig, kcf4, gibol
kcf4      portk     kbol4, gkport
al4       reson     ain1, kcf4, gkbw4
kcf5      table     5, gipitchtable
kbol5     cpstun    gkrig, kcf5, gibol
kcf5      portk     kbol5, gkport
al5       reson     ain1, kcf5, gkbw5
kcf6      table     6, gipitchtable
kbol6     cpstun    gkrig, kcf6, gibol
kcf6      portk     kbol6, gkport
al6       reson     ain1, kcf6, gkbw6
kcf7      table     7, gipitchtable
kbol7     cpstun    gkrig, kcf7, gibol
kcf7      portk     kbol7, gkport
al7       reson     ain1, kcf7, gkbw7
kcf8      table     8, gipitchtable
kbol8     cpstun    gkrig, kcf8, gibol
kcf8      portk     kbol8, gkport
al8       reson     ain1, kcf8, gkbw8

aoutl     =         al1+al2+al3+al4+al5+al6+al7+al8
al        balance   aoutl, ain1

; Right Channel

kcf1      table     1, gipitchtable
kbol1     cpstun    gkrig, kcf1, gibol
kcf1      portk     kbol1, gkport
ar1       reson     ain2, kcf1, gkbw1
kcf2      table     2, gipitchtable
kbol2     cpstun    gkrig, kcf2, gibol
kcf2      portk     kbol2, gkport
ar2       reson     ain2, kcf2, gkbw2
kcf3      table     3, gipitchtable
kbol3     cpstun    gkrig, kcf3, gibol
kcf3      portk     kbol3, gkport
ar3       reson     ain2, kcf3, gkbw3
kcf4      table     4, gipitchtable
kbol4     cpstun    gkrig, kcf4, gibol
kcf4      portk     kbol4, gkport
ar4       reson     ain2, kcf4, gkbw4
kcf5      table     5, gipitchtable
kbol5     cpstun    gkrig, kcf5, gibol
kcf5      portk     kbol5, gkport
ar5       reson     ain2, kcf5, gkbw5
kcf6      table     6, gipitchtable
kbol6     cpstun    gkrig, kcf6, gibol
kcf6      portk     kbol6, gkport
ar6       reson     ain2, kcf6, gkbw6
kcf7      table     7, gipitchtable
kbol7     cpstun    gkrig, kcf7, gibol
kcf7      portk     kbol7, gkport
ar7       reson     ain2, kcf7, gkbw7
kcf8      table     8, gipitchtable
kbol8     cpstun    gkrig, kcf8, gibol
kcf8      portk     kbol8, gkport
ar8       reson     ain2, kcf8, gkbw8

aoutr     =         ar1+ar2+ar3+ar4+ar5+ar6+ar7+ar8
ar        balance   aoutr, ain2

aoutleft  =         al*sin(gkxfade*1.5707963) + ain1*cos(gkxfade*1.5707963)
aoutright =         ar*sin(gkxfade*1.5707963) + ain2*cos(gkxfade*1.5707963)

          outs      aoutleft*.8, aoutright*.8
          endin
</CsInstruments>
<CsScore>
f 2 0 8192 10 1
i 10 0 12
i 1  0 12
e
</CsScore>
</CsoundSynthesizer>
