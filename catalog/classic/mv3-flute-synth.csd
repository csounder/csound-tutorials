<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-flute-synth.csd: Flute Synthesizer
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Author: Giorgio Zucco (2012)

          instr     1

iamp      =         1*p5/127
ifreq     =         cpsmidinn(p4)
kjet      init      0.08                     ; Jet, 0.08 to 0.56
kvibf     init      1                        ; Vibrato, 0 to 12
kngain    init      0.1                      ; Noise, 0 to 0.6
kstiff    chnget    "stiff"
kvamp     init      0                        ; Vibrato amplitude, 0 to 1

iatt      =         0.1
idetk     =         0.1

aflute    wgflute   iamp, ifreq, kjet, iatt, idetk, kngain, kvibf, kvamp, 1

aout      clip      aflute, 0, 0dbfs

kenv      linsegr   1, .1, 1, .3, .5, .2, 0  ; inviluppo d'ampiezza

          outs      (aout*kenv)*.48, (aout*kenv)*.48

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
