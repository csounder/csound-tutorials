<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; orc-nazors-fazor.csd: Nazor's Fazor
; Unknown author. From The Csound Catalog: Orchestras That Waited for a Score. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
ifamp     =         p9                             ; RELATIVE AMPLITUDE OF ATTACK TRANSIENT
ivibamp   =         (1-p9)/2                       ; RELATIVE AMPLITUDE OF PHASING COMPONENT
iamp      =         ivibamp                        ; RELATIVE AMPLITUDE OF FUNDAMENTAL TIMBRE
ifreq     =         cpspch(p4)
ifunc     =         3                              ; FUNDAMENTAL TIMBRE FUNCTION
iarand    =         .1
ifreqrand =         15
ifreqvib  =         p7
ifrise    =         .02                            ; ATTACK TRANSIENT SPEED
iat       =         .01                            ; FUND. ATTACK SPEED
idec      =         p6
idelt     =         .2                             ; DELAY TIME
ifazamp   =         .09                            ; PHASING AMPLITUDE
iatten    =         p8
ifazvib   =         p11                            ; PHASING SPEED
; p10 IS CRUDE STEREO PLACEMENT

kgate     envlpx    p5, iat, p3, idec, 2, iatten, .01 ; PHASING INSTRUMENT ENVELOPE
ifac      table     ifreq, 6                       ; VIBRATO SCALING
kfgate    oscil1i   0, ifamp, ifrise, 5            ; ATTACK ENVELOPE
krand     randi     iarand, ifreqrand, -1          ; VIBRATO RANDOM FACTOR
kvib      oscil     krand+ifac, ifreqvib+krand, 1  ; "BEATING" VIBRATO
afazvib   oscili    ifazamp, ifazvib, 1            ; PHASING VIBRATO
aform     oscili    kfgate, ifreq, 4               ; 3 PHASING INSTRUMENT COMPONENTS
avibsig   oscili    ivibamp, ifreq+kvib, ifunc
asig      oscili    iamp, ifreq, ifunc
ktrango   oscil1i   0, 1, p3*.2, 7                 ; TRANSIENT REMOVAL GATE FOR DELAYED SIGNAL
adelin    =         (asig+avibsig)*ktrango
adelsig   delayr    idelt                          ; DELAY FOR PHASE FILTERING
aphasig   deltapi   idelt-ifazamp+afazvib-.0001    ; SCALED TO WITHIN DEFINED LIMITS
          delayw    adelin
          if (p10 = 1) goto flipflop
          outs      (avibsig+asig+aform)*kgate*2, aphasig*kgate*2
          if (p10 != 1) goto contin
flipflop:
          outs      aphasig*kgate*2, (avibsig+asig+aform)*kgate*2
contin:
          endin
</CsInstruments>
<CsScore>
; tables by the author, notes written for this library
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
i 1 0    3 7.00 .275 .5 4.5 .8 .4 0 0.3
i 1 1.5  3 7.07 .275 .5 5   .8 .4 1 0.5
i 1 3    3 8.02 .275 .5 3   .8 .4 0 0.2
i 1 4.5  4 8.03 .275 .5 4.5 .8 .4 1 0.3
i 1 6.75 3 7.10 .275 .5 5   .8 .4 0 0.5
i 1 8.25 2 8.05 .275 .5 3   .8 .4 1 0.2
i 1 9    2 8.07 .275 .5 4.5 .8 .4 0 0.3
i 1 9.75 4 8.10 .275 .5 5   .8 .4 1 0.5
i 1 12   5 7.00 .275 .5 3   .8 .4 0 0.2
i 1 12   5 7.07 .275 .5 4.5 .8 .4 1 0.3
i 1 12   5 8.03 .275 .5 5   .8 .4 0 0.5
e
</CsScore>
</CsoundSynthesizer>
