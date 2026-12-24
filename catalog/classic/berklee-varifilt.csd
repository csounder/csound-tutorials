<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-varifilt.csd: Noise That Follows a Melody
; Olivier Karfis. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; EXAMPLE FROM THE DODGE BOOK
; 5.20  VARIABLE FILTER DEPENDING ON THE PITCH
; PRODUCING GLISSANDOING NOISE BANDS

          instr     1

iratio    =         p4
iminimumcf =         p5
ibwrange  =         p6
ibwrange  =         p7
iminimumbw =         p8

kcf       oscil     iratio, 1/p3, 1         ; VARIATION ON THE CENTER FREQUENCY
kmincf    =         kcf*iminimumcf

kbw       oscil     ibwrange, 1/p3, 1       ; VARIATION ON THE BAND WIDTH
kbwmin    =         (kbw+iminimumbw)*kmincf

anoise    rand      .305                    ; GENERATES NOISE
afilt     reson     anoise, kmincf, kbwmin  ; FILTERS THE NOISE

asound    balance   afilt, anoise
          outall    asound

          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
;  ins     strt dur iratio imincf ibwrange

i 1 0 2
</CsScore>
</CsoundSynthesizer>
