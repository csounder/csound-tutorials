<CsoundSynthesizer>
<CsOptions>
-n -d -m0 -M0
</CsOptions>
<CsInstruments>
; cqt-pipe-synth.csd: Pipe Synth
; René Djack. From The Csound Catalog: CsoundQt Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; STUDIO: THE FIRST VALUES OF THE FADERS (0 TO 1), AND THEIR CC NUMBERS
          chnset    0, "s_at"
          chnset    21, "cc_s_at"
          chnset    0.5, "s_de"
          chnset    29, "cc_s_de"
          chnset    1, "s_su"
          chnset    30, "cc_s_su"
          chnset    1, "s_re"
          chnset    22, "cc_s_re"
          chnset    0.12, "s_va"
          chnset    94, "cc_s_va"
          chnset    0, "c_kn1"
          chnset    31, "cc_c_kn1"
          chnset    0.34, "c_kn2"
          chnset    102, "cc_c_kn2"
          chnset    0, "c_kn3"
          chnset    103, "cc_c_kn3"
          chnset    0.25, "c_kn4"
          chnset    104, "cc_c_kn4"
          chnset    0, "c_kn5"
          chnset    105, "cc_c_kn5"
          chnset    0.375, "c_kn6"
          chnset    106, "cc_c_kn6"
          chnset    1, "c_kn7"
          chnset    107, "cc_c_kn7"
          chnset    0.65, "c_kn8"
          chnset    108, "cc_c_kn8"
          chnset    0.34, "c_kn9"
          chnset    109, "cc_c_kn9"
          chnset    0.16, "c_kn10"
          chnset    110, "cc_c_kn10"
          chnset    0.4, "c_kn11"
          chnset    111, "cc_c_kn11"
          chnset    0, "c_kn12"
          chnset    112, "cc_c_kn12"
          chnset    0, "c_kn13"
          chnset    113, "cc_c_kn13"
          chnset    0, "c_kn14"
          chnset    114, "cc_c_kn14"
          chnset    0.4, "c_kn15"
          chnset    115, "cc_c_kn15"
          chnset    0.6, "c_kn16"
          chnset    116, "cc_c_kn16"
          chnset    0.758333, "c_kn17"
          chnset    117, "cc_c_kn17"
          chnset    0.56, "c_kn18"
          chnset    118, "cc_c_kn18"
          chnset    0, "c_kn19"
          chnset    119, "cc_c_kn19"
          chnset    0.82, "c_kn20"
          chnset    41, "cc_c_kn20"
          chnset    0.66, "c_kn21"
          chnset    42, "cc_c_kn21"
          chnset    0.4, "c_kn22"
          chnset    43, "cc_c_kn22"
          chnset    0.6, "c_kn23"
          chnset    44, "cc_c_kn23"
          chnset    0.758333, "c_kn24"
          chnset    45, "cc_c_kn24"
          chnset    0.5, "c_kn25"
          chnset    46, "cc_c_kn25"
          chnset    0.5, "c_kn26"
          chnset    47, "cc_c_kn26"
          chnset    0, "c_kn27"
          chnset    48, "cc_c_kn27"
          chnset    1, "c_kn28"
          chnset    49, "cc_c_kn28"
          chnset    0.18, "c_kn29"
          chnset    50, "cc_c_kn29"
          chnset    1, "c_kn30"
          chnset    51, "cc_c_kn30"
          chnset    0.19, "c_kn31"
          chnset    52, "cc_c_kn31"
          chnset    0, "c_kn32"
          chnset    53, "cc_c_kn32"
          chnset    0, "c_kn33"
          chnset    54, "cc_c_kn33"
          chnset    0.5, "c_kn34"
          chnset    55, "cc_c_kn34"
          chnset    0.66, "c_kn35"
          chnset    56, "cc_c_kn35"
          chnset    0.5, "c_kn36"
          chnset    57, "cc_c_kn36"
          chnset    0.5, "c_kn37"
          chnset    58, "cc_c_kn37"
          chnset    1, "c_kn38"
          chnset    59, "cc_c_kn38"
          chnset    0.1, "c_kn39"
          chnset    60, "cc_c_kn39"
          chnset    0.21, "c_kn40"
          chnset    61, "cc_c_kn40"
          chnset    0.28, "c_kn41"
          chnset    62, "cc_c_kn41"
          chnset    0.38, "c_kn42"
          chnset    63, "cc_c_kn42"
          chnset    1, "c_kn43"
          chnset    70, "cc_c_kn43"
          chnset    0, "c_kn44"
          chnset    71, "cc_c_kn44"
          chnset    0.06, "c_kn45"
          chnset    72, "cc_c_kn45"
          chnset    0.21, "c_kn46"
          chnset    73, "cc_c_kn46"
          chnset    0.15, "c_kn47"
          chnset    74, "cc_c_kn47"
          chnset    0.25, "c_kn48"
          chnset    79, "cc_c_kn48"
          chnset    0.51, "c_kn49"
          chnset    80, "cc_c_kn49"
          chnset    0.34, "c_kn50"
          chnset    81, "cc_c_kn50"
          chnset    0, "s_mo"
          chnset    65, "cc_s_mo"
          chnset    0.45, "s_gl"
          chnset    5, "cc_s_gl"
          chnset    0.5, "t_tu"
          chnset    75, "cc_t_tu"
          chnset    0.166667, "t_be"
          chnset    78, "cc_t_be"
          chnset    0, "t_vi"
          chnset    77, "cc_t_vi"
          chnset    0.45, "t_vr"
          chnset    76, "cc_t_vr"
          chnset    0.88, "x_fc"
          chnset    23, "cc_x_fc"
          chnset    0.02, "x_fq"
          chnset    24, "cc_x_fq"
          chnset    0, "x_ft"
          chnset    3, "cc_x_ft"
          chnset    0.56, "x_lo"
          chnset    18, "cc_x_lo"
          chnset    0.5, "x_mi"
          chnset    19, "cc_x_mi"
          chnset    0.48, "x_hi"
          chnset    20, "cc_x_hi"
          chnset    0.4, "s_kt"
          chnset    92, "cc_s_kt"
          chnset    0.3, "s_vf"
          chnset    93, "cc_s_vf"
          chnset    0.2, "x_dm"
          chnset    25, "cc_x_dm"
          chnset    0.32, "x_dt"
          chnset    26, "cc_x_dt"
          chnset    0.4, "x_df"
          chnset    12, "cc_x_df"
          chnset    0.6, "x_dc"
          chnset    13, "cc_x_dc"
          chnset    0.35, "x_cm"
          chnset    27, "cc_x_cm"
          chnset    0.4, "x_cr"
          chnset    14, "cc_x_cr"
          chnset    0.35, "x_cd"
          chnset    15, "cc_x_cd"
          chnset    0.34, "x_rm"
          chnset    28, "cc_x_rm"
          chnset    0.8, "x_rs"
          chnset    16, "cc_x_rs"
          chnset    0.62, "x_rc"
          chnset    17, "cc_x_rc"
          chnset    0.5, "x_sp"
          chnset    85, "cc_x_sp"
          chnset    0.35, "x_wd"
          chnset    86, "cc_x_wd"
          chnset    0, "x_tu"
          chnset    87, "cc_x_tu"
          chnset    0.1, "x_dr"
          chnset    9, "cc_x_dr"
          chnset    0.17, "x_li"
          chnset    88, "cc_x_li"
          chnset    0.45, "x_lr"
          chnset    89, "cc_x_lr"
          chnset    0.8, "x_vo"
          chnset    1, "cc_x_vo"
          chnset    0.5, "x_pa"
          chnset    10, "cc_x_pa"
          chnset    1, "learn"        ; 1 = NOT LEARNING
          massign   0, 9980           ; ALL MIDI CHANNELS PLAY THE KEYS
          pgmassign 0, 0
gkcc      init      0
gkccval   init      0
gknewcc   init      0
gkStPch   init      1
gkStSem   init      0
gkStBnd   init      0
gkStAft   init      0
iStV      chnget    "t_tu"
gkt_tu    init      -12+iStV*24
iStV      chnget    "t_be"
gkt_be    init      iStV*12
iStV      chnget    "t_vi"
gkt_vi    init      iStV*1
iStV      chnget    "t_vr"
gkt_vr    init      1+iStV*9
iStV      chnget    "x_fc"
gkx_fc    init      40*450^iStV
iStV      chnget    "x_fq"
gkx_fq    init      0.5+iStV*11.5
iStV      chnget    "x_ft"
gkx_ft    init      int(iStV*2+.5)
iStV      chnget    "x_lo"
gkx_lo    init      -15+iStV*30
iStV      chnget    "x_mi"
gkx_mi    init      -15+iStV*30
iStV      chnget    "x_hi"
gkx_hi    init      -15+iStV*30
iStV      chnget    "x_dm"
gkx_dm    init      iStV*100
iStV      chnget    "x_dt"
gkx_dt    init      20+iStV*1180
iStV      chnget    "x_df"
gkx_df    init      iStV*90
iStV      chnget    "x_dc"
gkx_dc    init      400*35^iStV
iStV      chnget    "x_cm"
gkx_cm    init      iStV*100
iStV      chnget    "x_cr"
gkx_cr    init      0.05*120^iStV
iStV      chnget    "x_cd"
gkx_cd    init      0.2+iStV*8.8
iStV      chnget    "x_rm"
gkx_rm    init      iStV*100
iStV      chnget    "x_rs"
gkx_rs    init      0.5+iStV*0.47
iStV      chnget    "x_rc"
gkx_rc    init      800*20^iStV
iStV      chnget    "x_sp"
gkx_sp    init      int(iStV*2+.5)
iStV      chnget    "x_wd"
gkx_wd    init      iStV*100
iStV      chnget    "x_tu"
gkx_tu    init      iStV*30
iStV      chnget    "x_dr"
gkx_dr    init      iStV*100
iStV      chnget    "x_li"
gkx_li    init      iStV*18
iStV      chnget    "x_lr"
gkx_lr    init      0.02*50^iStV
iStV      chnget    "x_vo"
gkx_vo    init      -40+iStV*50
iStV      chnget    "x_pa"
gkx_pa    init      -100+iStV*200
giStKey   ftgen     29002, 0, -128, -2, 0
giStVel   ftgen     29003, 0, -128, -2, 0
giStDn    ftgen     29005, 0, -128, -2, 0
giStCut   ftgen     29006, 0, -128, -2, 0
giStCnt   init      0
gkStInst  init      0
gkStMK    init      0
gkStSt    init      0
gkStEnd   init      0
gkStBase  init      60
gkStTgt   init      60
gkStCur   init      60
gkStSnp   init      1
; ATTACK, DECAY, SUSTAIN AND RELEASE FOR ONE NOTE. AT THE TOP OF THE RELEASE FADER THE INSTRUMENT KEEPS ITS OWN RELEASE.
          opcode    StudioEnv, ak, iiii
inote, idiv, iown, iloud xin
ikey      =         int(int(frac(inote)*1000+.01)/idiv)
iv        chnget    "s_at"
iat       =         0.001*3000^iv
ivel      table     ikey, giStVel     ; 0 TO 1
iva       chnget    "s_va"
iat       =         iat+iva*(1-ivel)*.4 ; A SOFT NOTE STARTS MORE SLOWLY
iv        chnget    "s_de"
ide       =         0.01*800^iv
isu       chnget    "s_su"
istroke   table     ikey, giStKey
kstroke   table     ikey, giStKey
krel      init      1
kv        chnget    "s_re"
kre       =         0.02*400^kv
kcu       table     ikey, giStCut
kre       =         (istroke <= kcu ? .004 : kre) ; ONE VOICE: THE NEXT NOTE ENDS THIS ONE AT ONCE
          if        kstroke != istroke then
krel      =         max(0, krel-ksmps/(sr*kre))
          endif
kenv      linseg    (iat < .002 ? 1 : 0), iat, 1, ide, isu, 1, isu
ito       =         1
          if        iloud == 1 then
ito       chnget    "s_to"
ito       =         1+ito*(ivel*1.27-1)
          endif
aenv      interp    kenv*krel*krel*ito
kkt       chnget    "s_kt"
kvf       chnget    "s_vf"
kcut      =         gkx_fc*semitone((ikey-60)*kkt*1.5-kvf*60*(1-ivel)) ; THE FILTER OPENS WITH THE KEY AND THE VELOCITY
kcut      limit     kcut, 30, 20000
          if        iown == 0 then
aend      linsegr   1, 1, 1, .02, 0
aenv      =         aenv*aend
          endif
          xout      aenv, kcut
          endop
; THE FILTER OF ONE NOTE
          opcode    StudioOut, a, ak
ain, kcut xin
aout      =         ain
          if        kcut < 17500 || gkx_ft > 0 then
aout      zdf_2pole ain, kcut, gkx_fq, gkx_ft
          endif
          xout      aout
          endop
; ONE FADER: THE SCREEN AND A MIDI CC SHARE ONE CHANNEL
          opcode    StControl, k, Si
Sname, inum xin
Scc       sprintf   "cc_%s", Sname
kcc       chnget    Scc
klearn    chnget    "learn"
          if        gknewcc == 1 then
          if        klearn == inum then ; MIDI LEARN: THIS FADER IS WAITING
kcc       =         gkcc
          chnset    kcc, Scc
          chnset    k(1), "learn"
          endif
          if        gkcc == kcc then
          chnset    gkccval/127, Sname
          endif
          endif
kval      chnget    Sname
isv       chnget    Sname
kval      portk     kval, .02, isv
          xout      kval
          endop

chnset -20, "kn1"
chnset 20.8, "kn2"
chnset 0, "kn3"
chnset 10, "kn4"
chnset 0, "kn5"
chnset -0.25, "kn6"
chnset 1, "kn7"
chnset 78, "kn8"
chnset 0.34, "kn9"
chnset 0.32, "kn10"
chnset 0.4, "kn11"
chnset 0, "kn12"
chnset 0, "kn13"
chnset 0, "kn14"
chnset -12, "kn15"
chnset 0.2, "kn16"
chnset -0.45, "kn17"
chnset 0.24, "kn18"
chnset -90, "kn19"
chnset 1.64, "kn20"
chnset 79.2, "kn21"
chnset -12, "kn22"
chnset 0.2, "kn23"
chnset -0.45, "kn24"
chnset 0, "kn25"
chnset 0, "kn26"
chnset 0, "kn27"
chnset 1, "kn28"
chnset 0.36, "kn29"
chnset 1, "kn30"
chnset 0.19, "kn31"
chnset 0, "kn32"
chnset 0, "kn33"
chnset 1, "kn34"
chnset 79.2, "kn35"
chnset 60, "kn36"
chnset 1, "kn37"
chnset 5, "kn38"
chnset 24, "kn39"
chnset -0.58, "kn40"
chnset 16.8, "kn41"
chnset 45.6, "kn42"
chnset 144, "kn43"
chnset 0, "kn44"
chnset 1.8, "kn45"
chnset 0.42, "kn46"
chnset 0.3, "kn47"
chnset 0.5, "kn48"
chnset 0.51, "kn49"
chnset 0.34, "kn50"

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
aStRel, kStCut StudioEnv p1, 1, 1, 0          ; STUDIO: ENVELOPE, KEY AND VELOCITY
; ctrl reading
; ENV
iAtt_ENV chnget "kn1"
iDec_ENV chnget "kn2"
iSus_ENV chnget "kn3"
iRel_ENV chnget "kn4"
iVel_ENV chnget "kn5"
iScaling_ENV chnget "kn6"
; GEN
kDC_Noise_GEN init chnget:i("kn7")
kDC_Noise_GEN chnget "kn7"
kCut_GEN init chnget:i("kn8")
kCut_GEN chnget "kn8"
kRes_GEN init chnget:i("kn9")
kRes_GEN chnget "kn9"
kK_Track_GEN init chnget:i("kn10")
kK_Track_GEN chnget "kn10"
kV_Track_GEN init chnget:i("kn11")
kV_Track_GEN chnget "kn11"
k1_Pole_GEN init chnget:i("kn12")
k1_Pole_GEN chnget "kn12"
; Pipe
kCtr_MW init chnget:i("kn13")
kCtr_MW chnget "kn13"
iPolarity chnget "kn14"
; Pipe DELTUNE
kTune_DT init chnget:i("kn15")
kTune_DT chnget "kn15"
kFine_DT init chnget:i("kn16")
kFine_DT chnget "kn16"
kSREC_DT init chnget:i("kn17")
kSREC_DT chnget "kn17"
kMW_DT init chnget:i("kn18")
kMW_DT chnget "kn18"
; Pipe FEEDBACK
kRT_FB init chnget:i("kn19")
kRT_FB chnget "kn19"
kK_TrackFB init chnget:i("kn20")
kK_TrackFB chnget "kn20"
kDamp_FB init chnget:i("kn21")
kDamp_FB chnget "kn21"
; Pipe ALLPASS TUNE
kTune_AP init chnget:i("kn22")
kTune_AP chnget "kn22"
kFine_AP init chnget:i("kn23")
kFine_AP chnget "kn23"
kSREC_AP init chnget:i("kn24")
kSREC_AP chnget "kn24"
kMW_AP init chnget:i("kn25")
kMW_AP chnget "kn25"
; Pipe ALLPASS
kDffs_AP init chnget:i("kn26")
kDffs_AP chnget "kn26"
kPower_AP init chnget:i("kn27")
kPower_AP chnget "kn27"
; Pipe PUSH PULL
kOffset init chnget:i("kn28")
kOffset chnget "kn28"
kPush init chnget:i("kn29")
kPush chnget "kn29"
; Pipe SATURATION
kSoftHard init chnget:i("kn30")
kSoftHard chnget "kn30"
kSym init chnget:i("kn31")
kSym chnget "kn31"
; Pipe MW FILTER
kHP0 init chnget:i("kn32")
kHP0 chnget "kn32"
kHP1 init chnget:i("kn33")
kHP1 chnget "kn33"
kK_TrackH init chnget:i("kn34")
kK_TrackH chnget "kn34"
kLP0 init chnget:i("kn35")
kLP0 chnget "kn35"
kLP1 init chnget:i("kn36")
kLP1 chnget "kn36"
kK_TrackL init chnget:i("kn37")
kK_TrackL chnget "kn37"

kMain_Vol init chnget:i("kn38")
kMain_Vol chnget "kn38"

kPolarity =         1 - 2*iPolarity

iPitch    =         p4                              ; iPitch, midi note from 36 to 84 with midi keyboard

aout_Pipe PIPE      iPitch, iAtt_ENV, iDec_ENV, iSus_ENV, iRel_ENV, iVel_ENV, iScaling_ENV, kDC_Noise_GEN, kCut_GEN, \
                      kRes_GEN, kK_Track_GEN, kV_Track_GEN, k1_Pole_GEN, kCtr_MW, kPolarity, kTune_DT, kFine_DT, \
                      kSREC_DT, kMW_DT, kRT_FB, kK_TrackFB, kDamp_FB, kTune_AP, kFine_AP, kSREC_AP, kMW_AP, kDffs_AP, \
                      kPower_AP, kOffset, kPush, kSoftHard, kSym, kHP0, kHP1, kK_TrackH, kLP0, kLP1, kK_TrackL

gaIn_Reverb =         gaIn_Reverb + StudioOut((aout_Pipe * kMain_Vol)*aStRel, kStCut)
          endin

          instr     99                              ; Reverb unit

; Running LED, just for fun
ktempo    lfo       1, 0.5, 2
          chnset    ktempo, "tempo"

kTime_Rev init chnget:i("kn39")
kTime_Rev chnget "kn39"
kLR_Rev init chnget:i("kn40")
kLR_Rev chnget "kn40"
kSize_Rev init chnget:i("kn41")
kSize_Rev chnget "kn41"
kRT_Rev init chnget:i("kn42")
kRT_Rev chnget "kn42"
kLP_Rev init chnget:i("kn43")
kLP_Rev chnget "kn43"
kLD_Rev init chnget:i("kn44")
kLD_Rev chnget "kn44"
kHD_Rev init chnget:i("kn45")
kHD_Rev chnget "kn45"
kFrq_Rev init chnget:i("kn46")
kFrq_Rev chnget "kn46"
kSpin_Rev init chnget:i("kn47")
kSpin_Rev chnget "kn47"
kDizzy_Rev init chnget:i("kn48")
kDizzy_Rev chnget "kn48"
kPos_Rev init chnget:i("kn49")
kPos_Rev chnget "kn49"
kMix_Rev init chnget:i("kn50")
kMix_Rev chnget "kn50"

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
instr 9990

endin
instr 9991
event_i "i", 1+p4/1000, 0, -1, p4, p5
endin
instr 9992
event_i "i", -(1+p4/1000), 0, 0, p4, 0
endin

          instr     9980                      ; STUDIO: ONE KEY OF THE KEYBOARD
inum      notnum
ivel      veloc
iv        chnget    "s_mo"                    ; MANY VOICES, ONE VOICE, OR ONE VOICE THAT SLIDES
imo       =         int(iv*2+.5)
ipk       =         inum
itm       times
iother    =         -1
ik        =         0
          while ik < 128 do                             ; IS ANOTHER KEY DOWN?
idn       table     ik, giStDn
iother    =         (idn > 0 && ik != inum ? ik : iother)
ik        =         ik+1
          od
giStCnt   =         giStCnt+1
          tableiw   giStCnt, inum, giStDn
istroke   table     inum, giStKey             ; COUNTS THE STROKES OF THIS KEY
istroke   =         istroke+1
kstroke   init      istroke+1
inst      =         1+inum/1000+(istroke % 9)/100000
          if imo == 2 && iother >= 0 && ipk == inum && i(gkStEnd) > itm then ; LEGATO: THE SAME NOTE SLIDES TO THE NEW KEY
gkStTgt   init      inum
          else
          if imo >= 1 && i(gkStInst) > 0 then           ; ONE VOICE: THE OLD NOTE MAKES ROOM
          tableiw   i(gkStSt), i(gkStMK), giStCut
          tableiw   i(gkStSt)+1, i(gkStMK), giStKey
istroke   table     inum, giStKey
istroke   =         istroke+1
kstroke   init      istroke+1
inst      =         1+inum/1000+(istroke % 9)/100000
          event_i   "i", 9981, .015, .01, i(gkStInst), 1
          endif
          tableiw   istroke, inum, giStKey
          tableiw   ivel/127, inum, giStVel
          event_i   "i", inst, 0, -1, inum, ivel
gkStSnp   init      (imo == 1 && i(gkStInst) > 0 ? 0 : 1)
gkStInst  init      (imo >= 1 ? inst : 0)
gkStMK    init      inum
gkStSt    init      istroke
gkStEnd   init      itm+1000000000
gkStBase  init      (imo >= 1 ? ipk : 60)
gkStTgt   init      (imo >= 1 ? ipk : 60)
          endif
kzero     init      0
krel      release
          if krel == 1 then
          tablew    kzero, inum, giStDn
          if imo >= 1 then                              ; ONE VOICE: IS ANOTHER KEY STILL DOWN?
klast     =         -1
kbest     =         0
kk        =         0
          while kk < 128 do
kdn       table     kk, giStDn
klast     =         (kdn > kbest ? kk : klast)
kbest     =         max(kdn, kbest)
kk        =         kk+1
          od
          if klast >= 0 then
          if ipk == inum then
gkStTgt   =         klast                     ; THEN THE PITCH GOES BACK TO IT
          endif
          else
kre       chnget    "s_re"
          if kre < .995 then                            ; THE GLOBAL ENVELOPE TAKES OVER THE RELEASE
          tablew    gkStSt+1, gkStMK, giStKey
          event     "i", 9981, 0.02*400^kre+.03, .01, gkStInst, 0
          else
          turnoff2  gkStInst, 4, 1
          endif
          endif
          else
kre       chnget    "s_re"
          if kre < .995 then                            ; THE GLOBAL ENVELOPE TAKES OVER THE RELEASE
          tablew    kstroke, inum, giStKey
          event     "i", 9981, 0.02*400^kre+.03, .01, inst, 0
          else
          turnoff2  inst, 4, 1
          endif
          endif
          turnoff
          endif
          endin

          instr     9981                      ; STUDIO: ENDS A NOTE AFTER ITS RELEASE
irls      =         (p5 == 1 ? 0 : 1)
          turnoff2  p4, 4, irls
          endin

          instr     9982                      ; STUDIO: READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kv        StControl "s_at", 2
kv        StControl "s_de", 3
kv        StControl "s_su", 4
kv        StControl "s_re", 5
kv        StControl "s_va", 6
kv        StControl "c_kn1", 7
kreal     =         -20+kv*120
          chnset    kreal, "kn1"
kv        StControl "c_kn2", 8
kreal     =         -20+kv*120
          chnset    kreal, "kn2"
kv        StControl "c_kn3", 9
kreal     =         kv*1
          chnset    kreal, "kn3"
kv        StControl "c_kn4", 10
kreal     =         -20+kv*120
          chnset    kreal, "kn4"
kv        StControl "c_kn5", 11
kreal     =         kv*1
          chnset    kreal, "kn5"
kv        StControl "c_kn6", 12
kreal     =         -1+kv*2
          chnset    kreal, "kn6"
kv        StControl "c_kn7", 13
kreal     =         kv*1
          chnset    kreal, "kn7"
kv        StControl "c_kn8", 14
kreal     =         kv*120
          chnset    kreal, "kn8"
kv        StControl "c_kn9", 15
kreal     =         kv*1
          chnset    kreal, "kn9"
kv        StControl "c_kn10", 16
kreal     =         kv*2
          chnset    kreal, "kn10"
kv        StControl "c_kn11", 17
kreal     =         kv*1
          chnset    kreal, "kn11"
kv        StControl "c_kn12", 18
kreal     =         int(kv*1+.5)
          chnset    kreal, "kn12"
kv        StControl "c_kn13", 19
kreal     =         kv*1
          chnset    kreal, "kn13"
kv        StControl "c_kn14", 20
kreal     =         int(kv*1+.5)
          chnset    kreal, "kn14"
kv        StControl "c_kn15", 21
kreal     =         -60+kv*120
          chnset    kreal, "kn15"
kv        StControl "c_kn16", 22
kreal     =         -1+kv*2
          chnset    kreal, "kn16"
kv        StControl "c_kn17", 23
kreal     =         -5+kv*6
          chnset    kreal, "kn17"
kv        StControl "c_kn18", 24
kreal     =         -2+kv*4
          chnset    kreal, "kn18"
kv        StControl "c_kn19", 25
kreal     =         -90+kv*120
          chnset    kreal, "kn19"
kv        StControl "c_kn20", 26
kreal     =         kv*2
          chnset    kreal, "kn20"
kv        StControl "c_kn21", 27
kreal     =         kv*120
          chnset    kreal, "kn21"
kv        StControl "c_kn22", 28
kreal     =         -60+kv*120
          chnset    kreal, "kn22"
kv        StControl "c_kn23", 29
kreal     =         -1+kv*2
          chnset    kreal, "kn23"
kv        StControl "c_kn24", 30
kreal     =         -5+kv*6
          chnset    kreal, "kn24"
kv        StControl "c_kn25", 31
kreal     =         -2+kv*4
          chnset    kreal, "kn25"
kv        StControl "c_kn26", 32
kreal     =         -1+kv*2
          chnset    kreal, "kn26"
kv        StControl "c_kn27", 33
kreal     =         int(kv*1+.5)
          chnset    kreal, "kn27"
kv        StControl "c_kn28", 34
kreal     =         -1+kv*2
          chnset    kreal, "kn28"
kv        StControl "c_kn29", 35
kreal     =         kv*2
          chnset    kreal, "kn29"
kv        StControl "c_kn30", 36
kreal     =         kv*1
          chnset    kreal, "kn30"
kv        StControl "c_kn31", 37
kreal     =         kv*1
          chnset    kreal, "kn31"
kv        StControl "c_kn32", 38
kreal     =         kv*120
          chnset    kreal, "kn32"
kv        StControl "c_kn33", 39
kreal     =         kv*120
          chnset    kreal, "kn33"
kv        StControl "c_kn34", 40
kreal     =         kv*2
          chnset    kreal, "kn34"
kv        StControl "c_kn35", 41
kreal     =         kv*120
          chnset    kreal, "kn35"
kv        StControl "c_kn36", 42
kreal     =         kv*120
          chnset    kreal, "kn36"
kv        StControl "c_kn37", 43
kreal     =         kv*2
          chnset    kreal, "kn37"
kv        StControl "c_kn38", 44
kreal     =         kv*5
          chnset    kreal, "kn38"
kv        StControl "c_kn39", 45
kreal     =         kv*240
          chnset    kreal, "kn39"
kv        StControl "c_kn40", 46
kreal     =         -1+kv*2
          chnset    kreal, "kn40"
kv        StControl "c_kn41", 47
kreal     =         kv*60
          chnset    kreal, "kn41"
kv        StControl "c_kn42", 48
kreal     =         kv*120
          chnset    kreal, "kn42"
kv        StControl "c_kn43", 49
kreal     =         24+kv*120
          chnset    kreal, "kn43"
kv        StControl "c_kn44", 50
kreal     =         kv*30
          chnset    kreal, "kn44"
kv        StControl "c_kn45", 51
kreal     =         kv*30
          chnset    kreal, "kn45"
kv        StControl "c_kn46", 52
kreal     =         kv*2
          chnset    kreal, "kn46"
kv        StControl "c_kn47", 53
kreal     =         kv*2
          chnset    kreal, "kn47"
kv        StControl "c_kn48", 54
kreal     =         kv*2
          chnset    kreal, "kn48"
kv        StControl "c_kn49", 55
kreal     =         kv*1
          chnset    kreal, "kn49"
kv        StControl "c_kn50", 56
kreal     =         kv*1
          chnset    kreal, "kn50"
kv        StControl "s_mo", 57
kv        StControl "s_gl", 58
kv        StControl "t_tu", 59
gkt_tu    =         -12+kv*24
kv        StControl "t_be", 60
gkt_be    =         kv*12
kv        StControl "t_vi", 61
gkt_vi    =         kv*1
kv        StControl "t_vr", 62
gkt_vr    =         1+kv*9
kv        StControl "x_fc", 63
gkx_fc    =         40*450^kv
kv        StControl "x_fq", 64
gkx_fq    =         0.5+kv*11.5
kv        StControl "x_ft", 65
gkx_ft    =         int(kv*2+.5)
kv        StControl "x_lo", 66
gkx_lo    =         -15+kv*30
kv        StControl "x_mi", 67
gkx_mi    =         -15+kv*30
kv        StControl "x_hi", 68
gkx_hi    =         -15+kv*30
kv        StControl "s_kt", 69
kv        StControl "s_vf", 70
kv        StControl "x_dm", 71
gkx_dm    =         kv*100
kv        StControl "x_dt", 72
gkx_dt    =         20+kv*1180
kv        StControl "x_df", 73
gkx_df    =         kv*90
kv        StControl "x_dc", 74
gkx_dc    =         400*35^kv
kv        StControl "x_cm", 75
gkx_cm    =         kv*100
kv        StControl "x_cr", 76
gkx_cr    =         0.05*120^kv
kv        StControl "x_cd", 77
gkx_cd    =         0.2+kv*8.8
kv        StControl "x_rm", 78
gkx_rm    =         kv*100
kv        StControl "x_rs", 79
gkx_rs    =         0.5+kv*0.47
kv        StControl "x_rc", 80
gkx_rc    =         800*20^kv
kv        StControl "x_sp", 81
gkx_sp    =         int(kv*2+.5)
kv        StControl "x_wd", 82
gkx_wd    =         kv*100
kv        StControl "x_tu", 83
gkx_tu    =         kv*30
kv        StControl "x_dr", 84
gkx_dr    =         kv*100
kv        StControl "x_li", 85
gkx_li    =         kv*18
kv        StControl "x_lr", 86
gkx_lr    =         0.02*50^kv
kv        StControl "x_vo", 87
gkx_vo    =         -40+kv*50
kv        StControl "x_pa", 88
gkx_pa    =         -100+kv*200
          if kstatus == 224 then                        ; PITCH BEND, FROM -1 TO 1
gkStBnd   =         (kdata2*128+kdata1-8192)/8192
          elseif kstatus == 208 then                    ; AFTERTOUCH IS VIBRATO
gkStAft   =         kdata1/127
          endif
kbend     portk     gkStBnd, .01
kaft      portk     gkStAft, .05
kvib      lfo       1, gkt_vr
kv        chnget    "s_gl"                    ; GLIDE: THE PITCH GOES TO THE NEW KEY IN THIS TIME
kgl       =         0.004*500^kv
gkStCur   =         (gkStSnp == 1 ? gkStTgt : gkStCur+(gkStTgt-gkStCur)*(1-exp(-3*ksmps/(sr*kgl))))
gkStSnp   =         0
gkStSem   =         gkt_tu+kbend*gkt_be+kvib*(gkt_vi+kaft*.5)+gkStCur-gkStBase
gkStPch   =         semitone(gkStSem)
          endin

          instr     29999                     ; STUDIO: ALL SOUND PASSES THROUGH HERE. THE HIGH NUMBER PUTS IT AFTER ALL THE OTHERS
aInL, aInR monitor                            ; WHAT THE INSTRUMENTS SENT TO THE OUTPUT
aL        =         aInL*0.168                ; THE SAME LEVEL FOR EVERY INSTRUMENT
aR        =         aInR*0.168
kon       =         (abs(gkStSem) > .004 ? 1 : 0); PITCH BEND FOR A SOUND THAT CANNOT BEND BY ITSELF: TWO MOVING DELAYS
kon       portk     kon, .01
aph       phasor    (1-gkStPch)/.08
aph2      =         frac(aph+.5)
awn       =         1-abs(2*aph-1)
aS1       vdelay3   aL, aph*80+.1, 100
aS2       vdelay3   aL, aph2*80+.1, 100
aL        =         aL*(1-kon)+(aS1*awn+aS2*(1-awn))*kon
aS1       vdelay3   aR, aph*80+.1, 100
aS2       vdelay3   aR, aph2*80+.1, 100
aR        =         aR*(1-kon)+(aS1*awn+aS2*(1-awn))*kon
          if abs(gkx_lo)+abs(gkx_mi)+abs(gkx_hi) > .1 then; THREE BANDS OF EQ
aEL       pareq     aL, 160, ampdb(gkx_lo), .707, 1
aEL       pareq     aEL, 1000, ampdb(gkx_mi), .7, 0
aEL       pareq     aEL, 5000, ampdb(gkx_hi), .707, 2
aER       pareq     aR, 160, ampdb(gkx_lo), .707, 1
aER       pareq     aER, 1000, ampdb(gkx_mi), .7, 0
aER       pareq     aER, 5000, ampdb(gkx_hi), .707, 2
aL        =         aEL
aR        =         aER
          endif
          if gkx_dr > .5 then                           ; DRIVE
kdrv      =         1+gkx_dr*.12
kmk       =         1/(1+gkx_dr*.06)
aL        =         tanh(aL*kdrv)*kmk
aR        =         tanh(aR*kdrv)*kmk
          endif
klfo1     poscil    gkx_cd, gkx_cr            ; CHORUS: THE COPIES CROSS THE SIDES
klfo2     poscil    gkx_cd, gkx_cr*1.17, -1, .33
alfo1     interp    klfo1
alfo2     interp    klfo2
aC1       vdelay3   aL, 13+alfo1, 40
aC2       vdelay3   aR, 17+alfo2, 40
kcm       =         gkx_cm*.008
aL        =         aL*(1-kcm*.25)+aC2*kcm
aR        =         aR*(1-kcm*.25)+aC1*kcm
adt       interp    gkx_dt                    ; STEREO DELAY: THE ECHOES CROSS FROM SIDE TO SIDE
aDL       init      0
aDR       init      0
abL       delayr    1.5
aTL       deltap3   adt/1000
          delayw    aL+aDR*gkx_df*.01
abR       delayr    1.5
aTR       deltap3   adt*.75/1000
          delayw    aR+aDL*gkx_df*.01
aDL       tone      aTL, gkx_dc
aDR       tone      aTR, gkx_dc
aL        =         aL+aDL*gkx_dm*.01
aR        =         aR+aDR*gkx_dm*.01
aVL, aVR  reverbsc  aL*.7, aR*.7, gkx_rs, gkx_rc; STEREO REVERB
krm       =         gkx_rm*.01
aL        =         aL*(1-krm*.4)+aVL*krm
aR        =         aR*(1-krm*.4)+aVR*krm
          if gkx_sp == 1 then                           ; WIDE STEREO: MORE SIDE, AND A NEW SIDE FOR A MONO SOUND
aMid      =         (aL+aR)*.5
aSid      =         (aL-aR)*.5
aNew      vdelay3   aMid, a(11.3), 20
aNew      butterhp  aNew, 250
kwd       =         gkx_wd*.01
aSid      =         aSid*(1+kwd*1.5)+aNew*kwd*.7
aL        =         aMid+aSid
aR        =         aMid-aSid
          elseif gkx_sp == 2 then                       ; AMBISONIC: TWO SOURCES ON A CIRCLE, SIX SPEAKERS, TWO EARS
kph       phasor    gkx_tu/60
ktn       =         kph*360
kaz       =         15+gkx_wd*.75
aW1, aX1, aY1, aZ1 bformenc1 aL, ktn+kaz, 0
aW2, aX2, aY2, aZ2 bformenc1 aR, ktn-kaz, 0
aW        =         aW1+aW2
aX        =         aX1+aX2
aY        =         aY1+aY2
aEarL     =         0
aEarR     =         0
aSpk      =         (aW*.707+aX*0.866+aY*0.5)*.27; SPEAKER AT 30 DEGREES
aFar      delay     aSpk, 0.000261
aFar      tone      aFar, 4050
aEarL     =         aEarL+aSpk
aEarR     =         aEarR+aFar*0.78
aSpk      =         (aW*.707+aX*0+aY*1)*.27   ; SPEAKER AT 90 DEGREES
aFar      delay     aSpk, 0.000656
aFar      tone      aFar, 1600
aEarL     =         aEarL+aSpk
aEarR     =         aEarR+aFar*0.55
aSpk      =         (aW*.707+aX*-0.866+aY*0.5)*.27; SPEAKER AT 150 DEGREES
aSpk      tone      aSpk, 5500
aFar      delay     aSpk, 0.000261
aFar      tone      aFar, 4050
aEarL     =         aEarL+aSpk
aEarR     =         aEarR+aFar*0.78
aSpk      =         (aW*.707+aX*-0.866+aY*-0.5)*.27; SPEAKER AT -150 DEGREES
aSpk      tone      aSpk, 5500
aFar      delay     aSpk, 0.000261
aFar      tone      aFar, 4050
aEarR     =         aEarR+aSpk
aEarL     =         aEarL+aFar*0.78
aSpk      =         (aW*.707+aX*0+aY*-1)*.27  ; SPEAKER AT -90 DEGREES
aFar      delay     aSpk, 0.000656
aFar      tone      aFar, 1600
aEarR     =         aEarR+aSpk
aEarL     =         aEarL+aFar*0.55
aSpk      =         (aW*.707+aX*0.866+aY*-0.5)*.27; SPEAKER AT -30 DEGREES
aFar      delay     aSpk, 0.000261
aFar      tone      aFar, 4050
aEarR     =         aEarR+aSpk
aEarL     =         aEarL+aFar*0.78
aL        =         aEarL
aR        =         aEarR
          endif
kpush     =         ampdb(gkx_li)             ; LIMITER: IT HEARS BOTH SIDES, AND LOOKS 2 MS AHEAD
aL        =         aL*kpush
aR        =         aR*kpush
apk       =         max(abs(aL), abs(aR))
apk       follow2   apk, .0007, gkx_lr
agn       =         .89/max(apk, a(.89))
aL        delay     aL, .002
aR        delay     aR, .002
aL        =         aL*agn
aR        =         aR*agn
kvo       =         ampdb(gkx_vo)             ; VOLUME, PAN AND A SOFT CEILING
kpa       =         gkx_pa*.01
aL        =         aL*kvo*(kpa > 0 ? 1-kpa : 1)
aR        =         aR*kvo*(kpa < 0 ? 1+kpa : 1)
aL        clip      aL, 0, 1, .85
aR        clip      aR, 0, 1, .85
          outc      aL-aInL, aR-aInR          ; THE NEW SOUND TAKES THE PLACE OF THE OLD ONE
          endin
</CsInstruments>
<CsScore>
i 9990 0 36000000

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

i 99 0 36000000
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity









f 0 36000000
i 9982 0 36000000
i 29999 0 36000000
f 0 36000000
</CsScore>
</CsoundSynthesizer>
