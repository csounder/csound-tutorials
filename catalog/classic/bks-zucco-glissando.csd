<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-zucco-glissando.csd: Up an Octave and Back
; Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.3.3_glissando

          instr     1

kamp      linseg    0, p3/2, .5, p3/2, 0
kfreq     linseg    220, p3/2, 440, p3/2, 220
a1        oscili    kamp, kfreq, 1

          outall    a1

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1 1

i 1 0 8
</CsScore>
</CsoundSynthesizer>
