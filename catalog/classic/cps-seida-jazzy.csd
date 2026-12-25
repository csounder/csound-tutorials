<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-seida-jazzy.csd: Jazzy
; Satoshi Seida. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr        =         44100
; kr        =         441
; ksmps     =         100

garvbL    init      0
garvbR    init      0

; Instrument 1: Oscili synth pad with flanger and sound spreader

          instr     1

idur      =         p3
iamp      =         p4-.168
ifrq      =         cpspch(p5)
ifun      =         p6
iatk      =         p7
irel      =         p8
iatkfun   =         p9
idlt      =         p10/1000

kenv      envlpx    iamp, iatk, idur, irel, iatkfun, .5, .01

; Flanger Module

aOscillator1out oscili    1, ifrq*0.995, ifun
aOscillator2out oscili    1, ifrq*1.005, ifun

; Sound Spreader Module

aFlangerOut sum       (aOscillator1out+aOscillator2out)*kenv
aFlangerOutDelayed delay     aFlangerOut, idlt

; Dry Output

          outs      aFlangerOut, aFlangerOutDelayed

; Global Reverb Send

garvbL    =         garvbL+(aFlangerOut*0.18)
garvbR    =         garvbR+(aFlangerOutDelayed*0.18)

          endin

; Instrument 100: Global Stereo Reverb

          instr     100

idur      =         p3
arvbL     nreverb   garvbL, 1, 0.98
arvbR     nreverb   garvbR, 1, 0.98
          outs      arvbL, arvbR
garvbL    =         0
garvbR    =         0

          endin
</CsInstruments>
<CsScore>
; Function 1 uses GEN10 subroutine to compute the first 16 partials of a sawtooth wave
; Function 2 uses GEN10 subroutine to compute the first 10 partials of a sawtooth wave
; Function 3 uses GEN05 subroutine to compute an exponential Attack for use with envlpx

f 1 0 4096 10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062
f 2 0 4096 10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1
f 3 0 513 5 .001 128 .8 128 .6 256 1

t 0 120

; start dur   amp    frq  fn   atk rel atkfun spread (ms)
i 1     0.001 38.433 .183 7.00 2   1   0.1    3      15

i 1 0.002 1.402 .296 7.00 2 0.02 0.1 3 14
i 1 0.003 1.402 .247 8.00 . .    .   . <
i 1 0.004 1.402 .305 8.04 . .    .   . .
i 1 0.005 1.402 .311 8.07 . .    .   . .
i 1 0.006 1.402 .281 8.11 . .    .   . .

i 1 1.875 0.934 .269 7.00 2 0.02 0.1 3 .
i 1 1.876 0.934 .29  7.11 . .    .   . .
i 1 1.877 0.934 .327 8.02 . .    .   . .
i 1 1.878 0.934 .311 8.06 . .    .   . .
i 1 1.879 0.934 .305 8.09 . .    .   . .

i 1 3.281 3.277 .269 7.00 2 0.02 0.1 3 .
i 1 3.282 3.277 .281 7.05 . .    .   . .
i 1 3.283 3.277 .327 7.09 . .    .   . .
i 1 3.284 3.277 .29  8.00 . .    .   . .
i 1 3.285 3.277 .259 8.04 . .    .   . 26

i 1 7.500 1.402 .296 7.00 2 0.02 0.1 3 14
i 1 7.501 1.402 .259 8.00 . .    .   . <
i 1 7.502 1.402 .327 8.04 . .    .   . .
i 1 7.503 1.402 .311 8.07 . .    .   . .
i 1 7.504 1.402 .275 8.11 . .    .   . .

i 1 9.375 0.934 .25  7.00 2 0.02 0.1 3 .
i 1 9.376 0.934 .29  7.11 . .    .   . .
i 1 9.377 0.934 .317 8.02 . .    .   . .
i 1 9.378 0.934 .317 8.06 . .    .   . .
i 1 9.379 0.934 .305 8.09 . .    .   . .

i 1 10.781 3.277 .259 7.00 2 0.02 0.1 3 .
i 1 10.782 3.277 .235 8.00 . .    .   . .
i 1 10.783 3.277 .235 8.05 . .    .   . .
i 1 10.784 3.277 .269 8.09 . .    .   . .
i 1 10.785 3.277 .25  8.10 . .    .   . .
i 1 10.786 3.277 .253 9.02 . .    .   . 42

i 1 15.000 1.402 .253 7.00 2 0.02 0.1 3 14
i 1 15.001 1.402 .195 8.00 . .    .   . <
i 1 15.002 1.402 .311 8.04 . .    .   . .
i 1 15.003 1.402 .311 8.07 . .    .   . .
i 1 15.004 1.402 .269 8.11 . .    .   . .

i 1 16.875 0.934 .281 7.00 2 0.02 0.1 3 .
i 1 16.876 0.934 .269 7.11 . .    .   . .
i 1 16.877 0.934 .311 8.02 . .    .   . .
i 1 16.878 0.934 .311 8.06 . .    .   . .
i 1 16.879 0.934 .29  8.09 . .    .   . .

i 1 18.281 3.277 .247 7.00 2 0.02 0.1 3 .
i 1 18.282 3.277 .296 7.07 . .    .   . .
i 1 18.283 3.277 .317 7.09 . .    .   . .
i 1 18.284 3.277 .281 8.00 . .    .   . .
i 1 18.285 3.277 .269 8.04 . .    .   . 26

i 1 22.500 1.402 .281 7.00 2 0.02 0.1 3 14
i 1 22.501 1.402 .235 8.00 . .    .   . <
i 1 22.502 1.402 .311 8.04 . .    .   . .
i 1 22.503 1.402 .275 8.07 . .    .   . .
i 1 22.504 1.402 .232 8.11 . .    .   . .

i 1 24.375 0.934 .259 7.00 2 0.02 0.1 3 .
i 1 24.376 0.934 .253 7.11 . .    .   . .
i 1 24.377 0.934 .296 8.02 . .    .   . .
i 1 24.378 0.934 .305 8.06 . .    .   . .
i 1 24.379 0.934 .281 8.09 . .    .   . .

i 1 25.781 12.652 .296 7.00 2 0.02 0.1 3 .
i 1 25.782 4.684  .275 7.03 . .    .   . .
i 1 25.783 7.027  .275 7.07 . .    .   . .
i 1 25.784 7.027  .305 7.10 . .    .   . .
i 1 25.785 3.277  .305 8.02 . .    .   . .
i 1 25.786 3.277  .259 8.05 . .    .   . 26

i 1 29.062 3.746 .259 8.03 2 0.02 0.1 3 42

i 1 30.469 2.340 .339 7.05 2 0.02 0.1 3 56

i 1 32.812 5.621 .25  7.06 2 0.08 0.1 3 64
i 1 32.813 5.621 .29  7.07 . .    .   . .
i 1 32.814 5.621 .29  7.11 . .    .   . .
i 1 32.815 5.621 .256 8.02 . .    .   . .

; ins strt dur
i 100 0 40
</CsScore>
</CsoundSynthesizer>
