<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-resonant-pulse.csd: A Pulse with Four Resonators
; Jacob Joaquin. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1

icps      =         cpsmidinn(p4)
k1        expseg    .0001, .03, 20000, 3, .001  ; ENV
k25       linseg    1, .03, 1, 3, 3
k1        =         k25*k1
k10       linseg    2.25, .03, 3, 3, 2          ; POWER TO PARTIALS
a1        gbuzz     k1, icps, k10, 0, 35, 4
a2        reson     a1, 500, 50, 1              ; FILT
a3        reson     a2, 1500, 100, 1            ; FILT
a4        reson     a3, 2500, 150, 1            ; FILT
a5        reson     a4, 3500, 150, 1            ; FILT
a6        balance   a5, a1

imax      =         1*p5/127
kgate     linenr    imax, 0, .5, .001
          outall    (a6*kgate)/52852

          endin
</CsInstruments>
<CsScore>
f 4 0 4096 9 1 1 90  ; COSINE
f 100 0 128 7 0 128 1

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
