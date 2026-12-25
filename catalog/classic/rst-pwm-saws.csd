<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-pwm-saws.csd: Pulse Width from Two Sawtooths
; Unknown author. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
idur      =         p3
iamp      =         p4
ifreq     =         cpspch(p5)
itable    =         p6
iLFOfreq  =         p7
iLFOdepth =         p8

; Envelope
kenv      madsr     0.02, 0.02, 0.8, 1

; LFO for PWM
klfo      oscili    iLFOdepth, iLFOfreq, 2  ; Triangle wave
klfo      =         klfo/2.5 + 0.5          ; 0.1 - 0.9 0ã¯åºåã0ã¨ããã®ã§é¿ãã

asig1     oscili    1, ifreq, itable
asig2     oscili    1, ifreq + klfo, itable
asig3     =         asig1 - asig2

aout      =         (asig3/2) * iamp * kenv

; å¿è¦ã«å¿ãDC offsetãé¤å»
; aout dcblock2 aout

          outs      aout, aout
          endin
</CsInstruments>
<CsScore>
; saw wave
f 1 0 512 7 -1 512 1

; Triangle wave for LFO
f 2 0 512 7 0 128 1 128 0 128 -1 128 0

;   start dur   amp  freq  fnum LFOfreq LFOdepth(0:no PMW - 1:full PWM)
i 1 0 0.2 0.3 6.00 1 0.2 0.9
i 1 + 0.2 0.3 6.04 1 0.2 0.9
i 1 + 0.2 0.3 6.07 1 0.2 0.9
i 1 + 2   0.3 7.00 1 0.2 0.9
; LFOdepth : 0(no PMW) - 1(full PWM)
</CsScore>
</CsoundSynthesizer>
