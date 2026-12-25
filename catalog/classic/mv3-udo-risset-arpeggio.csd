<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-udo-risset-arpeggio.csd: Risset's Harmonic Arpeggio as an Opcode
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ARPEGGIO.O
; THIS INSTRUMENT, DESIGNED BY RISSET, PRODUCES AN ARPEGGIATION IN THE
; HARMONIC SERIES.  ONE CAN HEAR VERY CLEARLY THE INDIVIDUAL HARMONICS
; COME INTO PHASE.  THE PHENOMENON OF BEATING IS AGAIN THE MEANS FOR
; DOING THIS.  SEE THE RELAVENT PASSAGE IN CHAPTER 3 (PP. 101-102) DODGE.

; RissHarmon-Udo by Giorgio Zucco

          opcode    RissHarmon, a, kk
gisine    ftgen     0, 0, 1024, 10, 1, 0, 0, 0, .7, .7, .7, .7, .7, .7

kveloc, knote xin

kgate     linenr    kveloc, 1, 2, .01
i1        =         .03
i2        =         2*.03
i3        =         3*.03
i4        =         4*.03
ampenv    linenr    9, .01, 1, .01
a1        oscili    ampenv, knote, gisine
a2        oscili    ampenv, knote+i1, gisine
a3        oscili    ampenv, knote+i2, gisine
a4        oscili    ampenv, knote+i3, gisine
a5        oscili    ampenv, knote+i4, gisine
a6        oscili    ampenv, knote-i1, gisine
a7        oscili    ampenv, knote-i2, gisine
a8        oscili    ampenv, knote-i3, gisine
a9        oscili    ampenv, knote-i4, gisine
aout      =         ((a1+a2+a3+a4+a5+a6+a7+a8+a9)*kgate)*.05
          xout      aout
          endop

          instr     1
ilevel    =         15000*p5/127
ifreq     =         cpsmidinn(p4)

a1        RissHarmon ilevel, ifreq

          outs      a1/40960, a1/40960

          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1 0 0 0 .8 .8 .8 .8 .8 .8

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
