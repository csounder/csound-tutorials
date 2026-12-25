<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; orc-nazor-scales.csd: Scales for Beating FM
; Unknown author. From The Csound Catalog: Orchestras That Waited for a Score. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     2
ifreq     =         cpspch(p4)
imod      =         5                       ; FOSCILI MODULATOR RATIO
itatt     =         .03                     ; FUNDAMENTAL ATTACK TIME
icar      =         3                       ; FOSCILI CARRIER RATIO
iattfreq  =         ifreq/2                 ; FREQUENCY OF ATTACK TRANSIENT
iattdur   =         .03                     ; DURATION OF " "
ifazrate  =         4                       ; SPEED OF BEATING VIBRATO
ivibamp   =         ifreq*.02               ; DEPTH OF " " SCALED TO FUNDAMENTAL FREQUENCY
irevrate  =         p3*.6                   ; 60% OF NOTE DURATION IS THE REVERBERATION TIME
idurt     =         p3-irevrate
irevamp   =         .2                      ; AMPLITUDE SCALING OF REVERB
iattfac   =         p5/256                  ; VELOCITY SCALING OF ATTACK TRANSIENT AMPLITUDE
iattamp   table     iattfac, 14
indxfac   =         (octpch(p4)-5)*18.29    ; SCALING OF FOSCILI INDEX
indxfac   =         (indxfac<=0? .001 : indxfac)
indxfac   =         (indxfac>=128? 128 : indxfac)
indx      table     indxfac, 11
itamp     =         (1-iattamp-irevamp)*.9  ; AMPLITUDE SCALING OF COMPONENTS
ifazamp   =         (1-iattamp-irevamp)*.6

kgate     envlpx    1, itatt, idurt, p6, 9, p7, .01
kcarfac   =         (kgate*p5)/256          ; CARRIER FACTOR SCALING
kcardev   tablei    kcarfac, 10
kcarf     =         icar+kcardev
asig      foscili   itamp, ifreq, kcarf, imod, indx, 1 ; SOUND GENERATION UNITS
katgate   oscil1i   0, iattamp, iattdur, 12
aatt      oscili    katgate, iattfreq, 13
kvib      oscili    ivibamp, ifazrate, 1    ; BEATING VIBRATO
afazer    foscili   ifazamp, ifreq+kvib, kcarf, imod, indx, 1
arevin    =         (afazer+asig)*kgate     ; REVERB SCALING AND PRODUCTION
asus      reverb    arevin, irevrate
          if (p8 = 1) goto flipflop         ; STEREO PLACEMENT
          outs      (arevin+aatt)*p5, (asus*irevamp)*p5
          if (p8 != 1) goto contin
flipflop:
          outs      (asus*irevamp)*p5, (arevin+aatt)*p5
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
i 2 0   1.6 6.00 .117 .2 .7 0
i 2 0.4 1.6 6.02 .117 .2 .7 1
i 2 0.8 1.6 6.03 .117 .2 .7 0
i 2 1.2 1.6 6.05 .117 .2 .7 1
i 2 1.6 1.6 6.07 .117 .2 .7 0
i 2 2   1.6 6.08 .117 .2 .7 1
i 2 2.4 1.6 6.10 .117 .2 .7 0
i 2 2.8 1.6 7.00 .117 .2 .7 1
i 2 3.6 1.6 7.02 .117 .2 .7 0
i 2 4   1.6 7.03 .117 .2 .7 1
i 2 4.4 1.6 7.05 .117 .2 .7 0
i 2 4.8 1.6 7.07 .117 .2 .7 1
i 2 5.2 1.6 7.08 .117 .2 .7 0
i 2 5.6 1.6 7.10 .117 .2 .7 1
i 2 6   1.6 8.00 .117 .2 .7 0
i 2 6.4 1.6 8.02 .117 .2 .7 1
i 2 7.2 1.6 8.03 .117 .2 .7 0
i 2 7.6 1.6 8.05 .117 .2 .7 1
i 2 8   1.6 8.07 .117 .2 .7 0
i 2 8.4 1.6 8.08 .117 .2 .7 1
i 2 8.8 1.6 8.10 .117 .2 .7 0
i 2 9.2 1.6 9.00 .117 .2 .7 1
e
</CsScore>
</CsoundSynthesizer>
