<CsoundSynthesizer>
<CsOptions>
-n -d -m0 -M0
</CsOptions>
<CsInstruments>
; cbg-gbuzz-synth.csd: Gbuzz Synth
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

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
          chnset    0.103093, "c_kn1"
          chnset    31, "cc_c_kn1"
          chnset    0.051282, "c_kn2"
          chnset    102, "cc_c_kn2"
          chnset    0.434588, "c_kn3"
          chnset    103, "cc_c_kn3"
          chnset    0.4, "c_kn4"
          chnset    104, "cc_c_kn4"
          chnset    1, "c_kn5"
          chnset    105, "cc_c_kn5"
          chnset    0.5, "c_kn6"
          chnset    106, "cc_c_kn6"
          chnset    1, "c_kn7"
          chnset    107, "cc_c_kn7"
          chnset    0, "c_kn8"
          chnset    108, "cc_c_kn8"
          chnset    1, "c_kn9"
          chnset    109, "cc_c_kn9"
          chnset    0, "c_kn10"
          chnset    110, "cc_c_kn10"
          chnset    0, "c_kn11"
          chnset    111, "cc_c_kn11"
          chnset    0, "c_kn12"
          chnset    112, "cc_c_kn12"
          chnset    1, "c_kn13"
          chnset    113, "cc_c_kn13"
          chnset    0, "c_kn14"
          chnset    114, "cc_c_kn14"
          chnset    0, "c_kn15"
          chnset    115, "cc_c_kn15"
          chnset    1, "c_kn16"
          chnset    116, "cc_c_kn16"
          chnset    1, "c_kn17"
          chnset    117, "cc_c_kn17"
          chnset    0, "c_kn18"
          chnset    118, "cc_c_kn18"
          chnset    1, "c_kn19"
          chnset    119, "cc_c_kn19"
          chnset    0.220072, "c_kn20"
          chnset    41, "cc_c_kn20"
          chnset    0, "c_kn21"
          chnset    42, "cc_c_kn21"
          chnset    0.5, "c_kn22"
          chnset    43, "cc_c_kn22"
          chnset    0.5, "c_kn23"
          chnset    44, "cc_c_kn23"
          chnset    0.3, "c_kn24"
          chnset    45, "cc_c_kn24"
          chnset    0.571429, "c_kn25"
          chnset    46, "cc_c_kn25"
          chnset    0.00125, "c_kn26"
          chnset    47, "cc_c_kn26"
          chnset    0.6, "c_kn27"
          chnset    48, "cc_c_kn27"
          chnset    0.375, "c_kn28"
          chnset    49, "cc_c_kn28"
          chnset    0, "c_kn29"
          chnset    50, "cc_c_kn29"
          chnset    0.0125, "c_kn30"
          chnset    51, "cc_c_kn30"
          chnset    0, "c_kn31"
          chnset    52, "cc_c_kn31"
          chnset    1, "c_kn32"
          chnset    53, "cc_c_kn32"
          chnset    0.375, "c_kn33"
          chnset    54, "cc_c_kn33"
          chnset    0, "c_kn34"
          chnset    55, "cc_c_kn34"
          chnset    0.00625, "c_kn35"
          chnset    56, "cc_c_kn35"
          chnset    0, "c_kn36"
          chnset    57, "cc_c_kn36"
          chnset    0, "c_kn37"
          chnset    58, "cc_c_kn37"
          chnset    0, "c_kn38"
          chnset    59, "cc_c_kn38"
          chnset    1, "c_kn39"
          chnset    60, "cc_c_kn39"
          chnset    0.422549, "c_kn40"
          chnset    61, "cc_c_kn40"
          chnset    0.214286, "c_kn41"
          chnset    62, "cc_c_kn41"
          chnset    0.7, "c_kn42"
          chnset    63, "cc_c_kn42"
          chnset    0, "c_kn43"
          chnset    70, "cc_c_kn43"
          chnset    0.3, "c_kn44"
          chnset    71, "cc_c_kn44"
          chnset    0.09, "c_kn45"
          chnset    72, "cc_c_kn45"
          chnset    0.25, "c_kn46"
          chnset    73, "cc_c_kn46"
          chnset    0.2, "c_kn47"
          chnset    74, "cc_c_kn47"
          chnset    0.6, "c_kn48"
          chnset    79, "cc_c_kn48"
          chnset    0, "c_kn49"
          chnset    80, "cc_c_kn49"
          chnset    0, "c_kn50"
          chnset    81, "cc_c_kn50"
          chnset    0.645881, "c_kn51"
          chnset    82, "cc_c_kn51"
          chnset    0.478261, "c_kn52"
          chnset    83, "cc_c_kn52"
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

chnset 0.1, "kn1"
chnset 3, "kn2"
chnset 10, "kn3"
chnset 0.4, "kn4"
chnset 3, "kn5"
chnset 0, "kn6"
chnset 1, "kn7"
chnset 0, "kn8"
chnset 1, "kn9"
chnset 0, "kn10"
chnset 0, "kn11"
chnset 0, "kn12"
chnset 1, "kn13"
chnset 0, "kn14"
chnset 0, "kn15"
chnset 1, "kn16"
chnset 1, "kn17"
chnset 0, "kn18"
chnset 1, "kn19"
chnset 0.05, "kn20"
chnset 1, "kn21"
chnset 0.5, "kn22"
chnset 10, "kn23"
chnset 0.3, "kn24"
chnset 0.7, "kn25"
chnset 0.01, "kn26"
chnset 0.6, "kn27"
chnset 3, "kn28"
chnset 0, "kn29"
chnset 0.1, "kn30"
chnset 0, "kn31"
chnset 1, "kn32"
chnset 3, "kn33"
chnset 0, "kn34"
chnset 0.05, "kn35"
chnset 0, "kn36"
chnset 0, "kn37"
chnset 2, "kn38"
chnset 1, "kn39"
chnset 7, "kn40"
chnset 8, "kn41"
chnset 0.7, "kn42"
chnset 0, "kn43"
chnset 1.5, "kn44"
chnset 2.7, "kn45"
chnset 0.5, "kn46"
chnset 0.2, "kn47"
chnset 0.3, "kn48"
chnset 0, "kn49"
chnset 0, "kn50"
chnset 1000, "kn51"
chnset 12, "kn52"

; sr set by host
          seed      0

; Author: Iain McCurdy (2012)

gicos     ftgen     0, 0, 131072, 9, 1, 1, 90 ; FUNCTION TABLE THAT STORES A SINGLE CYCLE OF A COSINE WAVE
gisine    ftgen     0, 0, 131072, 10, 1     ; A SINE WAVE. USED BY THE LFOs.
giwave    ftgen     999, 0, 131073, 10, 1, 0, 1 ; USER WAVEFORM

gasendL, gasendR init      0

; FUNCTION TABLE USED TO RE-MAP THE RELATIONSHIP BETWEEN VELOCITY AND ATTACK TIME
giattscl  ftgen     0, 0, 128, -16, 2, 128, -10, 0.005
giNAttScl ftgen     0, 0, 128, -16, 8, 128, -4, 0.25

gkactive  init      0                       ; Will contain number of active instances of instr 3 when legato mode is chosen. NB. notes in release stage will not be regarded as active.

          opcode    FreqShifter, a, aki
ain, kfshift, ifn xin                       ; READ IN INPUT ARGUMENTS
areal, aimag hilbert   ain                  ; HILBERT OPCODE OUTPUTS TWO PHASE SHIFTED SIGNALS, EACH 90 OUT OF PHASE WITH EACH OTHER
asin      oscili    1, kfshift, ifn, 0
acos      oscili    1, kfshift, ifn, 0.25
; RING MODULATE EACH SIGNAL USING THE QUADRATURE OSCILLATORS AS MODULATORS
amod1     =         areal * acos
amod2     =         aimag * asin
; UPSHIFTING OUTPUT
aFS       =         (amod1 - amod2)
          xout      aFS                     ; SEND AUDIO BACK TO CALLER INSTRUMENT
          endop

          opcode    SsplinePort, k, KkkO    ; DEFINE OPCODE
knum, kporttime, kcurve, iopt xin           ; READ IN INPUT ARGUMENTS
kout      init      i(knum)                 ; INITIALISE TO OUTPUT VALUE (PORTAMENTO APPLIED VALUE)
ktrig     changed   knum                    ; ...GENERATE A TRIGGER IS A NEW NOTE NUMBER IS GENERATED (FROM INSTR. 1)
          if ktrig=1 then                   ; IF A NEW (LEGATO) NOTE HAS BEEN PRESSED
          reinit    S_CURVE                 ; BEGIN A REINITIALISATION PASS FROM LABEL
          endif                             ; END OF CONDITIONAL BRANCH
S_CURVE:                                    ; A LABEL. REINITIALISATION BEGINS FROM HERE.
          if iopt!=0 then                   ; IF ABSOLUTE/PROPORTIONAL SWITCH IS ON... (I.E. PROPORTIONAL)
idiff     =         1+abs(i(knum)-i(kout))  ; ABSOLUTE DIFFERENCE BETWEEN OLD NOTE AND NEW NOTE IN STEPS (+ 1)
kporttime =         kporttime*idiff         ; SCALE PORTAMENTO TIME ACCORDING TO THE NOTE GAP
          endif                             ; END OF CONDITIONAL BRANCH
imid      =         i(kout)+((i(knum)-i(kout))/2) ; SPLINE MID POINT VALUE
isspline  ftgentmp  0, 0, 4096, -16, i(kout), 4096*0.5, i(kcurve), imid, (4096/2)-1, -i(kcurve), i(knum) ; GENERATE 'S' SPLINE
kspd      =         i(kporttime)/kporttime  ; POINTER SPEED AS A RATIO (WITH REFERENCE TO THE ORIGINAL DURATION)
kptr      =         0                       ; POINTER INITIAL VALUE
kout      tablei    kptr, isspline          ; READ VALUE FROM TABLE
kptr      limit     kptr+((ftlen(isspline)/(i(kporttime)*kr))*kspd), 0, ftlen(isspline)-1 ; INCREMENT THE POINTER BY THE REQUIRED NUMBER OF TABLE POINTS IN ONE CONTROL CYCLE AND LIMIT IT BETWEEN FIRST AND LAST TABLE POINT - FINAL VALUE WILL BE HELD IF POINTER ATTEMPTS TO EXCEED TABLE DURATION
          rireturn                          ; RETURN FROM REINITIALISATION PASS
          xout      kout                    ; SEND PORTAMENTOED VALUES BACK TO CALLER INSTRUMENT
          endop

          instr     1                       ; read in widgets
kporttime linseg    0, 0.001, 0.05

gkmul init chnget:i("kn1")
gkmul chnget "kn1"
gklh init chnget:i("kn2")
gklh chnget "kn2"
gknh init chnget:i("kn3")
gknh chnget "kn3"
gkjitter init chnget:i("kn4")
gkjitter chnget "kn4"
gkwaveform init chnget:i("kn5")
gkwaveform chnget "kn5"
gkoctave init chnget:i("kn6")
gkoctave chnget "kn6"
gkpart1 init chnget:i("kn7")
gkpart1 chnget "kn7"
gkpart2 init chnget:i("kn8")
gkpart2 chnget "kn8"
gkpart3 init chnget:i("kn9")
gkpart3 chnget "kn9"
gkpart4 init chnget:i("kn10")
gkpart4 chnget "kn10"
gkpart5 init chnget:i("kn11")
gkpart5 chnget "kn11"
gkpart6 init chnget:i("kn12")
gkpart6 chnget "kn12"
gkpart7 init chnget:i("kn13")
gkpart7 chnget "kn13"
gkpart8 init chnget:i("kn14")
gkpart8 chnget "kn14"
gkpart9 init chnget:i("kn15")
gkpart9 chnget "kn15"
gkpart10 init chnget:i("kn16")
gkpart10 chnget "kn16"
gkpart11 init chnget:i("kn17")
gkpart11 chnget "kn17"
gkpart12 init chnget:i("kn18")
gkpart12 chnget "kn18"
ktrig     changed   gkpart1, gkpart2, gkpart3, gkpart4, gkpart5, gkpart6, gkpart7, gkpart8, gkpart9, gkpart10, gkpart11, gkpart12
          if ktrig==1 then
          reinit    USER_WAVEFORM
          endif
USER_WAVEFORM:
giwave    ftgen     999, 0, 131073, 10, i(gkpart1), i(gkpart2), i(gkpart3), i(gkpart4), i(gkpart5), i(gkpart6), \
                      i(gkpart7), i(gkpart8), i(gkpart9), i(gkpart10), i(gkpart11), i(gkpart12) ; USER WAVEFORM
          rireturn

gkmonopoly init chnget:i("kn19")
gkmonopoly chnget "kn19"
gkLegTim init chnget:i("kn20")
gkLegTim chnget "kn20"
gkPortMode init chnget:i("kn21")
gkPortMode chnget "kn21"

gkpan init chnget:i("kn22")
gkpan chnget "kn22"
gklevel init chnget:i("kn23")
gklevel chnget "kn23"
gkRvbMix init chnget:i("kn24")
gkRvbMix chnget "kn24"
gkRvbSize init chnget:i("kn25")
gkRvbSize chnget "kn25"

gkMAtt init chnget:i("kn26")
gkMAtt chnget "kn26"
gkMLev init chnget:i("kn27")
gkMLev chnget "kn27"
gkMDec init chnget:i("kn28")
gkMDec chnget "kn28"
gkMSus init chnget:i("kn29")
gkMSus chnget "kn29"
gkMRel init chnget:i("kn30")
gkMRel chnget "kn30"

gkAAtt init chnget:i("kn31")
gkAAtt chnget "kn31"
gkALev init chnget:i("kn32")
gkALev chnget "kn32"
gkADec init chnget:i("kn33")
gkADec chnget "kn33"
gkASus init chnget:i("kn34")
gkASus chnget "kn34"
gkARel init chnget:i("kn35")
gkARel chnget "kn35"

gkLowCutOnOff init chnget:i("kn36")
gkLowCutOnOff chnget "kn36"
gkLowCut init chnget:i("kn37")
gkLowCut chnget "kn37"
gkLowPoles init chnget:i("kn38")
gkLowPoles chnget "kn38"
gkHighCutOnOff init chnget:i("kn39")
gkHighCutOnOff chnget "kn39"
gkHighCut init chnget:i("kn40")
gkHighCut chnget "kn40"
gkHighPoles init chnget:i("kn41")
gkHighPoles chnget "kn41"

gkmod init chnget:i("kn42")
gkmod chnget "kn42"
gkVDel init chnget:i("kn43")
gkVDel chnget "kn43"
gkVRis init chnget:i("kn44")
gkVRis chnget "kn44"
gkVRate init chnget:i("kn45")
gkVRate chnget "kn45"
gkVRatRnd init chnget:i("kn46")
gkVRatRnd chnget "kn46"
gkVibDep init chnget:i("kn47")
gkVibDep chnget "kn47"
gkTremDep init chnget:i("kn48")
gkTremDep chnget "kn48"
gkToneDep init chnget:i("kn49")
gkToneDep chnget "kn49"

gkNoiseAmp init chnget:i("kn50")
gkNoiseAmp chnget "kn50"
gkNoiseDamp init chnget:i("kn51")
gkNoiseDamp chnget "kn51"

gkPBend chnget "knbend"
kMOUSE_DOWN_LEFT chnget    "MOUSE_DOWN_LEFT"
kOff      init      0
          if trigger(kMOUSE_DOWN_LEFT,0.5,1)==1 then
          chnset    kOff, "PBend"
          endif
gkBendRange init chnget:i("kn52")
gkBendRange chnget "kn52"
gkPchBend portk     (gkPBend)*gkBendRange, kporttime
          endin

          instr     2                       ; triggered via MIDI
aStRel, kStCut StudioEnv p1, 1, 1, 0          ; STUDIO: ENVELOPE, KEY AND VELOCITY
gkNoteTrig init      1                      ; at the beginning of a new note set note trigger flag to '1'
inum      =         p4                      ; read in midi note number
givel     veloc     0, 1                    ; read in midi note velocity
gknum     =         inum                    ; update a global krate variable for note pitch

          if i(gkmonopoly)==0 then          ; if we are *not* in legato mode...

; METHOD 1: calling sub-instruments using event_1, fractional p1s and turnoff2s. (problematic on windows)
; event_i    "i",p1+1+(inum*0.001),0,-1,inum        ; call sound producing instr
; krel    release                        ; release flag (1 when note is released, 0 otherwise)
; if krel==1 then                    ; when note is released...
; turnoff2    p1+1+(inum*0.001),4,1            ; turn off the called instrument
; endif                            ; end of conditional

; METHOD 2: using subinstr (problematic on windows and mac)
; a1,a2    subinstr    3,inum
; outs        a1,a2

; METHOD 3: all instr code within the same instrument (the safest option on windows and mac, if rather inelegant)
kporttime linseg    0, 0.001, 1             ; portamento time function rises quickly from zero to a held value
kglisstime =         kporttime*gkLegTim     ; scale portamento time function with value from GUI knob widget

; MODULATION
krate     randomi   gkVRate-gkVRatRnd, gkVRate+gkVRatRnd, 1, 1
kModRise  linseg    0, i(gkVDel)+0.0001, 0, i(gkVRis)+0.0001, 1
kmod      lfo       gkmod*kModRise, krate, 0

kporttime linseg    0, 0.001, 1             ; CREATE A FUNCTION THAT RISES RAPIDLY FROM ZERO TO A FIXED VALUE THAT WILL BE USED FOR PORTAMENTO TIME

; PITCH JITTER (THIS WILL BE USED TO ADD HUMAN-PLAYER REALISM)
; AMP             | MIN_FREQ. | MAX_FREQ
kPitchJit jitter    0.05*gkjitter*4, 1, 20

; AMPLITUDE JITTER (THIS WILL BE USED TO ADD HUMAN-PLAYER REALISM)
; AMP            | MIN_FREQ. | MAX_FREQ
kAmpJit   jitter    0.1*gkjitter*4, 0.2, 1
kAmpJit   =         kAmpJit+1               ; OFFSET SO IT MODULATES ABOUT '1' INSTEAD OF ABOUT ZERO

knum      =         inum+kPitchJit          ; DERIVE K-RATE NOTE NUMBER VALUE INCORPORATING PITCH BEND, VIBRATO, AND PITCH JITTER

; OSCILLATOR
kmul      portk     gkmul, kporttime*0.1
; kMulEnv    linsegr  0, i(gkMAtt)+0.0001, i(gkMLev), i(gkMDec)+0.0001, i(gkMSus), i(gkMRel)+0.0001, 0
kMulEnv   expsegr   0.001, i(gkMAtt)+0.0001, i(gkMLev)+0.001, i(gkMDec)+0.0001, i(gkMSus)+0.001, i(gkMRel)+0.0001, 0.001
kMulEnv   =         kMulEnv + 0.001         ; offset
kmul      =         kmul+kMulEnv+(kmod*gkToneDep)
kmul      limit     kmul, 0, 0.9
knum      =         knum + gkPchBend + (kmod*gkVibDep)
ifn       =         ( i(gkwaveform) < 3 ? (gicos+i(gkwaveform)-1) : giwave)
knum      =         knum+(gkoctave*12)
asig      gbuzz     (kAmpJit*0.1)*(1+(kmod*gkTremDep*0.9)), cpsmidinn(limit(knum, 0, 127)), gknh, gklh, kmul, ifn ; gicos+i(gkwaveform)-1

; NOISE
kNoiseAmp expcurve  kmul, 40
kNoiseAmp scale     kNoiseAmp, 2, 0.1
anoise    gauss     kNoiseAmp*gkNoiseAmp
anoise    butlp     anoise, gkNoiseDamp
asig      =         asig * (1+anoise)

; LOW CUT / HIGH CUT FILTERS
; FILTER
          if gkLowCutOnOff=1 then
kLowCut   portk     gkLowCut, kporttime*0.1
kLowCut   limit     cpsmidinn(limit(knum, 0, 127))*kLowCut, 20, sr/2
ktrig     changed   gkLowPoles
          if ktrig=1 then
          reinit    RESTART_LOWCUT
          endif
RESTART_LOWCUT:
asig      clfilt    asig, kLowCut, 1, i(gkLowPoles)
          rireturn
          endif
          if gkHighCutOnOff==1 then
kHighCut  portk     gkHighCut, kporttime*0.1
kHighCut  limit     cpsmidinn(limit(knum, 0, 127))*kHighCut, 20, sr/2
ktrig     changed   gkHighPoles
          if ktrig=1 then
          reinit    RESTART_HIGHCUT
          endif
RESTART_HIGHCUT:
asig      clfilt    asig, kHighCut, 0, i(gkHighPoles)
          rireturn
          endif

aenv      linsegr   0, i(gkAAtt)+0.0001, i(gkALev), i(gkADec), i(gkASus), i(gkARel), 0 ; AMPLITUDE ENVELOPE
asig      =         asig * aenv
klevel    portk     gklevel, kporttime*0.1
kpan      portk     gkpan, kporttime*0.1
kRvbMix   portk     gkRvbMix, kporttime*0.1
aL, aR    pan2      asig*klevel, kpan       ; scale amplitude level and create stereo panned signal
          outs StudioOut(((aL*(1-gkRvbSize))*2.8)*aStRel, kStCut), StudioOut(((aR*(1-gkRvbSize))*2.8)*aStRel, kStCut) ; SEND AUDIO TO THE OUTPUTS
gasendL   =         gasendL+StudioOut((aL*kRvbMix)*aStRel, kStCut)
gasendR   =         gasendR+StudioOut((aR*kRvbMix)*aStRel, kStCut)

          else                              ; otherwise... (i.e. legato mode)
; iactive    active p1+1                ;check to see if there is already a note active...
iactive   =         i(gkactive)             ; number of active notes of instr 3 (note in release are disregarded)
          if iactive==0 then                ; ...if no notes are active
          event_i   "i", p1+1, 0, -1        ; ...start a new held note
          endif
          endif
          endin

          instr     3                       ; gbuzz instrument. MIDI notes are directed here.
kporttime linseg    0, 0.001, 1             ; portamento time function rises quickly from zero to a held value
kglisstime =         kporttime*gkLegTim     ; scale portamento time function with value from GUI knob widget

; MODULATION
krate     randomi   gkVRate-gkVRatRnd, gkVRate+gkVRatRnd, 1, 1
          if gkNoteTrig==1 then
          reinit    RESTART_MOD_ENV
          endif
RESTART_MOD_ENV:
kModRise  linseg    0, i(gkVDel)+0.0001, 0, i(gkVRis)+0.0001, 1
kmod      lfo       gkmod*kModRise, krate, 0
          rireturn
gkNoteTrig =         0                      ; reset new-note trigger (in case it was '1')

          if i(gkmonopoly)==1 then          ; if we are in legato mode...
krel      release                           ; sense when note has been released
gkactive  =         1-krel                  ; if note is in release, gkactive=0, otherwise =1
knum      SsplinePort gknum, kglisstime, 1, i(gkPortMode)-1
kactive   active    p1-1                    ; ...check number of active midi notes (previous instrument)
          if kactive==0 then                ; if no midi notes are active...
          turnoff                           ; ... turn this instrument off
          endif
          else                              ; otherwise... (polyphonic / non-legato mode)
knum      =         p4                      ; pitch equal to the original note pitch
          endif
ivel      init      givel

; PITCH JITTER (THIS WILL BE USED TO ADD HUMAN-PLAYER-LIKE INSTABILITY)
; AMP             | MIN_FREQ. | MAX_FREQ
kPitchJit jitter    0.05*gkjitter*4, 1, 20

; AMPLITUDE JITTER (THIS WILL BE USED TO ADD HUMAN-PLAYER-LIKE INSTABILITY)
; AMP            | MIN_FREQ. | MAX_FREQ
kAmpJit   jitter    0.1*gkjitter*4, 0.2, 1
kAmpJit   =         kAmpJit+1               ; OFFSET SO IT MODULATES ABOUT '1' INSTEAD OF ABOUT ZERO

knum      =         knum+kPitchJit          ; DERIVE K-RATE NOTE NUMBER VALUE INCORPORATING PITCH BEND, VIBRATO, AND PITCH JITTER

; OSCILLATOR
kmul      portk     gkmul, kporttime*0.1
; kMulEnv     linsegr    0, i(gkMAtt)+0.0001, i(gkMLev), i(gkMDec)+0.0001, i(gkMSus), i(gkMRel)+0.0001, 0
kMulEnv   expsegr   0.001, i(gkMAtt)+0.0001, i(gkMLev)+0.001, i(gkMDec)+0.0001, i(gkMSus)+0.001, i(gkMRel)+0.0001, 0.001
kMulEnv   =         kMulEnv + 0.001         ; offset
kmul      =         kmul+kMulEnv+(kmod*gkToneDep)
kmul      limit     kmul, 0, 0.9
knum      =         knum + gkPchBend + (kmod*gkVibDep)
ifn       =         ( i(gkwaveform) < 3 ? (gicos+i(gkwaveform)-1) : giwave)
asig      gbuzz     (kAmpJit*0.1)*(1+(kmod*gkTremDep*0.9)), cpsmidinn(limit(knum+(gkoctave*12), 0, 127)), gknh, gklh, kmul, ifn ; gicos+i(gkwaveform)-1

; NOISE
kNoiseAmp expcurve  kmul, 40
kNoiseAmp scale     kNoiseAmp, 2, 0.1
anoise    gauss     kNoiseAmp*gkNoiseAmp
anoise    butlp     anoise, gkNoiseDamp
asig      =         asig * (1+anoise)

; LOW CUT / HIGH CUT FILTERS
; FILTER
          if gkLowCutOnOff=1 then
kLowCut   portk     gkLowCut, kporttime*0.1
kLowCut   limit     cpsmidinn(limit(knum, 0, 127))*kLowCut, 20, sr/2
ktrig     changed   gkLowPoles
          if ktrig=1 then
          reinit    RESTART_LOWCUT
          endif
RESTART_LOWCUT:
asig      clfilt    asig, kLowCut, 1, i(gkLowPoles)
          endif
          if gkHighCutOnOff==1 then
kHighCut  portk     gkHighCut, kporttime*0.1
kHighCut  limit     cpsmidinn(limit(knum, 0, 127))*kHighCut, 20, sr/2
ktrig     changed   gkHighPoles
          if ktrig=1 then
          reinit    RESTART_HIGHCUT
          endif
RESTART_HIGHCUT:
asig      clfilt    asig, kHighCut, 0, i(gkHighPoles)
          rireturn
          endif

aenv      linsegr   0, i(gkAAtt)+0.0001, i(gkALev), i(gkADec), i(gkASus), i(gkARel), 0 ; AMPLITUDE ENVELOPE
asig      =         asig * aenv
klevel    portk     gklevel, kporttime*0.1
kpan      portk     gkpan, kporttime*0.1
kRvbMix   portk     gkRvbMix, kporttime*0.1
aL, aR    pan2      asig*klevel, kpan       ; scale amplitude level and create stereo panned signal
          outs      (aL*(1-gkRvbSize))*2.8, (aR*(1-gkRvbSize))*2.8 ; SEND AUDIO TO THE OUTPUTS
gasendL   =         gasendL+aL*kRvbMix
gasendR   =         gasendR+aR*kRvbMix
          endin

          instr     5                       ; reverb
          if gkRvbMix==0 kgoto SKIP_REVERB
aL, aR    reverbsc  gasendL, gasendR, gkRvbSize, 12000
          outs      aL*2.8, aR*2.8
          clear     gasendL, gasendR
SKIP_REVERB:
          endin
instr 9990

endin
instr 9991
event_i "i", 2+p4/1000, 0, -1, p4, p5
endin
instr 9992
event_i "i", -(2+p4/1000), 0, 0, p4, 0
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
inst      =         2+inum/1000+(istroke % 9)/100000
          if imo == 2 && iother >= 0 && ipk == inum && i(gkStEnd) > itm then ; LEGATO: THE SAME NOTE SLIDES TO THE NEW KEY
gkStTgt   init      inum
          else
          if imo >= 1 && i(gkStInst) > 0 then           ; ONE VOICE: THE OLD NOTE MAKES ROOM
          tableiw   i(gkStSt), i(gkStMK), giStCut
          tableiw   i(gkStSt)+1, i(gkStMK), giStKey
istroke   table     inum, giStKey
istroke   =         istroke+1
kstroke   init      istroke+1
inst      =         2+inum/1000+(istroke % 9)/100000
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
kreal     =         kv*0.97
          chnset    kreal, "kn1"
kv        StControl "c_kn2", 8
kreal     =         1+kv*39
          chnset    kreal, "kn2"
kv        StControl "c_kn3", 9
kreal     =         1*200^kv
          chnset    kreal, "kn3"
kv        StControl "c_kn4", 10
kreal     =         kv*1
          chnset    kreal, "kn4"
kv        StControl "c_kn5", 11
kreal     =         1+int(kv*2+.5)
          chnset    kreal, "kn5"
kv        StControl "c_kn6", 12
kreal     =         -8+kv*16
          chnset    kreal, "kn6"
kv        StControl "c_kn7", 13
kreal     =         int(kv*1+.5)
          chnset    kreal, "kn7"
kv        StControl "c_kn8", 14
kreal     =         int(kv*1+.5)
          chnset    kreal, "kn8"
kv        StControl "c_kn9", 15
kreal     =         int(kv*1+.5)
          chnset    kreal, "kn9"
kv        StControl "c_kn10", 16
kreal     =         int(kv*1+.5)
          chnset    kreal, "kn10"
kv        StControl "c_kn11", 17
kreal     =         int(kv*1+.5)
          chnset    kreal, "kn11"
kv        StControl "c_kn12", 18
kreal     =         int(kv*1+.5)
          chnset    kreal, "kn12"
kv        StControl "c_kn13", 19
kreal     =         int(kv*1+.5)
          chnset    kreal, "kn13"
kv        StControl "c_kn14", 20
kreal     =         int(kv*1+.5)
          chnset    kreal, "kn14"
kv        StControl "c_kn15", 21
kreal     =         int(kv*1+.5)
          chnset    kreal, "kn15"
kv        StControl "c_kn16", 22
kreal     =         int(kv*1+.5)
          chnset    kreal, "kn16"
kv        StControl "c_kn17", 23
kreal     =         int(kv*1+.5)
          chnset    kreal, "kn17"
kv        StControl "c_kn18", 24
kreal     =         int(kv*1+.5)
          chnset    kreal, "kn18"
kv        StControl "c_kn19", 25
kreal     =         int(kv*1+.5)
          chnset    kreal, "kn19"
kv        StControl "c_kn20", 26
kreal     =         0.01*1500^kv
          chnset    kreal, "kn20"
kv        StControl "c_kn21", 27
kreal     =         1+int(kv*1+.5)
          chnset    kreal, "kn21"
kv        StControl "c_kn22", 28
kreal     =         kv*1
          chnset    kreal, "kn22"
kv        StControl "c_kn23", 29
kreal     =         kv*20
          chnset    kreal, "kn23"
kv        StControl "c_kn24", 30
kreal     =         kv*1
          chnset    kreal, "kn24"
kv        StControl "c_kn25", 31
kreal     =         0.3+kv*0.7
          chnset    kreal, "kn25"
kv        StControl "c_kn26", 32
kreal     =         kv*8
          chnset    kreal, "kn26"
kv        StControl "c_kn27", 33
kreal     =         kv*1
          chnset    kreal, "kn27"
kv        StControl "c_kn28", 34
kreal     =         kv*8
          chnset    kreal, "kn28"
kv        StControl "c_kn29", 35
kreal     =         kv*1
          chnset    kreal, "kn29"
kv        StControl "c_kn30", 36
kreal     =         kv*8
          chnset    kreal, "kn30"
kv        StControl "c_kn31", 37
kreal     =         kv*8
          chnset    kreal, "kn31"
kv        StControl "c_kn32", 38
kreal     =         kv*1
          chnset    kreal, "kn32"
kv        StControl "c_kn33", 39
kreal     =         kv*8
          chnset    kreal, "kn33"
kv        StControl "c_kn34", 40
kreal     =         kv*1
          chnset    kreal, "kn34"
kv        StControl "c_kn35", 41
kreal     =         kv*8
          chnset    kreal, "kn35"
kv        StControl "c_kn36", 42
kreal     =         int(kv*1+.5)
          chnset    kreal, "kn36"
kv        StControl "c_kn37", 43
kreal     =         kv*30
          chnset    kreal, "kn37"
kv        StControl "c_kn38", 44
kreal     =         2+kv*28
          chnset    kreal, "kn38"
kv        StControl "c_kn39", 45
kreal     =         int(kv*1+.5)
          chnset    kreal, "kn39"
kv        StControl "c_kn40", 46
kreal     =         1*100^kv
          chnset    kreal, "kn40"
kv        StControl "c_kn41", 47
kreal     =         2+kv*28
          chnset    kreal, "kn41"
kv        StControl "c_kn42", 48
kreal     =         kv*1
          chnset    kreal, "kn42"
kv        StControl "c_kn43", 49
kreal     =         kv*4
          chnset    kreal, "kn43"
kv        StControl "c_kn44", 50
kreal     =         kv*5
          chnset    kreal, "kn44"
kv        StControl "c_kn45", 51
kreal     =         kv*30
          chnset    kreal, "kn45"
kv        StControl "c_kn46", 52
kreal     =         kv*2
          chnset    kreal, "kn46"
kv        StControl "c_kn47", 53
kreal     =         kv*1
          chnset    kreal, "kn47"
kv        StControl "c_kn48", 54
kreal     =         kv*0.5
          chnset    kreal, "kn48"
kv        StControl "c_kn49", 55
kreal     =         kv*4
          chnset    kreal, "kn49"
kv        StControl "c_kn50", 56
kreal     =         kv*300
          chnset    kreal, "kn50"
kv        StControl "c_kn51", 57
kreal     =         15*666.667^kv
          chnset    kreal, "kn51"
kv        StControl "c_kn52", 58
kreal     =         1+kv*23
          chnset    kreal, "kn52"
kv        StControl "s_mo", 59
kv        StControl "s_gl", 60
kv        StControl "t_tu", 61
gkt_tu    =         -12+kv*24
kv        StControl "t_be", 62
gkt_be    =         kv*12
kv        StControl "t_vi", 63
gkt_vi    =         kv*1
kv        StControl "t_vr", 64
gkt_vr    =         1+kv*9
kv        StControl "x_fc", 65
gkx_fc    =         40*450^kv
kv        StControl "x_fq", 66
gkx_fq    =         0.5+kv*11.5
kv        StControl "x_ft", 67
gkx_ft    =         int(kv*2+.5)
kv        StControl "x_lo", 68
gkx_lo    =         -15+kv*30
kv        StControl "x_mi", 69
gkx_mi    =         -15+kv*30
kv        StControl "x_hi", 70
gkx_hi    =         -15+kv*30
kv        StControl "s_kt", 71
kv        StControl "s_vf", 72
kv        StControl "x_dm", 73
gkx_dm    =         kv*100
kv        StControl "x_dt", 74
gkx_dt    =         20+kv*1180
kv        StControl "x_df", 75
gkx_df    =         kv*90
kv        StControl "x_dc", 76
gkx_dc    =         400*35^kv
kv        StControl "x_cm", 77
gkx_cm    =         kv*100
kv        StControl "x_cr", 78
gkx_cr    =         0.05*120^kv
kv        StControl "x_cd", 79
gkx_cd    =         0.2+kv*8.8
kv        StControl "x_rm", 80
gkx_rm    =         kv*100
kv        StControl "x_rs", 81
gkx_rs    =         0.5+kv*0.47
kv        StControl "x_rc", 82
gkx_rc    =         800*20^kv
kv        StControl "x_sp", 83
gkx_sp    =         int(kv*2+.5)
kv        StControl "x_wd", 84
gkx_wd    =         kv*100
kv        StControl "x_tu", 85
gkx_tu    =         kv*30
kv        StControl "x_dr", 86
gkx_dr    =         kv*100
kv        StControl "x_li", 87
gkx_li    =         kv*18
kv        StControl "x_lr", 88
gkx_lr    =         0.02*50^kv
kv        StControl "x_vo", 89
gkx_vo    =         -40+kv*50
kv        StControl "x_pa", 90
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
          chnset    gkStSem*1, "knbend"
          endin

          instr     29999                     ; STUDIO: ALL SOUND PASSES THROUGH HERE. THE HIGH NUMBER PUTS IT AFTER ALL THE OTHERS
aInL, aInR monitor                            ; WHAT THE INSTRUMENTS SENT TO THE OUTPUT
aL        =         aInL*0.208                ; THE SAME LEVEL FOR EVERY INSTRUMENT
aR        =         aInR*0.208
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

i 1 0 36000000  ; read widgets
i 5 0 36000000  ; reverb

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity









f 0 36000000
i 9982 0 36000000
i 29999 0 36000000
f 0 36000000
</CsScore>
</CsoundSynthesizer>
