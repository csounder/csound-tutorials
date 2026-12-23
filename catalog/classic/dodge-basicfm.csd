<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; dodge-basicfm.csd: Basic FM
; Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; basicfm.orc

; THIS INSTRUMENT IMPLEMENTS SIMPLE FREQUENCY MODULATION TO PRODUCE TIME-VARYING SPECTRA.

          instr     1

; p4      =         CARRIER FREQUENCY
; p5      =         AMPLITUDE
; p6      =         FM FACTOR
; p7

i1        =         1/p3                ; ONE CYCLE PER DURATION OF NOTE
i2        =         cpspch(p4)          ; CONVERTS PCHCLASS NOTATION TO Hz
i3        =         i2 * p6             ; i3 IS THE MODULATING FREQUENCY
i4        =         i3 * p7             ; i4 IS THE MAXIMUM FREQUENCY DEVIATION

ampenv    oscil     p5, i1, 1           ; AMPLITUDE ENVELOPE FOR THE CARRIER
ampdev    oscil     i4, i1, 1           ; ENVELOPE APPLIED TO FREQUENCY DEVIATION
amod      oscili    ampdev, i3, 3       ; MODULATING OSCILLATOR
asig      oscili    ampenv, i2+amod, 3  ; CARRIER OSCILLATOR
          outall    asig
          endin
</CsInstruments>
<CsScore>
; basicfm.s

; exponentially decaying amplitude envelope for carrier signal
f 1 0 512 5 1 512 .001

; amplitude envelope for frequency modulation
f 2 0 512 7 1 64 0 448 0

; waveform of carrier signal
f 3 0 512 9 1 1 0

;        start   dur     carrier_freq    amp     fm_factor       mod_index
i 1 1 5 7.06 .763 1     4
i 1 7 5 7.06 .    1.414 4
e
</CsScore>
</CsoundSynthesizer>
