<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-pwm-comparator.csd: Pulse Width from a Comparator
; Unknown author. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
idur      =         p3
iamp      =         p4
ifreq     =         cpspch(p5)
iwave     =         p6
iLFOfreq  =         p7
iLFOdepth =         p8

; Envelope
kenv      madsr     0.02, 0.02, 0.8, 1

; Saw up wave
asaw      oscili    1, ifreq, iwave

; LFO for PWM: æå¤§ã®æ¯ãå¹ã¯-1ã+1
aref      oscili    iLFOdepth, iLFOfreq, 2

; asawã¯-1ã+1ãarefã¯-1ã+1ã®å¤ãåãã®ã§ãasaw - arefã¯-2ã+2ã¨ãã
; å·®ã-0.5ã+0.5ã¨ããããå¤æãã
; asaw>arefããadiff>0, asaw<arefããadiff<0
adiff     =         (asaw - aref)/4

; Comparator: adiffãè² (-0.5ã0)ããã°-1ãæ­£(0ã0.5)ããã°1ãåºå
; ixoff=0.5ï¼adiff+0.5ãindexã¨ãã
asig      tablei    adiff, 3, 1, 0.5

aout      =         asig * iamp * kenv

          outs      aout, aout
          endin
</CsInstruments>
<CsScore>
; Saw up wave
f 1 0 512 7 -1 517 1

; Triangle wave for LFO
f 2 0 512 7 0 128 1 128 0 128 -1 128 0

; Comparator table
f 3 0 512 7 -1 256 -1 0 1 256 1

;   start dur   amp  freq  wave LFOfreq LFOdepth(0:no PMW - 1:full PWM)
i 1 0 0.2 0.3 6.00 1 0.2 0.9
i 1 + 0.2 0.3 6.04 1 0.2 0.9
i 1 + 0.2 0.3 6.07 1 0.2 0.9
i 1 + 2   0.3 7.00 1 0.2 0.9
</CsScore>
</CsoundSynthesizer>
