<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-pluck-synth.csd: String Synthesizer
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Giorgio Zucco (2012)

          instr     1

iamp      =         1*p5/127
ifreq     =         cpsmidinn(p4)
kpick     init      .5                       ; pick, 0.1 to 1
kpoint    init      1                        ; plucked, 0 to 2
kdamp     init      10                       ; damping, 1 to 100
kfilt     init      100                      ; filter, 10 to 30000

kpickx    portk     kpick, .02

axcite    oscil     1, 1, 1                  ; segnale eccitatore
apluck    wgpluck   ifreq, iamp, kpickx, i(kpoint), i(kdamp), i(kfilt), axcite

aout      clip      apluck, 0, 0dbfs

kenv      linsegr   1, .1, 1, .3, .5, .2, 0  ; inviluppo d'ampiezza

          outs      aout*kenv, aout*kenv

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
