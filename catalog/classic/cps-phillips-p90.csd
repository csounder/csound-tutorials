<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-phillips-p90.csd: P90
; Dave Phillips. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          zakinit   10, 1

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
gkchLayer313 init      0
gkchLayer313 chnexport "chLayer313", 2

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

gkchrms312 chnexport "CHRMS312", 2      ; RMS
gkch312_1 chnexport "CH312_1", 2
gkch312_2 chnexport "CH312_2", 2
gkch312_3 chnexport "CH312_3", 2
gkch312_4 chnexport "CH312_4", 2
gkch312_5 chnexport "CH312_5", 2
gkch312_6 chnexport "CH312_6", 2
gkch312_7 chnexport "CH312_7", 2
gkch312_8 chnexport "CH312_8", 2

gkchvol313 chnexport "CHVOL313", 2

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

          opcode    filterBank, a, akkkiip
asig, klow, krange, kres, ifn, inum, icount xin
          if icount>inum goto out
ain       filterBank asig, klow, krange, kres, ifn, inum, icount+1
out:
kcf       =         klow + ((krange/inum)* (icount-1))
kscale    table     icount-1, ifn
abp       butterbp  asig, kcf, kcf * kres
aout      =         ain+ abp* kscale
          xout      aout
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
gkch300_1 randomh   0, 1, 1.0
gkch300_2 randomi   0, 1, 0.2
gkch300_3 randomh   0, 1, 0.1
gkch300_4 randomi   0, 1, 0.05
gkch300_5 randomh   0, 1, 0.03333333333333333
gkch300_6 randomi   0, 1, 0.025
gkch300_7 randomh   0, 1, 0.02
gkch300_8 randomi   0, 1, 0.016666666666666666
gkchLayer301 linseg    0.0, 5.0, 1.0, 35.0, 0.0, 20.0, 1.0, 20.0, 0.0, 35.0, 1.0, 20.0, 0.0, 25.0, 1.0, 35.0, 0.0, \
                      15.0, 1.0, 50.0, 0.0, 5.0, 1.0, 20.0, 0.0, 15.0, 0

          endin

          instr     301
kvar5     =         gkch300_7 * 2.0+8.0
kvar6     =         gkch300_3 * 10.0+24.0
kvar7     =         gkch300_5 * 2.0+6.0
kvar8     =         gkch300_5 * 16.0+17.0
kvar9     =         gkch300_3 * 3.0+5.0
kvar10    =         gkch300_7 * 15.0+32.0
kfseq     randomi   gkMasterClock, 1.0 * gkMasterClock, .31
aenv      poscil3   1, kfseq, 107
aenvf     poscil3   1, kfseq, 108
kenv      downsamp  aenv
kenvf     downsamp  aenvf
kgate     metro     kfseq
kcycle    =         1 / kvar6
kUpper    loopseg   kcycle, 0, 0.0, 0.0, 100.0, 9.089500427246094, 180.0, 2.918100118637085, 270.0, 9.775199890136719, 310.0, 0.0
kLower    loopseg   kcycle, 0, 0.0, 6.118100166320801, 10.0, 6.118100166320801, 20.0, 3.984800100326538, 30.0, \
                      5.965700149536133, 40.0, 1.3942999839782715, 50.0, 1.3942999839782715, 60.0, 9.546699523925781, \
                      70.0, 9.546699523925781, 100.0, 2.765700101852417, 120.0, 6.194300174713135, 130.0, \
                      8.251399993896484, 140.0, 8.251399993896484, 270.0, 1.7752000093460083, 310.0, 6.346700191497803
kbaser    =         int(kvar5)
kbase     samphold  kbaser, kgate
krindex   randomh   kLower, kUpper, kfseq
kNoteIndex samphold  krindex, kgate
kNote     table     int(kNoteIndex), 109, 0, 0, 1
kpitchA   =         cpspch(kbase + kNote)
kcycle    =         1 / kvar8
kUpper    loopseg   kcycle, 0, 0.0, 0.0, 10.0, 7.984799861907959, 20.0, 6.99429988861084, 40.0, 6.232399940490723, \
                      50.0, 1.7371000051498413, 60.0, 7.832399845123291, 70.0, 6.841899871826172, 80.0, \
                      2.1942999362945557, 130.0, 7.679999828338623, 170.0, 2.72760009765625, 220.0, 7.298999786376953, \
                      290.0, 4.251399993896484, 300.0, 3.184799909591675, 310.0, 0.0
kLower    loopseg   kcycle, 0, 0.0, 0.0, 40.0, 9.965700149536133, 60.0, 2.1942999362945557, 70.0, 1.2799999713897705, \
                      80.0, 8.137100219726562, 130.0, 3.184799909591675, 140.0, 3.184799909591675, 220.0, \
                      9.203800201416016, 230.0, 4.55620002746582, 240.0, 9.051400184631348, 310.0, 0.0
kbaser    =         int(kvar7)
kbase     samphold  kbaser, kgate
krindex   randomh   kLower, kUpper, kfseq
kNoteIndex samphold  krindex, kgate
kNote     table     int(kNoteIndex), 109, 0, 0, 1
kpitchB   =         cpspch(kbase + kNote)
kcycle    =         1 / kvar10
kUpper    loopseg   kcycle, 0, 0.0, 0.0, 50.0, 12.0, 200.0, 1.0132999420166016, 230.0, 7.413300037384033, 310.0, 0.0
kLower    loopseg   kcycle, 0, 0.0, 0.0, 30.0, 1.9276000261306763, 40.0, 4.82289981842041, 50.0, 1.7752000093460083, \
                      80.0, 6.194300174713135, 110.0, 3.2990000247955322, 190.0, 8.861000061035156, 230.0, \
                      2.3085999488830566, 310.0, 0.0
kbaser    =         int(kvar9)
kbase     samphold  kbaser, kgate
krindex   randomh   kLower, kUpper, kfseq
kNoteIndex samphold  krindex, kgate
kNote     table     int(kNoteIndex), 109, 0, 0, 1
kpitchC   =         cpspch(kbase + kNote)
kcycle    =         1 / 20.0
kUpperAmp loopseg   kcycle, 0, 0.0, 0.005100000184029341, 20.0, 0.6273000240325928, 50.0, 0.2971000075340271, 90.0, \
                      0.6908000111579895, 170.0, 0.2337000072002411, 240.0, 0.817799985408783, 310.0, 0.0
kLowerAmp loopseg   kcycle, 0, 0.0, 0.005100000184029341, 50.0, 0.6018999814987183, 90.0, 0.8876000046730042, 100.0, \
                      0.6970999836921692, 120.0, 0.27810001373291016, 170.0, 0.85589998960495, 200.0, \
                      0.30979999899864197, 230.0, 0.49399998784065247, 240.0, 0.5764999985694885, 250.0, \
                      0.46860000491142273, 280.0, 0.8876000046730042, 310.0, 0.0
kampA     randomh   kLowerAmp, kUpperAmp, kfseq
kampB     =         kampA
kampC     =         kampA
          if gkchLayer301 == 0 goto noplay
kvar2     =         gkch300_8 * 0.15000000000000002+0.85
asigel    =         0
asiger    =         0
asigelsum =         0
asigersum =         0
kvar18    =         gkch300_3 * 1900.0+300.0
kvar19    =         gkch300_5 * 250.0
kvar20    =         gkch300_4 * 1.4+0.1
kvar17    hpkcEnv   1, kvar20, 20
kvar17    =         kvar17 * kvar19 + kvar18
kvar22    =         gkch300_3 * 0.15+0.1
kvar21    =         gkch300_5 * 1900.0+100.0
kfj       jitter    1.0, 3, 3.0
kvar13    =         gkch300_8
kvar14    =         gkch300_7
kvar15    =         gkch300_6 * 0.9+0.1
kvar12    randomi   kvar13, kvar14 + kvar13, kvar15
kpan      limit     kvar12, 0, 1
ifenvo_1  ftgen     0, 0, 8192, 7, 0, 2703, 1, 2744, 0.5, 2745, 0
aenvo1    poscil3   1, kfseq, ifenvo_1
an1       vco2      kampA, kpitchA + kfj, 0, .5
an2       vco2      kampB, kpitchB + kfj, 0, .5
an3       vco2      kampC, kpitchC + kfj, 0, .5
am        =         aenvo1 * (an1+an2+an3) * .333333333333333
aom       moogladder am, kvar21 + kvar17 * kenvf, kvar22
aom       =         aom * 1.0
asigel, asiger pan2      aom, kpan, 1
asigelg   =         asigel
asigerg   =         asiger
kvar25    =         gkch300_8 * 0.09999999999999998+0.9
asigelin  =         asigel
asigerin  =         asiger
kvar27    =         gkch300_7 * 5000.0+4000.0
kvar28    =         gkch300_5 * 3700.0+1700.0
kvar29    =         gkch300_6 * 3.35+0.1
kvar26    randomi   kvar27, kvar28 + kvar27, kvar29
kvar32    =         gkch300_5 * 0.42+0.08
kvar33    =         gkch300_3 * 0.35000000000000003+0.3
kvar34    =         gkch300_4 * 2.1999999999999997+0.1
kvar31    randomi   kvar32, kvar33 + kvar32, kvar34
kvar30    =         gkch300_7 * 2055.0+1560.0
kCutoff   =         kenvf * kvar30 + kvar26
kvar35    =         gkch300_5 * 0.30000000000000004+0.15
kResonance =         kenvf * kvar35 + kvar31
kResonance limit     kResonance, 0, .99
          denorm    asigel, asiger
asigel    moogladder asigel, kCutoff, kResonance
asiger    moogladder asiger, kCutoff, kResonance
asigel    =         asigel * kvar25 + asigelin * ( 1 - kvar25 )
asiger    =         asiger * kvar25 + asigerin * ( 1 - kvar25 )
asigel    ntrpol    asigelg, asigel, kvar2
asiger    ntrpol    asigerg, asiger, kvar2
kampout   =         gkchLayer301 * 0.8
kampreverb =         gkchLayer301 * 0.75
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
gkchrms300 =         krms / 5000.0
noplay:
          endin

          instr     302
gkch302_1 randomh   0, 1, 1.0
gkch302_2 randomi   0, 1, 0.2
gkch302_3 randomh   0, 1, 0.1
gkch302_4 randomi   0, 1, 0.05
gkch302_5 randomh   0, 1, 0.03333333333333333
gkch302_6 randomi   0, 1, 0.025
gkch302_7 randomh   0, 1, 0.02
gkch302_8 randomi   0, 1, 0.016666666666666666
gkchLayer303 linseg    0.0, 45.0, 0.0, 14.973899841308594, 0.4902999997138977, 60.026100158691406, 0.0, 30.0, 0.0, \
                      29.965194702148438, 0.43389999866485596, 65.03480529785156, 0.0, 20.0, 0.0, 5.339691162109375, \
                      0.659600019454956, 19.660308837890625, 0.0, 10.0, 0

          endin

          instr     303
          if gkchLayer303 == 0 goto noplay
kvar39    =         gkch302_5 * 2.0+8.0
kvar40    =         gkch302_7 * 10.0+24.0
kvar41    =         gkch302_3 * 2.0+6.0
kvar42    =         gkch302_3 * 16.0+17.0
kvar43    =         gkch302_7 * 3.0+5.0
kvar44    =         gkch302_5 * 15.0+32.0
kfseq     randomi   0.01, 1.0 * 0.01, .31
aenv      poscil3   1, kfseq, 110
aenvf     poscil3   1, kfseq, 111
kenv      downsamp  aenv
kenvf     downsamp  aenvf
kgate     metro     kfseq
kcycle    =         1 / kvar40
kUpper    loopseg   kcycle, 0, 0.0, 0.0, 30.0, 5.508600234985352, 40.0, 6.651400089263916, 50.0, 7.489500045776367, \
                      60.0, 7.489500045776367, 70.0, 8.403800010681152, 80.0, 8.479999542236328, 90.0, \
                      8.937100410461426, 100.0, 9.089500427246094, 140.0, 5.28000020980835, 150.0, 4.365699768066406, \
                      160.0, 3.680000066757202, 170.0, 3.222899913787842, 180.0, 2.918100118637085, 190.0, \
                      2.765700101852417, 200.0, 2.918100118637085, 210.0, 3.680000066757202, 220.0, 4.44189977645874, \
                      230.0, 5.737100124359131, 240.0, 6.72760009765625, 250.0, 8.175200462341309, 260.0, \
                      9.16569995880127, 270.0, 9.775199890136719, 280.0, 8.861000061035156, 290.0, 4.2133002281188965, \
                      300.0, 1.1656999588012695, 310.0, 0.0
kLower    loopseg   kcycle, 0, 0.0, 6.118100166320801, 10.0, 4.518099784851074, 20.0, 3.756200075149536, 30.0, \
                      2.3847999572753906, 40.0, 1.3942999839782715, 50.0, 1.0132999420166016, 60.0, \
                      0.32760000228881836, 70.0, 1.1656999588012695, 80.0, 1.5467000007629395, 90.0, \
                      2.0037999153137207, 100.0, 2.765700101852417, 110.0, 4.1371002197265625, 120.0, \
                      6.194300174713135, 130.0, 7.870500087738037, 140.0, 8.251399993896484, 150.0, 8.708600044250488, \
                      160.0, 8.937100410461426, 170.0, 9.013299942016602, 180.0, 8.403800010681152, 190.0, \
                      7.946700096130371, 200.0, 6.880000114440918, 210.0, 6.270500183105469, 220.0, 4.89900016784668, \
                      230.0, 3.83240008354187, 240.0, 3.222899913787842, 250.0, 3.146699905395508, 260.0, \
                      2.99429988861084, 270.0, 2.99429988861084, 280.0, 3.146699905395508, 290.0, 3.222899913787842, \
                      300.0, 5.127600193023682, 310.0, 6.346700191497803
kbaser    =         int(kvar39)
kbase     samphold  kbaser, kgate
krindex   randomh   kLower, kUpper, kfseq
kNoteIndex samphold  krindex, kgate
kNote     table     int(kNoteIndex), 112, 0, 0, 1
kpitchA   =         cpspch(kbase + kNote)
kcycle    =         1 / kvar42
kUpper    loopseg   kcycle, 0, 0.0, 0.0, 10.0, 7.984799861907959, 20.0, 6.99429988861084, 40.0, 6.232399940490723, \
                      50.0, 1.7371000051498413, 60.0, 7.832399845123291, 70.0, 5.3942999839782715, 80.0, \
                      2.1942999362945557, 100.0, 6.689499855041504, 110.0, 7.146699905395508, 120.0, \
                      7.756199836730957, 130.0, 7.679999828338623, 140.0, 5.851399898529053, 150.0, \
                      5.3942999839782715, 160.0, 3.260999917984009, 170.0, 2.72760009765625, 180.0, 3.641900062561035, \
                      190.0, 4.403800010681152, 200.0, 5.698999881744385, 210.0, 6.918099880218506, 220.0, \
                      7.298999786376953, 290.0, 4.251399993896484, 300.0, 3.184799909591675, 310.0, 0.0
kLower    loopseg   kcycle, 0, 0.0, 0.0, 40.0, 9.965700149536133, 130.0, 3.184799909591675, 140.0, 3.337100028991699, \
                      150.0, 4.251399993896484, 220.0, 9.203800201416016, 230.0, 4.55620002746582, 240.0, \
                      9.051400184631348, 310.0, 0.0
kbaser    =         int(kvar41)
kbase     samphold  kbaser, kgate
krindex   randomh   kLower, kUpper, kfseq
kNoteIndex samphold  krindex, kgate
kNote     table     int(kNoteIndex), 112, 0, 0, 1
kpitchB   =         cpspch(kbase + kNote)
kcycle    =         1 / kvar44
kUpper    loopseg   kcycle, 0, 0.0, 0.0, 30.0, 5.432400226593018, 50.0, 12.0, 200.0, 1.0132999420166016, 230.0, 7.413300037384033, 310.0, 0.0
kLower    loopseg   kcycle, 0, 0.0, 0.0, 30.0, 1.9276000261306763, 50.0, 6.0, 190.0, 8.861000061035156, 230.0, 2.3085999488830566, 310.0, 0.0
kbaser    =         int(kvar43)
kbase     samphold  kbaser, kgate
krindex   randomh   kLower, kUpper, kfseq
kNoteIndex samphold  krindex, kgate
kNote     table     int(kNoteIndex), 112, 0, 0, 1
kpitchC   =         cpspch(kbase + kNote)
kcycle    =         1 / 20.0
kUpperAmp loopseg   kcycle, 0, 0.0, 0.005100000184029341, 20.0, 0.6273000240325928, 50.0, 0.2971000075340271, 60.0, \
                      0.6527000069618225, 70.0, 0.7161999940872192, 80.0, 0.7605999708175659, 90.0, \
                      0.6908000111579895, 100.0, 0.608299970626831, 110.0, 0.5130000114440918, 120.0, \
                      0.5130000114440918, 130.0, 0.5321000218391418, 140.0, 0.6018999814987183, 150.0, \
                      0.6780999898910522, 160.0, 0.741599977016449, 170.0, 0.6780999898910522, 180.0, \
                      0.6146000027656555, 190.0, 0.5828999876976013, 200.0, 0.5256999731063843, 210.0, \
                      0.5637999773025513, 220.0, 0.7225000262260437, 230.0, 0.7986999750137329, 240.0, \
                      0.7986999750137329, 250.0, 0.7479000091552734, 260.0, 0.5511000156402588, 270.0, \
                      0.3352000117301941, 280.0, 0.367000013589859, 290.0, 0.3416000008583069, 310.0, 0.0
kLowerAmp loopseg   kcycle, 0, 0.0, 0.005100000184029341, 30.0, 0.6589999794960022, 40.0, 0.6399999856948853, 50.0, \
                      0.6018999814987183, 60.0, 0.7351999878883362, 70.0, 0.8113999962806702, 80.0, \
                      0.8686000108718872, 90.0, 0.8876000046730042, 100.0, 0.6970999836921692, 110.0, \
                      0.32249999046325684, 120.0, 0.27810001373291016, 130.0, 0.35429999232292175, 140.0, \
                      0.46860000491142273, 150.0, 0.5764999985694885, 160.0, 0.8748999834060669, 170.0, \
                      0.85589998960495, 180.0, 0.7161999940872192, 190.0, 0.5637999773025513, 200.0, \
                      0.30979999899864197, 210.0, 0.290800005197525, 220.0, 0.367000013589859, 230.0, \
                      0.49399998784065247, 240.0, 0.5764999985694885, 250.0, 0.46860000491142273, 260.0, \
                      0.5637999773025513, 270.0, 0.703499972820282, 280.0, 0.8876000046730042, 290.0, \
                      0.8051000237464905, 300.0, 0.7732999920845032, 310.0, 0.0
kampA     randomh   kLowerAmp, kUpperAmp, kfseq
kampB     =         kampA
kampC     =         kampA
kvar36    =         gkch302_6 * 0.15000000000000002+0.85
asigel    =         0
asiger    =         0
asigelsum =         0
asigersum =         0
kvar52    =         gkch302_5 * 1300.0+900.0
kvar53    =         gkch302_3 * 250.0
kvar54    =         gkch302_4 * 1.4+0.1
kvar51    hpkcEnv   1, kvar54, 20
kvar51    =         kvar51 * kvar53 + kvar52
kvar56    =         gkch302_5 * 0.15+0.1
kvar55    =         gkch302_7 * 1100.0+900.0
kfj       jitter    1.0, 3, 3.0
kvar47    =         gkch302_6
kvar48    =         gkch302_7
kvar49    =         gkch302_8 * 0.9+0.1
kvar46    randomi   kvar47, kvar48 + kvar47, kvar49
kpan      limit     kvar46, 0, 1
ifenvo_1  ftgen     0, 0, 8192, 7, 0, 2703, 1, 2744, 0.5, 2745, 0
aenvo1    poscil3   1, kfseq, ifenvo_1
an1       vco2      kampA, kpitchA + kfj, 0, .5
an2       vco2      kampB, kpitchB + kfj, 0, .5
an3       vco2      kampC, kpitchC + kfj, 0, .5
am        =         aenvo1 * (an1+an2+an3) * .333333333333333
aom       moogladder am, kvar55 + kvar51 * kenvf, kvar56
aom       =         aom * 1.0
asigel, asiger pan2      aom, kpan, 1
asigelg   =         asigel
asigerg   =         asiger
kvar59    =         gkch302_8 * 0.09999999999999998+0.9
asigelin  =         asigel
asigerin  =         asiger
kvar61    =         gkch302_3 * 2255.0+1000.0
kvar62    =         gkch302_5 * 1270.0+930.0
kvar63    =         gkch302_3 * 6.9+0.1
kvar60    randomi   kvar61, kvar62 + kvar61, kvar63
kvar66    =         gkch302_7 * 250.0+50.0
kvar67    =         gkch302_5 * 35.0+30.0
kvar68    =         gkch302_6 * 3.9+0.1
kvar65    randomi   kvar66, kvar67 + kvar66, kvar68
kvar64    =         gkch302_7 * 0.1499999999999999+0.8
asigel    wguide1   asigel, kvar65, kvar60, kvar64
asiger    wguide1   asiger, kvar65, kvar60, kvar64
asigel    =         asigel * kvar59 + asigelin * ( 1 - kvar59 )
asiger    =         asiger * kvar59 + asigerin * ( 1 - kvar59 )
asigel    ntrpol    asigelg, asigel, kvar36
asiger    ntrpol    asigerg, asiger, kvar36
kampout   =         gkchLayer303 * 0.7174602651091502
kampreverb =         gkchLayer303 * 0.691111062985881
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
gkchrms302 =         krms / 5000.0
noplay:
          endin

          instr     304
gkch304_1 randomh   0, 1, 1.0
gkch304_2 randomi   0, 1, 0.2
gkch304_3 randomh   0, 1, 0.1
gkch304_4 randomi   0, 1, 0.05
gkch304_5 randomh   0, 1, 0.03333333333333333
gkch304_6 randomi   0, 1, 0.025
gkch304_7 randomh   0, 1, 0.02
gkch304_8 randomi   0, 1, 0.016666666666666666
gkchLayer305 linseg    0.0, 45.0, 0.0, 90.10450744628906, 0.3474000096321106, 109.89549255371094, 0.0, 25.0, 0.0, \
                      5.348388671875, 0.5450000166893005, 19.651611328125, 0.0, 5.0, 0

          endin

          instr     305
          if gkchLayer305 == 0 goto noplay
kvar72    =         gkch304_3 * 2.0+8.0
kvar73    =         gkch304_5 * 10.0+24.0
kvar74    =         gkch304_7 * 2.0+6.0
kvar75    =         gkch304_7 * 16.0+17.0
kvar76    =         gkch304_5 * 3.0+5.0
kvar77    =         gkch304_3 * 15.0+32.0
kfseq     randomi   0.01, 1.0 * 0.01, .31
aenv      poscil3   1, kfseq, 113
aenvf     poscil3   1, kfseq, 114
kenv      downsamp  aenv
kenvf     downsamp  aenvf
kgate     metro     kfseq
kcycle    =         1 / kvar73
kUpper    loopseg   kcycle, 0, 0.0, 0.0, 60.0, 7.489500045776367, 160.0, 3.680000066757202, 240.0, 6.72760009765625, \
                      290.0, 4.2133002281188965, 300.0, 1.1656999588012695, 310.0, 0.0
kLower    loopseg   kcycle, 0, 0.0, 6.118100166320801, 60.0, 0.32760000228881836, 120.0, 6.194300174713135, 160.0, \
                      8.937100410461426, 240.0, 3.222899913787842, 290.0, 3.222899913787842, 300.0, 5.127600193023682, \
                      310.0, 6.346700191497803
kbaser    =         int(kvar72)
kbase     samphold  kbaser, kgate
krindex   randomh   kLower, kUpper, kfseq
kNoteIndex samphold  krindex, kgate
kNote     table     int(kNoteIndex), 115, 0, 0, 1
kpitchA   =         cpspch(kbase + kNote)
kcycle    =         1 / kvar75
kUpper    loopseg   kcycle, 0, 0.0, 0.0, 20.0, 6.99429988861084, 80.0, 2.1942999362945557, 130.0, 7.756199836730957, \
                      140.0, 7.679999828338623, 170.0, 3.946700096130371, 220.0, 7.298999786376953, 290.0, \
                      4.251399993896484, 300.0, 3.184799909591675, 310.0, 0.0
kLower    loopseg   kcycle, 0, 0.0, 0.0, 40.0, 9.965700149536133, 130.0, 3.184799909591675, 140.0, 3.108599901199341, \
                      220.0, 9.203800201416016, 230.0, 4.55620002746582, 240.0, 9.051400184631348, 310.0, 0.0
kbaser    =         int(kvar74)
kbase     samphold  kbaser, kgate
krindex   randomh   kLower, kUpper, kfseq
kNoteIndex samphold  krindex, kgate
kNote     table     int(kNoteIndex), 115, 0, 0, 1
kpitchB   =         cpspch(kbase + kNote)
kcycle    =         1 / kvar77
kUpper    loopseg   kcycle, 0, 0.0, 0.0, 30.0, 5.432400226593018, 200.0, 1.0132999420166016, 230.0, 7.413300037384033, 310.0, 0.0
kLower    loopseg   kcycle, 0, 0.0, 0.0, 190.0, 8.861000061035156, 310.0, 0.0
kbaser    =         int(kvar76)
kbase     samphold  kbaser, kgate
krindex   randomh   kLower, kUpper, kfseq
kNoteIndex samphold  krindex, kgate
kNote     table     int(kNoteIndex), 115, 0, 0, 1
kpitchC   =         cpspch(kbase + kNote)
kcycle    =         1 / 20.0
kUpperAmp loopseg   kcycle, 0, 0.0, 0.005100000184029341, 20.0, 0.6273000240325928, 50.0, 0.2971000075340271, 90.0, \
                      0.6908000111579895, 130.0, 0.5321000218391418, 160.0, 0.741599977016449, 200.0, \
                      0.5256999731063843, 230.0, 0.7986999750137329, 270.0, 0.3352000117301941, 290.0, \
                      0.3416000008583069, 310.0, 0.0
kLowerAmp loopseg   kcycle, 0, 0.0, 0.005100000184029341, 30.0, 0.6589999794960022, 50.0, 0.6018999814987183, 90.0, \
                      0.8876000046730042, 130.0, 0.35429999232292175, 160.0, 0.8748999834060669, 200.0, \
                      0.30979999899864197, 280.0, 0.8876000046730042, 310.0, 0.0
kampA     randomh   kLowerAmp, kUpperAmp, kfseq
kampB     =         kampA
kampC     =         kampA
kvar69    =         gkch304_4 * 0.15000000000000002+0.85
asigel    =         0
asiger    =         0
asigelsum =         0
asigersum =         0
kvar85    =         gkch304_7 * 1300.0+900.0
kvar86    =         gkch304_5 * 250.0
kvar87    =         gkch304_6 * 1.4+0.1
kvar84    hpkcEnv   1, kvar87, 20
kvar84    =         kvar84 * kvar86 + kvar85
kvar89    =         gkch304_7 * 0.15+0.1
kvar88    =         gkch304_5 * 1900.0+100.0
kfj       jitter    1.0, 3, 3.0
kvar80    =         gkch304_8
kvar81    =         gkch304_7
kvar82    =         gkch304_6 * 0.9+0.1
kvar79    randomi   kvar80, kvar81 + kvar80, kvar82
kpan      limit     kvar79, 0, 1
ifenvo_1  ftgen     0, 0, 8192, 7, 0, 2703, 1, 2744, 0.5, 2745, 0
aenvo1    poscil3   1, kfseq, ifenvo_1
an1       vco2      kampA, kpitchA + kfj, 0, .5
an2       vco2      kampB, kpitchB + kfj, 0, .5
an3       vco2      kampC, kpitchC + kfj, 0, .5
am        =         aenvo1 * (an1+an2+an3) * .333333333333333
aom       moogladder am, kvar88 + kvar84 * kenvf, kvar89
aom       =         aom * 1.0
asigel, asiger pan2      aom, kpan, 1
asigelg   =         asigel
asigerg   =         asiger
kvar92    =         gkch304_8 * 0.09999999999999998+0.9
asigelin  =         asigel
asigerin  =         asiger
kvar94    =         gkch304_7 * 2255.0+1000.0
kvar95    =         gkch304_5 * 1270.0+930.0
kvar96    =         gkch304_6 * 6.9+0.1
kvar93    randomi   kvar94, kvar95 + kvar94, kvar96
kvar99    =         gkch304_3 * 230.0+20.0
kvar100   =         gkch304_5 * 35.0+30.0
kvar101   =         gkch304_4 * 3.9+0.1
kvar98    randomi   kvar99, kvar100 + kvar99, kvar101
kvar97    =         gkch304_5 * 0.1499999999999999+0.8
asigel    wguide1   asigel, kvar98, kvar93, kvar97
asiger    wguide1   asiger, kvar98, kvar93, kvar97
asigel    =         asigel * kvar92 + asigelin * ( 1 - kvar92 )
asiger    =         asiger * kvar92 + asigerin * ( 1 - kvar92 )
kvar102   =         gkch304_8 * 0.09999999999999998+0.9
asigelin  =         asigel
asigerin  =         asiger
kvar104   =         gkch304_3 * 8900.0+100.0
kvar105   =         gkch304_5 * 3700.0+1700.0
kvar106   =         gkch304_4 * 3.35+0.1
kvar103   randomi   kvar104, kvar105 + kvar104, kvar106
kvar109   =         gkch304_5 * 0.42+0.08
kvar110   =         gkch304_7 * 0.35000000000000003+0.3
kvar111   =         gkch304_6 * 2.1999999999999997+0.1
kvar108   randomi   kvar109, kvar110 + kvar109, kvar111
kvar107   =         gkch304_7 * 3515.0+100.0
kCutoff   =         kenvf * kvar107 + kvar103
kvar112   =         gkch304_7 * 0.30000000000000004+0.15
kResonance =         kenvf * kvar112 + kvar108
kResonance limit     kResonance, 0, .99
          denorm    asigel
asigel    moogladder asigel, kCutoff, kResonance
asiger    =         asigel
asigel    =         asigel * kvar102 + asigelin * ( 1 - kvar102 )
asiger    =         asiger * kvar102 + asigerin * ( 1 - kvar102 )
asigel    ntrpol    asigelg, asigel, kvar69
asiger    ntrpol    asigerg, asiger, kvar69
kampout   =         gkchLayer305 * 0.6420634427083256
kampreverb =         gkchLayer305 * 0.5958729715322079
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
gkch306_1 loopseg   1.0, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch306_2 loopseg   0.2, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch306_3 loopseg   0.1, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch306_4 loopseg   0.05, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch306_5 loopseg   0.0333, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch306_6 loopseg   0.025, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch306_7 loopseg   0.02, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch306_8 loopseg   0.0167, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkchLayer307 linseg    0.0, 9.886799812316895, 0.6279000043869019, 10.113200187683105, 1.0, 9.703800201416016, \
                      0.571399986743927, 10.296199798583984, 0.0, 5.8188018798828125, 0.5996000170707703, \
                      14.181198120117188, 1.0, 12.822303771972656, 0.6843000054359436, 7.177696228027344, 0.0, \
                      4.581901550292969, 0.4867999851703644, 7.404197692871094, 0.7689999938011169, 8.013900756835938, \
                      1.0, 15.287498474121094, 0.5996000170707703, 4.712501525878906, 0.0, 15.0, 0.0, 60.0, 0.0, 50.0, \
                      0.0, 20.0, 1.0, 20.0, 0.0, 15.0, 0

          endin

          instr     307
gkchLayer307 linseg    0.0, 9.886799812316895, 0.6279000043869019, 10.113200187683105, 1.0, 9.703800201416016, \
                      0.571399986743927, 10.296199798583984, 0.0, 5.8188018798828125, 0.5996000170707703, \
                      14.181198120117188, 1.0, 12.822303771972656, 0.6843000054359436, 7.177696228027344, 0.0, \
                      4.581901550292969, 0.4867999851703644, 7.404197692871094, 0.7689999938011169, 8.013900756835938, \
                      1.0, 15.287498474121094, 0.5996000170707703, 4.712501525878906, 0.0, 15.0, 0.0, 60.0, 0.0, 50.0, \
                      0.0, 20.0, 1.0, 20.0, 0.0, 15.0, 0

gkchrms306 =         gkchLayer307
          endin

          instr     308
gkch308_1 loopseg   1.0, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch308_2 loopseg   0.2, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch308_3 loopseg   0.1, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch308_4 loopseg   0.05, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch308_5 loopseg   0.0333, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch308_6 loopseg   0.025, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch308_7 loopseg   0.02, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch308_8 loopseg   0.0167, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkchLayer309 linseg    0.0, 100.0, 0.0, 79.96519470214844, 0.6542999744415283, 85.03480529785156, 0.0, 15.0, 0.0, \
                      5.148101806640625, 0.7390000224113464, 14.851898193359375, 0

          endin

          instr     309
gkchLayer309 linseg    0.0, 100.0, 0.0, 79.96519470214844, 0.6542999744415283, 85.03480529785156, 0.0, 15.0, 0.0, \
                      5.148101806640625, 0.7390000224113464, 14.851898193359375, 0

gkchrms308 =         gkchLayer309
          endin

          instr     310
gkch310_1 loopseg   1.0, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch310_2 loopseg   0.2, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch310_3 loopseg   0.1, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch310_4 loopseg   0.05, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch310_5 loopseg   0.0333, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch310_6 loopseg   0.025, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch310_7 loopseg   0.02, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch310_8 loopseg   0.0167, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkchLayer311 linseg    0.0, 60.19160079956055, 0.3986000120639801, 59.80839920043945, 0.0, 125.0, 0.0, \
                      30.348388671875, 0.5396999716758728, 19.651611328125, 0.0, 5.0, 0

          endin

          instr     311
gkchLayer311 linseg    0.0, 60.19160079956055, 0.3986000120639801, 59.80839920043945, 0.0, 125.0, 0.0, \
                      30.348388671875, 0.5396999716758728, 19.651611328125, 0.0, 5.0, 0

gkchrms310 =         gkchLayer311
          endin

          instr     312
gkch312_1 loopseg   1.0, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch312_2 loopseg   0.2, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch312_3 loopseg   0.1, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch312_4 loopseg   0.05, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch312_5 loopseg   0.0333, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch312_6 loopseg   0.025, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch312_7 loopseg   0.02, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkch312_8 loopseg   0.0167, 0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0
gkchLayer313 linseg    0.0, 100.0, 0.0, 40.11320495605469, 0.566100001335144, 39.88679504394531, 0.0, \
                      40.252593994140625, 0.6507999897003174, 44.747406005859375, 0.0, 10.0, 0.0, 5.357086181640625, \
                      0.7354999780654907, 19.642913818359375, 0

          endin

          instr     313
gkchLayer313 linseg    0.0, 100.0, 0.0, 40.11320495605469, 0.566100001335144, 39.88679504394531, 0.0, \
                      40.252593994140625, 0.6507999897003174, 44.747406005859375, 0.0, 10.0, 0.0, 5.357086181640625, \
                      0.7354999780654907, 19.642913818359375, 0

gkchrms312 =         gkchLayer313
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
          outs      (asiglo/45511)*4, (asigro/45511)*4
          zacl      0, 10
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
f 107 0 8192 7 0 2457 1 5735 0.0 0 0  ; env Amp
f 108 0 8192 7 0 2457 1 5735 0.0 0 0  ; env filter
f 109 0 16 -2 0.0 0.01 0.03 0.06 0.1 0.09 0.03 0.08 0.04 0.07 0.05 0.06 0 0 0 0
f 110 0 8192 7 0 2457 1 5735 0.0 0 0  ; env Amp
f 111 0 8192 7 0 2457 1 5735 0.0 0 0  ; env filter
f 112 0 16 -2 0.0 0.01 0.03 0.02 0.09 0.05 0.04 0.1 0.11 0.08 0.06 0.07 0 0 0 0
f 113 0 8192 7 0 2457 1 5735 0.0 0 0  ; env Amp
f 114 0 8192 7 0 2457 1 5735 0.0 0 0  ; env filter
f 115 0 16 -2 0.08 0.01 0.03 0.03 0.09 0.1 0.0 0.1 0.11 0.07 0.06 0.08 0 0 0 0
f 116 0 8192 7 0 2457 1 5735 0.0 0 0  ; env Amp
f 117 0 8192 7 0 2457 1 5735 0.0 0 0  ; env filter
f 119 0 8192 7 0 2457 1 5735 0.0 0 0  ; env Amp
f 120 0 8192 7 0 2457 1 5735 0.0 0 0  ; env filter
f 122 0 8192 7 0 2457 1 5735 0.0 0 0  ; env Amp
f 123 0 8192 7 0 2457 1 5735 0.0 0 0  ; env filter
f 125 0 8192 7 0 2457 1 5735 0.0 0 0  ; env Amp
f 126 0 8192 7 0 2457 1 5735 0.0 0 0  ; env filter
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
i 312 0.0 300
i 313 0.0 300
i 400 0   300
i 401 0   300
</CsScore>
</CsoundSynthesizer>
