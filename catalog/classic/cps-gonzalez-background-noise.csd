<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-gonzalez-background-noise.csd: Moody Background Noise
; Alejandro Gonzalez. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; sr = 44100
; kr = 441

; GLOBAL VARIABLES SECTION

garvbL    init      0
garvbR    init      0
gadly     init      0
gadly2    init      0

          turnon    200
          turnon    201
          turnon    202

; BELLS
          instr     1999  ; the end
          event_i   "e", 0, 140
          endin

          instr     102
irandL    random    0, 1
irandR    =         1-irandL
kamp      =         p4
kfreq     =         p5
kc1       =         p6
kc2       =         p7
kvdepth   =         p12
kvrate    =         p13
kenv      linseg    0, p9, .3, p10, .3, p11, 0
abell     fmbell    kamp, kfreq, kc1, kc2, kvdepth, kvrate, 1, 1, 1, 1, 1, p8
aclip     clip      abell, 0, 0dbfs
          outs      (aclip*irandL)*.4, (aclip*irandR)*.4
          vincr     gadly, aclip
          vincr     garvbL, aclip*.3
          vincr     garvbR, aclip*.3
          endin

; BELLS II
          instr     103
irandL    random    0, 1
irandR    =         1-irandL
kamp      =         p4
kfreq     =         p5
kc1       =         p6
kc2       =         p7
kvdepth   =         0.04
kvrate    =         4
kenv      linseg    0, p9, .3, p10, .3, p11, 0
abell     fmbell    kamp, kfreq, kc1, kc2, kvdepth, kvrate, 1, 1, 1, 1, 1, p8
aclip     clip      abell, 0, 0dbfs
          outs      (aclip*irandL)*.4, (aclip*irandR)*.4
          vincr     gadly2, aclip
          vincr     garvbL, aclip*.3
          vincr     garvbR, aclip*.3
          endin

; NOISE
          instr     104
kamp      =         p4
kcutoff   =         500
kenv      linseg    0, p5, 1, p6, 0.5, p7, 0
anoise    noise     kenv, .7
afilt     moogladder anoise, kcutoff, .7
aclip     clip      afilt, 0, 0dbfs
          outs      aclip*.4, aclip*.4
          vincr     garvbL, aclip
          vincr     garvbR, aclip
          endin

; AMBIANCE
          instr     105
; I borrowed this instrument from Sean Costello's 'line'

ifn       =         p6
ilength   =         ftlen(ifn)
isampfreq =         p4 * (sr/ilength)
iamp      =         p5 * 32000
kenv      linseg    0, .05, 1, p3 - .11, 1, .1, 0
asig      oscili    kenv, isampfreq, ifn
kq1       expseg    .01, 40, 1, p3, .01
kq        =         kq1 * 500
kfreq     linseg    0, 40, 2000 * p4, p3 - 2, 300, p3, 0
afilt     reson     asig, kfreq, kq, 1
adelay1   delay     afilt, .6
kfreq2    linseg    3000 * p4, 40, 0, p3 - 2, 2500 * p4, p3, 0
afilt2    reson     asig, kfreq2, kq, 1
adelay2   delay     afilt2, .6
aleft     =         (afilt + adelay2) * 2
aright    =         (afilt2 + adelay1) * 2
aclipL    clip      aleft, 0, 0dbfs
aclipR    clip      aright, 0, 0dbfs
          outs      aclipR*.4, aclipL*.4
          vincr     garvbR, aclipL
          vincr     garvbL, aclipR
          vincr     garvbR, aclipL
          vincr     garvbR, aclipR
          endin

; EFFECTS SECTION

; REVERB
          instr     200
          denorm    garvbL
          denorm    garvbR
arvbL, arvbR reverbsc  garvbL*.8, garvbR*.8, 0.9, 1500, sr
aclipL    clip      arvbL, 0, 0dbfs
aclipR    clip      arvbR, 0, 0dbfs
          outs      aclipL*.4, aclipR*.4
          clear     garvbL
          clear     garvbR
          endin

; DELAY
          instr     201
          denorm    gadly
ares      init
imax      =         10000
idel      =         2000
ares      vdelay    gadly+(ares*.7), idel, imax
          outs      ares*.4, ares*.4
          clear     gadly
          endin

; DELAY II
          instr     202
          denorm    gadly2
ares      init
imax      =         10000
idel      =         600
ares      vdelay    gadly2+(ares*.7), idel, imax
          outs      ares*.4, ares*.4
          clear     gadly2
          endin
</CsInstruments>
<CsScore>
i 1999 0 140  ; stops after 140 seconds
f 1 0 4096 10 1  ; simple sine wave
f 2 0 8192 10 1
f 3 0 0 -1 "backgroundNoise1.wav" 0 4 0
f 5 0 512 20 2  ; Hanning window

; BELLS

i 102 10 10 .2 587 1 3 12 .01 5 5 0.05 6
i 102 20 10 .2 293 1 3 12 .01 5 5 0.05 6
i 102 28 10 .1 587 1 3 12 .01 5 5 0.05 6
i 102 34 10 .3 440 1 3 12 .01 5 5 0.05 6
i 102 39 10 .2 293 1 3 12 .01 5 5 0.05 6
i 102 48 10 .2 329 1 3 12 .01 5 5 0.05 6
i 102 51 10 .2 587 1 3 12 .01 5 5 0.05 6

i 102 60 10 .2 293 1 3 12 .01 5 5 0.05 6
i 102 63 10 .1 880 1 3 12 .01 5 5 0.05 6
i 102 67 10 .1 650 1 3 12 .01 5 5 0.05 6
i 102 70 10 .1 392 1 3 12 .01 5 5 0.05 6

i 102 79 10 .2 587 1 3 12 .01 5 5 0.05 6
i 102 83 10 .1 880 1 3 12 .01 5 5 0.05 6
i 102 87 10 .3 650 1 3 12 .01 5 5 <    <
i 102 90 10 .2 392 1 3 12 .01 5 5 .    .

i 102 102 10 .2 293 1 3 12 .01 5 5 .   .
i 102 107 10 .1 880 1 3 12 .01 5 5 .   .
i 102 111 10 .1 650 1 3 12 .01 5 5 .   .
i 102 115 10 .1 392 1 3 12 .01 5 5 0.4 10

; BELLS II

i 102 61 6  .2 440 1 3 12 .01 5 5
i 102 65 10 .1 392 1 3 12 .01 5 5
i 102 69 10 .1 293 1 3 12 .01 5 5
i 102 70 10 .1 440 1 3 12 .01 5 5

i 102 80 10 .2 587 1 3 12 .01 5 5
i 102 81 10 .1 440 1 3 12 .01 5 5
i 102 85 10 .3 293 1 3 12 .01 5 5
i 102 92 10 .2 392 1 3 12 .01 5 5

i 102 105 10 .2 880 1 3 12 .01 5 5
i 102 109 10 .1 392 1 3 12 .01 5 5
i 102 112 10 .1 293 1 3 12 .01 5 5
i 102 116 10 .1 440 1 3 12 .01 5 5

; NOISE

i 104 0  40 .2 8 27 5
i 104 85 30 .1 6 17 7

; AMBIANCE

i 105 94 40 1 .2 3
</CsScore>
</CsoundSynthesizer>
