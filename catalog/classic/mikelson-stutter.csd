<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-stutter.csd: Stutter
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ORCHESTRA

; SAMPLER EFFECTS
          instr     7

idur      =         p3
iamp      =         p4
ifqc      =         p5
irattab   =         p6
iratrat   =         p7
ipantab   =         p8
imixtab   =         p9
ilptab    =         p10
isndin    =         p11

kpan      oscil     1, 1/idur, ipantab                          ; PANNING
kmix      oscil     1, 1/idur, imixtab                          ; FADING
kloop     oscil     1, 1/idur, ilptab                           ; LOOPING
koffset   linseg    0, idur, 1

loop1:
kprate    oscil     1, iratrat/kloop, irattab                   ; PULSE RATE
kamp      linseg    0, .005, 1, i(kloop)-.01, 1, .005, 0
; Amp     Fqc
a1        diskin    "hamlet.aif", 1, i(koffset)
a2        =         a1
aout      =         (a1+a2)/2*kamp
; aout          oscil          10000*kamp, 440, 1

; WHEN THE TIME RUNS OUT REINITIALIZE
          timout    0, i(kloop), cont1
          reinit    loop1
cont1:

          outs      aout*sqrt(kpan)*kmix, aout*sqrt(1-kpan)*kmix ; OUTPUT PAN & FADE

          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1

; PULSE TABLES
f 10 0 1024 7 0 256 0 256 1 256 0 256 0
f 11 0 1024 7 0 256 0 128 0 128 1 128 0 128 0 256 0
f 12 0 1024 7 0 512 1 512 0
; RATE TABLES
f 29 0 1024 -7 .5 1024 .5
; PAN TABLES
f 31 0 1024 7 1 1024 0
; MIX TABLES
f 41 0 1024 5 .01 128 1 768 1 128 .01

f 53 0 1024 -7 .1 1024 .02
;   Sta Dur Amp Pitch RtTab RtRt PanTab MixTab Loop SoundIn
i 7 0   1   1   1     29    1    31     41     53   13
</CsScore>
</CsoundSynthesizer>
