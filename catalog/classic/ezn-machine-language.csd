<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ezn-machine-language.csd: Machine Language
; Hans Mikelson. From The Csound Catalog: The Csound Ezine. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Machine Language
; by Hans Mikelson March 2000

; Machine language
          instr     12

idur      =         p3
iamp      =         p4
ifqc      =         p5
iaph      =         p6*sr  ; Amplitude of the phasor in seconds converted to samples
itab      =         p7
iftab     =         p8
iofst     =         p9*sr
ipanl     =         sqrt(p10)
ipanr     =         sqrt(1-p10)
irez      =         p11
ismth     =         2

ifph      =         sr/iaph

kdclk     linseg    0, .002, 1, idur-.004, 1, .002, 0
kfco      oscil     1, 1/idur, iftab

aphas1    phasor    ifph
aphas2    phasor    ifph, .5

ashft1    table3    ifqc*iaph*aphas1+iofst, itab
ashft2    table3    ifqc*iaph*aphas2+iofst, itab

kdclk1    oscil     1, ifph, 1
kdclk2    oscil     1, ifph, 1, .5

kdclk1    =         (tanh(kdclk1*ismth)+1)*.5
kdclk2    =         (tanh(kdclk2*ismth)+1)*.5

aout      rezzy     ashft1*kdclk1+ashft2*kdclk2, kfco, irez
aout2     butterbp  ashft1*kdclk1+ashft2*kdclk2, kfco*1.333, kfco/irez*5

          outs      (aout+aout2)*iamp*kdclk*ipanl, (aout+aout2)*iamp*kdclk*ipanr

          endin
</CsInstruments>
<CsScore>
; Machine Language
; Coded by Hans Mikelson
f 1 0 65536 9 1 1 270
f 2 0 262144 -1 "machine.wav" 0 0 0
f 4 0 1024 -5 500 512 2000 512 500
f 5 0 1024 -5 200 200 1500 56 200 200 1500 56 200 200 1500 56 200 200 1500 56 200
f 6 0 1024 -5 1500 512 300 512 1500

;    Sta Dur Amp Pitch SampSeg Table FcoTable Offset Pan Q
i 12 0   16  1.5 1     .063    2     4        0.230  0.0 10
i 12 0   16  1.5 1     .062    2     4        0.230  0.0 10
i 12 0   16  .5  .7    .235    2     5        1.023  1.0 5
i 12 0   16  .5  .7    .143    2     5        2.100  1.0 30
i 12 0   16  1   .5    .222    2     4        2.800  0.5 20
i 12 0   16  1   .5    .228    2     4        2.800  0.5 20
i 12 0   16  1   2     .328    2     4        3.220  0.7 40
</CsScore>
</CsoundSynthesizer>
