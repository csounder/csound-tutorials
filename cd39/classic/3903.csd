<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3903.csd: Random Pitch, Random Place, Random Envelope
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
; ONE OF 20 ENVELOPES FOR EVERY GRAIN
kenvfn    randh     19, krate, -1     ; -19 TO 19
kenvfn    =         int(abs(kenvfn))  ; 0 TO 19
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
kenv      oscil1    idur/4, 1, idur/2, i(kenvfn)+1 ; THE GRAIN
kenv2     oscil1    0, 1, idur, 1     ; SMOOTHING i(kenvfn)+1ELOPE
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
f1   0  1024  8 0 299 .5 100 1 226 1 100 .5 299 0                                        ; GRAIN ENVELOPES 1 TO 20
f2   0  1024  8 0 350 0.5 162 1 164 0.5 350 0
f3   0  1024  8 0 300 0.5 212 1 214 0.5 300 0
f4   0  1024  8 0 250 0.5 262 1 264 0.5 250 0
f5   0  1024  8 0 200 0.5 312 1 314 0.5 200 0
f6   0  1024  8 0 300 0.5 100 1 226 1 100 0.5 300 0
f7   0  1024  8 0 250 0.5 100 1 326 1 100 0.5 250 0
f8   0  1024  8 0 200 0.5 100 1 426 1 100 0.5 200 0
f9   0  1024  8 0 150 0.5 100 1 526 1 100 0.5 150 0
f10  0  1024  8 0 100 1 826 1 100 0
f11  0  1024  9 0.5 1 0
f12  0  1024  9 0.5 1 0 1.5 0.0333 0 2.5 0.02 0 3.5 0.0143 0 4.5 0.0111 0 5.5 0.00909 0 6.5 0.0077 0 7.5 0.00666 0 8.5 0.00588 0 9.5 0.00526 0
f13  0  1024  9 0.5 1 0 1.5 0.0666 0 2.5 0.04 0 3.5 0.0286 0 4.5 0.0222 0 5.5 0.01818 0 6.5 0.0154 0 7.5 0.0132 0 8.5 0.01176 0 9.5 0.01052 0
f14  0  1024  9 0.5 1 0 1.5 0.0999 0 2.5 0.06 0 3.5 0.0429 0 4.5 0.0333 0 5.5 0.02727 0 6.5 0.0231 0 7.5 0.0198 0 8.5 0.01764 0 9.5 0.01578 0
f15  0  1024  9 0.5 1 0 1.5 0.1332 0 2.5 0.08 0 3.5 0.0572 0 4.5 0.0444 0 5.5 0.03636 0 6.5 0.0308 0 7.5 0.0264 0 8.5 0.02352 0 9.5 0.02104 0
f16  0  1024  9 0.5 1 0 1.5 0.166 0 2.5 0.1 0 3.5 0.0715 0 4.5 0.0555 0 5.5 0.04545 0 6.5 0.0385 0 7.5 0.0333 0 8.5 0.0294 0 9.5 0.0263 0
f17  0  1024  9 0.5 1 0 1.5 0.1998 0 2.5 0.12 0 3.5 0.0858 0 4.5 0.0666 0 5.5 0.05454 0 6.5 0.0462 0 7.5 0.0396 0 8.5 0.03528 0 9.5 0.03156 0
f18  0  1024  9 0.5 1 0 1.5 0.2331 0 2.5 0.14 0 3.5 0.1 0 4.5 0.0777 0 5.5 0.06363 0 6.5 0.0539 0 7.5 0.0462 0 8.5 0.04116 0 9.5 0.03682 0
f19  0  1024  9 0.5 1 0 1.5 0.2664 0 2.5 0.16 0 3.5 0.1144 0 4.5 0.0888 0 5.5 0.07272 0 6.5 0.0616 0 7.5 0.0528 0 8.5 0.04704 0 9.5 0.04208 0
f20  0  1024  9 0.5 1 0 1.5 0.2997 0 2.5 0.18 0 3.5 0.1287 0 4.5 0.0999 0 5.5 0.08181 0 6.5 0.0693 0 7.5 0.0594 0 8.5 0.05292 0 9.5 0.04734 0

; ins  strt  dur  file          skip  amp
i 3    0     20   "voice.flac"  0     1
; ins  strt  dur    rate  dev  octs  base  amp
i 2    0     20     3     1.1  3     7     .42
i 2    0.05  19.95  5     2.1  3     7     .42
i 2    0.1   19.9   8     3    3     8     .42
i 2    0.15  19.85  12    6    3     7     .42
</CsScore>
</CsoundSynthesizer>
