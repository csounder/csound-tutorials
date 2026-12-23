<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-02_01_3.csd: Gongs
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:     02_01_3.ORC
; timbre:    gong
; synthesis: additive same units(02)
; basic instrument(01)
; source:    #420  Gong-like Sounds, Risset(1969)
; coded:     jpg 8/93

          instr     1  ; *****************************************************************
idur      =         p3
ifq1      =         p4
iamp      =         p5

a2        oscili    iamp, 1/idur, 51
a1        oscili    a2, ifq1, 11
          outs      a1, a1
          endin
</CsInstruments>
<CsScore>
; ACCCI: 02_01_3.SCO
;  source:    #420  Gong-like Sounds, Risset(1969)
; coded: jpg 8/93

; GEN functions
; waveform
f 11 0 512 9 1 1 0

; envelopes
f 51 0 513 5 128 512 1

; score
;   start  idur   ifq1     iamp

i 1 0 10 240 .0916  ; synchronous decay
i 1 . .  277 .0763
i 1 . .  385 .061
i 1 . .  605 .0916
i 1 . .  340 .0305
i 1 . .  670 .
i 1 . .  812 .

i 1 11 10  240 .0916  ; non-synchronous decay
i 1 .  9.6 277 .0763
i 1 .  8.8 385 .061
i 1 .  1.6 605 .0916
i 1 .  8.0 340 .0305
i 1 .  5.2 670 .
i 1 .  4.0 812 .

i 1 22 8.0 242.5 .0916  ; different frequencies
i 1 .  7.6 307.5 .0763  ; non-synchronous decay
i 1 .  6.8 340.0 .0305
i 1 .  4.8 384.0 .061
i 1 .  3.6 521.0 .0305
i 1 .  2.8 802.0 .0458

i 1 31 10  240 .0916  ; 4 overlapping attacks
i 1 .  9.6 277 .0763  ; beats
i 1 .  8.8 385 .061
i 1 .  1.6 605 .0916
i 1 .  8.0 340 .0305
i 1 .  5.2 670 .
i 1 .  4.0 812 .

i 1 32.8 8.8 241.25 .061
i 1 .    8.4 262.25 .0458
i 1 .    4.0 357.5  .0763
i 1 .    5.2 302.5  .0305
i 1 .    4.4 315    .
i 1 .    7.6 385    .
i 1 .    6.4 482.5  .

i 1 33.2 11.6 242.5 .0916
i 1 .    10.8 307.5 .0763
i 1 .    10.4 340   .0305
i 1 .    6.4  384   .061
i 1 .    4.8  512   .0305
i 1 .    4.4  820   .0458

i 1 38.8 13.6 240 .0458
i 1 .    12.8 277 .0381
i 1 .    12.0 385 .0458
i 1 .    8.4  605 .0153
i 1 .    3.20 340 .0305
i 1 .    6.40 670 .0153
i 1 .    4.40 812 .0153

e
</CsScore>
</CsoundSynthesizer>
