<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3902.csd: A Voice through Random Comb Filters
; Jon Christopher Nelson. From The Csound Book, CD-ROM chapter 39. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga1       init      0

          instr     3                 ; THE SOUND THAT GOES INTO THE FILTERS
kenv      linseg    0, .1, 1, p3-.2, 1, .1, 0
a1        diskin2   p4, 1, p5, 1      ; 1, 1: ORIGINAL SPEED, AND A LOOP
ga1       =         a1*kenv*p6
          endin

          instr     2                 ; A RANDOM STREAM OF COMB FILTER GRAINS
doagain:
krrate    randh     p5, p4, -1        ; RATE DEVIATION
krate     =         p4+krrate
ktime     =         1/krate           ; GRAIN DURATION
krevtime  =         ktime/5
kplace    randh     .5, krate, -1     ; -.5 TO .5, FOR THE PAN
kchnl1    =         kplace+.5
krcps     randh     p6, krate, -1     ; RANDOM PITCH, IN OCTAVES
krcps     =         abs(krcps)+p7     ; ABOVE THE BASE
ioct      =         i(krcps)
ioct      =         (ioct < 4 ? p7 : ioct)
idur      =         (i(ktime) > 0 ? i(ktime) : .1)
ilpt      =         1/cpsoct(ioct)    ; THE LOOP TIME MAKES THE PITCH
          timout    0, idur, comb
          reinit    doagain
comb:
kenv      oscil1    idur/4, 1, idur/2, 1 ; THE GRAIN
kenv2     oscil1    0, 1, idur, 1     ; SMOOTHING 1ELOPE
a1        =         ga1*kenv
acomb     comb      a1, krevtime, ilpt
acomb     =         acomb*kenv2
          rireturn
ablnc     balance   acomb, a1
ablnc     =         ablnc*p8
          outch     1, ablnc*kchnl1, 2, ablnc*(1-kchnl1)
          endin
</CsInstruments>
<CsScore>
f1   0  1024  8 0 299 .5 100 1 226 1 100 .5 299 0 ; ENVELOPE OF EVERY GRAIN

; ins  strt  dur  file          skip  amp
i 3    0     24   "voice.flac"  0     1

; ONE STREAM
; ins  strt  dur    rate  dev  octs  base  amp
i 2    0     8      4     2.1  3     7     1.2

; SIX STREAMS
; ins  strt  dur    rate  dev  octs  base  amp
i 2    8     16     4     2.1  3     7     .42
i 2    8.03  15.97  7     3    3     7     .42
i 2    8.06  15.94  11    4    3     8     .42
i 2    8.09  15.91  5     2    3     6     .42
i 2    8.12  15.88  16    8    3     8     .42
i 2    8.15  15.85  9     4    3     7     .42
</CsScore>
</CsoundSynthesizer>
