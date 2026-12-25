<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-random-wave-keys.csd: A Random Waveform for Every Key
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.4.2_oscilmidi_A

          instr     1

iamp      =         .6*p5/127
ifreq     =         cpsmidinn(p4)
ifunc     =         rnd(8)
a1        poscil    iamp, ifreq, ifunc+1
kdeclick  linsegr   0, .1, 1, .3, .5, .2, 0
          outall    (a1*kdeclick)*.61

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 2 0 4096 10 0 1
f 3 0 4096 10 0 1 1
f 4 0 4096 10 1 0 0 1
f 5 0 4096 10 0 0 1 0 1
f 6 0 4096 10 0 1 0 0 0 1
f 7 0 4096 10 1 0 0 1 0 0 1
f 8 0 4096 10 1 0 1 0 1 0 1 0 1
f 9 0 4096 10 0 1 0 1 0 1 0 1 0 1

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
