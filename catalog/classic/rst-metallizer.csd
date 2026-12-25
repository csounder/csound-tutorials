<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-metallizer.csd: Metallizer
; Unknown author. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gifSin    ftgen     1, 0, 65, 10, 1
gifTri    ftgen     2, 0, 65, 7, 0, 16, 1, 16, 0, 16, -1, 16, 0
gifSqu    ftgen     3, 0, 65, 7, 0, 1, 1, 30, 1, 2, -1, 30, -1, 1, 0
gifSaw    ftgen     4, 0, 65, 7, -1, 64, 1

gifTriMet1 ftgen     5, 0, 65, 7, 0, 4, 10, 4, 5, 4, 8, 4, -4, 4, 5, 4, -1, 4, 1, 8, -8, 4, -3, 4, -6, 4, 6, 4, -8, 4, 0, 4, -10, 4, 0

          instr     1
iamp      init      p4
icps      init      p5
; Oscillators
aosc1     oscili    iamp, icps, gifTri
aosc2     oscili    iamp, icps, gifTriMet1
kenv      linseg    0, p3, 1
amix      =         aosc1 * (1-kenv) + aosc2 * kenv
          outs      amix, amix
          endin

          instr     2
iamp      init      p4
icps      init      p5
; Jittery ftable
kTriJittAmp linseg    0, p3, 15
kTriJittMin init      0.2
kTriJittMax init      5
kTriJitt1 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt2 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt3 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt4 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt5 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt6 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt7 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt9 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt10 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt11 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt12 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt13 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt14 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt15 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
          reinit    reCalcTable
reCalcTable:
gifTriMetal ftgenonce 6, 0, 17, -2, 0, .25 + i(kTriJitt1), .5  + i(kTriJitt2), .75 + i(kTriJitt3), 1   + i(kTriJitt4), \
                      .75 + i(kTriJitt5), .5  + i(kTriJitt6),
          .25       + i(kTriJitt7), 0, -.25 + i(kTriJitt9), -.5 +  i(kTriJitt10), -.75 + i(kTriJitt11), \
                      -1 +   i(kTriJitt12), -.75 + i(kTriJitt13), -.5 +  i(kTriJitt14),
          -.25      + i(kTriJitt15), 0
          rireturn
; Oscillators
aosc      oscili    iamp, icps, gifTriMetal
amirr     mirror    aosc, -0.2, 0.2
amix      =         amirr
          outs      amix, amix
          endin

          instr     3
iamp      init      p4
icps      init      p5
; Jittery ftable
kTriJittAmp1 linseg    0.005, p3, 8
kTriJittAmp2 =         kTriJittAmp1 * 2
kTriJittAmp3 =         kTriJittAmp1 * 3
kTriJittAmp4 =         kTriJittAmp1 * 4
kTriJittMin init      0.2
kTriJittMax init      5
kTriJitt1 jitter    kTriJittAmp1, kTriJittMin, kTriJittMax
kTriJitt2 jitter    kTriJittAmp2, kTriJittMin, kTriJittMax
kTriJitt3 jitter    kTriJittAmp3, kTriJittMin, kTriJittMax
kTriJitt4 jitter    kTriJittAmp4, kTriJittMin, kTriJittMax
kTriJitt5 jitter    kTriJittAmp3, kTriJittMin, kTriJittMax
kTriJitt6 jitter    kTriJittAmp2, kTriJittMin, kTriJittMax
kTriJitt7 jitter    kTriJittAmp1, kTriJittMin, kTriJittMax
kTriJitt9 jitter    kTriJittAmp1, kTriJittMin, kTriJittMax
kTriJitt10 jitter    kTriJittAmp2, kTriJittMin, kTriJittMax
kTriJitt11 jitter    kTriJittAmp3, kTriJittMin, kTriJittMax
kTriJitt12 jitter    kTriJittAmp4, kTriJittMin, kTriJittMax
kTriJitt13 jitter    kTriJittAmp3, kTriJittMin, kTriJittMax
kTriJitt14 jitter    kTriJittAmp2, kTriJittMin, kTriJittMax
kTriJitt15 jitter    kTriJittAmp1, kTriJittMin, kTriJittMax
          reinit    reCalcTable
reCalcTable:
gifTriMetal1 ftgenonce 6, 0, 17, -2, 0, .25 + i(kTriJitt1), .5  + i(kTriJitt2), .75 + i(kTriJitt3), \
                      1   + i(kTriJitt4), .75 + i(kTriJitt5), .5  + i(kTriJitt6),
          .25       + i(kTriJitt7), 0, -.25 + i(kTriJitt9), -.5 +  i(kTriJitt10), -.75 + i(kTriJitt11), \
                      -1 +   i(kTriJitt12), -.75 + i(kTriJitt13), -.5 +  i(kTriJitt14),
          -.25      + i(kTriJitt15), 0
          rireturn
; Oscillators
aosc      oscili    iamp, icps, gifTriMetal1
amirr     mirror    aosc, -0.2, 0.2
amix      =         amirr
          outs      amix, amix
          endin

          instr     4
iamp      init      p4
icps      init      p5
; Ftable noise
kTriJittAmp init      0.001    ; controller 1, 0.001 to 5
kTriPreMirrAmp init      7.25  ; controller 2, 1 to 13.5
kTriJittMin init      0.01
kTriJittMax init      19.9
kTriJitt1 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt2 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt3 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt4 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt5 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt6 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt7 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt8 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt9 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt10 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt11 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt12 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt13 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt14 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt15 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt16 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt17 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt18 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt19 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt20 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt21 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt22 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt23 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt24 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt25 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt26 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt27 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt28 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt29 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt30 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt31 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt32 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt33 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt34 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt35 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt36 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt37 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt38 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt39 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt40 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt41 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt42 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt43 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt44 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt45 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt46 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt47 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt48 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt49 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt50 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt51 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt52 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt53 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt54 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt55 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt56 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt57 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt58 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt59 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt60 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt61 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt62 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt63 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
          reinit    reCalcTable
reCalcTable:
gifTriMetal2 ftgenonce 7, 0, 65, 2, 0, 1 + i(kTriJitt1), 2 + i(kTriJitt2), 3 + i(kTriJitt3), 4 + i(kTriJitt4), \
                      5 + i(kTriJitt5), 6 + i(kTriJitt6), 7 + i(kTriJitt7), 8 + i(kTriJitt8), 9 + i(kTriJitt9), \
                      10 + i(kTriJitt10), 11 + i(kTriJitt11), 12 + i(kTriJitt12), 13 + i(kTriJitt13), \
                      14 + i(kTriJitt14), 15 + i(kTriJitt15), 16 + i(kTriJitt16), 15 + i(kTriJitt17), \
                      14 + i(kTriJitt18), 13 + i(kTriJitt19), 12 + i(kTriJitt20), 11 + i(kTriJitt21), \
                      10 + i(kTriJitt22), 9 + i(kTriJitt23), 8 + i(kTriJitt24), 7 + i(kTriJitt25), 6 + i(kTriJitt26), \
                      5 + i(kTriJitt27),
          4         + i(kTriJitt28), 3 + i(kTriJitt29), 2 + i(kTriJitt30), 1 + i(kTriJitt31), 0, -1 + i(kTriJitt33), \
                      -2 + i(kTriJitt34), -3 + i(kTriJitt35), -4 + i(kTriJitt36), -5 + i(kTriJitt37), \
                      -6 + i(kTriJitt38), -7 + i(kTriJitt39), -8 + i(kTriJitt40), -9 + i(kTriJitt41), \
                      -10 + i(kTriJitt42), -11 + i(kTriJitt43), -12 + i(kTriJitt44), -13 + i(kTriJitt45), \
                      -14 + i(kTriJitt46), -15 + i(kTriJitt47), -16 + i(kTriJitt48), -15 + i(kTriJitt49), \
                      -14 + i(kTriJitt50), -13 + i(kTriJitt51), -12 + i(kTriJitt52), -11 + i(kTriJitt53), \
                      -10 + i(kTriJitt54), -9 + i(kTriJitt55), -8 + i(kTriJitt56),
          -7        + i(kTriJitt57), -6 + i(kTriJitt58), -5 + i(kTriJitt59), -4 + i(kTriJitt60), -3 + i(kTriJitt61), \
                      -2 + i(kTriJitt62), -1 + i(kTriJitt63), 0
          rireturn
; Oscillators
aosc      oscili    kTriPreMirrAmp, icps, gifTriMetal2
amirr     mirror    aosc, -1, 1
amix      =         amirr * iamp
          outs      amix, amix
          endin

          instr     5
iamp      init      p4
icps      init      p5
; Ftable noise
kTriJittAmp init      0.001    ; controller 1, 0.001 to 5
kTriPreMirrAmp init      7.25  ; controller 2, 1 to 13.5
kTriJittMin init      0.01
kTriJittMax init      19.9
kTriJitt1 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt2 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt3 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt4 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt5 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt6 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt7 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt8 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt9 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt10 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt11 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt12 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt13 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt14 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt15 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt16 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt17 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt18 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt19 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt20 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt21 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt22 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt23 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt24 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt25 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt26 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt27 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt28 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt29 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt30 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt31 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt32 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt33 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt34 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt35 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt36 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt37 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt38 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt39 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt40 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt41 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt42 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt43 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt44 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt45 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt46 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt47 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt48 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt49 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt50 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt51 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt52 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt53 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt54 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt55 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt56 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt57 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt58 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt59 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt60 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt61 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt62 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
kTriJitt63 jitter    kTriJittAmp, kTriJittMin, kTriJittMax
          reinit    reCalcTable
reCalcTable:
gifTriMetal2 ftgenonce 7, 0, 65, 2, -32, -31 + i(kTriJitt1), -30 + i(kTriJitt2), -29 + i(kTriJitt3), \
                      -28 + i(kTriJitt4), -27 + i(kTriJitt5), -26 + i(kTriJitt6), -25 + i(kTriJitt7), \
                      -24 + i(kTriJitt8), -23 + i(kTriJitt9), -22 + i(kTriJitt10), -21 + i(kTriJitt11), \
                      -20 + i(kTriJitt12), -19 + i(kTriJitt13), -18 + i(kTriJitt14), -17 + i(kTriJitt15), \
                      -16 + i(kTriJitt16), -15 + i(kTriJitt17), -14 + i(kTriJitt18), -13 + i(kTriJitt19), \
                      -12 + i(kTriJitt20), -11 + i(kTriJitt21), -10 + i(kTriJitt22), -9 + i(kTriJitt23), \
                      -8 + i(kTriJitt24), -7 + i(kTriJitt25), -6 + i(kTriJitt26), -5 + i(kTriJitt27),
          -4        + i(kTriJitt28), -3 + i(kTriJitt29), -2 + i(kTriJitt30), -1 + i(kTriJitt31), 0, 1 + i(kTriJitt33), \
                      2 + i(kTriJitt34), 3 + i(kTriJitt35), 4 + i(kTriJitt36), 5 + i(kTriJitt37), 6 + i(kTriJitt38), \
                      7 + i(kTriJitt39), 8 + i(kTriJitt40), 9 + i(kTriJitt41), 10 + i(kTriJitt42), 11 + i(kTriJitt43), \
                      12 + i(kTriJitt44), 13 + i(kTriJitt45), 14 + i(kTriJitt46), 15 + i(kTriJitt47), \
                      16 + i(kTriJitt48), 17 + i(kTriJitt49), 18 + i(kTriJitt50), 19 + i(kTriJitt51), \
                      20 + i(kTriJitt52), 21 + i(kTriJitt53), 22 + i(kTriJitt54), 23 + i(kTriJitt55), \
                      24 + i(kTriJitt56),
          25        + i(kTriJitt57), 26 + i(kTriJitt58), 27 + i(kTriJitt59), 28 + i(kTriJitt60), 29 + i(kTriJitt61), \
                      30 + i(kTriJitt62), 31 + i(kTriJitt63), 0
          rireturn
; Oscillators
aosc      oscili    kTriPreMirrAmp, icps, gifTriMetal2
amirr     mirror    aosc, -1, 1
amix      =         amirr * iamp
          outs      amix, amix
          endin
</CsInstruments>
<CsScore>
i 1 0 10 0.2 440
i 2 0 10 0.2 440
i 3 0 10 0.2 440
i 4 0 10 0.2 440
s
</CsScore>
</CsoundSynthesizer>
