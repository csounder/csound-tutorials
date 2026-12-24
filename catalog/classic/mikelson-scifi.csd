<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-scifi.csd: Science Fiction Effects
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; INDUSTRY
; BY HANS MIKELSON APRIL 1998
; ORCHESTRA

; SCIFI EFFECTS
          instr     6

idur      =         p3
iamp      =         p4
ifqc      =         cpspch(p5)
irattab   =         p6
iratrat   =         p7
ipantab   =         p8
imixtab   =         p9
ilptab    =         p10
imodf     =         p11
imodl     =         p12

kpan      oscil     1, 1/idur, ipantab                          ; PANNING
kmix      oscil     1, 1/idur, imixtab                          ; FADING
kloop     oscil     1, 1/idur, ilptab                           ; LOOPING

loop1:
kprate    oscil     1, iratrat/kloop, irattab                   ; PULSE RATE

; Amp   Fqc          Car   Mod    MAmp    Wave
aout      foscil    iamp, ifqc*kprate, 1, imodf, imodl, 1       ; FM SOURCE

; WHEN THE TIME RUNS OUT REINITIALIZE
          timout    0, i(kloop), cont1
          reinit    loop1
cont1:

          outs      aout*sqrt(kpan)*kmix, aout*sqrt(1-kpan)*kmix ; OUTPUT PAN & FADE

          endin
</CsInstruments>
<CsScore>
; SCORE
f 1 0 8192 10 1  ; SINE

; PULSE TABLES
f 10 0 1024 7 0 256 0 256 1 256 0 256 0
f 11 0 1024 7 0 256 0 128 0 128 1 128 0 128 0 256 0
f 12 0 1024 7 0 512 1 512 0
; RATE TABLES
f 20 0 1024 -5 100 512 1000 512 100
f 21 0 1024 -5 10 1024 1000
f 22 0 1024 -5 100 512 10000 512 30
f 23 0 1024 -5 25 1024 62
f 24 0 1024 -7 500 1024 62
f 25 0 1024 -5 5000 1024 100
f 26 0 1024 -7 50 512 500 512 50
f 27 0 1024 -5 .5 512 2 512 .5
f 28 0 1024 -5 .5 1024 4
f 29 0 1024 -7 .5 250 .5 6 2 250 2 6 1 250 1 6 4 256 .5
f 50 0 1024 -5 1.5 150 .75 106 2 200 2 56 1.75 200 1 56 4 256 .5
; PAN TABLES
f 30 0 1024 7 0 1024 1
f 31 0 1024 7 1 1024 0
f 32 0 1024 7 1 512 0 512 1
f 33 0 1024 -7 .5 1024 .5
; MIX TABLES
f 40 0 1024 5 .01 256 1 512 1 256 .01
f 41 0 1024 7 0 200 1 624 1 200 0
f 42 0 1024 5 1 1024 1

; GENERATE SCI-FI SOUNDS
;   Sta Dur Amp  Pitch RtTab RtRt PanTab MixTab Loop FMFqc FMAmp
i 6 0   4   .244 6.07  50    2    30     41     42   2     6
i 6 5   4   .244 8.00  29    2    31     41     42   2     6
</CsScore>
</CsoundSynthesizer>
