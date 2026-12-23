<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2901.csd: Pulse Wave with Modulatable Pulse-Width
; Michael A. Pocino. From The Csound Book, chapter 29. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

        instr   2901    ; PULSE WAVE WITH MODULATABLE PULSE-WIDTH
iatk    =       .2
idec    =       .1
isus    =       .8
irel    =       .2
istdy   =       1-(iatk+idec+irel)      ; LENGTH OF SUSTAIN LEVEL
alfo    oscili  0.2, p6, 3              ; p6=LFO RATE
apw     =       alfo+0.25
asaw    oscili  1, p5, 2                ; p5=FREQ IN HZ
apulse  table   asaw-apw, 1, 1, 0.5
kenv    linseg  0, p3*iatk, 1, p3*idec, isus, p3*istdy, isus, p3*irel, 0
        outall  p4*apulse*kenv
        endin
</CsInstruments>
<CsScore>
f1   0  32    7 -1 16 -1 0 1 16 1 ; comparator
f2   0  256   7 -1 256 1          ; sawtooth waveform
f3   0  1024  10 1                ; sine wave for the LFO

; ins   strt  dur  amp   freq  lfo
i 2901  0     6    0.18  110   .5
i 2901  0     6    0.18  165   .5
i 2901  1     5    0.18  55    1
i 2901  1     5    0.12  440   1
i 2901  1     5    0.12  220   1
i 2901  1     5    0.12  660   1
i 2901  1     5    0.12  330   1
i 2901  5     6    0.18  87    3
i 2901  5     6    0.18  131   3
i 2901  5     6    0.18  44    3
i 2901  5     6    0.12  349   3
i 2901  5     6    0.12  523   3
i 2901  5     3    0.12  262   3
i 2901  8     3    0.18  294   6
i 2901  10    3    0.12  330   6
i 2901  10    6    0.18  110   2
i 2901  10    6    0.15  165   2
i 2901  10    6    0.12  55    2
i 2901  10    6    0.09  440   2
i 2901  10    6    0.09  220   2
i 2901  10    6    0.09  660   2
</CsScore>
</CsoundSynthesizer>
