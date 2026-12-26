<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-clarinet-synth.csd: Clarinet Synthesizer
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Giorgio Zucco (2012)

          instr     1

iamp      =         1*p5/127
ifreq     =         cpsmidinn(p4)
kngain    init      .1                       ; Noise, 0 to 0.5
kvibf     init      1                        ; Vibrato, 0 to 12
kstiff    init      - 0.6                    ; stiff, -0.44 to -0.18
kvamp     init      0                        ; Vibrato amplitude, 0 to 10

; kstiff = -0.3
iatt      =         0.1
idetk     =         0.1
; kngain = 0  ;vary breath
; kvibf = 5.735
kvamp     =         0.1

aclar     wgclar    iamp, ifreq, kstiff, iatt, idetk, kngain, kvibf, kvamp, 1

aout      clip      aclar, 0, 0dbfs

kenv      linsegr   1, .1, 1, .3, .5, .2, 0  ; inviluppo d'ampiezza

          outs      (aout*kenv)*.58, (aout*kenv)*.58

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
