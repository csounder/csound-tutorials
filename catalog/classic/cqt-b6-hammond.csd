<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cqt-b6-hammond.csd: B6: A Tone Wheel Organ
; Josep M. Comajuncosas. From The Csound Catalog: CsoundQt Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    Parameter_Display, 0, k

kParam    xin
ktrig     changed   kParam
          if (ktrig == 1) then
          chnset    kParam, "P_Display"
          endif
          endop

          instr     1                ; GUI

kCsound_On lfo       1, 1, 2
          chnset    kCsound_On, "Csound_On" ; Flickering LED when Csound is running

ktrig     metro     10

          if (ktrig == 1) then
; L
gkL_16ft_lvl init      0.00000000    ; Lower manual: 16 foot, 0 to 1
gkL_8ft_lvl init      0.00000000     ; Lower manual: 8 foot, 0 to 1
gkL_5_13ft_lvl init      0.00000000  ; Lower manual: 5 1/3 foot, 0 to 1
gkL_4ft_lvl init      0.00000000     ; Lower manual: 4 foot, 0 to 1
gkL_2_23ft_lvl init      0.00000000  ; Lower manual: 2 2/3 foot, 0 to 1
gkL_2ft_lvl init      0.00000000     ; Lower manual: 2 foot, 0 to 1
gkL_1_35ft_lvl init      0.00000000  ; Lower manual: 1 3/5 foot, 0 to 1
gkL_1_23ft_lvl init      0.00000000  ; Lower manual: 1 1/3 foot, 0 to 1
gkL_1ft_lvl init      0.00000000     ; Lower manual: 1 foot, 0 to 1
gk_L_Att  init      0.1              ; Lower manual: Attack, 0.001 to 10
gkL_leak  init      0.05             ; Lower manual: Key leakage, 0 to 0.1
gkL_lvl   init      0.5              ; Lower manual: Level, 0 to 1
gk_L_perc_Dec init      0.5          ; Lower manual: Percussion decay, 0.01 to 10
gkL_perc_Harm init      2            ; Lower manual: Percussion, 2 to 3
gkL_perc_lvl init      0.5           ; Lower manual: Percussion level, 0 to 1
gkOct_Lo  init      1                ; Lower manual: Octave, 0 to 3
; H
gkH_16ft_lvl init      0.00000000    ; Upper manual: 16 foot, 0 to 1
gkH_8ft_lvl init      0.00000000     ; Upper manual: 8 foot, 0 to 1
gkH_5_13ft_lvl init      0.00000000  ; Upper manual: 5 1/3 foot, 0 to 1
gkH_4ft_lvl init      0.00000000     ; Upper manual: 4 foot, 0 to 1
gkH_2_23ft_lvl init      0.00000000  ; Upper manual: 2 2/3 foot, 0 to 1
gkH_2ft_lvl init      0.00000000     ; Upper manual: 2 foot, 0 to 1
gkH_1_35ft_lvl init      0.00000000  ; Upper manual: 1 3/5 foot, 0 to 1
gkH_1_23ft_lvl init      0.00000000  ; Upper manual: 1 1/3 foot, 0 to 1
gkH_1ft_lvl init      0.00000000     ; Upper manual: 1 foot, 0 to 1
gk_H_Att  init      0.1              ; Upper manual: Attack, 0.001 to 10
gkH_leak  init      0.05             ; Upper manual: Key leakage, 0 to 0.1
gkH_lvl   init      0.5              ; Upper manual: Level, 0 to 1
gk_H_perc_Dec init      0.5          ; Upper manual: Percussion decay, 0.01 to 10
gkH_perc_Harm init      2            ; Upper manual: Percussion, 2 to 3
gkH_perc_lvl init      0.5           ; Upper manual: Percussion level, 0 to 1
gkOct_Hi  init      1                ; Upper manual: Octave, 0 to 3
; Gen
gkTune    init      1                ; Mixer: Master tune, 0.944 to 1.059
gkDetl    init      0.995            ; Mixer: Detune the lower manual, 0.99 to 1.01
gkDet_L1  init      0.5              ; Mixer: Mix, 0 to 1
; Effect returns
gkMain_PreEff init      0.995        ; Mixer: Before the effects, 0.001 to 1
gkfx_Scan init      0.3              ; Mixer: Scanner, 0 to 1
gkfx_Dist init      0.65             ; Mixer: Distortion, 0 to 1
gkfx_Rot  init      0.5              ; Mixer: Leslie, 0 to 1
gkfx_Del  init      0.15             ; Mixer: Delay, 0 to 1
gkfx_Rev  init      0.2              ; Mixer: Reverb, 0 to 1
gkSlowFast init      0.00000000      ; Mixer: Leslie, slow or fast, 0 to 1
; Main ctrl
gkSplit   init      0                ; Mixer: Split point, 0 to 128
gkMain_Vol init      1               ; Mixer: Main volume, 0 to 1
; Scanner
gkSc_C    init      0.9              ; Scanner: C, -1 to 1
gkSc_Acc  init      1.2              ; Scanner: Acceleration, 0.01 to 10
gkSc_Fst  init      2.3              ; Scanner: Fast speed, 0.1 to 5
gkSc_Slw  init      0.995            ; Scanner: Slow speed, 0.1 to 5
gkSc_Depth init      0.05            ; Scanner: Depth, 0 to 0.1
gkSc_Delay init      0.3             ; Scanner: Delay, 0.1 to 1
; Distortion
gkSoft_Drive init      0.125         ; Distortion: Soft, 0.0625 to 0.25
gkDist_Drive init      0.1           ; Distortion: Drive, 0.01 to 20
gkDist_Cutoff init      1000         ; Distortion: Cutoff, 250 to 4000
gkAsymm   init      0.1              ; Distortion: Asymmetry, 0.01 to 0.99
gkDist_postGain init      1          ; Distortion: Post gain, 0.125 to 8
; Delay
gkFlanger_dlt init      0.3          ; Scanner: Delay 2, 0.1 to 1
gkFlanger_fdbk init      -0.5        ; Reverb: Feedback, -0.999 to 0.999
; Reverb
gkRvb_time init      1.5             ; Reverb: Size, 0.05 to 10
gkRvb_Attn init      0.2             ; Reverb: Frequency attack, 0 to 1
; Leslie
gkH_Slw   init      0.33             ; Leslie: Horn slow speed, 0.2 to 16
gkL_Slw   init      2.484            ; Leslie: Drum slow speed, 0.1 to 15
gkH_Fst   init      9.73             ; Leslie: Horn fast speed, 0.2 to 16
gkL_Fst   init      9.636            ; Leslie: Drum fast speed, 0.1 to 15
gkH_Acc   init      0.1              ; Leslie: Horn acceleration, 0.01 to 10
gkL_Acc   init      0.11             ; Leslie: Drum acceleration, 0.01 to 10
gkFq_Sep  init      1638             ; Leslie: Frequency separation, 100 to 2000
gkaM      init      1.72             ; Leslie: A M, 0 to 2
gkH_Att2  init      0.21             ; Leslie: Horn attack, 0 to 1
gkL_Att2  init      0.42             ; Leslie: Drum attack, 0 to 1
gkHCut    init      5153             ; Leslie: Horn cutoff, 20 to 6000
gkLCut    init      2599             ; Leslie: Drum cutoff, 20 to 6000
gkHQ      init      0.86             ; Leslie: Horn Q, 0.001 to 1
gkLQ      init      0.87             ; Leslie: Drum Q, 0.001 to 1
gkHigh    init      1                ; Leslie: High, 0 to 1
gkLow     init      0.92             ; Leslie: Low, 0 to 1
gkH_Doppler init      0.23           ; Leslie: Horn doppler, 0 to 1
gkL_Doppler init      0.17           ; Leslie: Drum doppler, 0 to 1
          endif
          endin

          instr     2                ; Midi Organ

gasig     init      0

ikey      =         p4
ioct      =         octmidinn(p4)

; PITCH BEND
iSemitoneBendRange =         12      ; PITCH BEND RANGE IN SEMITONES
imin      =         0                ; EQUILIBRIUM POSITION
imax      =         iSemitoneBendRange * .0833333 ; MAX PITCH DISPLACEMENT (IN oct FORMAT)
kbend     init      0                ; PITCH BEND VARIABLE (IN oct FORMAT)
kcps      =         cpsoct(ioct + kbend) ; SET FUNDAMENTAL

kamp_vib  midictrl  1, 0, 0.1
kfreq_vib midictrl  74, 0.01, 5

kvib      lfo       kcps*kamp_vib, kfreq_vib
kcps      =         kcps + kvib
kOct_Hi   =         2^(gkOct_Hi-1)
kOct_Lo   =         2^(gkOct_Lo-1)
kfreq0    =         kcps * gkTune
kfreq1    =         kfreq0 * kOct_Hi
kfreq2    =         kfreq0 * gkDetl*kOct_Lo

; GENERATORS
; tonewheels
a01       oscil     1, kfreq1, 1
a02       oscil     1, 2*kfreq1, 1
a03       oscil     1, 3*kfreq1, 1
a04       oscil     1, 4*kfreq1, 1
a06       oscil     1, 6*kfreq1, 1
a08       oscil     1, 8*kfreq1, 1
a10       oscil     1, 10*kfreq1, 1
a12       oscil     1, 12*kfreq1, 1
a16       oscil     1, 16*kfreq1, 1

ad01      oscil     1, kfreq2, 1
ad02      oscil     1, 2*kfreq2, 1
ad03      oscil     1, 3*kfreq2, 1
ad04      oscil     1, 4*kfreq2, 1
ad06      oscil     1, 6*kfreq2, 1
ad08      oscil     1, 8*kfreq2, 1
ad10      oscil     1, 10*kfreq2, 1
ad12      oscil     1, 12*kfreq2, 1
ad16      oscil     1, 16*kfreq2, 1

; add both tonewheel arrays
a16ft     sum       a01, ad01
a8ft      sum       a02, ad02
a5_13ft   sum       a03, ad03
a4ft      sum       a04, ad04
a2_23ft   sum       a06, ad06
a2ft      sum       a08, ad08
a1_35ft   sum       a10, ad10
a1_23ft   sum       a12, ad12
a1ft      sum       a16, ad16

aftSum    sum       a16ft, a8ft, a5_13ft, a4ft, a2_23ft, a2ft, a1_35ft, a1_23ft, a1ft

aNull     init      0

; DRAWBARS HIGH
aH_16ft   mac       gkH_16ft_lvl, a16ft
aH_8ft    mac       gkH_8ft_lvl, a8ft
aH_5_13ft mac       gkH_5_13ft_lvl, a5_13ft
aH_4ft    mac       gkH_4ft_lvl, a4ft
aH_2_23ft mac       gkH_2_23ft_lvl, a2_23ft
aH_2ft    mac       gkH_2ft_lvl, a2ft
aH_1_35ft mac       gkH_1_35ft_lvl, a1_35ft
aH_1_23ft mac       gkH_1_23ft_lvl, a1_23ft
aH_1ft    mac       gkH_1ft_lvl, a1ft

aH_ftSum  sum       aH_16ft, aH_8ft, aH_5_13ft, aH_4ft, aH_2_23ft, aH_2ft, aH_1_35ft, aH_1_23ft, aH_1ft
aH_env    madsr     i(gk_H_Att), 0, 1, 0.01
aH_env    =         (gkSplit > ikey ? aNull : aH_env)
kH_perc_Harm =         gkH_perc_Harm

aH_perc   =         (kH_perc_Harm > 2 ? a2_23ft : a4ft)
aH_perc_env madsr     0.01, i(gk_H_perc_Dec), 0, 0.01
aH_perc_env =         (gkSplit > ikey ? aNull : aH_perc_env)
aH_ftSumOut =         (aH_ftSum + gkH_leak*aftSum)*aH_env*gkH_lvl + (gkH_perc_lvl*aH_perc)*aH_perc_env

; DRAWBARS LOW
aL_16ft   mac       gkL_16ft_lvl, a16ft
aL_8ft    mac       gkL_8ft_lvl, a8ft
aL_5_13ft mac       gkL_5_13ft_lvl, a5_13ft
aL_4ft    mac       gkL_4ft_lvl, a4ft
aL_2_23ft mac       gkL_2_23ft_lvl, a2_23ft
aL_2ft    mac       gkL_2ft_lvl, a2ft
aL_1_35ft mac       gkL_1_35ft_lvl, a1_35ft
aL_1_23ft mac       gkL_1_23ft_lvl, a1_23ft
aL_1ft    mac       gkL_1ft_lvl, a1ft

aL_ftSum  sum       aL_16ft, aL_8ft, aL_5_13ft, aL_4ft, aL_2_23ft, aL_2ft, aL_1_35ft, aL_1_23ft, aL_1ft
aL_env    madsr     i(gk_L_Att), 0, 1, 0.01
aL_env    =         (gkSplit > ikey ? aL_env : aNull)
kL_perc_Harm =         gkL_perc_Harm

aL_perc   =         (kL_perc_Harm > 2 ? a2_23ft : a4ft)
aL_perc_env madsr     0.01, i(gk_L_perc_Dec), 0, 0.01
aL_percEnv =         (gkSplit > ikey ? aL_perc_env : aNull)
aL_ftSumOut =         (aL_ftSum + gkL_leak*aftSum)*aL_env*gkL_lvl + (gkL_perc_lvl*aL_perc)*aL_perc_env

; mix&output
aout      sum       aL_ftSumOut, aH_ftSumOut
gasig     =         gkMain_PreEff*aout + gasig
          endin

          instr     3                ; Effects
; Get and display preset nb

aSignal   =         gasig
; ;Scanner
kSc_LpOut tonek     gkSc_C, gkSc_Acc
kSc_Fst2  =         kSc_LpOut*gkSc_Fst
kSc_Freq  =         (kSc_Fst2 > gkSc_Slw ? kSc_Fst2 : gkSc_Slw)
kSc_sine  oscil     gkSc_Depth, kSc_Freq, 1

aSc_dlt1  interp    (1-kSc_sine)*gkSc_Delay
aSc_dlt2  interp    (1+kSc_sine)*gkSc_Delay
aSc_Dl1   vdelay    aSignal, aSc_dlt1, 60
aSc_Dl2   vdelay    aSignal, aSc_dlt2, 60

aSc_Out   =         gkfx_Scan*(aSc_Dl1+aSc_Dl2)+(1-gkfx_Scan)*aSignal

; ;Distortion
aSat_In   butterlp  aSc_Out*gkDist_Drive, gkDist_Cutoff

kLp       =         2.5*(1-gkAsymm)
kLn       =         -2.5*(1+gkAsymm)

aLp       upsamp    kLp
aLn       upsamp    kLn

; now some a-rate conditionals with tables
; Positive
aSat_In   =         4*tanh(gkSoft_Drive*aSat_In) ; trick to avoid overflow of the original Sync Modular module (-4,4)
arel1     table     aSat_In, 10, 1, .5, 0
aSat1     =         (arel1)*(((((-4*kLp)+aSat_In)*aSat_In)))/(-4*kLp)+(1-arel1)*aSat_In

arel2     table     aSat_In-2*kLp, 10, 1, .5, 0
aSat2     =         (arel2)*aLp+(1-arel2)*aSat1

; Negative
arel3     table     aSat2, 10, 1, .5, 0
aSat3     =         (1-arel1)*(((((-4*kLn)+aSat2)*aSat2)))/(-4*kLn)+(arel3)*aSat2

arel4     table     aSat2-2*kLn, 10, 1, .5, 0
aSat4     =         (1-arel4)*aLp+(arel4)*aSat3
aDist_Out mac       gkDist_postGain*gkfx_Dist, aSat4, (1-gkfx_Dist), aSc_Out

; ;Feedback delay
; aFlanger_dlt interp gkFlanger_dlt
aFlanger_dlt upsamp    gkFlanger_dlt
aFlanger  flanger   aDist_Out, aFlanger_dlt, gkFlanger_fdbk, 1
aFlanger_Out dcblock   gkfx_Del*aFlanger+(1-gkfx_Del)*aDist_Out
aFlanger_Out mac       gkfx_Del, aFlanger, (1-gkfx_Del), aDist_Out

; ;Freverb reverb
aRvb_Free nreverb   aFlanger_Out, gkRvb_time, gkRvb_Attn, 0, 8, 71, 4, 72
aRvb_Out  mac       gkfx_Rev, aRvb_Free, (1-gkfx_Rev), aFlanger_Out

; ;Rotary Speaker Effect
; SPEED/ACCEL
kL_Horn   tonek     gkL_Fst*gkSlowFast+gkL_Slw*(1-gkSlowFast), gkL_Acc
kH_Horn   tonek     gkH_Fst*gkSlowFast+gkH_Slw*(1-gkSlowFast), gkH_Acc

kH        oscil     1, kH_Horn, 1
kL        oscil     1, kL_Horn, 1

; ATTEN
aLP, aHP, aBP1 svfilter  aDist_Out, gkFq_Sep, .7, 1
aBP1      =         .3*aBP1
aO1       =         (kH+gkaM)*(aLP+aBP1)
aO2       =         (kL+gkaM)*(aHP+aBP1)

kCL       =         gkL_Att2
kCH       =         gkH_Att2

; HP FILTERS
kHQ       =         1+500*gkHQ
kLQ       =         1+500*gkLQ

aLP2, aHP2, aBP2 svfilter  aO2, gkHCut, kHQ, 1
aLP3, aHP3, aBP3 svfilter  aO1, gkLCut, kLQ, 1

aDS       =         aO1 + (gkLow*(kL-1)*aHP3)
aDD       =         aO1 + (gkLow*(-1-kL)*aHP3)
aHS       =         aO2 + (gkHigh*(-1-kH)*aHP2)
aHD       =         aO2 + (gkHigh*(kH-1)*aHP2)

; DOPPLER
kH_Horn   =         (1/kH_Horn+1)*gkH_Doppler
kL_Horn   =         (1/kL_Horn+1)*gkL_Doppler

; SEPARATOR1
kLCL1     =         kL*kCL
kDL1      =         1-kLCL1
kSL1      =         kLCL1+1
kHCH1     =         kH*kCH
kDH1      =         1-kHCH1
kSH1      =         kHCH1+1

; SEPARATOR2
kLCL2     =         kL*kL_Horn
kDL2      =         1-kLCL2
kSL2      =         kLCL2+1
kHCH2     =         kH*kH_Horn
kDH2      =         1-kHCH2
kSH2      =         kHCH2+1

; DELAYS
; interpolating upsamplers (works faster but adds noise)
aDL2      interp    kDL2
aDH2      interp    kDH2
aSL2      interp    kSL2
aSH2      interp    kSH2

aD1       vdelay    aDD*kDL1, 1.5*aSL2, 3
aD2       vdelay    aHD*kDH1, 1.5*aSH2, 3
aD3       vdelay    aDS*kSL1, 1.5*aDL2, 3
aD4       vdelay    aHS*kSH1, 1.5*aDH2, 3

aLeslie_Dry =         (1-gkfx_Rot)*aDist_Out
aLeslie_L mac       gkfx_Rot, (aD1+aD2), 1, aLeslie_Dry
aLeslie_R mac       gkfx_Rot, (aD3+aD4), 1, aLeslie_Dry

gkirms    init      .217
aout_L    =         gkirms*(aLeslie_L + aRvb_Out)*gkMain_Vol
aout_R    =         gkirms*(aLeslie_R + aRvb_Out)*gkMain_Vol
galevel   =         aLeslie_L + aRvb_Out

          outs      aout_L, aout_R
gasig     =         0
          endin

          instr     10               ; Param Display

          Parameter_Display gkL_16ft_lvl
          Parameter_Display gkL_8ft_lvl
          Parameter_Display gkL_5_13ft_lvl
          Parameter_Display gkL_4ft_lvl

          Parameter_Display gkL_2_23ft_lvl
          Parameter_Display gkL_2ft_lvl
          Parameter_Display gkL_1_35ft_lvl
          Parameter_Display gkL_1_23ft_lvl
          Parameter_Display gkL_1ft_lvl
          Parameter_Display gk_L_Att
          Parameter_Display gkL_leak
          Parameter_Display gkL_lvl
          Parameter_Display gk_L_perc_Dec
          Parameter_Display gkL_perc_Harm
          Parameter_Display gkL_perc_lvl
          Parameter_Display gkOct_Lo
          Parameter_Display gkH_16ft_lvl
          Parameter_Display gkH_8ft_lvl
          Parameter_Display gkH_5_13ft_lvl
          Parameter_Display gkH_4ft_lvl
          Parameter_Display gkH_2_23ft_lvl
          Parameter_Display gkH_2ft_lvl
          Parameter_Display gkH_1_35ft_lvl
          Parameter_Display gkH_1_23ft_lvl
          Parameter_Display gkH_1ft_lvl
          Parameter_Display gk_H_Att
          Parameter_Display gkH_leak
          Parameter_Display gkH_lvl
          Parameter_Display gk_H_perc_Dec
          Parameter_Display gkH_perc_Harm
          Parameter_Display gkH_perc_lvl
          Parameter_Display gkOct_Hi
          Parameter_Display gkTune
          Parameter_Display gkDetl
          Parameter_Display gkDet_L1
          Parameter_Display gkMain_PreEff
          Parameter_Display gkfx_Scan
          Parameter_Display gkfx_Dist
          Parameter_Display gkfx_Rot
          Parameter_Display gkfx_Del
          Parameter_Display gkfx_Rev
          Parameter_Display gkSlowFast
          Parameter_Display gkSplit
          Parameter_Display gkMain_Vol
          Parameter_Display gkSc_C
          Parameter_Display gkSc_Acc
          Parameter_Display gkSc_Fst
          Parameter_Display gkSc_Slw
          Parameter_Display gkSc_Depth
          Parameter_Display gkSc_Delay
          Parameter_Display gkSoft_Drive
          Parameter_Display gkDist_Drive
          Parameter_Display gkDist_Cutoff
          Parameter_Display gkAsymm
          Parameter_Display gkDist_postGain
          Parameter_Display gkFlanger_dlt
          Parameter_Display gkFlanger_fdbk
          Parameter_Display gkRvb_time
          Parameter_Display gkRvb_Attn
          Parameter_Display gkH_Slw
          Parameter_Display gkL_Slw
          Parameter_Display gkH_Fst
          Parameter_Display gkL_Fst
          Parameter_Display gkH_Acc
          Parameter_Display gkL_Acc
          Parameter_Display gkFq_Sep
          Parameter_Display gkaM
          Parameter_Display gkH_Att2
          Parameter_Display gkL_Att2
          Parameter_Display gkHCut
          Parameter_Display gkLCut
          Parameter_Display gkHQ
          Parameter_Display gkLQ
          Parameter_Display gkHigh
          Parameter_Display gkLow
          Parameter_Display gkH_Doppler
          Parameter_Display gkL_Doppler
          endin
</CsInstruments>
<CsScore>
f 1 0 8193 10 1
f 2 0 8193 10 2 4 0 3 5 2

; distortion
f 6 0 8193 7 -.8 934 -.79 934 -.77 934 -.64 1034 -.48 520 .47 2300 .48 1536 .48
f 7 0 4097 4 6 1
; relay
f 10 0 32 7 0 16 0 0 1 16 1
; freeverb time constants, as direct (negative) sample, with arbitrary gains
f 71 0 16 -2 -1116 -1188 -1277 -1356 -1422 -1491 -1557 -1617 0.8 0.79 0.78 0.77 0.76 0.75 0.74 0.73
f 72 0 16 -2 -556 -441 -341 -225 0.7 0.72 0.74 0.76

i 1  0 14  ; GUI
i 3  0 14  ; Effects
i 10 0 14  ; Param Display
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.66 48 100
i 2 0.6 0.66 55 80
i 2 1.2 0.66 60 90
i 2 1.8 0.66 63 85
i 2 2.4 0.66 67 95
i 2 3   0.66 72 110
i 2 3.6 0.66 70 90
i 2 4.2 1.32 67 80
i 2 5.4 3    48 85
i 2 5.4 3    60 85
i 2 5.4 3    63 85
i 2 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
