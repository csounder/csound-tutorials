<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; orc-nazor-whispers.csd: Whistling Noise
; Unknown author. From The Csound Catalog: Orchestras That Waited for a Score. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     3
ifac1     =         2                             ; PARTIAL NUMBERS
ifac2     =         3
ifac3     =         5
ifund     =         cpspch(p4)
ifreq1    =         ifund*ifac1                   ; THREE PARTIALS
ifreq2    =         ifund*ifac2
ifreq3    =         ifund*ifac3
ifrf      =         p8                            ; FREQUENCY OF FILTER VIBRATO
indur     =         p3*.7                         ; ACTUAL "NOTE" DURATION (MINUS REVERB TIME)
irise     =         indur*.4                      ; ATTACK SPEED
idec      =         indur*.1                      ; DECAY
ivibwth   =         p7                            ; FILTER VIBRATO AMPLITUDE (WIDTH) IN CPS AT IFREQ
inoysamp  =         .03                           ; WHITENOISE AMPLITUDE SCALED
iq        =         p6                            ; FILTER "Q"

kq        oscil1i   indur*.1, iq, idec, 8         ; CHANGE Q NEAR END OF INSTRUMENT
kbw1      =         ifreq1/kq
kbw2      =         ifreq2/kq
kbw3      =         ifreq3/kq
kngate    envlpx    p5, irise, indur, idec, 7, 1, .01 ; INDUR ENVELOPE
anoys     rand      inoysamp*kngate               ; WHITENOISE
kvib1     oscil     ivibwth, ifrf, 1              ; vibrato for filters
kvib2     oscil     ivibwth*1.27, ifrf*1.2, 1
kvib3     oscil     ivibwth*.73, ifrf*.57, 1
araw1     reson     anoys, ifreq1+kvib1, kbw1, 2  ; FUNDAMENTAL FILTERS AND BALANCE STATEMENTS
araw2     reson     anoys, ifreq1+kvib2, kbw1, 2
araw3     reson     anoys, ifreq1+kvib3, kbw1, 2
afnoy1    reson     araw1, ifreq1+kvib1, kbw1, 2
afnoy2    reson     araw2, ifreq1+kvib2, kbw1, 2
afnoy3    reson     araw3, ifreq1+kvib3, kbw1, 2
kvib4     =         kvib1*ifac2                   ; VIBRATO SCALING
kvib5     =         kvib2*ifac2
kvib6     =         kvib3*ifac2
araw4     reson     anoys, ifreq2+kvib4, kbw2, 2  ; SECOND HARMONIC FILTERS AND BALANCE STATEMENTS
araw5     reson     anoys, ifreq2+kvib5, kbw2, 2
araw6     reson     anoys, ifreq2+kvib6, kbw2, 2
afnoy4    reson     araw4, ifreq2+kvib4, kbw2, 2
afnoy5    reson     araw5, ifreq2+kvib5, kbw2, 2
afnoy6    reson     araw6, ifreq2+kvib6, kbw2, 2
kvib7     =         kvib1*ifac3                   ; MORE VIBRATO SCALING
kvib8     =         kvib2*ifac3
kvib9     =         kvib3*ifac3
araw7     reson     anoys, ifreq3+kvib7, kbw3, 2  ; THIRD HARMONIC FILTERS AND BALANCE STATEMENTS
araw8     reson     anoys, ifreq3+kvib8, kbw3, 2
araw9     reson     anoys, ifreq3+kvib9, kbw3, 2
afnoy7    reson     araw7, ifreq3+kvib7, kbw3, 2
afnoy8    reson     araw8, ifreq3+kvib8, kbw3, 2
afnoy9    reson     araw9, ifreq3+kvib9, kbw3, 2
accombu   =         (afnoy3+afnoy6+afnoy9)
arcombu   =         (afnoy1+afnoy4+afnoy7)
alcombu   =         (afnoy2+afnoy5+afnoy8)
accombb   balance   accombu, anoys
arcombb   balance   arcombu, anoys
alcombb   balance   alcombu, anoys
arcomb    =         arcombb+accombb*.707
alcomb    =         alcombb+accombb*.707
arsig     reverb    alcomb, p3
alsig     reverb    arcomb, p3
krgate    linen     1, .01, p3, p3*.3             ; REVERB ENVELOPE
          outs      (arsig*krgate)+arcomb, (alsig*krgate)+alcomb
          endin
</CsInstruments>
<CsScore>
; the first note is by the author, the others were written for this library
f 1 0 513 10 1
f 2 0 129 9 .4 1 0
f 3 0 512 10 1 .1 .4 .1 .2 .3 .4 .3 .2 .1
f 4 0 512 10 0 0 .4 0 0 .2 0 .1 .2 .3 .4 .5 .6 .7 .8 .9
f 5 0 129 9 .5 1 0
f 6 0 129 7 .4 50 .4 50 .15 29 .1
f 7 0 129 7 0 129 1
f 8 0 129 9 .22 1 90
f 9 0 129 9 .4 1 0
f 10 0 129 5 .0001 128 .01
f 11 0 129 6 1 12 2 58 5 30 3 28 .5
f 12 0 129 9 .5 1 0
f 13 0 513 10 0 .3 .1 .1 0 0 0 0 0 0 0 0 0 0 0 .1 .2 .3 .4 .5 .4 3. 2. .1
f 14 0 129 5 .1 128 .4
i 3 1  20 5.11 .65  100 20 .5
i 3 6  12 6.06 .52  60  12 1.5
i 3 11 12 7.02 .433 40  25 .3
i 3 16 14 6.11 .433 80  8  .8
e
</CsScore>
</CsoundSynthesizer>
