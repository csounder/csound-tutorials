<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-springreverb.csd: Spring Reverb
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giFFTSizes[] fillarray 512, 1024, 2048, 4096

giSpring1 ftgen     1, 0, 1024, 9, 111, 1, 0
giSpring2 ftgen     2, 0, 1024, 9, 131, 1, 0
giSpring3 ftgen     3, 0, 1024, 9, 121, 1, 0

          instr     1

kInput    init      2                                           ; Input
kLoCut    init      50                                          ; Low cut, 20 to 2000
kHiCut    init      7000                                        ; High cut, 100 to 15000
kFeedback init      0.68                                        ; Feedback, 0 to 1
kTime1    init      0.045                                       ; Set 1: Time, 0.001 to 1
kTime2    init      0.053                                       ; Set 2: Time, 0.001 to 1
kTime3    init      0.083                                       ; Time 3, 0.001 to 1
kActive1  init      1                                           ; Set 1: Active
kActive2  init      1                                           ; Set 2: Active
kActive3  init      0                                           ; Active 3
kDampingShape1 init      -20                                    ; Set 1: Damping shape, -40 to 40
kDampingShape2 init      0.8                                    ; Set 2: Damping shape, -40 to 40
kDampingCF init      0.01                                       ; Damping cutoff frequency, 0 to 0.4
kDampingHiCut =         1                                       ; Damping high cut, 0 to 1
kDampingHiCut =         1- kDampingHiCut
kMix      init      0.5                                         ; Mix, 0 to 1
kBoing    init      1.4                                         ; Boing, 0.01 to 4
kBoingShape init      3                                         ; Boing shape, -8 to 8
kInvert   init      0                                           ; Invert
iFFT      =         512                                         ; FFT size affects quality. Larger values may blur transients however.
iBufSize  =         5                                           ; max.delay time. Must be i-rate, sum both buffer delay and max spectral delay time

; Adjust the graphics of the 3 springs if 'active' or 'time' controls are adjusted

          if changed:k(kTime1, kActive1, kBoing)==1 then
          reinit    TABLE1
          endif
TABLE1:
iAmp1     =         (((i(kBoing) - 0.01) / 3.99) * 0.6) + 0.2
i_        ftgen     1, 0, 1024, -9, i(kTime1)*80+60, iAmp1, 0
          rireturn                                              ; expand macro for each spring
          if changed:k(kTime2, kActive2, kBoing)==1 then
          reinit    TABLE2
          endif
TABLE2:
iAmp2     =         (((i(kBoing) - 0.01) / 3.99) * 0.6) + 0.2
i_        ftgen     2, 0, 1024, -9, i(kTime2)*80+60, iAmp2, 0
          rireturn
          if changed:k(kTime3, kActive3, kBoing)==1 then
          reinit    TABLE3
          endif
TABLE3:
iAmp3     =         (((i(kBoing) - 0.01) / 3.99) * 0.6) + 0.2
i_        ftgen     3, 0, 1024, -9, i(kTime3)*80+60, iAmp3, 0
          rireturn

aL        diskin2   "fox.wav", 1, 0, 1                          ; the live input
aR        =         aL
          if kInput==2 then                                     ; input option 2: sum left and right input channels
aL        sum       aL, aR
          endif

aL        buthp     aL, kLoCut                                  ; low cut input filter
aL        butlp     aL, kHiCut                                  ; high cut input filter

          if kInput==3 then                                     ; if input option 3 is chosen (Dual stereo), filter the right input channel also
aR        buthp     aR, kLoCut
aR        butlp     aR, kHiCut
          endif

; spectral smearing envelopes (boing)
          if changed:k(kBoing,kBoingShape,kInvert)==1 then
          reinit    REBUILD_TAB
          endif
REBUILD_TAB:
iftamps   ftgen     12, 0, iFFT, -16, i(kBoing)*i(kInvert), iFFT, i(kBoingShape), i(kBoing)*(1-i(kInvert)) ; amplitudes delay table
iftfrqs   ftgen     13, 0, iFFT, -16, i(kBoing)*i(kInvert), iFFT, i(kBoingShape), i(kBoing)*(1-i(kInvert)) ; frequencies delay table

          rireturn

; filter envelope, 'mask' (iteratively applied within the feedback loop)
          if changed(kDampingShape1,kDampingShape2,kDampingCF,kDampingHiCut)==1 then ; if these controls are changed (i.e. they are i-rate controls)
          reinit    SET_MASK_FUNCTION                           ; force a reinitialisation from the given label
          endif
SET_MASK_FUNCTION:                                              ; reinit from here
iMaskTabSize =         iFFT/2 + 1                               ; size of table (in points)
id1       limit     iMaskTabSize * i(kDampingCF), 1, iMaskTabSize ; duration of first segment - low cut (in points)
id3       limit     iMaskTabSize * i(kDampingHiCut), 1, iMaskTabSize ; duration of third segment - high cut (in points)
id2       =         iMaskTabSize - id1 - id3                    ; duration of second segment (in points)
iMask     ftgen     11, 0, iFFT/2 + 1, 16, 0, id1, i(kDampingShape1), 1, id2, i(kDampingShape2), 0 ; masking table

          rireturn

fanalL    pvsanal   aL, iFFT, iFFT/4, iFFT, 1
fFB1L     pvsinit   iFFT, iFFT/4, iFFT, 1
fDelIn1L  pvsmix    fanalL, fFB1L
ihandle1L, kPtr1L pvsbuffer fDelIn1L, iBufSize
fSmear1L  pvsbufread2 kPtr1L-kTime1, ihandle1L, iftamps, iftfrqs
fMask1L   pvsmaska  fSmear1L, iMask, 1
fFB1L     pvsgain   fMask1L, kFeedback
fSpring1L pvsgain   fMask1L, kActive1
fanalL    pvsanal   aL, iFFT, iFFT/4, iFFT, 1
fFB2L     pvsinit   iFFT, iFFT/4, iFFT, 1
fDelIn2L  pvsmix    fanalL, fFB2L
ihandle2L, kPtr2L pvsbuffer fDelIn2L, iBufSize
fSmear2L  pvsbufread2 kPtr2L-kTime2, ihandle2L, iftamps, iftfrqs
fMask2L   pvsmaska  fSmear2L, iMask, 1
fFB2L     pvsgain   fMask2L, kFeedback
fSpring2L pvsgain   fMask2L, kActive2
fanalL    pvsanal   aL, iFFT, iFFT/4, iFFT, 1
fFB3L     pvsinit   iFFT, iFFT/4, iFFT, 1
fDelIn3L  pvsmix    fanalL, fFB3L
ihandle3L, kPtr3L pvsbuffer fDelIn3L, iBufSize
fSmear3L  pvsbufread2 kPtr3L-kTime3, ihandle3L, iftamps, iftfrqs
fMask3L   pvsmaska  fSmear3L, iMask, 1
fFB3L     pvsgain   fMask3L, kFeedback
fSpring3L pvsgain   fMask3L, kActive3

; mix left channel signals
fMixL     pvsmix    fSpring1L, fSpring2L                        ; mix masked outputs (1st delay iteration will be filtered)
fMixAllL  pvsmix    fMixL, fSpring3L                            ; mix masked outputs
awetL     pvsynth   fMixAllL                                    ; resynthesise into an audio signal
amixL     ntrpol    aL, awetL, kMix                             ; dry/wet mix

          if kInput!=3 then                                     ; if dual stereo has *not* been selected (option 1 or 2)
          outs      amixL*.82, amixL*.82
          else                                                  ; otherwise must be dual stereo
fanalR    pvsanal   aR, iFFT, iFFT/4, iFFT, 1
fFB1R     pvsinit   iFFT, iFFT/4, iFFT, 1
fDelIn1R  pvsmix    fanalR, fFB1R
ihandle1R, kPtr1R pvsbuffer fDelIn1R, iBufSize
fSmear1R  pvsbufread2 kPtr1R-kTime1, ihandle1R, iftamps, iftfrqs
fMask1R   pvsmaska  fSmear1R, iMask, 1
fFB1R     pvsgain   fMask1R, kFeedback
fSpring1R pvsgain   fMask1R, kActive1
fanalR    pvsanal   aR, iFFT, iFFT/4, iFFT, 1
fFB2R     pvsinit   iFFT, iFFT/4, iFFT, 1
fDelIn2R  pvsmix    fanalR, fFB2R
ihandle2R, kPtr2R pvsbuffer fDelIn2R, iBufSize
fSmear2R  pvsbufread2 kPtr2R-kTime2, ihandle2R, iftamps, iftfrqs
fMask2R   pvsmaska  fSmear2R, iMask, 1
fFB2R     pvsgain   fMask2R, kFeedback
fSpring2R pvsgain   fMask2R, kActive2
fanalR    pvsanal   aR, iFFT, iFFT/4, iFFT, 1
fFB3R     pvsinit   iFFT, iFFT/4, iFFT, 1
fDelIn3R  pvsmix    fanalR, fFB3R
ihandle3R, kPtr3R pvsbuffer fDelIn3R, iBufSize
fSmear3R  pvsbufread2 kPtr3R-kTime3, ihandle3R, iftamps, iftfrqs
fMask3R   pvsmaska  fSmear3R, iMask, 1
fFB3R     pvsgain   fMask3R, kFeedback
fSpring3R pvsgain   fMask3R, kActive3

; mix right channel signals
fMixR     pvsmix    fSpring1R, fSpring2R                        ; mix masked outputs (1st delay iteration will be filtered)
fMixAllR  pvsmix    fMixR, fSpring3R                            ; mix masked outputs
awetR     pvsynth   fMixAllR                                    ; resynthesise into an audio signal
amixR     ntrpol    aR, awetR, kMix                             ; dry/wet mix
          outs      amixL*.82, amixR*.82

          endif

kVib      rms       amixL + amixR
kVib1     limit     (gauss:k(10)*kVib^0.25)-1, 0, 10
kVib2     limit     (gauss:k(10)*kVib^0.25)-1, 0, 10
kVib3     limit     (gauss:k(10)*kVib^0.25)-1, 0, 10

          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
