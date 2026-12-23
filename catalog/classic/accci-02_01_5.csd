<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-02_01_5.csd: A Chord Taken Apart, Power Envelope
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:      02_01_5.ORC
; synthesis:  additive same units(02)
; basic instrument(01) with special envelope !
; source:     #500   Spectral Analysis of a Chord, Risset(1969)
; coded:      jpg 9/93

          instr     1                 ; *****************************************************************
idur      =         p3
ifq       =         p4
iamp      =         p5

a2        oscili    iamp, 1/idur, 31  ; left channel
a2        =         a2 * a2
a1        oscili    a2, ifq, 11
          outs1     a1/32768
          endin

          instr     2                 ; *****************************************************************
idur      =         p3
ifq       =         p4
iamp      =         p5

a2        oscili    iamp, 1/idur, 31  ; right channel
a2        =         a2 * a2
a1        oscili    a2, ifq, 11
          outs2     a1/32768
          endin
</CsInstruments>
<CsScore>
; ACCCI: 02_01_5.SCO
;  source:     #500    Spectral Analysis of a Chord, Risset(1969)
; coded: jpg 9/93

; GEN functions
; wave
f 11 0 512 9 1 1 0
; envelope
f 31 0 512 7 0 256 1 256 0

; score

;   start idur ifq  iamp
i 2 1     7.5  9325 50  ; (5)entries, diff is 2.5 sec
i 1 3.5   7.5  7460 50
i 2 6     .    5595 .
i 1 8.5   .    3730 .
i 1 11    .    1865 .  ; A#10

i 2 1.01  7.5 4940 50
i 1 3.51  7.5 3952 50
i 2 6.01  .   2964 .
i 1 8.51  .   1976 .
i 2 11.01 .   988  .  ; B9

i 1 4.75  3.75 5931 50  ; (9)entries, diff is 1.25 sec
i 2 6     3.75 5272 50
i 1 7.25  .    4613 .
i 2 8.5   .    3954 .
i 1 9.75  .    3295 .
i 2 10    .    2636 .
i 1 11.25 .    1977 .
i 2 12.5  .    1318 .
i 1 13.75 .    659  .  ; E9

i 2 4.76  3.75 3528 50
i 2 6.01  .    3136 .
i 1 7.26  3.75 2744 50
i 2 8.51  .    2352 .
i 1 9.76  .    1960 .
i 2 10.01 .    1568 .
i 1 11.26 .    1176 .
i 2 12.51 .    784  .
i 1 13.76 .    392  .  ; G8

;   start idur ifq  iamp
i 2 6.5   2    3234 50  ; (11)entries, diff is 1 sec
i 1 7.5   2    2940 50
i 2 8.5   .    2641 .
i 1 9.5   .    2352 .
i 2 10.5  .    2058 .
i 1 11.5  .    1764 .
i 2 12.5  .    1470 .
i 1 13.5  .    1176 .
i 2 14.5  .    882  .
i 1 15.5  .    588  .
i 2 16.5  .    294  .  ; D8

i 1 6.51  2 2288 50
i 2 7.51  2 2080 50
i 1 8.51  . 1872 .
i 2 9.51  . 1664 .
i 1 10.51 . 1456 .
i 2 11.51 . 1248 .
i 1 12.51 . 1040 .
i 2 13.51 . 832  .
i 1 14.51 . 624  .
i 2 15.51 . 416  .
i 1 16.51 . 208  .  ; G#7

e
</CsScore>
</CsoundSynthesizer>
