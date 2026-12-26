<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cqt-pipe-synth.csd: Pipe Synth
; René Djack. From The Csound Catalog: CsoundQt Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Physical Waveguide Midi synth with CsoundQt GUI by RenÃ© Djack 2009.
; Modified for CsoundQt examples by Andres Cabrera

          maxalloc  1, 10                           ; maximum polyphony
; prealloc 1, 9 ;preallocate voices
gaIn_Reverb init      0

; all midi channels to instrument 1

          chn_k     "kC1", 1
          chn_k     "kC10", 1
          chn_k     "kC11", 1
          chn_k     "kC12", 1
          chn_k     "kC13", 1
          chn_k     "kC14", 1
          chn_k     "kC15", 1
          chn_k     "kC16", 1
          chn_k     "kC17", 1
          chn_k     "kC18", 1
          chn_k     "kC19", 1
          chn_k     "kC2", 1
          chn_k     "kC20", 1
          chn_k     "kC21", 1
          chn_k     "kC22", 1
          chn_k     "kC23", 1
          chn_k     "kC24", 1
          chn_k     "kC25", 1
          chn_k     "kC26", 1
          chn_k     "kC27", 1
          chn_k     "kC28", 1
          chn_k     "kC29", 1
          chn_k     "kC3", 1
          chn_k     "kC30", 1
          chn_k     "kC31", 1
          chn_k     "kC32", 1
          chn_k     "kC33", 1
          chn_k     "kC34", 1
          chn_k     "kC35", 1
          chn_k     "kC36", 1
          chn_k     "kC37", 1
          chn_k     "kC38", 1
          chn_k     "kC39", 1
          chn_k     "kC4", 1
          chn_k     "kC40", 1
          chn_k     "kC41", 1
          chn_k     "kC42", 1
          chn_k     "kC43", 1
          chn_k     "kC44", 1
          chn_k     "kC45", 1
          chn_k     "kC46", 1
          chn_k     "kC47", 1
          chn_k     "kC48", 1
          chn_k     "kC49", 1
          chn_k     "kC5", 1
          chn_k     "kC50", 1
          chn_k     "kC6", 1
          chn_k     "kC7", 1
          chn_k     "kC8", 1
          chn_k     "kC9", 1
          chn_k     "tempo", 2
          chn_k     "vu_Left", 2
          chn_k     "vu_Right", 2

          opcode    PIPE, a, iiiiiiikkkkkkkkkkkkkkkkkkkkkkkkkkkkkkk

iPitch, iAtt_ENV, iDec_ENV, iSus_ENV, iRel_ENV, iVel_ENV, iScaling_ENV, kDC_Noise_GEN, kCut_GEN, kRes_GEN, \
                      kK_Track_GEN, kV_Track_GEN, k1_Pole_GEN, kCtr_MW, kPolarity, kTune_DT, kFine_DT, kSREC_DT, \
                      kMW_DT, kRT_FB, kK_TrackFB, kDamp_FB, kTune_AP, kFine_AP, kSREC_AP, kMW_AP, kDffs_AP, kPower_AP, \
                      kOffset, kPush, kSoftHard, kSym, kHP0, kHP1, kK_TrackH, kLP0, kLP1, kK_TrackL xin

          setksmps  1
; AIR SECTION
; Input iPitch
; Output aout_Air (to PIPE)
; ENV
; Output kout_ENV (to GEN)
iScaling_ENV =         iScaling_ENV * (iPitch - 60)
iAtt_ENV  =         iAtt_ENV + iScaling_ENV
iDec_ENV  =         iDec_ENV + iScaling_ENV
iRel_ENV  =         iRel_ENV + iScaling_ENV
iGate_ENV =         1 - 0.5 * iVel_ENV

iAtt_ENV  table     iAtt_ENV + 44, 10               ; exp table; add 44 for positive index
iDec_ENV  table     iDec_ENV + 44, 10               ; exp table; add 44 for positive index
iRel_ENV  table     iRel_ENV + 44, 10               ; exp table; add 44 for positive index

iRel_ENV  =         iRel_ENV * 6

          xtratim   iRel_ENV + 0.1

krel_ENV  init      0

krel_ENV  release                                   ; outputs release-stage flag
          if (krel_ENV > .5) kgoto rel_ENV          ; if in release-stage goto release section
; attack decay and sustain
kmp1_ENV  transeg   0.001, iAtt_ENV, 0, iGate_ENV, iDec_ENV*10, -10, iGate_ENV * iSus_ENV, 1, 0, iGate_ENV * iSus_ENV
kout_ENV  =         kmp1_ENV
          kgoto done_ENV
; release
rel_ENV:
kmp2_ENV  transeg   1, iRel_ENV, -6, 0.0024787521
kout_ENV  =         kmp2_ENV * kmp1_ENV

done_ENV:
; kout_ENV is envelope
; GEN
; Input kout_ENV (output from ENV)
; Output aout_Air (to PIPE section)

; iPitch_GEN from -48 to +168
kPitch_GEN =         ((iPitch - 60) * kK_Track_GEN + kCut_GEN) * (1 - (0.5 * kV_Track_GEN))

kCut_GEN  table     kPitch_GEN + 192, 11            ; exp table; add 192 for positive index

anoise_GEN noise     kout_ENV, 0

          if (k1_Pole_GEN < 0.5) kgoto Deux_Pole_GEN

; One pole filter LPF1
i2Pisr    =         2*3.1415927/sr
kPhic_GEN =         (kCut_GEN < 6948.89 ? i2Pisr * kCut_GEN : 0.99005)

; LP
aout_LPF  biquad    anoise_GEN, kPhic_GEN, 0, 0, 1, kPhic_GEN-1, 0

          kgoto Done_GEN
Deux_Pole_GEN:
; Two poles filter LPF2
kRes_GEN  =         0.5  / (1 - kRes_GEN)

aout_LPF  lowpass2  anoise_GEN, kCut_GEN, kRes_GEN

Done_GEN:
aout_Air  =         aout_LPF * kDC_Noise_GEN + a(kout_ENV) *  (1 - kDC_Noise_GEN)

; PIPE SECTION
; Input aout_Air (output from AIR)
; Output aout_Pipe (to AMPLI)
; DEL TUNE
; Output idly_DT (to SINGLE DELAY and FEEDBACK)

; iPitch_DT from -27 to +147
kPitch_DT =         iPitch + kTune_DT + kFine_DT + kCtr_MW * kMW_DT
kFreq_DT  table     kPitch_DT + 192, 11             ; exp table; add 192 for positive index
kdly_DT   =         (1/kFreq_DT)+( kSREC_DT/sr)

; SINGLE DELAY
; Input idly_DT (output from DEL TUNE)
; Input aout_FeedBack (output from FEEDBACK)
; Output aout_SD  (to ALLPASS)

aout_FeedBack init      0

amaxtime_SD delayr    1                             ; set maximum delay
aout_SD   deltap3   kdly_DT
          delayw    aout_FeedBack

; Send the signal aout_SD to Saturation (Allpass is bypassed) if iPower_AP = 0.

          if kPower_AP > 0.5 kgoto Allpasstune

aout_AP   =         aout_SD
          kgoto Saturation
Allpasstune:
; ALLPASS TUNE
; Output idly_APTune (to ALLPASS)

; iPitch_AP from -27 to +147
kPitch_AP =         iPitch + kTune_AP + kFine_AP + kCtr_MW * kMW_AP
kFreq_AP  table     kPitch_AP + 192, 11             ; exp table; add 192 for positive index
kdly_APTune =         (1/kFreq_AP)+( kSREC_AP/sr)

; ALLPASS
; Input aout_SD (from SINGLE DELAY)
; Input idly_APTune (from ALLPASS TUNE)
; Output aout_AP  (to SATURATION)

; Interp Diffusion ;atime mini=1/sr
adel1_APA init      0

amaxtime_APA delayr    0.2                          ; set maximum delay
aout_AP   =         adel1_APA + kDffs_AP * aout_SD  ; FEED FORWARD
adel1_APA deltap3   kdly_APTune                     ; DELAY
          delayw    aout_SD - kDffs_AP * aout_AP    ; FEEDBACK
Saturation:
; SATURATION
; Input aout_AP  (from ALLPASS)
; Output aout_Sat  (to MW FILTER)

; Event Clip
kSoftHard_Clip =         ( kSoftHard == 0 ? 0.00001 : kSoftHard)
kSoftHard_Clip =         ( kSoftHard == 1 ? 0.99999 : kSoftHard)

kSHS      =         kSoftHard_Clip * kSym
kMaxClipper =         kSHS +  kSoftHard_Clip
kMinClipper =         kSHS -  kSoftHard_Clip

aoutClip  limit     aout_AP, kMinClipper, kMaxClipper

; Positive signal
kSat_coefPlus =         0.5 * (1 + kSym - kMaxClipper)
; Saturator
ain_SatPlus =         (aout_AP - aoutClip) / kSat_coefPlus
; Clipper (to limit output to +2, when input is > +4)
ain_SatPlus limit     ain_SatPlus, 0, 4             ; Positive clip and remove negative signal
aSat_outPlus =         (-0.125 * ain_SatPlus * ain_SatPlus) + ain_SatPlus ; Out=-0.125*In*In+In if In>0 ; In = 4 -> Out = 2

; Negative signal
kSat_coefMoins =         0.5 * (1 - kSym + kMinClipper)
; Saturator
ain_SatMoins =         (aout_AP - aoutClip) / kSat_coefMoins
; Clipper (to limit output to -2, when input is <-4)
ain_SatMoins limit     ain_SatMoins, -4, 0          ; Negative clip and remove negative signal
aSat_outMoins =         (0.125 * ain_SatMoins * ain_SatMoins) + ain_SatMoins ; Out=0.125*In*In+In if In<0 ; In = -4 -> Out = -2

aout_Sat  =         (aSat_outPlus * kSat_coefPlus) +  (aSat_outMoins * kSat_coefMoins) + aoutClip

; MW FILTER
; Input aout_Sat  (from SATURATION)
; Output aout_Pipe (to AMPLI, FEEDBACK, PUSH PULL)

; HPF1
; iPitch_MWHP from -48 to +168
kPitch_MWHP =         (iPitch-60) * kK_TrackH + (1- kCtr_MW) * kHP0 + kCtr_MW * kHP1
kFreq_MWHP table     kPitch_MWHP + 192, 11          ; exp table; add 192 for positive index
kPhic_MWHP =         (kFreq_MWHP < 6948.89 ? i2Pisr * kFreq_MWHP : 0.99005)

aout_HPF1 biquad    aout_Sat, 1, -1, 0, 1, kPhic_MWHP-1, 0

; LPF1
; iPitch_MWLP from -48 to +168
kPitch_MWLP =         (iPitch-60) * kK_TrackL + (1- kCtr_MW) * kLP0 + kCtr_MW * kLP1
kFreq_MWLP table     kPitch_MWLP + 192, 11          ; exp table; add 192 for positive index
kPhic_MWLP =         (kFreq_MWLP < 6948.89 ? i2Pisr * kFreq_MWLP : 0.99005)

aout_Pipe biquad    aout_HPF1, kPhic_MWLP, 0, 0, 1, kPhic_MWLP-1, 0

; PUSH PULL
; Input aout_Air (from AIR)
; Input aout_Pipe  (from MW FILTER)
; Output aout_PPull (to FEEDBACK)

aout_PPull =         (aout_Pipe * kPush + kPolarity * kOffset) * aout_Air

; FEEDBACK
; Input aout_Pipe  (from MW FILTER)
; entrÃ©e kdly_DelTune (from DEL TUNE)
; Output aout_FeedBack (to SINGLE DELAY)

; Midi to freq conversion (note 69 = 440Hz)
; Cannot use cpsoct (P/12 + 3) because P can go below -36
kPitch_FB =         (iPitch - 60) * kK_TrackFB  + kRT_FB
kFreq_FB  table     kPitch_FB + 192, 11             ; exp table; add 192 for positive index
kLevel_FB =         60.0 * (1 - kdly_DT * kFreq_FB)
kLevel_FB =         0.001 * ampdb(kLevel_FB)

kPitch_FB_Rel =         kPitch_FB + kDamp_FB
kFreq_FB_Rel table     kPitch_FB_Rel + 192, 11      ; exp table; add 192 for positive index
kLevel_FB_Rel =         60.0 * (1 - kdly_DT * kFreq_FB_Rel)
kLevel_FB_Rel =         0.001 * ampdb(kLevel_FB_Rel)

          if (krel_ENV > .5) kgoto Rel_FB
aout_FBack =         aout_Pipe * kLevel_FB
          kgoto done_FB
Rel_FB:
aout_FBack =         aout_Pipe * kLevel_FB_Rel

done_FB:
aout_FeedBack =         (aout_FBack + aout_PPull) * kPolarity
; PIPE SECTION END
          xout      aout_Pipe
          endop

          opcode    REVERB, aa, akkkkkkkkkkkk

aIn_Reverb, kTime_Rev, kLR_Rev, kSize_Rev, kRT_Rev, kLP_Rev, kLD_Rev, kHD_Rev, kFrq_Rev, kSpin_Rev, kDizzy_Rev, kPos_Rev, kMix_Rev xin

aoutL_Feed init      0
aoutR_Feed init      0

; DEL SECTION
; Inputs ainL_dry and ainR_dry (global stereo signal)
; Outputs aoutL_Del et aoutR_Del (to DIFFUSION)

; direct signal
ainL_dry  =         aIn_Reverb
ainR_dry  =         aIn_Reverb

kdelL     =         kTime_Rev * (1 + kLR_Rev)
kdelR     =         kTime_Rev * (1 - kLR_Rev)

aoutL_Del vdelay    ainL_dry, kdelL, 500
aoutR_Del vdelay    ainR_dry, kdelR, 500

; DEL SECTION END

; DIFFUSION SECTION
; Inputs aoutL_Del and aoutR_Del (from DEL)
; Outputs ainL_wet and ainR_wet (to OUT)

; EARLY DIFF
; Inputs aoutL_Del and aoutR_Del (from DEL)
; Outputs ainL_EDiff and ainR_EDiff (to LOPASS)

; Diffusion with variable Delay ;ktime mini=2/sr
kDffs     =         0.5 + (kSize_Rev * 0.0041666666)

ktime_1L_ED table     kSize_Rev + 4, 1              ; exp table; in seconds
ktime_2L_ED table     kSize_Rev + 8, 1              ; exp table; in seconds
ktime_3L_ED table     kSize_Rev + 12, 1             ; exp table; in seconds

ktime_1R_ED table     kSize_Rev + 6, 1              ; exp table; in seconds
ktime_2R_ED table     kSize_Rev + 10, 1             ; exp table; in seconds
ktime_3R_ED table     kSize_Rev + 14, 1             ; exp table; in seconds

; Diffuser delay 1L
adel1L_ED init      0
amaxtime1L_ED delayr    0.2                         ; set maximum delay 200 ms
aEDiff_1L =         adel1L_ED + kDffs * aoutL_Del   ; FEED FORWARD
adel1L_ED deltap    ktime_1L_ED                     ; DELAY
          delayw    aoutL_Del - kDffs * aEDiff_1L   ; FEEDBACK
; Diffuser delay 2L
adel2L_ED init      0
amaxtime2L_ED delayr    0.2                         ; set maximum delay 200 ms
aEDiff_2L =         adel2L_ED + kDffs * aEDiff_1L   ; FEED FORWARD
adel2L_ED deltap    ktime_2L_ED                     ; DELAY
          delayw    aEDiff_1L - kDffs * aEDiff_2L   ; FEEDBACK
; Diffuser delay 3L
adel3L_ED init      0
amaxtime3L_ED delayr    0.2                         ; set maximum delay 200 ms
ainL_EDiff =         adel3L_ED + kDffs * aEDiff_2L  ; FEED FORWARD
adel3L_ED deltap    ktime_3L_ED                     ; DELAY
          delayw    aEDiff_2L - kDffs * ainL_EDiff  ; FEEDBACK

; Diffuser delay 1R
adel1R_ED init      0
amaxtime1R_ED delayr    0.2                         ; set maximum delay 200 ms
aEDiff_1R =         adel1R_ED + kDffs * aoutR_Del   ; FEED FORWARD
adel1R_ED deltap    ktime_1R_ED                     ; DELAY
          delayw    aoutR_Del - kDffs * aEDiff_1R   ; FEEDBACK
; Diffuser delay 2R
adel2R_ED init      0
amaxtime2R_ED delayr    0.2                         ; set maximum delay 200 ms
aEDiff_2R =         adel2R_ED + kDffs * aEDiff_1R   ; FEED FORWARD
adel2R_ED deltap    ktime_2R_ED                     ; DELAY
          delayw    aEDiff_1R - kDffs * aEDiff_2R   ; FEEDBACK
; Diffuser delay 3R
adel3R_ED init      0
amaxtime3R_ED delayr    0.2                         ; set maximum delay 200 ms
ainR_EDiff =         adel3R_ED + kDffs * aEDiff_2R  ; FEED FORWARD
adel3R_ED deltap    ktime_3R_ED                     ; DELAY
          delayw    aEDiff_2R - kDffs * ainR_EDiff  ; FEEDBACK

; LOPASS
; Inputs ainL_EDiff and ainR_EDiff (from EARLY DIFF)
; Outputs aoutL_LP and aoutR_LP  (to DAMP L, POWER FADE L, DAMP R, POWER FADE R)

kfreq_LP  table     kLP_Rev, 2                      ; exp2 table; Pitch to freq convertion in hertz

aoutL_LP  tone      ainL_EDiff, kfreq_LP
aoutR_LP  tone      ainR_EDiff, kfreq_LP

; DAMP L et R
; Inputs aoutL_LP (from LOPASS) and aoutR_Feed (from DIFF R)
; Inputs aoutR_LP (from LOPASS) and aoutL_Feed (from DIFF L)
; Outputs aoutL_Damp (to DIFF L) and aoutR_Damp (to DIFF R)

kvH       =         ampdb(-kHD_Rev)
kvL       =         ampdb(-kLD_Rev)

ainL_Damp =         aoutL_LP + aoutR_Feed
aH        pareq     ainL_Damp, 2093, kvH, 0.707, 2  ; L Damp HiShelfEQ
aoutL_Damp pareq     aH, 262, kvL, 0.707, 1         ; L Damp LoShelfEQ

ainR_Damp =         aoutR_LP + aoutL_Feed
aH        pareq     ainR_Damp, 2093, kvH, 0.707, 2  ; R Damp HiShelfEQ
aoutR_Damp pareq     aH, 262, kvL, 0.707, 1         ; R Damp LoShelfEQ

; 16 PHASE
; Outputs kphase1,kphase2,kphase3,kphase4 (to DIFF L)
; Outputs kphase5,kphase6,kphase7,kphase8 (to DIFF R)

; LFO +Slow Random gen N1
iseed1    =         0
krand1    randh     kDizzy_Rev, 400, iseed1
krand1    tonek     krand1, kFrq_Rev * 0.7
klfo1     poscil    kSpin_Rev, kFrq_Rev, 3, 0.9375  ; phase=1-1/16
kphase1   =         klfo1 * 0.001 + krand1 * 0.004
kphase5   =         - kphase1
; LFO +Slow Random gen N2
iseed2    =         0.2
krand2    randh     kDizzy_Rev, 400, iseed2
krand2    tonek     krand2, kFrq_Rev * 0.7
klfo2     poscil    kSpin_Rev, kFrq_Rev, 3, 0.875   ; phase=1-2/16
kphase2   =         klfo2 * 0.001 + krand2 * 0.004
kphase6   =         - kphase2
; LFO +Slow Random gen N3
iseed3    =         0.4
krand3    randh     kDizzy_Rev, 400, iseed3
krand3    tonek     krand3, kFrq_Rev * 0.7
klfo3     poscil    kSpin_Rev, kFrq_Rev, 3, 0.8125  ; phase=1-3/16
kphase3   =         klfo3 * 0.001 + krand3 * 0.004
kphase7   =         - kphase3
; LFO +Slow Random gen N4
iseed4    =         0.6
krand4    randh     kDizzy_Rev, 400, iseed4
krand4    tonek     krand4, kFrq_Rev * 0.7
klfo4     poscil    kSpin_Rev, kFrq_Rev, 3, 0.75    ; phase=1-4/16
kphase4   =         klfo4 * 0.001 + krand4 * 0.004
kphase8   =         - kphase4

; DIFF L
; Input aoutL_Damp (from DAMP L)
; Outputs aoutL_Diff (to POWER FADE L) and aoutL_Feed (to DAMP R)

; Diffusion with variable Delay ;ktime mini=2/sr
; iDffs same value as in EARLY DIFF

ktime_1L_Diff table     kSize_Rev + 31, 1           ; exp table; in seconds
ktime_2L_Diff table     kSize_Rev + 35, 1           ; exp table; in seconds
ktime_3L_Diff table     kSize_Rev + 39, 1           ; exp table; in seconds
ktime_4L_Diff table     kSize_Rev + 46, 1           ; exp table; in seconds

ktime_1L_Diff =         ktime_1L_Diff + kphase1
ktime_2L_Diff =         ktime_2L_Diff + kphase2
ktime_3L_Diff =         ktime_3L_Diff + kphase3
ktime_4L_DiffRT =         ktime_4L_Diff + kphase4

ktime_1L_Diff portk     ktime_1L_Diff, 0.1
ktime_2L_Diff portk     ktime_2L_Diff, 0.1
ktime_3L_Diff portk     ktime_3L_Diff, 0.1
ktime_4L_Diff portk     ktime_4L_DiffRT, 0.1

; Diffuser delay 1L
adel1L_Diff init      0
amaxtime1L_Diff delayr    1.0                       ; set maximum delay 1000 ms
aDiff_1L  =         adel1L_Diff + kDffs * aoutL_Damp ; FEED FORWARD
adel1L_Diff deltap3   ktime_1L_Diff                 ; DELAY
          delayw    aoutL_Damp - kDffs * aDiff_1L   ; FEEDBACK

; Diffuser delay 2L
adel2L_Diff init      0
amaxtime2L_Diff delayr    1.0                       ; set maximum delay 1000 ms
aDiff_2L  =         adel2L_Diff + kDffs * aDiff_1L  ; FEED FORWARD
adel2L_Diff deltap3   ktime_2L_Diff                 ; DELAY
          delayw    aDiff_1L - kDffs * aDiff_2L     ; FEEDBACK

; Diffuser delay 3L
adel3L_Diff init      0
amaxtime3L_Diff delayr    1.0                       ; set maximum delay 1000 ms
aoutL_Diff =         adel3L_Diff + kDffs * aDiff_2L ; FEED FORWARD
adel3L_Diff deltap3   ktime_3L_Diff                 ; DELAY
          delayw    aDiff_2L - kDffs * aoutL_Diff   ; FEEDBACK

; Single delay 4L
aoutL_SD  vdelay    aoutL_Diff, a(ktime_4L_Diff), 1500

kFeed1    table     kRT_Rev, 1                      ; exp table
kFeed2    =         -1.115 / kFeed1

aoutL_Feed =         aoutL_SD * ampdb( ktime_4L_DiffRT * kFeed2)

; DIFF R
; Input aoutR_Damp (from DAMP R)
; Outputs aoutR_Diff (to POWER FADE R) and aoutR_Feed (to DAMP L)

; Diffusion with variable Delay ;ktime mini=2/sr
; iDffs same value as in EARLY DIFF

ktime_1R_Diff table     kSize_Rev + 31, 1           ; exp table; in seconds
ktime_2R_Diff table     kSize_Rev + 35, 1           ; exp table; in seconds
ktime_3R_Diff table     kSize_Rev + 39, 1           ; exp table; in seconds
ktime_4R_Diff table     kSize_Rev + 46, 1           ; exp table; in seconds

ktime_1R_Diff =         ktime_1R_Diff + kphase5
ktime_2R_Diff =         ktime_2R_Diff + kphase6
ktime_3R_Diff =         ktime_3R_Diff + kphase7
ktime_4R_DiffRT =         ktime_4R_Diff + kphase8

ktime_1R_Diff portk     ktime_1R_Diff, 0.1
ktime_2R_Diff portk     ktime_2R_Diff, 0.1
ktime_3R_Diff portk     ktime_3R_Diff, 0.1
ktime_4R_Diff portk     ktime_4R_DiffRT, 0.1

; Diffuser delay 1R
adel1R_Diff init      0
amaxtime1R_Diff delayr    1.0                       ; set maximum delay 1000 ms
aDiff_1R  =         adel1R_Diff + kDffs * aoutR_Damp ; FEED FORWARD
adel1R_Diff deltap3   ktime_1R_Diff                 ; DELAY
          delayw    aoutR_Damp - kDffs * aDiff_1R   ; FEEDBACK

; Diffuser delay 2R
adel2R_Diff init      0
amaxtime2R_Diff delayr    1.0                       ; set maximum delay 1000 ms
aDiff_2R  =         adel2R_Diff + kDffs * aDiff_1R  ; FEED FORWARD
adel2R_Diff deltap3   ktime_2R_Diff                 ; DELAY
          delayw    aDiff_1R - kDffs * aDiff_2R     ; FEEDBACK

; Diffuser delay 3R
adel3R_Diff init      0
amaxtime3R_Diff delayr    1.0                       ; set maximum delay 1000 ms
aoutR_Diff =         adel3R_Diff + kDffs * aDiff_2R ; FEED FORWARD
adel3R_Diff deltap3   ktime_3R_Diff                 ; DELAY
          delayw    aDiff_2R - kDffs * aoutR_Diff   ; FEEDBACK

; Single delay 4R
aoutR_SD  vdelay    aoutR_Diff, a(ktime_4R_Diff), 1500

; iFeed2 same as in DIFF L
aoutR_Feed =         aoutR_SD * ampdb( ktime_4R_DiffRT * kFeed2)

; POWER FADE L and R
; Inputs aoutL_LP (from LOPASS) and aoutL_Diff (from DIFF L)
; Inputs aoutR_LP (from LOPASS) and aoutR_Diff (from DIFF R)
; Outputs ainL_wet and ainR_wet (to OUT)

ksqrtPos_Rev0 =         sqrt(1 - kPos_Rev)
ksqrtPos_Rev1 =         sqrt(kPos_Rev)

ainL_wet  =         ksqrtPos_Rev0 * aoutL_LP + ksqrtPos_Rev1 * aoutL_Diff
ainR_wet  =         ksqrtPos_Rev0 * aoutR_LP + ksqrtPos_Rev1 * aoutR_Diff

; DIFFUSION SECTION END

; OUT SECTION
; Inputs ainL_dry and ainR_dry (global inputs of stereo signal)
; Inputs ainL_wet and ainR_wet (from DIFFUSION)
; Outputs audio aoutL and aoutR

ksqrtMix_Rev0 =         sqrt(1 - kMix_Rev)
ksqrtMix_Rev1 =         sqrt(kMix_Rev)

aoutL     =         ksqrtMix_Rev0 * ainL_dry + ksqrtMix_Rev1 * ainL_wet
aoutR     =         ksqrtMix_Rev0 * ainR_dry + ksqrtMix_Rev1 * ainR_wet

; OUT SECTION END

          xout      aoutL, aoutR
          endop

          instr     1                               ; Pipe (physical waveguide)
; ctrl reading
; ENV
iAtt_ENV  =         -20                             ; Air envelope: Attack, -20 to 100
iDec_ENV  =         20.8                            ; Air envelope: Decay, -20 to 100
iSus_ENV  =         0                               ; Air envelope: Sustain, 0 to 1
iRel_ENV  =         10                              ; Air envelope: Release, -20 to 100
iVel_ENV  =         0                               ; Air envelope: Velocity, 0 to 1
iScaling_ENV =         -0.25                        ; Air envelope: Key scaling, -1 to 1
; GEN
kDC_Noise_GEN init      1                           ; Air: Noise, 0 to 1
kCut_GEN  init      78                              ; Air: Cutoff, 0 to 120
kRes_GEN  init      0.34                            ; Air: Resonance, 0 to 1
kK_Track_GEN init      0.32                         ; Air: Cutoff, key tracking, 0 to 2
kV_Track_GEN init      0.4                          ; Air: Cutoff, velocity, 0 to 1
k1_Pole_GEN init      0                             ; Air: One-pole filter, 0 to 1: off | on
; Pipe
kCtr_MW   init      0                               ; Pipe: Mod wheel, 0 to 1
iPolarity =         0                               ; Pipe: Turn the polarity, 0 to 1: off | on
; Pipe DELTUNE
kTune_DT  init      -12                             ; Delay tune: Tune, -60 to 60
kFine_DT  init      0.2                             ; Delay tune: Fine tune, -1 to 1
kSREC_DT  init      -0.45                           ; Delay tune: Samples, -5 to 1
kMW_DT    init      0.24                            ; Delay tune: Mod wheel to delay, -2 to 2
; Pipe FEEDBACK
kRT_FB    init      -90                             ; Feedback: Time, -90 to 30
kK_TrackFB init      1.64                           ; Feedback: Key tracking, 0 to 2
kDamp_FB  init      79.2                            ; Feedback: Damping at release, 0 to 120
; Pipe ALLPASS TUNE
kTune_AP  init      -12                             ; Allpass tune: Tune, -60 to 60
kFine_AP  init      0.2                             ; Allpass tune: Fine tune, -1 to 1
kSREC_AP  init      -0.45                           ; Allpass tune: Samples, -5 to 1
kMW_AP    init      0                               ; Allpass tune: Mod wheel to allpass, -2 to 2
; Pipe ALLPASS
kDffs_AP  init      0                               ; Allpass: Diffusion, -1 to 1
kPower_AP init      0                               ; Allpass: On, 0 to 1: off | on
; Pipe PUSH PULL
kOffset   init      1                               ; Push pull: Offset, -1 to 1
kPush     init      0.36                            ; Push pull: Amount, 0 to 2
; Pipe SATURATION
kSoftHard init      1                               ; Saturation: Soft to hard, 0 to 1
kSym      init      0.19                            ; Saturation: Symmetry, 0 to 1
; Pipe MW FILTER
kHP0      init      0                               ; Filter: Highpass at rest, 0 to 120
kHP1      init      0                               ; Filter: Highpass with mod wheel, 0 to 120
kK_TrackH init      1                               ; Filter: Highpass, key tracking, 0 to 2
kLP0      init      79.2                            ; Filter: Lowpass at rest, 0 to 120
kLP1      init      60                              ; Filter: Lowpass with mod wheel, 0 to 120
kK_TrackL init      1                               ; Filter: Lowpass, key tracking, 0 to 2

kMain_Vol init      5                               ; Volume, 0 to 5

kPolarity =         1 - 2*iPolarity

iPitch    =         p4                              ; iPitch, midi note from 36 to 84 with midi keyboard

aout_Pipe PIPE      iPitch, iAtt_ENV, iDec_ENV, iSus_ENV, iRel_ENV, iVel_ENV, iScaling_ENV, kDC_Noise_GEN, kCut_GEN, \
                      kRes_GEN, kK_Track_GEN, kV_Track_GEN, k1_Pole_GEN, kCtr_MW, kPolarity, kTune_DT, kFine_DT, \
                      kSREC_DT, kMW_DT, kRT_FB, kK_TrackFB, kDamp_FB, kTune_AP, kFine_AP, kSREC_AP, kMW_AP, kDffs_AP, \
                      kPower_AP, kOffset, kPush, kSoftHard, kSym, kHP0, kHP1, kK_TrackH, kLP0, kLP1, kK_TrackL

gaIn_Reverb =         gaIn_Reverb + aout_Pipe * kMain_Vol
          endin

          instr     99                              ; Reverb unit

; Running LED, just for fun
ktempo    lfo       1, 0.5, 2
          chnset    ktempo, "tempo"

kTime_Rev init      24                              ; Reverb: Predelay, 0 to 240
kLR_Rev   init      -0.58                           ; Reverb: Left and right, -1 to 1
kSize_Rev init      16.8                            ; Reverb: Size, 0 to 60
kRT_Rev   init      45.6                            ; Reverb: Time, 0 to 120
kLP_Rev   init      144                             ; Reverb: Lowpass, 24 to 144
kLD_Rev   init      0                               ; Reverb: Low damping, 0 to 30
kHD_Rev   init      1.8                             ; Reverb: High damping, 0 to 30
kFrq_Rev  init      0.42                            ; Reverb: Rate, 0 to 2
kSpin_Rev init      0.3                             ; Reverb: Spin, 0 to 2
kDizzy_Rev init      0.5                            ; Reverb: Dizzy, 0 to 2
kPos_Rev  init      0.51                            ; Reverb: Position, 0 to 1
kMix_Rev  init      0.34                            ; Reverb: Mix, 0 to 1

          denorm    gaIn_Reverb

aoutL, aoutR REVERB    gaIn_Reverb, kTime_Rev, kLR_Rev, kSize_Rev, kRT_Rev, kLP_Rev, kLD_Rev, kHD_Rev, kFrq_Rev, \
                      kSpin_Rev, kDizzy_Rev, kPos_Rev, kMix_Rev

; vu-meters
kLeft     rms       aoutL
kRight    rms       aoutR
          chnset    kLeft, "vu_Left"
          chnset    kRight, "vu_Right"

          outs      aoutL*1.43, aoutR*1.43

gaIn_Reverb =         0
          endin
</CsInstruments>
<CsScore>
; Table  exp= (1/1000) * pow(10; (indx-44)/20) for ADSR (in sec)
f 10 0 256 -25 0 0.000006 12 0.000025 24 0.0001 36 0.000398 48 0.001584 60 0.006309 72 0.02511 84
    0.1 96 0.398107 108 1.5848931 120 6.3095734 132 25.1188 144 100.0 156 398.10 168 1584.89 256
    2000
; Table  exp= 440 * pow(2; (indx-192-69)/12) Pitch to Frequency table for P=-192 Ã  +198
f 11 0 512 -25 0 0.00012475 12 0.00024951 24 0.00049901 36 0.00099802 48 0.00199604 60 0.00399209 72
    0.00798418 84 0.01596836 96 0.03193671 108 0.06387343 120 0.12774686 132 0.25549372 144
    0.51098743 156 1.02197486 168 2.04394973 180 4.08789946 192 8.17579892 204 16.3515978 216
    32.7031957 228 65.4063913 240 130.812783 252 261.625565 264 523.251131 276 1046.50226 288
    2093.00452 300 4186.00904 312 8372.01809 324 16744.0362 336 33488.0724 348 66976.1447 360
    133952.289 372 267904.579 384 535809.158 396 1071618.32 512 100

; Reverb
f 1 0 128 -25 0 0.00227272727 128 3.69431518  ; Table exp1= (1/440) * pow(2; (indx)/12)
f 2 0 128 -25 0 8.17579892 128 13289.7503  ; Table exp2= 440 * pow(2; (indx-69)/12)
f 3 0 512 10 1  ; sinus for poscil

i 99 0 14
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
