<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 4301.csd: The Single Carrier FM Instrument
; Sal Sofia. From The Csound Book, CD-ROM chapter 43. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; SINGLE CARRIER FM
i1        =         1/p3              ; ONE CYCLE PER DURATION OF NOTE
i2        =         p7*p6             ; DEVIATION FOR INDEX 1
i3        =         (p8-p7)*p6        ; DEVIATION FOR INDEX 2
ampcar    oscil     p4, i1, p9        ; AMPLITUDE ENVELOPE OF THE CARRIER
ampmod    oscil     i3, i1, p10       ; AMPLITUDE ENVELOPE OF THE MODULATOR
amod      oscili    ampmod+i2, p6, 1  ; MODULATING OSCILLATOR
asig      oscili    ampcar, p5+amod, 1 ; CARRIER OSCILLATOR
attack    linen     1, .005, p3, .02
          outall    asig*attack
          endin
</CsInstruments>
<CsScore>
f1   0  1024  9 1 1 0 1 1 .05                                   ; SINE
f2   0  513   7 0 85.33 1 85.33 .75 85.33 .65 170.66 .5 85.33 0 ; ADSR TRUMPET ENVELOPE
f5   0  513   5 1 12 1024 500 1                                 ; EXPONENTIAL DECAY, FOR BELLS AND PLUCKS

; BRASS: ALL THE HARMONICS
; ins  strt  dur  amp  car    mod    ndx1  ndx2  cenv  menv
i 1    0     1.5  .3   440    440    0     5     2     2

; CLARINET-LIKE: THE MODULATOR AN OCTAVE BELOW
; ins  strt  dur  amp  car    mod    ndx1  ndx2  cenv  menv
i 1    2     1.5  .3   440    220    0     5     2     2

; PLUCKED
; ins  strt  dur  amp  car    mod    ndx1  ndx2  cenv  menv
i 1    4     1.5  .3   440    440    0     2     5     2

; A BELL: RATIO 1 TO 1.4
; ins  strt  dur  amp  car    mod    ndx1  ndx2  cenv  menv
i 1    6     4    .3   220    308    0     8     5     5

; A WOODEN DRUM
; ins  strt  dur  amp  car    mod    ndx1  ndx2  cenv  menv
i 1    11    .3   .3   220    154    0     20    5     5

; BRASS WITH A STRONG INDEX
; ins  strt  dur  amp  car    mod    ndx1  ndx2  cenv  menv
i 1    12    2    .3   293.3  293.3  1     8     2     2
</CsScore>
</CsoundSynthesizer>
