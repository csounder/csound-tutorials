<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-stereo-phaser.csd: Stereo Phaser
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.12.9_phaser

          opcode    Stereo_phaser, aa, akki

asig, krate, kdepth, istages xin

kPhQ      =         2            ; (range = .25 to 4 )
; krate = p4
klfo      poscil    .3, krate, 1
kmod      =         kdepth*klfo  ; (range = 200 to 8000)
; istages = 2 ;( range = 1  to  16 iorder)
kPhSep    =         .1           ; (range = .25 a 4 )
kPhFdbk   =         -.99         ; (-.99 a .95)

aphs1     phaser2   asig, kmod, kPhQ, istages, 2, 1, .5
aphs2     phaser2   asig, kmod, kPhQ, istages, 2, 1, .5

aout1     =         (aphs1)*.5
aout2     =         (aphs2)*.5

          xout      aout1, aout2

          endop

          instr     1

asig      diskin2   "guitar.wav", 1, 0, 1

krate     =         p4           ; velocitâ¡ Lfo
kdepth    =         p5           ; modulazione
istages   =         10           ; numero di filtri allpass in serie

a1, a2    Stereo_phaser asig, krate, kdepth, istages

          outs      (a1+asig*.4)*.7, (a2+asig*.4)*.7

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

i 1 0 4 .1 100
s
i 1 0 4 .5 2000
s
</CsScore>
</CsoundSynthesizer>
