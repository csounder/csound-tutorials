<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-phillips-p38.csd: P38
; Dave Phillips. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          zakinit   12, 1

gkchLayer301 init      0
gkchLayer301 chnexport "chLayer301", 2
gkchLayer303 init      0
gkchLayer303 chnexport "chLayer303", 2
gkchLayer305 init      0
gkchLayer305 chnexport "chLayer305", 2
gkchLayer307 init      0
gkchLayer307 chnexport "chLayer307", 2
gkchLayer309 init      0
gkchLayer309 chnexport "chLayer309", 2
gkchLayer311 init      0
gkchLayer311 chnexport "chLayer311", 2

gkchrms300 chnexport "CHRMS300", 2      ; RMS
gkch300_1 chnexport "CH300_1", 2
gkch300_2 chnexport "CH300_2", 2
gkch300_3 chnexport "CH300_3", 2
gkch300_4 chnexport "CH300_4", 2
gkch300_5 chnexport "CH300_5", 2
gkch300_6 chnexport "CH300_6", 2
gkch300_7 chnexport "CH300_7", 2
gkch300_8 chnexport "CH300_8", 2

gkchvol301 chnexport "CHVOL301", 2

gkchrms302 chnexport "CHRMS302", 2      ; RMS
gkch302_1 chnexport "CH302_1", 2
gkch302_2 chnexport "CH302_2", 2
gkch302_3 chnexport "CH302_3", 2
gkch302_4 chnexport "CH302_4", 2
gkch302_5 chnexport "CH302_5", 2
gkch302_6 chnexport "CH302_6", 2
gkch302_7 chnexport "CH302_7", 2
gkch302_8 chnexport "CH302_8", 2

gkchvol303 chnexport "CHVOL303", 2

gkchrms304 chnexport "CHRMS304", 2      ; RMS
gkch304_1 chnexport "CH304_1", 2
gkch304_2 chnexport "CH304_2", 2
gkch304_3 chnexport "CH304_3", 2
gkch304_4 chnexport "CH304_4", 2
gkch304_5 chnexport "CH304_5", 2
gkch304_6 chnexport "CH304_6", 2
gkch304_7 chnexport "CH304_7", 2
gkch304_8 chnexport "CH304_8", 2

gkchvol305 chnexport "CHVOL305", 2

gkchrms306 chnexport "CHRMS306", 2      ; RMS
gkch306_1 chnexport "CH306_1", 2
gkch306_2 chnexport "CH306_2", 2
gkch306_3 chnexport "CH306_3", 2
gkch306_4 chnexport "CH306_4", 2
gkch306_5 chnexport "CH306_5", 2
gkch306_6 chnexport "CH306_6", 2
gkch306_7 chnexport "CH306_7", 2
gkch306_8 chnexport "CH306_8", 2

gkchvol307 chnexport "CHVOL307", 2

gkchrms308 chnexport "CHRMS308", 2      ; RMS
gkch308_1 chnexport "CH308_1", 2
gkch308_2 chnexport "CH308_2", 2
gkch308_3 chnexport "CH308_3", 2
gkch308_4 chnexport "CH308_4", 2
gkch308_5 chnexport "CH308_5", 2
gkch308_6 chnexport "CH308_6", 2
gkch308_7 chnexport "CH308_7", 2
gkch308_8 chnexport "CH308_8", 2

gkchvol309 chnexport "CHVOL309", 2

gkchrms310 chnexport "CHRMS310", 2      ; RMS
gkch310_1 chnexport "CH310_1", 2
gkch310_2 chnexport "CH310_2", 2
gkch310_3 chnexport "CH310_3", 2
gkch310_4 chnexport "CH310_4", 2
gkch310_5 chnexport "CH310_5", 2
gkch310_6 chnexport "CH310_6", 2
gkch310_7 chnexport "CH310_7", 2
gkch310_8 chnexport "CH310_8", 2

gkchvol311 chnexport "CHVOL311", 2

gkMasterClock init      0.1

          opcode    hpkcEnv, k, iki
iamp, klength, ifn xin
ktrigger  metro     klength
reset:
          if (ktrigger < 1) goto contin
          reinit    reset
contin:
kenv      poscil3   iamp, klength, ifn
          rireturn
          xout      kenv
          endop

          opcode    hpkcPluck, a, kkii
klength, kpitch, icps, imode xin
ktrigger  metro     klength
reset:
          if (ktrigger < 1) goto contin
          reinit    reset
contin:
apluck    pluck     1, kpitch, icps, 0, imode
          rireturn
          xout      apluck
          endop

          opcode    hpkWildGrain, a, akkkkiiii
          setksmps  1
asig, kfreq, kpitch, kgrsize, kprate, ifun1, ifun2, ienv, iolaps xin
kwp       init      0
awp       =         kwp
ilen      =         ftlen(ifun1)
kcrx      table     kwp, ifun2
asig      =         asig*kcrx+asig*(kcrx-1)
          tablew    asig, awp, ifun1
ar        syncgrain 1, kfreq, kpitch, kgrsize, kprate, ifun1, ienv, iolaps
amix      =         ar
kwp       =         kwp + 1
          if kwp > ilen then
kwp       =         0
          endif
          xout      amix
          endop

          opcode    hpkcVosim, a, kkkkk
klength, kamp, kpitch, kForm, kPulseFactor xin
ktrigger  metro     klength
reset:
          if (ktrigger < 1) goto contin
          reinit    reset
contin:
; Try for constant ratio burst/silence, and narrowest formant bandwidth
kPulseCount =         (kForm / kpitch)  ; init p10
; Attempt to smooth steps between format bandwidths,
; increasing decay before we are forced to a lower pulse count
kDecay    =         kPulseCount/(kForm % kpitch)
          if (kDecay * kPulseCount) > kamp then
kDecay    =         kamp / kPulseCount
          endif
kDecay    =         0.3 * kDecay
avosim    vosim     kamp, kpitch, kForm, kDecay, kPulseCount, kPulseFactor, 30
          rireturn
          xout      avosim
          endop

          opcode    hpkcVosimScore, a, kkkk
kamp, kpitch, kForm, kPulseFactor xin
; Try for constant ratio burst/silence, and narrowest formant bandwidth
kPulseCount =         (kForm / kpitch)  ; init p10
; Attempt to smooth steps between format bandwidths,
; increasing decay before we are forced to a lower pulse count
kDecay    =         kPulseCount/(kForm % kpitch)
          if (kDecay * kPulseCount) > kamp then
kDecay    =         kamp / kPulseCount
          endif
kDecay    =         0.3 * kDecay
avosim    vosim     kamp, kpitch, kForm, kDecay, kPulseCount, kPulseFactor, 30
          xout      avosim
          endop

          instr     1
          endin

          instr     2
index     tableng   p4
index     =         index - 1           ; start from last point
loop:
ival      table     index, p4
ival      =         ival * ival
          tableiw   ival, index, p4
index     =         index - 1
          if index < 0 igoto endloop
          igoto loop
endloop:
gkMasterClock =         0.1
          endin

          instr     300
gkch300_1 loopseg   0.1, 0, 0.0, 0.0, 0.3575, 0.0802, 0.1425, 1.0, 0.18, 0.084, 0.32, 0.0
gkch300_2 randomi   0, 1, 0.05
gkch300_3 loopseg   0.0333, 0, 0.0, 0.0, 0.155, 0.9962, 0.845, 0.0
gkch300_4 randomi   0, 1, 0.025
gkch300_5 loopseg   0.0222, 0, 0.0, 0.0, 0.185, 0.0687, 0.315, 1.0, 0.3025, 0.1565, 0.1975, 0.0
gkch300_6 randomi   0, 1, 0.02
gkch300_7 loopseg   0.0182, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch300_8 randomi   0, 1, 0.016666666666666666
gkchLayer301 linseg    0.0, 40.0, 1.0, 20.0, 0.0, 10.0, 1.0, 10.0, 0.0, 10.0, 1.0, 30.0, 0.0, 10.0, 0.0, 20.0, 1.0, \
                      20.0, 0.0, 10.0, 1.0, 20.0, 0.0, 30.0, 1.0, 10.0, 0.0, 10.0, 1.0, 40.0, 0.0, 10.0, 0

          endin

          instr     301
gkchLayer301 linseg    0.0, 40.0, 1.0, 20.0, 0.0, 10.0, 1.0, 10.0, 0.0, 10.0, 1.0, 30.0, 0.0, 10.0, 0.0, 20.0, 1.0, \
                      20.0, 0.0, 10.0, 1.0, 20.0, 0.0, 30.0, 1.0, 10.0, 0.0, 10.0, 1.0, 40.0, 0.0, 10.0, 0

gkchrms300 =         gkchLayer301
          endin

          instr     302
gkch302_1 randomi   0, 1, 0.1
gkch302_2 loopseg   0.05, 0, 0.0, 0.0, 0.3575, 0.0802, 0.1425, 1.0, 0.18, 0.084, 0.32, 0.0
gkch302_3 randomi   0, 1, 0.03333333333333333
gkch302_4 loopseg   0.025, 0, 0.0, 0.0, 0.155, 0.9962, 0.845, 0.0
gkch302_5 randomi   0, 1, 0.022222222222222223
gkch302_6 loopseg   0.02, 0, 0.0, 0.0, 0.185, 0.0687, 0.315, 1.0, 0.3025, 0.1565, 0.1975, 0.0
gkch302_7 randomi   0, 1, 0.01818181818181818
gkch302_8 loopseg   0.0167, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkchLayer303 linseg    0.0, 10.0, 0.0, 20.0, 1.0, 20.0, 0.0, 10.0, 1.0, 20.0, 0.0, 30.0, 1.0, 10.0, 0.0, 10.0, 1.0, \
                      20.0, 0.0, 10.0, 1.0, 20.0, 0.0, 10.0, 1.0, 10.0, 0.0, 10.0, 1.0, 30.0, 0.0, 10.0, 1.0, 40.0, \
                      0.0, 10.0, 0

          endin

          instr     303
gkchLayer303 linseg    0.0, 10.0, 0.0, 20.0, 1.0, 20.0, 0.0, 10.0, 1.0, 20.0, 0.0, 30.0, 1.0, 10.0, 0.0, 10.0, 1.0, \
                      20.0, 0.0, 10.0, 1.0, 20.0, 0.0, 10.0, 1.0, 10.0, 0.0, 10.0, 1.0, 30.0, 0.0, 10.0, 1.0, 40.0, \
                      0.0, 10.0, 0

gkchrms302 =         gkchLayer303
          endin

          instr     304
gkch304_1 randomi   0, 1, 1.0
gkch304_2 randomh   0, 1, 0.2
gkch304_3 randomi   0, 1, 0.1
gkch304_4 randomh   0, 1, 0.05
gkch304_5 randomi   0, 1, 0.03333333333333333
gkch304_6 randomh   0, 1, 0.025
gkch304_7 randomi   0, 1, 0.02
gkch304_8 randomh   0, 1, 0.016666666666666666
gkchLayer305 linseg    0.0, 49.799800872802734, 0.3849000036716461, 15.200199127197266, 0.0, 44.64689636230469, \
                      0.6216999888420105, 15.353103637695312, 0.0, 20.0, 0.0, 5.0, 0.0, 5.0, 0.0, 40.049102783203125, \
                      0.5921000242233276, 24.950897216796875, 0.0, 34.89630126953125, 0.41449999809265137, \
                      20.10369873046875, 0.0, 5.0, 0.0, 5.0, 0.0, 5.0, 0.0, 10.0, 0

          endin

          instr     305
          if gkchLayer305 == 0 goto noplay
kvar87    =         gkch304_6 * 2.0+5.0
kvar88    =         gkch304_4 * 2.0+6.0
kvar89    =         gkch304_2 * 2.0+7.0
kvar92    =         gkch304_6 * 5.0+7.0
kvar97    =         gkch304_4 * 24.0
kvar98    =         gkch304_4
kvar115   =         gkch304_2 * 24.0
kvar116   =         gkch304_2
kfseq     randomi   8.5, 1.0 * 8.5, .31
aenv      poscil3   1, kfseq, 125
aenvf     poscil3   1, kfseq, 126
kenv      downsamp  aenv
kenvf     downsamp  aenvf
kbasea    =         int(kvar87)
kbaseb    =         int(kvar88)
kbasec    =         int(kvar89)
kstep     =         int(kvar92)
          tablew    kbasea + int(0.7) * 0.01, 0, 127
          tablew    0.75, 0, 128
          tablew    kbaseb + int(12.0) * 0.01, 1, 127
          tablew    0.85, 1, 128
          tablew    kbasec + int(kvar97) * 0.01, 2, 127
          tablew    kvar98, 2, 128
          tablew    kbasea + int(7.0) * 0.01, 3, 127
          tablew    0.7, 3, 128
          tablew    kbaseb + int(12.0) * 0.01, 4, 127
          tablew    0.6, 4, 128
          tablew    kbasec + int(14.0) * 0.01, 5, 127
          tablew    0.65, 5, 128
          tablew    kbasea + int(12.0) * 0.01, 6, 127
          tablew    0.75, 6, 128
          tablew    kbaseb + int(7.0) * 0.01, 7, 127
          tablew    0.8, 7, 128
          tablew    kbasec + int(0.0) * 0.01, 8, 127
          tablew    0.85, 8, 128
          tablew    kbasea + int(12.0) * 0.01, 9, 127
          tablew    0.85, 9, 128
          tablew    kbaseb + int(12.0) * 0.01, 10, 127
          tablew    0.9, 10, 128
          tablew    kbasec + int(kvar115) * 0.01, 11, 127
          tablew    kvar116, 11, 128
          tablew    kbasea + int(1.0) * 0.01, 12, 127
          tablew    1.0, 12, 128
          tablew    kbaseb + int(1.0) * 0.01, 13, 127
          tablew    1.0, 13, 128
          tablew    kbasec + int(1.0) * 0.01, 14, 127
          tablew    1.0, 14, 128
          tablew    kbasea + int(1.0) * 0.01, 15, 127
          tablew    1.0, 15, 128
kclock    phasor    (kfseq / kstep)
kval      table     kclock * kstep, 127, 0, 0, 1
kpitchA   =         cpspch(kval)
kampA     table     kclock * kstep, 128, 0, 0, 1
kvar84    =         gkch304_8 * 0.15000000000000002+0.85
asigel    =         0
asiger    =         0
asigelsum =         0
asigersum =         0
asigelg   =         asigel
asigerg   =         asiger
kvar136   =         gkch304_7 * 0.09999999999999998+0.9
asigelin  =         asigel
asigerin  =         asiger
kvar138   =         gkch304_4 * 7400.0+100.0
kvar139   =         gkch304_6 * 5000.0
kvar140   =         gkch304_5 * 2.4+0.1
kvar137   randomi   kvar138, kvar139 + kvar138, kvar140
kvar143   =         gkch304_6 * 0.39999999999999997+0.3
kvar144   =         gkch304_4 * 0.19999999999999996+0.4
kvar145   =         gkch304_5 * 1.9+0.1
kvar142   randomi   kvar143, kvar144 + kvar143, kvar145
kvar141   =         gkch304_8 * 600.0+100.0
kCutoff   =         kenvf * kvar141 + kvar137
kvar146   =         gkch304_8 * 0.35
kResonance =         kenvf * kvar146 + kvar142
kResonance limit     kResonance, 0, .99
          denorm    asigel
asigel    moogladder asigel, kCutoff, kResonance
asiger    =         asigel
asigel    =         asigel * kvar136 + asigelin * ( 1 - kvar136 )
asiger    =         asiger * kvar136 + asigerin * ( 1 - kvar136 )
asigel    ntrpol    asigelg, asigel, kvar84
asiger    ntrpol    asigerg, asiger, kvar84
kampout   =         gkchLayer305 * 0.8
kampreverb =         gkchLayer305 * 0.7
asigMixL  =         asigel * kampout
asigMixR  =         asiger * kampout
asigMixLReverb =         asigel * kampreverb
asigMixRReverb =         asiger * kampreverb
          zawm      asigMixLReverb, 1
          zawm      asigMixRReverb, 2
          zawm      asigMixL, 3
          zawm      asigMixR, 4
krms      rms       (asigMixL + asigMixLReverb + asigMixR + asigMixRReverb) * 20000.0
krms      portk     krms, 0.5
gkchrms304 =         krms / 5000.0
noplay:
          endin

          instr     306
gkch306_1 randomi   0, 1, 1.0
gkch306_2 randomh   0, 1, 0.2
gkch306_3 randomi   0, 1, 0.1
gkch306_4 randomh   0, 1, 0.05
gkch306_5 randomi   0, 1, 0.03333333333333333
gkch306_6 randomh   0, 1, 0.025
gkch306_7 randomi   0, 1, 0.02
gkch306_8 randomh   0, 1, 0.016666666666666666
gkchLayer307 linseg    0.0, 29.268299102783203, 0.4675999879837036, 35.7317008972168, 0.0, 24.33380126953125, \
                      0.5564000010490417, 35.66619873046875, 0.0, 25.0, 0.0, 5.0, 0.0, 29.346603393554688, \
                      0.6155999898910522, 35.65339660644531, 0.0, 24.412094116210938, 0.3492000102996826, \
                      35.58790588378906, 0.0, 5.0, 0.0, 5.0, 0.0, 10.0, 0

          endin

          instr     307
          if gkchLayer307 == 0 goto noplay
kvar150   =         gkch306_4 * 2.0+5.0
kvar151   =         gkch306_2 * 2.0+6.0
kvar152   =         gkch306_6 * 2.0+7.0
kvar155   =         gkch306_4 * 5.0+7.0
kvar160   =         gkch306_2 * 24.0
kvar161   =         gkch306_2
kvar178   =         gkch306_4 * 24.0
kvar179   =         gkch306_4
kfseq     randomi   8.5, 1.0 * 8.5, .31
aenv      poscil3   1, kfseq, 130
aenvf     poscil3   1, kfseq, 131
kenv      downsamp  aenv
kenvf     downsamp  aenvf
kbasea    =         int(kvar150)
kbaseb    =         int(kvar151)
kbasec    =         int(kvar152)
kstep     =         int(kvar155)
          tablew    kbasea + int(0.7) * 0.01, 0, 132
          tablew    0.75, 0, 133
          tablew    kbaseb + int(12.0) * 0.01, 1, 132
          tablew    0.85, 1, 133
          tablew    kbasec + int(kvar160) * 0.01, 2, 132
          tablew    kvar161, 2, 133
          tablew    kbasea + int(7.0) * 0.01, 3, 132
          tablew    0.7, 3, 133
          tablew    kbaseb + int(12.0) * 0.01, 4, 132
          tablew    0.6, 4, 133
          tablew    kbasec + int(14.0) * 0.01, 5, 132
          tablew    0.65, 5, 133
          tablew    kbasea + int(12.0) * 0.01, 6, 132
          tablew    0.75, 6, 133
          tablew    kbaseb + int(7.0) * 0.01, 7, 132
          tablew    0.8, 7, 133
          tablew    kbasec + int(0.0) * 0.01, 8, 132
          tablew    0.85, 8, 133
          tablew    kbasea + int(12.0) * 0.01, 9, 132
          tablew    0.85, 9, 133
          tablew    kbaseb + int(12.0) * 0.01, 10, 132
          tablew    0.9, 10, 133
          tablew    kbasec + int(kvar178) * 0.01, 11, 132
          tablew    kvar179, 11, 133
          tablew    kbasea + int(1.0) * 0.01, 12, 132
          tablew    1.0, 12, 133
          tablew    kbaseb + int(1.0) * 0.01, 13, 132
          tablew    1.0, 13, 133
          tablew    kbasec + int(1.0) * 0.01, 14, 132
          tablew    1.0, 14, 133
          tablew    kbasea + int(1.0) * 0.01, 15, 132
          tablew    1.0, 15, 133
kclock    phasor    (kfseq / kstep)
kval      table     kclock * kstep, 132, 0, 0, 1
kpitchA   =         cpspch(kval)
kampA     table     kclock * kstep, 133, 0, 0, 1
kvar147   =         gkch306_8 * 0.15000000000000002+0.85
asigel    =         0
asiger    =         0
asigelsum =         0
asigersum =         0
kvar196   =         gkch306_6 * 100.0
kvar197   =         gkch306_4 * 50.0
kvar198   =         gkch306_5 * 2.9+0.1
kvar195   randomi   kvar196, kvar197 + kvar196, kvar198
kfj       jitter    0.0, 3, 1.0
kvar189   =         gkch306_3
kvar190   =         gkch306_5
kvar191   =         gkch306_7 * 1.9+0.1
kvar188   randomi   kvar189, kvar190 + kvar189, kvar191
kpan      limit     kvar188, 0, 1
ilwave    tableng   134
aphasor   phasor    kpitchA + kfj + kvar195
ascaled   =         aphasor * ilwave
atable    table3    ascaled, 134
aom       =         aenv * atable * kampA
aom       =         aom * 1.0
asigel, asiger pan2      aom, kpan, 1
asigelg   =         asigel
asigerg   =         asiger
kvar199   =         gkch306_7 * 0.09999999999999998+0.9
asigelin  =         asigel
asigerin  =         asiger
kvar201   =         gkch306_6 * 7400.0+100.0
kvar202   =         gkch306_4 * 5000.0
kvar203   =         gkch306_5 * 2.4+0.1
kvar200   randomi   kvar201, kvar202 + kvar201, kvar203
kvar206   =         gkch306_4 * 0.39999999999999997+0.3
kvar207   =         gkch306_6 * 0.19999999999999996+0.4
kvar208   =         gkch306_5 * 1.9+0.1
kvar205   randomi   kvar206, kvar207 + kvar206, kvar208
kvar204   =         gkch306_8 * 600.0+100.0
kCutoff   =         kenvf * kvar204 + kvar200
kvar209   =         gkch306_8 * 0.35
kResonance =         kenvf * kvar209 + kvar205
kResonance limit     kResonance, 0, .99
          denorm    asigel
asigel    moogladder asigel, kCutoff, kResonance
asiger    =         asigel
asigel    =         asigel * kvar199 + asigelin * ( 1 - kvar199 )
asiger    =         asiger * kvar199 + asigerin * ( 1 - kvar199 )
asigel    ntrpol    asigelg, asigel, kvar147
asiger    ntrpol    asigerg, asiger, kvar147
kampout   =         gkchLayer307 * 0.8
kampreverb =         gkchLayer307 * 0.7
asigMixL  =         asigel * kampout
asigMixR  =         asiger * kampout
asigMixLReverb =         asigel * kampreverb
asigMixRReverb =         asiger * kampreverb
          zawm      asigMixLReverb, 1
          zawm      asigMixRReverb, 2
          zawm      asigMixL, 3
          zawm      asigMixR, 4
krms      rms       (asigMixL + asigMixLReverb + asigMixR + asigMixRReverb) * 20000.0
krms      portk     krms, 0.5
gkchrms306 =         krms / 5000.0
noplay:
          endin

          instr     308
gkch308_1 randomi   0, 1, 1.0
gkch308_2 randomh   0, 1, 0.2
gkch308_3 randomi   0, 1, 0.1
gkch308_4 randomh   0, 1, 0.05
gkch308_5 randomi   0, 1, 0.03333333333333333
gkch308_6 randomh   0, 1, 0.025
gkch308_7 randomi   0, 1, 0.02
gkch308_8 randomh   0, 1, 0.016666666666666666
gkchLayer309 linseg    0.0, 64.87079620361328, 0.5206999778747559, 60.12920379638672, 0.0, 15.0, 0.0, 5.0, 0.0, \
                      74.73060607910156, 0.609499990940094, 65.26939392089844, 0.0, 5.0, 0.0, 10.0, 0

          endin

          instr     309
          if gkchLayer309 == 0 goto noplay
kvar213   =         gkch308_2 * 2.0+5.0
kvar214   =         gkch308_6 * 2.0+6.0
kvar215   =         gkch308_4 * 2.0+7.0
kvar218   =         gkch308_8 * 5.0+7.0
kvar227   =         gkch308_4 * 24.0
kvar228   =         gkch308_4
kvar237   =         gkch308_2 * 24.0
kvar238   =         gkch308_2
kfseq     randomi   8.5, 1.0 * 8.5, .31
aenv      poscil3   1, kfseq, 135
aenvf     poscil3   1, kfseq, 136
kenv      downsamp  aenv
kenvf     downsamp  aenvf
kbasea    =         int(kvar213)
kbaseb    =         int(kvar214)
kbasec    =         int(kvar215)
kstep     =         int(kvar218)
          tablew    kbasea + int(0.7) * 0.01, 0, 137
          tablew    0.75, 0, 138
          tablew    kbaseb + int(12.0) * 0.01, 1, 137
          tablew    0.85, 1, 138
          tablew    kbasec + int(12.0) * 0.01, 2, 137
          tablew    0.8, 2, 138
          tablew    kbasea + int(0.0) * 0.01, 3, 137
          tablew    0.7, 3, 138
          tablew    kbaseb + int(kvar227) * 0.01, 4, 137
          tablew    kvar228, 4, 138
          tablew    kbasec + int(12.0) * 0.01, 5, 137
          tablew    0.65, 5, 138
          tablew    kbasea + int(12.0) * 0.01, 6, 137
          tablew    0.75, 6, 138
          tablew    kbaseb + int(0.0) * 0.01, 7, 137
          tablew    0.8, 7, 138
          tablew    kbasec + int(12.0) * 0.01, 8, 137
          tablew    0.85, 8, 138
          tablew    kbasea + int(kvar237) * 0.01, 9, 137
          tablew    kvar238, 9, 138
          tablew    kbaseb + int(0.0) * 0.01, 10, 137
          tablew    0.9, 10, 138
          tablew    kbasec + int(12.0) * 0.01, 11, 137
          tablew    0.8, 11, 138
          tablew    kbasea + int(1.0) * 0.01, 12, 137
          tablew    1.0, 12, 138
          tablew    kbaseb + int(1.0) * 0.01, 13, 137
          tablew    1.0, 13, 138
          tablew    kbasec + int(1.0) * 0.01, 14, 137
          tablew    1.0, 14, 138
          tablew    kbasea + int(1.0) * 0.01, 15, 137
          tablew    1.0, 15, 138
kclock    phasor    (kfseq / kstep)
kval      table     kclock * kstep, 137, 0, 0, 1
kpitchA   =         cpspch(kval)
kampA     table     kclock * kstep, 138, 0, 0, 1
kvar210   =         gkch308_8 * 0.15000000000000002+0.85
asigel    =         0
asiger    =         0
asigelsum =         0
asigersum =         0
kvar257   =         gkch308_4 * 1300.0+900.0
kvar258   =         gkch308_6 * 650.0+450.0
kvar259   =         gkch308_5 * 1.4+0.1
kvar256   randomi   kvar257, kvar258 + kvar257, kvar259
kvar261   =         gkch308_8 * 0.1+0.1
kvar260   =         gkch308_8 * 1100.0+900.0
kfj       jitter    1.0, 3, 3.0
kvar252   =         gkch308_7
kvar253   =         gkch308_5
kvar254   =         gkch308_3 * 0.9+0.1
kvar251   randomi   kvar252, kvar253 + kvar252, kvar254
kpan      limit     kvar251, 0, 1
am        vco2      kampA, kpitchA + kfj, 0, .5
am        =         aenv * am
aom       moogladder am, kvar260 + kvar256 * kenvf, kvar261
aom       =         aom * 1.0
asigel, asiger pan2      aom, kpan, 1
asigelg   =         asigel
asigerg   =         asiger
kvar264   =         gkch308_7 * 0.0899048305693122+0.9100951694306878
asigelin  =         asigel
asigerin  =         asiger
kvar266   =         gkch308_4 * 7200.0+300.0
kvar267   =         gkch308_6 * 4900.0+100.0
kvar268   =         gkch308_5 * 2.0+0.5
kvar265   randomi   kvar266, kvar267 + kvar266, kvar268
kvar271   =         gkch308_6 * 0.39999999999999997+0.3
kvar272   =         gkch308_4 * 0.19999999999999996+0.4
kvar273   =         gkch308_5 * 1.9+0.1
kvar270   randomi   kvar271, kvar272 + kvar271, kvar273
kvar269   =         gkch308_8 * 400.0+300.0
kCutoff   =         kenvf * kvar269 + kvar265
kvar274   =         gkch308_8 * 0.35
kResonance =         kenvf * kvar274 + kvar270
kResonance limit     kResonance, 0, .99
          denorm    asigel, asiger
asigel    moogladder asigel, kCutoff, kResonance
asiger    moogladder asiger, kCutoff, kResonance
asigel    =         asigel * kvar264 + asigelin * ( 1 - kvar264 )
asiger    =         asiger * kvar264 + asigerin * ( 1 - kvar264 )
asigel    ntrpol    asigelg, asigel, kvar210
asiger    ntrpol    asigerg, asiger, kvar210
kampout   =         gkchLayer309 * 0.8
kampreverb =         gkchLayer309 * 0.7
asigMixL  =         asigel * kampout
asigMixR  =         asiger * kampout
asigMixLReverb =         asigel * kampreverb
asigMixRReverb =         asiger * kampreverb
          zawm      asigMixLReverb, 1
          zawm      asigMixRReverb, 2
          zawm      asigMixL, 3
          zawm      asigMixR, 4
krms      rms       (asigMixL + asigMixLReverb + asigMixR + asigMixRReverb) * 20000.0
krms      portk     krms, 0.5
gkchrms308 =         krms / 5000.0
noplay:
          endin

          instr     310
gkch310_1 randomi   0, 1, 1.0
gkch310_2 randomh   0, 1, 0.2
gkch310_3 randomi   0, 1, 0.1
gkch310_4 randomh   0, 1, 0.05
gkch310_5 randomi   0, 1, 0.03333333333333333
gkch310_6 randomh   0, 1, 0.025
gkch310_7 randomi   0, 1, 0.02
gkch310_8 randomh   0, 1, 0.016666666666666666
gkchLayer311 linseg    0.0, 110.0, 1.0, 90.0, 0.0, 59.701507568359375, 0.6330000162124634, 40.298492431640625, 0

          endin

          instr     311
          if gkchLayer311 == 0 goto noplay
kvar278   =         gkch310_6 * 2.0+5.0
kvar279   =         gkch310_4 * 2.0+6.0
kvar280   =         gkch310_2 * 2.0+7.0
kvar290   =         gkch310_4 * 24.0
kvar291   =         gkch310_4
kvar304   =         gkch310_2 * 24.0
kvar305   =         gkch310_2
kfseq     randomi   0.01, 1.0 * 0.01, .31
aenv      poscil3   1, kfseq, 139
aenvf     poscil3   1, kfseq, 140
kenv      downsamp  aenv
kenvf     downsamp  aenvf
kbasea    =         int(kvar278)
kbaseb    =         int(kvar279)
kbasec    =         int(kvar280)
          tablew    kbasea + int(0.7) * 0.01, 0, 141
          tablew    0.75, 0, 144
          tablew    kbaseb + int(12.0) * 0.01, 0, 142
          tablew    0.85, 0, 145
          tablew    kbasec + int(5.0) * 0.01, 0, 143
          tablew    0.8, 0, 146
          tablew    kbasea + int(kvar290) * 0.01, 1, 141
          tablew    kvar291, 1, 144
          tablew    kbaseb + int(7.0) * 0.01, 1, 142
          tablew    0.6, 1, 145
          tablew    kbasec + int(12.0) * 0.01, 1, 143
          tablew    0.65, 1, 146
          tablew    kbasea + int(7.0) * 0.01, 2, 141
          tablew    0.75, 2, 144
          tablew    kbaseb + int(14.0) * 0.01, 2, 142
          tablew    0.8, 2, 145
          tablew    kbasec + int(5.0) * 0.01, 2, 143
          tablew    0.85, 2, 146
          tablew    kbasea + int(14.0) * 0.01, 3, 141
          tablew    0.85, 3, 144
          tablew    kbaseb + int(kvar304) * 0.01, 3, 142
          tablew    kvar305, 3, 145
          tablew    kbasec + int(7.0) * 0.01, 3, 143
          tablew    0.8, 3, 146
kclock    phasor    (kfseq / 4)
kclock    =         kclock * 4
kval      table     kclock, 141, 0, 0, 1
kpitchA   =         cpspch(kval)
kampA     table     kclock, 144, 0, 0, 1
kval      table     kclock, 142, 0, 0, 1
kpitchB   =         cpspch(kval)
kampB     table     kclock, 145, 0, 0, 1
kval      table     kclock, 143, 0, 0, 1
kpitchC   =         cpspch(kval)
kampC     table     kclock, 146, 0, 0, 1
kvar275   =         gkch310_8 * 0.15000000000000002+0.85
asigel    =         0
asiger    =         0
asigelsum =         0
asigersum =         0
kvar322   =         gkch310_4 * 1300.0+900.0
kvar323   =         gkch310_6 * 550.0+450.0
kvar324   =         gkch310_5 * 1.4+0.1
kvar321   randomi   kvar322, kvar323 + kvar322, kvar324
kvar326   =         gkch310_8 * 0.15+0.1
kvar325   =         gkch310_8 * 1100.0+900.0
kfj       jitter    1.0, 3, 3.0
kvar317   =         gkch310_7
kvar318   =         gkch310_5
kvar319   =         gkch310_3 * 0.9+0.1
kvar316   randomi   kvar317, kvar318 + kvar317, kvar319
kpan      limit     kvar316, 0, 1
ifenvo_1  ftgen     0, 0, 8192, 7, 0, 4141, 1, 2025, 0.5, 2026, 0
aenvo1    poscil3   1, kfseq, ifenvo_1
an1       vco2      kampA, kpitchA + kfj, 0, .5
an2       vco2      kampB, kpitchB + kfj, 0, .5
an3       vco2      kampC, kpitchC + kfj, 0, .5
am        =         aenvo1 * (an1+an2+an3) * .333333333333333
aom       moogladder am, kvar325 + kvar321 * kenvf, kvar326
aom       =         aom * 1.0
asigel, asiger pan2      aom, kpan, 1
asigelg   =         asigel
asigerg   =         asiger
kvar329   =         gkch310_7 * 0.0899048305693122+0.9100951694306878
asigelin  =         asigel
asigerin  =         asiger
kvar331   =         gkch310_4 * 7400.0+100.0
kvar332   =         gkch310_6 * 5000.0
kvar333   =         gkch310_5 * 2.4+0.1
kvar330   randomi   kvar331, kvar332 + kvar331, kvar333
kvar336   =         gkch310_6 * 0.7
kvar337   =         gkch310_4 * 0.6
kvar338   =         gkch310_5 * 1.9+0.1
kvar335   randomi   kvar336, kvar337 + kvar336, kvar338
kvar334   =         gkch310_8 * 600.0+100.0
kCutoff   =         kenvf * kvar334 + kvar330
kvar339   =         gkch310_8 * 0.10057135990687804
kResonance =         kenvf * kvar339 + kvar335
kResonance limit     kResonance, 0, .99
          denorm    asigel, asiger
asigel    moogladder asigel, kCutoff, kResonance
asiger    moogladder asiger, kCutoff, kResonance
asigel    =         asigel * kvar329 + asigelin * ( 1 - kvar329 )
asiger    =         asiger * kvar329 + asigerin * ( 1 - kvar329 )
asigel    ntrpol    asigelg, asigel, kvar275
asiger    ntrpol    asigerg, asiger, kvar275
kampout   =         gkchLayer311 * 0.8
kampreverb =         gkchLayer311 * 0.7
asigMixL  =         asigel * kampout
asigMixR  =         asiger * kampout
asigMixLReverb =         asigel * kampreverb
asigMixRReverb =         asiger * kampreverb
          zawm      asigMixLReverb, 1
          zawm      asigMixRReverb, 2
          zawm      asigMixL, 3
          zawm      asigMixR, 4
krms      rms       (asigMixL + asigMixLReverb + asigMixR + asigMixRReverb) * 20000.0
krms      portk     krms, 0.5
gkchrms310 =         krms / 5000.0
noplay:
          endin

          instr     400
asigl     zar       1
asigr     zar       2
          denorm    asigl, asigr
ao1, ao2  reverbsc  asigl, asigr, 0.9, 8000
          zawm      ao1, 3
          zawm      ao2, 4
          endin

          instr     401
asigl     zar       3
asigr     zar       4
asigld    dcblock   asigl
asigrd    dcblock   asigr
asigl     =         asigld * 20000.0
asigr     =         asigrd * 20000.0
asiglo    clip      asigl, 2, 32000
asigro    clip      asigr, 2, 32000
          outs      (asiglo/4749)*0.716, (asigro/4749)*0.716
          zacl      0, 12
          endin
</CsInstruments>
<CsScore>
f 10 0 65536 10 1
f 11 0 131072 19 1 1 270 1
f 12 0 4096 6 0 64 1 448 0
f 13 0 4096 6 0 128 1 384 0
f 14 0 8192 5 1 1024 100 7168 1
f 15 0 8192 5 1 2048 100 6144 1
f 16 0 8192 5 1 6144 100 2048 1
f 17 0 8192 5 1 1024 100 1024 50 6144 1
f 18 0 8192 5 1 2048 100 1024 50 5120 1
f 19 0 8192 5 1 3072 100 1024 50 4096 1
f 20 0 8192 5 1 4096 100 1024 50 3072 1
f 21 0 8192 19 1 1 270 1
f 22 0 16384 19 1 1 260 1
f 30 0 32768 9 0.5 1 0  ; half sine wave
f 31 0 1024 19 0.5 0.5 270 0.5  ; EXPONENTIAL CURVE USED TO DEFINE THE ENVELOPE SHAPE OF FOF PULSES
; Bass
f 32 0 32768 -7 600 10922 400 10922 250 10924 350  ; Freq
f 33 0 32768 -7 1040 10922 1620 10922 1750 10924 600
f 34 0 32768 -7 2250 10922 2400 10922 2600 10924 2400
f 35 0 32768 -7 2450 10922 2800 10922 3050 10924 2675
f 36 0 32768 -7 2750 10922 3100 10922 3340 10924 2950
f 37 0 32768 -7 0 10922 0 10922 0 10924 0  ; Db
f 38 0 32768 -7 -7 10922 -12 10922 -30 10924 -20
f 39 0 32768 -7 -9 10922 -9 10922 -16 10924 -32
f 40 0 32768 -7 -9 10922 -12 10922 -22 10924 -28
f 41 0 32768 -7 -20 10922 -18 10922 -28 10924 -36
f 42 0 32768 -7 60 10922 40 10922 60 10924 40  ; Bandwith
f 43 0 32768 -7 70 10922 80 10922 90 10924 80
f 44 0 32768 -7 110 10922 100 10922 100 10924 100
f 45 0 32768 -7 120 10922 120 10922 120 10924 120
f 46 0 32768 -7 130 10922 120 10922 120 10924 120
; Tenor
f 47 0 32768 -7 650 8192 400 8192 290 8192 400 8192 350  ; Freq
f 48 0 32768 -7 1080 8192 1700 8192 1870 8192 800 8192 600
f 49 0 32768 -7 2650 8192 2600 8192 2800 8192 2600 8192 2700
f 50 0 32768 -7 2900 8192 3200 8192 3250 8192 2800 8192 2900
f 51 0 32768 -7 3250 8192 3580 8192 3540 8192 3000 8192 3300
f 52 0 32768 -7 0 8192 0 8192 0 8192 0 8192 0  ; Db
f 53 0 32768 -7 -6 8192 -14 8192 -15 8192 -10 8192 -20
f 54 0 32768 -7 -7 8192 -12 8192 -18 8192 -12 8192 -17
f 55 0 32768 -7 -8 8192 -14 8192 -20 8192 -12 8192 -14
f 56 0 32768 -7 -22 8192 -20 8192 -30 8192 -26 8192 -26
f 57 0 32768 -7 80 8192 70 8192 40 8192 40 8192 40  ; Bandwidth
f 58 0 32768 -7 90 8192 80 8192 90 8192 80 8192 60
f 59 0 32768 -7 120 8192 100 8192 100 8192 100 8192 100
f 60 0 32768 -7 130 8192 120 8192 120 8192 120 8192 120
f 61 0 32768 -7 140 8192 120 8192 120 8192 120 8192 120
; Counter Tenor
f 62 0 32768 -7 660 8192 440 8192 270 8192 430 8192 370  ; Freq
f 63 0 32768 -7 1120 8192 1800 8192 1850 8192 820 8192 630
f 64 0 32768 -7 2750 8192 2700 8192 2900 8192 2700 8192 2750
f 65 0 32768 -7 3000 8192 3000 8192 3350 8192 3000 8192 3000
f 66 0 32768 -7 3350 8192 3300 8192 3590 8192 3300 8192 3400
f 67 0 32768 -7 0 8192 0 8192 0 8192 0 8192 0  ; Db
f 68 0 32768 -7 -6 8192 -14 8192 -24 8192 -10 8192 -20
f 69 0 32768 -7 -23 8192 -18 8192 -24 8192 -26 8192 -23
f 70 0 32768 -7 -24 8192 -20 8192 -36 8192 -22 8192 -30
f 71 0 32768 -7 -38 8192 -20 8192 -36 8192 -34 8192 -30
f 72 0 32768 -7 80 8192 70 8192 40 8192 40 8192 40  ; Bandwidth
f 73 0 32768 -7 90 8192 80 8192 90 8192 80 8192 60
f 74 0 32768 -7 120 8192 100 8192 100 8192 100 8192 100
f 75 0 32768 -7 130 8192 120 8192 120 8192 120 8192 120
f 76 0 32768 -7 140 8192 120 8192 120 8192 120 8192 120
; Alto
f 77 0 32768 -7 800 8192 400 8192 350 8192 450 8192 325  ; Freq
f 78 0 32768 -7 1150 8192 1600 8192 1700 8192 800 8192 700
f 79 0 32768 -7 2800 8192 2700 8192 2700 8192 2830 8192 2530
f 80 0 32768 -7 3500 8192 3300 8192 3700 8192 3500 8192 2500
f 81 0 32768 -7 4950 8192 4950 8192 4950 8192 4950 8192 4950
f 82 0 32768 -7 0 8192 0 8192 0 8192 0 8192 0  ; Db
f 83 0 32768 -7 -4 8192 -24 8192 -20 8192 -9 8192 -12
f 84 0 32768 -7 -20 8192 -30 8192 -30 8192 -16 8192 -30
f 85 0 32768 -7 -36 8192 -35 8192 -36 8192 -28 8192 -40
f 86 0 32768 -7 -60 8192 -60 8192 -60 8192 -55 8192 -64
f 87 0 32768 -7 50 8192 60 8192 50 8192 70 8192 50  ; Bandwidth
f 88 0 32768 -7 60 8192 80 8192 100 8192 80 8192 60
f 89 0 32768 -7 170 8192 120 8192 120 8192 100 8192 170
f 90 0 32768 -7 180 8192 150 8192 150 8192 130 8192 180
f 91 0 32768 -7 200 8192 200 8192 200 8192 135 8192 200
; Soprano
f 92 0 32768 -7 800 8192 350 8192 270 8192 450 8192 325  ; Freq
f 93 0 32768 -7 1150 8192 2000 8192 2140 8192 800 8192 700
f 94 0 32768 -7 2900 8192 2800 8192 2950 8192 2830 8192 2700
f 95 0 32768 -7 3900 8192 3600 8192 3900 8192 3800 8192 3800
f 96 0 32768 -7 4950 8192 4950 8192 4950 8192 4950 8192 4950
f 97 0 32768 -7 0 8192 0 8192 0 8192 0 8192 0
f 98 0 32768 -7 -6 8192 -20 8192 -12 8192 -11 8192 -16
f 99 0 32768 -7 -32 8192 -15 8192 -26 8192 -22 8192 -35
f 100 0 32768 -7 -20 8192 -40 8192 -26 8192 -22 8192 -40
f 101 0 32768 -7 -50 8192 -56 8192 -44 8192 -50 8192 -60
f 102 0 32768 -7 80 8192 60 8192 60 8192 70 8192 50  ; Bandwidth
f 103 0 32768 -7 90 8192 90 8192 90 8192 80 8192 60
f 104 0 32768 -7 120 8192 100 8192 100 8192 100 8192 170
f 105 0 32768 -7 130 8192 150 8192 120 8192 130 8192 180
f 106 0 32768 -7 140 8192 200 8192 120 8192 135 8192 200
f 107 0 8192 7 0 2788 1 1487 0.332568788406033 3917 0  ; env Amp
f 108 0 8192 7 0 3028 1 1480 0.2362385161265557 3684 0  ; env filter
f 116 0 8192 7 0 2788 1 1487 0.332568788406033 3917 0  ; env Amp
f 117 0 8192 7 0 3028 1 1480 0.2362385161265557 3684 0  ; env filter
f 125 0 8192 7 0 81 1 5677 0.3 2434 0  ; env Amp
f 126 0 8192 7 0 81 1 1622 0.8 6489 0  ; env filter
f 127 0 16 -2 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
f 128 0 16 -2 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
f 130 0 8192 7 0 81 1 5677 0.3 2434 0  ; env Amp
f 131 0 8192 7 0 81 1 1622 0.8 6489 0  ; env filter
f 132 0 16 -2 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
f 133 0 16 -2 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
f 134 0 2048.0 1 "Gong.aif" 0 0 0
f 135 0 8192 7 0 81 1 5677 0.3 2434 0  ; env Amp
f 136 0 8192 7 0 81 1 1622 0.8 6489 0  ; env filter
f 137 0 16 -2 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
f 138 0 16 -2 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
f 139 0 8192 7 0 4096 1 2867 0.3 1229 0  ; env Amp
f 140 0 8192 7 0 4096 1 819 0.8 3277 0  ; env filter
f 141 0 4 -2 0 0 0 0
f 144 0 4 -2 0 0 0 0
f 142 0 4 -2 0 0 0 0
f 145 0 4 -2 0 0 0 0
f 143 0 4 -2 0 0 0 0
f 146 0 4 -2 0 0 0 0
i 2   0   300 30
i 300 0.0 300
i 301 0.0 300
i 302 0.0 300
i 303 0.0 300
i 304 0.0 300
i 305 0.0 300
i 306 0.0 300
i 307 0.0 300
i 308 0.0 300
i 309 0.0 300
i 310 0.0 300
i 311 0.0 300
i 400 0   300
i 401 0   300
</CsScore>
</CsoundSynthesizer>
