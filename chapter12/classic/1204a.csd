<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1204a.csd: The Same Stack with Frequency Modulation
; Russell Pinkston. From The Csound Book, chapter 12. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1204          ; FREQUENCY MODULATION WITH MODULATOR STACK
; COMMON PARAMETERS:
isinefn   =         1
irisefn   =         2             ; EXPONENTIAL RISE
iparmfn   =         p6            ; NUMBER OF PARAMETER F-TABLE
idur      =         p3
iamp      =         p4
icps      =         cpspch(p5)    ; THEORETICAL FUNDAMENTAL
irise     table     0, iparmfn    ; MAIN ENVLP RISE TIME
idec      table     1, iparmfn    ; MAIN ENVLP DECAY TIME
icarfac   table     2, iparmfn    ; CARRIER RATIO
im1fac    table     3, iparmfn    ; MODULATOR 1 RATIO
index1    table     4, iparmfn    ; MODULATOR 1 INDEX
im1rise   table     5, iparmfn    ; MODULATOR 1 RISE
im1dur    table     6, iparmfn    ; MODULATOR 1 DUR
im1dec    table     7, iparmfn    ; MODULATOR 1 DECAY
im2fac    table     8, iparmfn    ; MODULATOR 2 RATIO
index2    table     9, iparmfn    ; MODULATOR 2 INDEX
im2rise   table     10, iparmfn   ; MODULATOR 2 RISE
im2dur    table     11, iparmfn   ; MODULATOR 2 DUR
im2dec    table     12, iparmfn   ; MODULATOR 2 DECAY
; PARAMETERS FOR INDIVIDUAL OPERATORS:
im1hz     =         icps*im1fac   ; COMPUTE MOD 1 FREQUENCY
im2hz     =         icps*im2fac   ; COMPUTE MOD 2 FREQUENCY
icarhz    =         icps*icarfac  ; COMPUTE CARRIER FREQUENCY
im1dev    =         index1*im1hz  ; PEAK DEVIATION IN HZ, NOT RADIANS
im2dev    =         index2*im2hz
; USE DEFAULT OF p3 FOR mod1 AND mod2 ENVELOPE DURATIONS:
im1dur    =         (im1dur == 0 ? p3 : im1dur)
im2dur    =         (im2dur == 0 ? p3 : im2dur)
; COMPLEX MODULATION WITH STACKED MODULATORS
kmod1     envlpx    im1dev, im1rise, im1dur, im1dec, irisefn, 1, .01, 0
amod1     oscili    kmod1, im1hz, isinefn
kmod2     envlpx    im2dev, im2rise, im2dur, im2dec, irisefn, 1, .01, 0
amod2     oscili    kmod2, im2hz+amod1, isinefn ; MODULATE THE FREQUENCY OF MOD2
kenv      envlpx    iamp, irise, idur, idec, irisefn, 1, .01, 0
asig      oscili    kenv, icarhz+amod2, isinefn
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  2048  10 1                             ; sine
f2   0  513   5 .001 513 1                     ; exponential rise
f3   0  16    -2 .25 .5 1 1 5 .5 0 1 1 3 1 0 1 ; the sound: 13 numbers

; ins   strt  dur  amp  pch   voice
i 1204  0     2    0.6  7.07  3
i 1204  +     .    .    8.07  .
i 1204  +     .    .    9.07  .
i 1204  +     .    .    6.07  .
</CsScore>
</CsoundSynthesizer>
