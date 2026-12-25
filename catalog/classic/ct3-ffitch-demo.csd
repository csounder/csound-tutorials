<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-ffitch-demo.csd: A Demo Set of Instruments
; John ffitch. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga1       init      0
ga2       init      0

ginsr     =         44100
gisize32  =         ginsr/32768

          instr     1
inote     =         cpsmidinn(p4)
kinote    =         cpsmidinn(p4)
iveloc    =         1*p5/127
kgate     linenr    iveloc/2, 0, .8, .01

kpan      oscil     .5, .2, 3
kpan      =         kpan + .5

kinote    =         kinote/2

kva       line      0, 3, .02
kv        oscil     kinote*kva, 5, 3

k11       oscil     20000, .2, 9
k1        oscil     10000, 2, 7

k2        oscil     200, 1.5, 7
k3        oscil     200, 1.3, 7
k4        oscil     200, 1.8, 7

a3        oscil     k2, kinote*13, 3
a4        oscil     k3, kinote*9, 3
a5        oscil     k4, kinote*4, 3

a2        oscil     k1, kinote*6 + a3 + a4 + a5 + kv, 3
a1        oscil     k11, kinote + kv, 3
a3        pluck     25000, 2*kinote, inote, 0, 1
a2        =         a1 + a2 + a3

ga1       =         ga1 + a2 * kgate * kpan
ga2       =         ga1 + a2 * kgate * (1-kpan)
          endin

          instr     2
knote     =         cpsmidinn(p4)
iveloc    =         1*p5/127
kgate     linenr    iveloc/2, 0, .1, .01

k1        expon     40000, .3, 0.1
k2        linseg    200, .1, 900*iveloc, .1, 300

a2        oscil     1000, knote*.5, 3
a1        oscil     k1, knote + a2, 3

ab        =         a1/5
a1        butterlp  a1/5, k2
a2        butterbp  ab, k2, 10

a1        =         a1 + a2
ga1       =         ga1 + a1              ; AUX OUT L
ga2       =         ga2 + a1              ; AUX OUT R
          endin

          instr     3
knote     =         cpsmidinn(p4)
iveloc    =         1*p5/127
kgate     linenr    iveloc/2, 0, 1, .01

kpan      oscil     .5, .2, 3
kpan      =         kpan + .5

kva       line      0, 3, .02
kv        oscil     knote*kva, 4, 3

kf        linseg    220, 1.5, 1200, .5, 880, 5, 440

k1        linseg    0, .5, 15000, 5, 8000
k2        line      0, .5, 700

a5        oscil     k2, knote, 3
a6        oscil     k2, knote*1.499, 3

a1        oscil     k1, knote*2.001 + a5 + kv, 3
a2        oscil     k1, knote*1.502 + a6 + kv, 3
a2        butterlp  a2 + a1, kf

ga1       =         ga1 + a2 * kgate * kpan
ga2       =         ga1 + a2 * kgate * (1-kpan)
          endin

          instr     13
iknote    =         cpsmidinn(p4)
knote     =         cpsmidinn(p4)
iveloc    =         1*p5/127
kgate     linenr    iveloc, 0, 1, .01
kfgate    linenr    iveloc, 0, 1, .01

; idet gauss .05*iknote

kpan      oscil     .5, .1, 3
kpan      =         kpan + .5

kva       line      0, 3, .02
kv        oscil     knote*kva, 2, 3

kf        linseg    0, 10, 1000

a6        oscil     2000, knote*2, 3
a5        oscil     200, knote*6, 3
a4        oscil     2000, knote*5 + a5, 3
a3        oscil     200, knote*2, 3
a2        oscil     2000, knote*3 + a3, 3

a1        oscil     20000, knote + a2 + a4 + a6 + kv, 3

a2        =         a1
a1        butterlp  a1, kf
a2        butterbp  a2, kf, 50

a1        =         a1 + a2*4
; outs a1 * kgate, a1 * kgate
ga1       =         ga1 + a1 * kgate
ga2       =         ga2 + a1 * kgate
          endin

          instr     4
knote     =         cpsmidinn(p4)
iveloc    =         1*p5/127
kgate     linenr    iveloc, 0, 1, .01

k1        line      1000, .5, 0

a3        oscil     k1, knote * 24, 3
a2        oscil     k1*2, knote * 7.49 + a3, 3
a1        oscil     k1*5, knote + a2, 3

; outs a1 * kgate, a1 * kgate
ga1       =         ga1 + a1 * kgate
ga2       =         ga2 + a1 * kgate
          endin

          instr     17
ivl       =         p5                    ; GET VELOCITY

ipn       gauss     .5                    ; GAUSSIAN PANNING!
ipn       =         ipn + .5              ; CENTER IT!

imod      =         0
irel      =         .2
inn       =         p4                    ; FIND WHICH DRUM

          if inn == 44 igoto pbd
          if inn == 45 igoto tbd
          if inn == 46 igoto psd
          if inn == 52 igoto lsd
          if inn == 57 igoto hhc
          if inn == 59 igoto hho
          if inn == 61 igoto lcr
          if inn == 62 igoto rdb
          if inn == 66 igoto hcr
          if inn == 76 igoto hst
          if inn == 74 igoto mst
          if inn == 72 igoto lst
          if inn == 56 igoto shk
          if inn == 86 igoto lbk
          if inn == 88 igoto hbk
          if inn == 43 igoto htm
          if inn == 42 igoto mtm
          if inn == 41 igoto ltm
          if inn == 40 igoto ftm
          if inn == 92 igoto hmr

          igoto oops

pbd:
ift       =         1010
irel      =         .5
          igoto kstuff
tbd:
ift       =         101
          igoto kstuff
psd:
ift       =         1011
irel      =         .4
          igoto kstuff
lsd:
ift       =         102
          igoto kstuff
hhc:
ift       =         103
          igoto kstuff
hho:
ift       =         104
          igoto kstuff
lcr:
ift       =         105
irel      =         .4
          igoto kstuff
hcr:
ift       =         105
imod      =         .4
irel      =         .5
          igoto kstuff
hst:
ift       =         106
imod      =         0
          igoto kstuff
mst:
ift       =         106
imod      =         -.2
          igoto kstuff
lst:
ift       =         106
imod      =         -.4
          igoto kstuff
shk:
ift       =         107
          igoto kstuff
hbk:
ift       =         108
          igoto kstuff
lbk:
ift       =         108
imod      =         -.4
          igoto kstuff
htm:
ift       =         109
          igoto kstuff
mtm:
ift       =         109
imod      =         -.2
          igoto kstuff
ltm:
ift       =         109
imod      =         -.4
          igoto kstuff
ftm:
ift       =         109
imod      =         -.6
          igoto kstuff
rdb:
ift       =         1013
irel      =         .5
          igoto kstuff
hmr:
ift       =         1012
          igoto kstuff
oops:                                     ; DUMMY FTABLE FOR WRONG NOTE
ift       =         2876

kstuff:

kgt       linenr    200 * ivl, 0, irel, .01 ; gate

a1        oscilx    20000, gisize32 + imod, ift, 1

ga1       =         ga1 + a1 * ipn        ; Aux out L
ga2       =         ga2 + a1 * (1 - ipn)  ; Aux out R

          endin

          instr     16
iveloc    =         1*p5/127
kgate     linenr    iveloc, 0, 1, .1

ipn       gauss     .5                    ; GAUSSIAN PANNING!
ipn       =         ipn + .5              ; CENTER IT!

imod      =         0
irel      =         .2
inn       =         p4                    ; FIND WHICH DRUM

          if inn == 44 kgoto pbd
          if inn == 45 kgoto tbd
          if inn == 46 kgoto psd
          if inn == 52 kgoto lsd
          if inn == 57 kgoto hhc
          if inn == 59 kgoto hho

aout      =         0
          kgoto out

pbd:
knos      line      1, .01, 0
kamp      expon     10000, .7, .0001
a1        oscil     kamp/2, 100, 3
a2        oscil     kamp, 50, 3
a3        rand      5000
aout      =         (a1+a2+knos*a3) * 5 * kgate
          kgoto out

tbd:
knos      line      1.2, .02, 0
kamp      expon     10000, .5, .0001
a1        oscil     kamp/2, 100, 3
a2        oscil     kamp, 50, 3
a3        rand      5000
aout      =         (a1+a2+knos*a3) * 3 * kgate
aout      butterlp  aout, 500
          kgoto out

psd:
kamp      line      1, .3, 0
ans       rand      10000
a1        oscil     2000*kamp, 180, 3
a2        oscil     2000*kamp, 200, 3
afn1      reson     ans, 500, 100
afn2      reson     ans, 1000, 200
afn3      reson     ans, 1500, 400

anss      =         kamp*(afn1 + afn2 + afn3 + 10*ans)
aout      =         (anss + a2 + a1)/10 * kgate
          kgoto out

lsd:
kamp      line      1, .2, 0
ans       rand      10000
a1        oscil     2000*kamp, 180, 3
a2        oscil     2000*kamp, 200, 3
afn1      reson     ans, 500, 1000
afn2      reson     ans, 1000, 200
afn3      reson     ans, 1500, 400

anss      =         kamp*(afn1 + afn2 + afn3 + 10*ans)
aout      =         (anss + a2 + a1)/20 * kgate
aout      butterlp  aout, 4000
          kgoto out

hhc:
kamp      expon     1, .3, .0001
ans       rand      10000
afn1      reson     ans, 2500, 100
afn2      reson     ans, 3000, 200
afn3      reson     ans, 4000, 400

aout      butterhp  kamp*(afn1 + afn2 + afn3)/8 * kgate, 4000
          kgoto out

hho:
kamp      expon     1, .3, .01
ans       rand      10000
afn1      reson     ans, 2500, 100
afn2      reson     ans, 3000, 200
afn3      reson     ans, 4000, 400

aout      butterhp  kamp*(afn1 + afn2 + afn3)/8 * kgate, 4000
          kgoto out

out:
; outs aout*.5,  aout*.5
ga1       =         ga1 + aout*.5
ga2       =         ga2 + aout*.5
          endin

          instr     129
ab        =         ga1 + ga2
a1        reverb2   ab, 1.1, .2

          outs      ((ga1 + a1/7))/48188, ((ga2 + a1/7))/48188
; outs ga1, ga2
ga1       =         0
ga2       =         0
          endin
</CsInstruments>
<CsScore>
f 3 0 1024 10 1
; f5 0 1024 1 "wave5" .02 4 1
; f6 0 1024 1 "wave12" .02 4 1
f 7 0 1024 8 0.001 300 .2 212 1 212 .2 300 0.001
f 9 0 1024 8 1 512 .6 512 1

; f101  0 32768 1 "SY Tight BD"  0 4 1
; f103  0 32768 1 "SY HHclosed"  0 4 1
; f104  0 32768 1 "SY HH open"  0 4 1
; f108  0 32768 1 "SY Block"   0 4 1

i 129 0 30
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 17.6 0.66 48 100
i 3 18.2 0.66 55 80
i 3 18.8 0.66 60 90
i 3 19.4 0.66 63 85
i 3 20   0.66 67 95
i 3 20.6 0.66 72 110
i 3 21.2 0.66 70 90
i 3 21.8 1.32 67 80
i 3 23   3    48 85
i 3 23   3    60 85
i 3 23   3    63 85
i 3 23   3    67 85

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 13 26.4 0.66 48 100
i 13 27   0.66 55 80
i 13 27.6 0.66 60 90
i 13 28.2 0.66 63 85
i 13 28.8 0.66 67 95
i 13 29.4 0.66 72 110
i 13 30   0.66 70 90
i 13 30.6 1.32 67 80
i 13 31.8 3    48 85
i 13 31.8 3    60 85
i 13 31.8 3    63 85
i 13 31.8 3    67 85
</CsScore>
</CsoundSynthesizer>
