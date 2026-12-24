<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-cz-doublesine.csd: The Double Sine of a Casio CZ
; Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giDblPhaseTbl ftgen     0, 0, 16385, 7, 0.0, 8192, 1.0, 0, 0.0, 8193, 1.0

; Shows how to obtain the "double sine" waveform
; of the Casio CZ-series synthesizers by using
; the output of pdhalf to read a second phase
; distortion table with a "double phasor" shape.
; This modified phase is then used to read a
; cosine table as in the other CZ waveforms.
          instr     4

idur      =         p3
iamp      =         p4
ifreq     =         p5
itable    =         p6

aenv      linseg    0, .001, 1.0, idur - .051, 1.0, .05, 0
aosc      phasor    ifreq
kamount   linseg    -1.0, 0.1, -0.9, 1.0, 0.0
apd       pdhalf    aosc, kamount
apd2      tablei    apd, giDblPhaseTbl, 1
aout      tablei    apd2, itable, 1

          outall    aenv*aout*iamp
          endin
</CsInstruments>
<CsScore>
f 1 0 16385 10 1
f 3 0 16385 9 1 1 270  ; inverted cosine

; descending "just blues" scale

; the CZ-series "double sine" waveform
t 0 100
i 4 0 .333 .854 512    3
i . + .    .    448
i . + .    .    384
i . + .    .    360
i . + .    .    341.33
i . + .    .    298.67
i . + 2    .    256
e
</CsScore>
</CsoundSynthesizer>
