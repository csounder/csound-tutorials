<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-small-sampler.csd: Simple Samplers
; Hans Mikelson. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Simple Sampler Instruments
; Coded by Hans Mikelson February 2000

; Simple Sample Input
          instr     1

idur      =         p3            ; Duration
iamp      =         p4            ; Amplitude
ipanl     =         sqrt(p5)      ; Pan left
ipanr     =         sqrt(1-p5)    ; Pan right
iskip     =         p6            ; Skip time
isamp     =         p7            ; Sample

; Declick envelope
kamp      linseg    0, .002, iamp, idur-.004, iamp, .002, 0

asig      soundin   isamp, iskip  ; Sound input

; Declick, amplify, pan and output
          outs      (asig*kamp*ipanl)*.73, (asig*kamp*ipanr)*.73

          endin

; Simple Sample Input
          instr     2

idur      =         p3            ; Duration
iamp      =         p4            ; Amplitude
ipanl     =         sqrt(p5)      ; Pan left
ipanr     =         sqrt(1-p5)    ; Pan right
iskip     =         p6            ; Skip time
isamp     =         p7            ; Sample
irate     =         p8            ; Rate
iratab    =         p9            ; Rate table

; Declick envelope
kamp      linseg    0, .002, iamp, idur-.004, iamp, .002, 0
krate     oscil     irate, 1/idur, iratab

asig      diskin    isamp, krate, iskip, 1 ; Sound input

; Declick, amplify, pan and output
          outs      (asig*kamp*ipanl)*.73, (asig*kamp*ipanr)*.73

          endin

; Sample Input
          instr     3

idur      =         p3            ; Duration
iamp      =         p4            ; Amplitude
ipanl     =         sqrt(p5)      ; Pan left
ipanr     =         sqrt(1-p5)    ; Pan right
iskip     =         p6            ; Skip time
isamp     =         p7            ; Sample
irate     =         p8            ; Rate
ifm       =         p9            ; FM amount
ifmrt     =         p10           ; FM frequency

; Declick envelope
kamp      linseg    0, .002, iamp, idur-.004, iamp, .002, 0
kfm       oscil     ifm, ifmrt, 1
krate     =         kfm +irate

asig      diskin    isamp, krate, iskip, 1 ; Sound input

; Declick, amplify, pan and output
          outs      (asig*kamp*ipanl)*.73, (asig*kamp*ipanr)*.73

          endin
</CsInstruments>
<CsScore>
f 1 0 65536 10 1

f 10 0 1024 -7 1 1024 1

f 11 0 1024 -7 1 224 1 100 0 50 .01 100 -1 200 -1 25 1 275 1.2 50 .01

f 12 0 1024 -7 .5 1024 1.5

;    Sta  Dur  Amp  Pan  Skip  Sample

i 1 0 2.0 1 .5 0 "sa_Piano.aif"

s

; Sample effects

;    Sta  Dur  Amp  Pan  Skip  Sample

i 1 0 .2 1 .5 0 "sa_Piano.aif"

i 1 + . . 1 . "sa_Piano.aif"

i 1 . . . 0 . "sa_Piano.aif"

i 1 . . . 1 . "sa_Piano.aif"

i 1 . 2.0 . .5 . "sa_Piano.aif"

i 1 . .1 1 .5 .8 "sa_Piano.aif"

i 1 . . . 1 . "sa_Piano.aif"

i 1 . . . 0 . "sa_Piano.aif"

i 1 . . . 1 . "sa_Piano.aif"

i 1 . 1.2 . .5 . "sa_Piano.aif"

s

; Simulated echo

;    Sta  Dur  Amp  Pan  Skip  Sample

i 1 0 .4 1 .5 .56 "sa_Piano.aif"

i 1 + . .7 1 . "sa_Piano.aif"

i 1 . . .5 0 . "sa_Piano.aif"

i 1 . . .4 1 . "sa_Piano.aif"

i 1 . . .3 0 . "sa_Piano.aif"

i 1 . . .2 1 . "sa_Piano.aif"

i 1 . . .1 0 . "sa_Piano.aif"

s

; Simulated stereo

;    Sta  Dur  Amp  Pan  Skip  Sample

i 1 0 2.5 1 1 .13 "sa_Piano.aif"

i 1 .01 . 1 0 . "sa_Piano.aif"

s

; Samples using Diskin

; Stereo detune

;    Sta  Dur  Amp  Pan  Skip  Sample       Rate  RtTable

i 2 0 2.0 1 1 0 "sa_Piano.aif" 0.99 10

i 2 0 2.0 1 0 0 "sa_Piano.aif" 1.01 10

s

; Pitch change

;    Sta  Dur   Amp  Pan  Skip  Sample       Rate  RtTable

i 2 0 3.09 1 .5 0 "sa_Piano.aif" 1.5 10

i 2 + 3.4 1 .5 .2 "sa_Piano.aif" .75 10

s

; Sample warping

;    Sta  Dur   Amp  Pan  Skip  Sample       Rate  RtTable

i 2 .5 10 1.5 .5 0 "sa_Piano.aif" 1 11

s

; Frequency modulation

;    Sta  Dur   Amp  Pan  Skip  Sample       Rate  FMAmt  FMFqc

i 3 0 2.35 1 1 .13 "sa_Piano.aif" 1 .4 410

i 3 0 2.35 1 0 .13 "sa_Piano.aif" 1 .4 390

s

; Chorus

;    Sta  Dur   Amp  Pan  Skip  Sample       Rate  FMAmt  FMFqc

i 3 0 2.35 .7 1 .13 "sa_Piano.aif" 1 .03 4

i 3 0 2.35 .7 0 .13 "sa_Piano.aif" 1 .03 4

i 3 0 2.35 .7 .5 .13 "sa_Piano.aif" 1 0 1
</CsScore>
</CsoundSynthesizer>
