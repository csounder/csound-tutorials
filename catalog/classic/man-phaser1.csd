<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-phaser1.csd: Phaser, First Order
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; demonstration of phase shifting abilities of phaser1.
          instr     1
; Input mixed with output of phaser1 to generate notches.
; Shows the effects of different iorder values on the sound
idur      =         p3
iamp      =         p4 * .05
iorder    =         p5                         ; number of 1st-order stages in phaser1 network.
; Divide iorder by 2 to get the number of notches.
ifreq     =         p6                         ; frequency of modulation of phaser1
ifeed     =         p7                         ; amount of feedback for phaser1

kamp      linseg    0, .2, iamp, idur - .2, iamp, .2, 0

iharms    =         (sr*.4) / 100

asig      gbuzz     1, 100, iharms, 1, .95, 2  ; "Sawtooth" waveform modulation oscillator for phaser1 ugen.
kfreq     oscili    5500, ifreq, 1
kmod      =         kfreq + 5600

aphs      phaser1   asig, kmod, iorder, ifeed

          outall    (asig + aphs) * iamp
          endin
</CsInstruments>
<CsScore>
; inverted half-sine, used for modulating phaser1 frequency
f 1 0 16384 9 .5 -1 0
; cosine wave for gbuzz
f 2 0 8192 9 1 1 .25

; phaser1
i 1 0  5 .214 4  .2 .9
i 1 6  5 .214 6  .2 .9
i 1 12 5 .214 8  .2 .9
i 1 18 5 .214 16 .2 .9
i 1 24 5 .214 32 .2 .9
e
</CsScore>
</CsoundSynthesizer>
