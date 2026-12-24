<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-fm-chorusing.csd: Three FM Voices, Almost in Tune
; Shengzheng Zhang. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gareverb  init      0

          instr     1
kcps      =         cpspch (p5)
k1        expon     2, p3, 10
k2        linen     0.2, 0.5, p3, 1                         ; controls fm rate
k3        linen     1, 0.5, p3, 1

a1        foscil    p4*k3, kcps*(k2+0.8), 1, 2, k1, 1       ; fm signal
a2        foscil    p4*k3, kcps*1.02*(k2+0.8), 1, 2, k1, 1  ; fm signal for chorusing
a3        foscil    p4*k3, kcps*(k2+0.8)/1.02, 1, 2, k1, 1  ; fm signal for chorusing
amix      =         (a1+a2+a3)/3

          vincr     gareverb, amix/3
          outs      amix, amix

          endin

          instr     99                                      ; global reverb
aL, aR    reverbsc  gareverb, gareverb, 0.9, 12000, sr, 0.5, 1

alow, ahigh, abandl svfilter  aL, 4000, 2                   ; bandpass filter for reverb
alow, ahigh, abandr svfilter  aR, 4000, 2

          outs      abandl, abandr

          clear     gareverb
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062  ; sawtooth

i 1  0 10 .824 5.05
i 99 0 60
</CsScore>
</CsoundSynthesizer>
