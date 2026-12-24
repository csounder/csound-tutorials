<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-bp-fof.csd: Bohlen-Pierce: Voice
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga1       init      0
ga2       init      0

; Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gipierce  ftgen     2, 0, 32, -2, 13, 3, 261.625565, 60, 1/1, 4825/4434, 5794/4893, 8989/6976, 11146/7949, 3691/2419, \
                      16310/9823, 1646/911, 7257/3691, 8680/4057, 19573/8407, 21451/8467, 25504/9251, 3/1

          maxalloc  1, 6

          turnon    20
          instr     1999      ; the end
          event_i   "e", 0, 11
          endin

          instr     1
kvol      =         0.737795  ; controller 7, .1 to 1
kvol      port      kvol, .1

kflt      =         3         ; controller 9, 1 to 5
kflt      port      kflt, .06

kpan      =         0.496063  ; controller 10, 1 to 0
kpan      port      kpan, .1

ifrq      cpstuni   p4, gipierce
iamp      =         2000*p5/127

ivibr     =         4         ; Vibrato rate
ivibd     =         10        ; Vibrato depth
irate     =         .5        ; Random vowel rate
idet      =         .5        ; Detune
ileng     =         10

kgate     madsr     .02, .2, .9, .2

iseed     =         rnd(1)
k1        randi     .5, irate, iseed
k1        =         k1 + .5
k2        linseg    0, 10, ivibd, 10, ivibd, 10, ivibd*.3
k3        oscil     k2, ivibr, 1
k1f       table     k1, 11, 1
k2f       table     k1, 12, 1
k3f       table     k1, 13, 1
k4f       table     k1, 14, 1
k5f       table     k1, 15, 1
k1b       table     k1, 21, 1
k2b       table     k1, 22, 1
k3b       table     k1, 23, 1
k4b       table     k1, 24, 1
k5b       table     k1, 25, 1

kpitch    =         ifrq + k3 + idet

a1        fof       1.0, kpitch, k1f, 0, k1b, .003, .02, .007, 1000, 1, 32, ileng
a2        fof       0.7, kpitch, k2f, 0, k2b, .003, .02, .007, 1000, 1, 32, ileng
a3        fof       0.5, kpitch, k3f, 0, k3b, .003, .02, .007, 1000, 1, 32, ileng
a4        fof       0.4, kpitch, k4f, 0, k4b, .003, .02, .007, 1000, 1, 32, ileng
a5        fof       0.3, kpitch, k5f, 0, k5b, .003, .02, .007, 1000, 1, 32, ileng
amix      =         a1 + a2 + a3 + a4 + a5
asig      dcblock   amix
asig      =         asig * kvol * kgate * iamp
asig      clip      asig, 1, 20000

aL        =         asig*sqrt(kpan)
aR        =         asig*sqrt(1-kpan)
ga1       =         ga1 + aL*.53
ga2       =         ga2 + aR*.53
          outs      aL/32768, aR/32768
          endin

          instr     20
          denorm    ga1, ga2
aLin      buthp     ga1, 111
aRin      buthp     ga2, 111
aL, aR    reverbsc  aLin, aRin, 0.850, 12000, sr, 0.5, 1
aL        clip      aL, 1, 30000
aR        clip      aR, 1, 30000
          outs      aL/32768, aR/32768
ga1       =         0
ga2       =         0
          endin
</CsInstruments>
<CsScore>
i 1999 0 11  ; stops after 11 seconds
f 1 0 4096 10 1  ; Sine
f 32 0 1024 19 .5 .5 270 .5  ; Rising sigmoid
f 11 0 1024 -7 600 256 400 256 250 256 400 256 350
f 12 0 1024 -7 1040 256 1620 256 1750 256 750 256 600
f 13 0 1024 -7 2250 256 2400 256 2600 256 2400 256 2400
f 14 0 1024 -7 2450 256 2800 256 3050 256 2600 256 2675
f 15 0 1024 -7 2750 256 3100 256 3340 256 2900 256 2950
f 21 0 1024 -7 60 256 40 256 60 256 40 256 40
f 22 0 1024 -7 70 256 80 256 90 256 80 256 80
f 23 0 1024 -7 110 256 100 256 100 256 100 256 100
f 24 0 1024 -7 120 256 120 256 120 256 120 256 120
f 25 0 1024 -7 130 256 120 256 120 256 120 256 120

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
</CsScore>
</CsoundSynthesizer>
