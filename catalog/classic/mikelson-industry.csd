<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-industry.csd: Industry
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Industry
; by Hans Mikelson April 1998
; ORCHESTRA

; INDUSTRIAL LOOPS
          instr     2

idur      =         p3
iamp      =         p4*2
ifqc      =         cpspch(p5)
iplstab   =         p6
irattab   =         p7
iratrat   =         p8
ipantab   =         p9
imixtab   =         p10
iloop     =         p11
adel      init      0

kprate    oscil     1, iratrat, irattab                         ; PULSE RATE
kamp      oscil     iamp, kprate, iplstab                       ; AMPLITUDE PULSE
kloop     linseg    0, .005, 1, iloop-.01, 1, .005, 0, p3-iloop-.01, 0 ; GATE IN DELAY LOOP
kpan      oscil     1, 1/idur, ipantab                          ; PANNING
kmix      oscil     1, 1/idur, imixtab                          ; FADING

asig      rand      kamp                                        ; NOISE SOURCE
aflt      butterbp  asig, ifqc, ifqc/4                          ; BAND FILTER
abal      balance   aflt, asig                                  ; BRING LEVEL BACK UP

aout      =         abal*kloop+adel                             ; GATE IN WITH FEEDBACK
adel      delay     aout, iloop                                 ; DELAY

          outs      aout*sqrt(kpan)*kmix, aout*sqrt(1-kpan)*kmix ; OUTPUT PAN & FADE

          endin

; SCIFI LOOPS
          instr     3

idur      =         p3
iamp      =         p4
ifqc      =         cpspch(p5)
irattab   =         p6
iratrat   =         p7
ipantab   =         p8
imixtab   =         p9
iloop     =         p10
imodf     =         p11
imodl     =         p12
adel      init      0

krate     oscil     1, iratrat, irattab                         ; PULSE RATE
kloop     linseg    0, .005, 1, iloop-.01, 1, .005, 0, p3-iloop-.01, 0 ; GATE IN DELAY LOOP
kpan      oscil     1, 1/idur, ipantab                          ; PANNING
kmix      oscil     1, 1/idur, imixtab                          ; FADING

; AMP   FQC      CAR   MOD    MAMP    WAVE
abal      foscil    iamp, ifqc*krate, 1, imodf, imodl, 1        ; FM SOURCE

aout      =         abal*kloop+adel                             ; GATE IN WITH FEEDBACK
adel      delay     aout, iloop                                 ; DELAY

          outs      aout*sqrt(kpan)*kmix, aout*sqrt(1-kpan)*kmix ; OUTPUT PAN & FADE

          endin
</CsInstruments>
<CsScore>
; SCORE
f 1 0 8192 10 1  ; Sine

; Pulse Tables
f 10 0 1024 7 0 256 0 256 1 256 0 256 0
f 11 0 1024 7 0 256 0 128 0 128 1 128 0 128 0 256 0
f 12 0 1024 7 0 512 1 512 0
; Rate Tables
f 20 0 1024 -5 100 512 1000 512 100
f 21 0 1024 -5 10 1024 1000
f 22 0 1024 -5 100 512 10000 512 30
f 23 0 1024 -5 25 1024 62
f 24 0 1024 -7 500 1024 62
f 25 0 1024 -5 5000 1024 1000
f 26 0 1024 -7 50 512 500 512 50
f 27 0 1024 -5 .5 512 2 512 .5
f 28 0 1024 -5 .5 1024 4
f 29 0 1024 -7 .5 250 .5 6 2 250 2 6 1 250 1 6 4 256 .5
; Pan Tables
f 30 0 1024 7 0 1024 1
f 31 0 1024 7 1 1024 0
f 32 0 1024 7 1 512 0 512 1
f 33 0 1024 -7 .5 1024 .5
; Mix Tables
f 40 0 1024 5 .01 256 1 512 1 256 .01
f 41 0 1024 5 .01 128 1 768 1 128 .01
f 42 0 1024 5 1 1024 1

; Generate Industrial Loops
;   Sta  Dur Amp  Pitch PulsTab RtTab RtRt PanTab MixTab Loop
i 2 0    8   .156 9.00  11      22    1    31     41     .2
i 2 3    10  .208 7.00  10      22    1    32     41     .3
i 2 7    12  .104 9.00  11      23    10   30     40     .2
i 2 9    12  .208 8.00  11      24    10   32     41     .05
i 2 11   10  .182 7.00  11      25    4    31     40     .5
i 2 12   19  .389 7.02  11      25    10   32     41     .2
i 2 17   2   .415 8.00  11      26    10   33     42     .01
i 2 19.5 2   .415 8.00  11      26    10   33     42     .01
i 2 17   10  .285 8.05  11      26    10   31     41     .08

; Generate Sci-Fi Sounds
;   Sta Dur Amp  Pitch RtTab RtRt PanTab MixTab Loop FMFqc FMAmp
i 3 1   4   .259 8.00  27    1    31     41     .1   2     3
i 3 5   2   .259 7.00  28    4    33     41     .2   2     3
i 3 14  6   .259 8.05  27    1    31     40     .05  2.53  4
i 3 25  4   .259 9.00  29    2    32     41     .3   4.21  2
i 3 8   5   .259 8.00  29    3    30     41     .45  .5    3
</CsScore>
</CsoundSynthesizer>
