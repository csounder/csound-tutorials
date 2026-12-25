<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lst-piano-model.csd: Piano after Julius Smith
; Stephan Thomas. From The Csound Catalog: Last Finds. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gipantab  ftgen     0, 0, 128, -7, 0, 21, 0, 87, 1, 20, 1

; globale Konstanten
giNUM_AP  =         8
giLONG_CUT =         29
giLONG_SC =         -0.5
giGOLD    =         0.618
giLG_T60  =         0.05
giLG_DEF  =         0.9999
giNSTR    =         3

; UDO: InT60
          opcode    InT60, i, i
it        xin
iout      =         1.0 - exp(log(0.001) / (it * sr))
          xout      iout
          endop

; UDO: WriteAtan2
          opcode    WriteAtan2, 0, iii
iyval, ixval, islot xin
irad      =         sqrt(ixval*ixval + iyval*iyval)
iout      =         2 * taninv(iyval / (irad + ixval + 0.0000001))
icorr     =         (1 - signum(ixval + 0.0000001)) * 0.5 * 3.1415927
iout      =         iout + icorr
; atan2-Buffer: wird ebenfalls via chnget/chnset verwaltet
iatan2buf chnget    "table_Atan2Buf"
          if iatan2buf == 0 then
iatan2buf ftgen     0, 0, 64, -2, 0
          chnset    iatan2buf, "table_Atan2Buf"
          endif
          tableiw   iout, islot, iatan2buf
          endop

; UDO: ApFloor
          opcode    ApFloor, ii, ii
ilen_r, iwt xin
ilen_i    =         int(ilen_r)
ilen_f    =         ilen_r - ilen_i
iadj      =         (1 - signum(ilen_f - 0.618 + 0.000001)) * 0.5
ilen_i    =         ilen_i - iadj
ilen_f    =         ilen_f + iadj
ita       =         sin(-ilen_f * iwt) / cos(-ilen_f * iwt)
ista      =         sin(iwt)
icosa     =         cos(iwt)
itsign    =         signum(ita + 0.000001)
iap       =         (-ita + itsign * sqrt((1 + ita*ita) * ista*ista)) / (icosa*ita - ista)
          xout      ilen_i, iap
          endop

; UDO: TunePiano
          opcode    TunePiano, ii, iiiiii
ifreq, isc, icfb0, icfb1, icfa1, islot xin
iwt       =         2 * 3.1415927 * ifreq / sr
isw       =         sin(iwt)
icw       =         cos(iwt)
iapy      =         (isc*isc - 1) * isw
iapx      =         2*isc + (isc*isc + 1) * icw
          WriteAtan2 iapy, iapx, islot
ib0e      =         1 + 3*icfb0
ib1e      =         icfa1 + 3*icfb1
ia1e      =         icfa1
iozy      =         ia1e*isw*(ib0e + ib1e*icw) - ib1e*isw*(1 + ia1e*icw)
iozx      =         (ib0e + ib1e*icw)*(1 + ia1e*icw) + ib1e*isw*ia1e*isw
          WriteAtan2 iozy, iozx, islot+1
iatan2buf chnget    "table_Atan2Buf"
iapph     table     islot, iatan2buf
iopzph    table     islot+1, iatan2buf
ilen_r    =         (2*3.1415927 + 8*iapph + iopzph) / iwt
ilen_i, iapco ApFloor   ilen_r, iwt
          xout      ilen_i, iapco
          endop

; UDO: Agraffe
          opcode    Agraffe, a, aiiii
          setksmps  1
aexc, ilen_i, iap_coef, ispinvfac, ihgain xin
aap_x1    init      0.0
aap_y1    init      0.0
ilen_safe =         (ilen_i > 0 ? ilen_i : 1)
abuf      delayr    0.1
aTap      deltapi   ilen_safe / sr
aap       =         iap_coef * (aTap - aap_y1) + aap_x1
aap_x1    =         aTap
aap_y1    =         aap
          delayw    aexc
aout      =         ihgain * (aap + aexc * ispinvfac)
          xout      aout
          endop

; UDO: StringLoop
          opcode    StringLoop, aa, aaiiiaii
          setksmps  1
aexc, acfout, ilen_i, iap_tune, iap_stiff, aloopgain, iunacorda, idummy xin
aji       init      0.0
as1_x1    init      0.0
as1_y1    init      0.0
as2_x1    init      0.0
as2_y1    init      0.0
as3_x1    init      0.0
as3_y1    init      0.0
as4_x1    init      0.0
as4_y1    init      0.0
as5_x1    init      0.0
as5_y1    init      0.0
as6_x1    init      0.0
as6_y1    init      0.0
as7_x1    init      0.0
as7_y1    init      0.0
as8_x1    init      0.0
as8_y1    init      0.0
at_x1     init      0.0
at_y1     init      0.0
ilen_safe =         (ilen_i > 1 ? ilen_i - 1 : 1)
abuf      delayr    0.2
aTap      deltapi   ilen_safe / sr
ain       =         acfout + aji
ao1       =         iap_stiff*(ain  - as1_y1) + as1_x1
as1_x1    =         ain
as1_y1    =         ao1
ao2       =         iap_stiff*(ao1 - as2_y1) + as2_x1
as2_x1    =         ao1
as2_y1    =         ao2
ao3       =         iap_stiff*(ao2 - as3_y1) + as3_x1
as3_x1    =         ao2
as3_y1    =         ao3
ao4       =         iap_stiff*(ao3 - as4_y1) + as4_x1
as4_x1    =         ao3
as4_y1    =         ao4
ao5       =         iap_stiff*(ao4 - as5_y1) + as5_x1
as5_x1    =         ao4
as5_y1    =         ao5
ao6       =         iap_stiff*(ao5 - as6_y1) + as6_x1
as6_x1    =         ao5
as6_y1    =         ao6
ao7       =         iap_stiff*(ao6 - as7_y1) + as7_x1
as7_x1    =         ao6
as7_y1    =         ao7
ao8       =         iap_stiff*(ao7 - as8_y1) + as8_x1
as8_x1    =         ao7
as8_y1    =         ao8
atuned    =         iap_tune*(ao8 - at_y1) + at_x1
at_x1     =         ao8
at_y1     =         atuned
          delayw    atuned
aji_new   =         iunacorda * aexc + aloopgain * aTap
aji       =         aji_new
          xout      aji_new, aTap
          endop

; UDO: Piano
; xin:  ikeynum, iveloc, imastergain, ipedal,
; irelmargin, idetfac, istiffac, ipedpres,
; ilongmode, ispinvfac, idecfac, inotedur
; xout: aout
          opcode    smithPiano, a, iiiiiiiiiiii
          setksmps  1

ikeynum, iveloc, imastergain, ipedal, irelmargin, idetfac, istiffac, ipedpres, ilongmode, ispinvfac, idecfac, inotedur xin

; PARAMETER-TABELLEN via chnget/chnset
; Werden nur beim allerersten Aufruf angelegt

giVelCurve chnget    "table_VelCurve"
          if giVelCurve == 0 then
giVelCurve ftgen     0, 0, 1024, -7, 0.0, 400, 0.12, 400, 0.40, 223, 0.55
          chnset    giVelCurve, "table_VelCurve"
          endif

giLoudpole chnget    "table_Loudpole"
          if giLoudpole == 0 then
; giLoudpole   ftgen 0, 0, 128, -7,  0.80, 36, 0.80, 24, 0.85, 24, 0.70, 12, 0.60, 12, 0.50, 19, 0.50
giLoudpole ftgen     0, 0, 128, -7, 0.80, 36, 0.80, 24, 0.85, 24, 0.70, 12, 0.60, 12, 0.50, 19, 0.50
          chnset    giLoudpole, "table_Loudpole"
          endif

giSoftpole chnget    "table_Softpole"
          if giSoftpole == 0 then
; giSoftpole   ftgen 0, 0, 128, -7,  0.95, 36, 0.95, 24, 0.92, 24, 0.91, 12, 0.82, 12, 0.82, 19, 0.82
; Originalwerte (heller):
giSoftpole ftgen     0, 0, 128, -7, 0.93, 36, 0.93, 24, 0.90, 24, 0.90, 12, 0.80, 12, 0.80, 19, 0.80
          chnset    giSoftpole, "table_Softpole"
          endif

giLoudgain chnget    "table_Loudgain"
          if giLoudgain == 0 then
giLoudgain ftgen     0, 0, 128, -7, 0.700, 21, 0.700, 15, 0.700, 12, 0.700, 12, 0.650, 12, 0.650, 12, 0.650, 3, 0.681, \
                      1, 0.444, 3, 0.606, 5, 0.731, 4, 0.775, 2, 0.794, 2, 0.800, 2, 0.806, 21, 0.806
          chnset    giLoudgain, "table_Loudgain"
          endif

giSoftgain chnget    "table_Softgain"
          if giSoftgain == 0 then
giSoftgain ftgen     0, 0, 128, -7, 0.25, 127, 0.25
          chnset    giSoftgain, "table_Softgain"
          endif

giStrikepos chnget    "table_Strikepos"
          if giStrikepos == 0 then
giStrikepos ftgen     0, 0, 128, -7, 0.140, 21, 0.140, 3, 0.139, 12, 0.128, 91, 0.128
          chnset    giStrikepos, "table_Strikepos"
          endif

giDetuning2 chnget    "table_Detuning2"
          if giDetuning2 == 0 then
giDetuning2 ftgen     0, 0, 128, -7, -0.090, 24, -0.090, 12, -0.080, 12, -0.113, 12, -0.135, 7, -0.160, 5, -0.200, 12, \
                      -0.301, 12, -0.383, 12, -0.383, 19, -0.383
          chnset    giDetuning2, "table_Detuning2"
          endif

giDetuning3 chnget    "table_Detuning3"
          if giDetuning3 == 0 then
giDetuning3 ftgen     0, 0, 128, -7, 0.027, 21, 0.027, 2, 0.043, 13, 0.030, 12, 0.030, 12, 0.030, 12, 0.020, 12, \
                      0.034, 12, 0.034, 4, 0.034, 27, 0.034
          chnset    giDetuning3, "table_Detuning3"
          endif

giStiffCoef chnget    "table_StiffCoef"
          if giStiffCoef == 0 then
giStiffCoef ftgen     0, 0, 128, -7, -0.920, 21, -0.920, 3, -0.900, 12, -0.700, 12, -0.250, 12, -0.100, 15, -0.040, \
                      21, -0.040, 3, -0.030, 9, -0.020, 19, -0.020
          chnset    giStiffCoef, "table_StiffCoef"
          endif

giDecayRate chnget    "table_DecayRate"
          if giDecayRate == 0 then
giDecayRate ftgen     0, 0, 128, -7, -2.0, 21, -2.0, 3, -2.2, 12, -3.2, 6, -4.2, 6, -5.0, 6, -5.8, 6, -6.5, 6, -7.0, \
                      7, -7.5, 6, -7.8, 5, -14.0, 43, -14.0
          chnset    giDecayRate, "table_DecayRate"
          endif

giStrZero chnget    "table_StrZero"
          if giStrZero == 0 then
giStrZero ftgen     0, 0, 128, -7, -0.300, 21, -0.300, 3, -0.117, 5, -0.047, 7, -0.030, 12, -0.020, 12, -0.010, 36, -0.010, 31, -0.010
          chnset    giStrZero, "table_StrZero"
          endif

giStrPole chnget    "table_StrPole"
          if giStrPole == 0 then
giStrPole ftgen     0, 0, 128, -7, 0.0, 127, 0.0
          chnset    giStrPole, "table_StrPole"
          endif

giRelGain chnget    "table_RelGain"
          if giRelGain == 0 then
giRelGain ftgen     0, 0, 128, -7, 0.739, 22, 0.739, 2, 0.800, 12, 0.880, 12, 0.910, 12, 0.940, 12, 0.965, 12, 0.987, 5, 1.0, 19, 1.0, 19, 1.0
          chnset    giRelGain, "table_RelGain"
          endif

giDryFiltT60 chnget    "table_DryFiltT60"
          if giDryFiltT60 == 0 then
giDryFiltT60 ftgen     0, 0, 128, -7, 0.35, 36, 0.35, 24, 0.25, 24, 0.20, 24, 0.15, 19, 0.15
          chnset    giDryFiltT60, "table_DryFiltT60"
          endif

giDryFiltTgt chnget    "table_DryFiltTgt"
          if giDryFiltTgt == 0 then
giDryFiltTgt ftgen     0, 0, 128, -7, -0.80, 36, -0.80, 24, -0.60, 24, -0.60, 24, -0.50, 19, -0.50
          chnset    giDryFiltTgt, "table_DryFiltTgt"
          endif

giDryFiltCur chnget    "table_DryFiltCur"
          if giDryFiltCur == 0 then
giDryFiltCur ftgen     0, 0, 128, -7, 0.0, 127, 0.0
          chnset    giDryFiltCur, "table_DryFiltCur"
          endif

giDryAmpT60 chnget    "table_DryAmpT60"
          if giDryAmpT60 == 0 then
giDryAmpT60 ftgen     0, 0, 128, -7, 0.55, 36, 0.55, 24, 0.50, 12, 0.45, 12, 0.35, 12, 0.25, 12, 0.15, 19, 0.15
          chnset    giDryAmpT60, "table_DryAmpT60"
          endif

giSustPedal chnget    "table_SustPedal"
          if giSustPedal == 0 then
giSustPedal ftgen     0, 0, 128, -7, 0.250, 21, 0.250, 3, 0.250, 12, 0.200, 12, 0.125, 12, 0.075, 12, 0.050, 12, \
                      0.030, 12, 0.010, 3, 0.010, 28, 0.010
          chnset    giSustPedal, "table_SustPedal"
          endif

giPedalPole chnget    "table_PedalPole"
          if giPedalPole == 0 then
giPedalPole ftgen     0, 0, 128, -7, 0.534, 21, 0.534, 1, 0.518, 11, 0.386, 12, 0.148, 10, -0.065, 14, -0.409, 14, \
                      -0.729, 13, -0.869, 10, -0.861, 21, -0.861
          chnset    giPedalPole, "table_PedalPole"
          endif

giPedalT60 chnget    "table_PedalT60"
          if giPedalT60 == 0 then
giPedalT60 ftgen     0, 0, 128, -7, 7.5, 127, 7.5
          chnset    giPedalT60, "table_PedalT60"
          endif

giSBCutT60 chnget    "table_SBCutT60"
          if giSBCutT60 == 0 then
giSBCutT60 ftgen     0, 0, 128, -7, 0.25, 127, 0.25
          chnset    giSBCutT60, "table_SBCutT60"
          endif

giDryPedRes chnget    "table_DryPedRes"
          if giDryPedRes == 0 then
giDryPedRes ftgen     0, 0, 128, -7, 0.5, 127, 0.5
          chnset    giDryPedRes, "table_DryPedRes"
          endif

giUnaCorda chnget    "table_UnaCorda"
          if giUnaCorda == 0 then
giUnaCorda ftgen     0, 0, 128, -7, 1.0, 21, 1.0, 3, 0.4, 5, 0.1, 1, 0.95, 78, 0.95, 19, 0.95
          chnset    giUnaCorda, "table_UnaCorda"
          endif

; PARAMETER-LOOKUPS
iidx      =         iveloc * 1023
iamp      tablei    iidx, giVelCurve
iloudpole tablei    ikeynum, giLoudpole
isoftpole tablei    ikeynum, giSoftpole
iloudgain tablei    ikeynum, giLoudgain
isoftgain tablei    ikeynum, giSoftgain
istrikepos tablei    ikeynum, giStrikepos
idetuning2 tablei    ikeynum, giDetuning2
idetuning3 tablei    ikeynum, giDetuning3
isc0      tablei    ikeynum, giStiffCoef
idecayrate tablei    ikeynum, giDecayRate
istrzero  tablei    ikeynum, giStrZero
istrpole  tablei    ikeynum, giStrPole
irelgain  tablei    ikeynum, giRelGain
idfiltT60 tablei    ikeynum, giDryFiltT60
idfiltTgt tablei    ikeynum, giDryFiltTgt
idfiltCur tablei    ikeynum, giDryFiltCur
idampT60  tablei    ikeynum, giDryAmpT60
isustped  tablei    ikeynum, giSustPedal
ipedpole  tablei    ikeynum, giPedalPole
ipedalT60 tablei    ikeynum, giPedalT60
isbcT60   tablei    ikeynum, giSBCutT60
idrypedres tablei    ikeynum, giDryPedRes
iunacorda tablei    ikeynum, giUnaCorda

; Zufaellige Anschlagsposition
irandrange =         0.0015 + (ikeynum - 24) / 72.0 * 0.004
irand     random    -irandrange, irandrange
istrikepos =         istrikepos + irand
istrikepos =         (istrikepos < 0.05 ? 0.05 : istrikepos)
istrikepos =         (istrikepos > 0.25 ? 0.25 : istrikepos)

; PARAMETER-BERECHNUNG
ifreq     mtof      ikeynum

iwt       =         2 * 3.1415927 * ifreq / sr

idecayrate =         idecfac * idecayrate

istep     =         (1 + signum(istiffac - 1.0 - 0.000001)) * 0.5
iscA      =         isc0 * istiffac
iscB      =         isc0 - (1 + isc0) * (istiffac - 1)
isc       =         iscA + istep * (iscB - iscA)

ilstep    =         (1 + signum(giLONG_CUT - ikeynum + 0.000001)) * 0.5
iscL      =         isc + ilstep * (giLONG_SC - isc)

ihpole    =         isoftpole + (iloudpole - isoftpole) * iveloc
ihgain    =         isoftgain + (iloudgain - isoftgain) * iveloc
ihfwd     =         1.0 - ihpole

ig        =         10.0 ^ (idecayrate / (ifreq * 20.0))
ib        =         istrzero
ia        =         istrpole
ictemp    =         (1 - ib + ig - ia*ig) + giNSTR * (1 - ib - ig + ia*ig)
icfb0     =         2 * (-1 + ib + ig - ia*ig) / ictemp
icfb1     =         2 * (ia - ia*ib - ib*ig + ia*ib*ig) / ictemp
icfa1     =         ((-ia + ia*ib - ib*ig + ia*ib*ig) + giNSTR*(-ia + ia*ib + ib*ig - ia*ib*ig)) / ictemp

ilstep2   =         (1 + signum(giLONG_CUT - ikeynum + 0.000001)) * 0.5
ifreq1    =         ifreq + ilstep2 * (ifreq * ilongmode - ifreq)
ifreq2    =         ifreq + idetuning2 * idetfac
ifreq3    =         ifreq + idetuning3 * idetfac

islotbase =         int(frac(p(1)) * 100) * 6
ilen1i, iap1 TunePiano ifreq1, iscL, icfb0, icfb1, icfa1, islotbase
ilen2i, iap2 TunePiano ifreq2, isc, icfb0, icfb1, icfa1, islotbase+2
ilen3i, iap3 TunePiano ifreq3, isc, icfb0, icfb1, icfa1, islotbase+4

iagr_r    =         sr * istrikepos / ifreq
iagr_i, iap_a ApFloor   iagr_r, iwt

irate_df  InT60     idfiltT60
irate_da  InT60     idampT60
irate_ped InT60     ipedalT60
irate_sbc InT60     isbcT60
irate_lg  InT60     giLG_T60

ipstep    =         (1 + signum(ipedal - 0.5)) * 0.5
ipedfac   =         idrypedres + ipstep * (1.0 - idrypedres)
iwetamp_init =         isustped * ipedpres * ipedfac
iwet_b0   =         1.0 - abs(ipedpole) * signum(ipedpole)
iwet_fb1  =         ipedpole

ikeyon    =         int(inotedur * sr)

; ZUSTANDSVARIABLEN
adfilt_cv init      idfiltCur
adamp_cv  init      1.0
awfilt_cv init      0.0
awamp_cv  init      iwetamp_init
alg_cv    init      giLG_DEF
adry_sw_y1 init      0.0
awet_sw_y1 init      0.0
awet_oz_y1 init      0.0
ahp1_y1   init      0.0
ahp2_y1   init      0.0
ahp3_y1   init      0.0
ahp4_y1   init      0.0
acf_x1    init      0.0
acf_y1    init      0.0
acf_out   init      0.0
kscount   init      0
krel      init      0
arate_df_c init      irate_df
arate_da_c init      irate_da
arate_ped_c init      irate_ped

; SAMPLE-SCHLEIFE
          if kscount >= ikeyon then
          if krel == 0 then
krel      =         1
arate_df_c =         irate_sbc
arate_da_c =         irate_sbc
arate_ped_c =         irate_sbc
          endif
          endif

alg_new   =         giLG_DEF
          if krel > 0 then
itargetgain =         (ipedal > 0.5 ? giLG_DEF : irelgain)
alg_new   =         alg_cv + (itargetgain - alg_cv) * irate_lg
          endif
alg_cv    =         alg_new

anoise    rand      iamp

adfilt_new =         adfilt_cv + (idfiltTgt - adfilt_cv) * arate_df_c
adfilt_cv =         adfilt_new
adry_sw   =         (1 + adfilt_new) * anoise - adfilt_new * adry_sw_y1
adry_sw_y1 =         adry_sw
adamp_new =         adamp_cv + (0.0 - adamp_cv) * arate_da_c
adamp_cv  =         adamp_new
adrytap   =         adamp_new * adry_sw

awfilt_new =         awfilt_cv + (-0.5 - awfilt_cv) * arate_ped_c
awfilt_cv =         awfilt_new
awet_oz   =         iwet_b0 * anoise - iwet_fb1 * awet_oz_y1
awet_oz_y1 =         awet_oz
awet_sw   =         (1 + awfilt_new) * awet_oz - awfilt_new * awet_sw_y1
awet_sw_y1 =         awet_sw
awamp_new =         awamp_cv + (0.0 - awamp_cv) * arate_ped_c
awamp_cv  =         awamp_new
awettap   =         awamp_new * awet_sw

atotaltap =         adrytap + awettap

ahp1      =         ihfwd * atotaltap + ihpole * ahp1_y1
ahp1_y1   =         ahp1
ahp2      =         ihfwd * ahp1      + ihpole * ahp2_y1
ahp2_y1   =         ahp2
ahp3      =         ihfwd * ahp2      + ihpole * ahp3_y1
ahp3_y1   =         ahp3
ahp4      =         ihfwd * ahp3      + ihpole * ahp4_y1
ahp4_y1   =         ahp4

acombedexc Agraffe   ahp4, iagr_i, iap_a, ispinvfac, ihgain

as1_ji, adummy1 StringLoop acombedexc, acf_out, ilen1i, iap1, iscL, alg_new, iunacorda, 0
as2_ji, adummy2 StringLoop acombedexc, acf_out, ilen2i, iap2, isc, alg_new, 1.0, 0
as3_ji, adummy3 StringLoop acombedexc, acf_out, ilen3i, iap3, isc, alg_new, 1.0, 0

acf_in    =         as1_ji + as2_ji + as3_ji
acf_new   =         icfb0 * acf_in + icfb1 * acf_x1 - icfa1 * acf_y1
acf_x1    =         acf_in
acf_y1    =         acf_new
acf_out   =         acf_new

kscount   =         kscount + 1

          xout      acf_in * imastergain

          endop

          instr     1

inotedur  =         p3
ikeynum   =         (p4  == 0 ?  60.0 : p4)
iveloc    =         (p5  == 0 ?   0.5 : p5)
imastergain =         (p6  == 0 ?   0.4 : p6)
ipedal    =         p7
irelmargin =         (p8 == 0 ? 0.75  : p8)
p3        =         p3 + irelmargin
idetfac   =         (p9  == 0 ?   1.0 : p9)
istiffac  =         (p10 == 0 ?   1.0 : p10)
ipedpres  =         (p11 == 0 ?   0.3 : p11)
ilongmode =         (p12 == 0 ?  10.5 : p12)
ispinvfac =         (p13 == 0 ? -0.35 : p13)
idecfac   =         (p14 == 0 ?   1.0 : p14)
asig      smithPiano ikeynum, iveloc, imastergain, ipedal, irelmargin, idetfac, istiffac, ipedpres, ilongmode, ispinvfac, idecfac, inotedur
ipan      tab_i     ikeynum, gipantab
asigL, asigR pan2      asig, ipan
          outs      asigL*4.3, asigR*4.3
iSend     =         0.6                           ; reverb send amount (0 - 1)
          chnmix    asigL *iSend, "ReverbSendL"
          chnmix    asigR *iSend, "ReverbSendR"
          endin

; reverb
          instr     reverb
aInSigL   chnget    "ReverbSendL"                 ; read audio from the named channel
aInSigR   chnget    "ReverbSendR"                 ; read audio from the named channel
kroomsize init      0.6                           ; room size (range 0 to 1)
kHFDamp   init      0.5                           ; high freq. damping (range 0 to 1)
aRvbL, aRvbR freeverb  aInSigL, aInSigR, kroomsize, kHFDamp
          outs      aRvbL*4.3, aRvbR*4.3          ; send audio to outputs
          chnclear  "ReverbSendL", "ReverbSendR"  ; clear the named channel
          endin
</CsInstruments>
<CsScore>
; excerpt from Mozart, KV3
t 0 120
i "reverb" 0       24
i 1        0       0.25   77 0.5
i 1        0.5     0.6    74 0.7
i 1        1.0     0.25   70 0.7
i 1        1.5     0.6    69 0.7
i 1        2.0     0.25   72 0.7
i 1        2.5     0.6    70 0.7
i 1        3.0     0.25   65 0.7
i 1        4.0     0.25   65 0.7
i 1        4.5     0.25   67 0.7
i 1        5.0     0.25   67 0.7
i 1        5.5     0.25   69 0.7
i 1        6.0     0.25   69 0.7
i 1        6.5     1.0    70 0.7
i 1        8.0     0.25   65 0.5
i 1        8.5     0.25   67 0.5
i 1        9.0     0.25   67 0.5
i 1        9.5     0.25   69 0.5
i 1        10.0    0.25   69 0.5
i 1        10.5    1.0    70 0.5
i 1        12.0    0.25   74 0.6
i 1        12.5    0.6    72 0.7
i 1        13.0    0.25   65 0.7
i 1        13.5    0.6    64 0.7
i 1        14.0    0.25   70 0.7
i 1        14.5    0.6    69 0.7
i 1        15.0    0.25   65 0.7
i 1        16.0    0.25   65 0.7
i 1        16.5    0.0625 69 0.7
i 1        16.5625 0.4375 67 0.7
i 1        17.0    0.4375 66 0.7
i 1        17.4375 0.5    67 0.7
i 1        17.9375 0.5    69 0.7
i 1        18.4375 1.2    65 0.7
i 1        19.9375 0.25   65 0.5
i 1        20.4375 0.3    67 0.5
i 1        20.6875 0.3    66 0.5
i 1        20.9375 0.3    67 0.5
i 1        21.1875 0.3    66 0.5
i 1        21.4375 0.25   67 0.5
i 1        21.9375 0.25   69 0.5
i 1        22.4375 1.5    65 0.5
i 1        0.5     0.75   58 0.7
i 1        1.5     0.75   60 0.7
i 1        2.5     1.0    62 0.7
i 1        4.0     0.25   62 0.7
i 1        4.5     0.25   63 0.7
i 1        5.0     0.25   63 0.7
i 1        5.5     0.25   60 0.7
i 1        6.0     0.25   60 0.7
i 1        6.5     1.0    58 0.7
i 1        6.5     1.0    62 0.7
i 1        8.0     0.25   62 0.5
i 1        8.5     0.25   63 0.5
i 1        9.0     0.25   63 0.5
i 1        9.5     0.25   60 0.5
i 1        10.0    0.25   60 0.5
i 1        10.5    1.0    58 0.5
i 1        10.5    1.0    62 0.5
i 1        12.0    0.25   58 0.7
i 1        12.5    0.75   57 0.7
i 1        13.5    0.75   55 0.7
i 1        14.5    1.0    53 0.7
i 1        16.0    0.25   57 0.7
i 1        16.5    0.75   58 0.7
i 1        17.5    0.75   60 0.7
i 1        18.5    1.0    62 0.7
i 1        20.0    0.25   57 0.5
i 1        20.5    1.5    58 0.5
i 1        22.0    0.25   60 0.5
i 1        22.5    1.5    53 0.5
</CsScore>
</CsoundSynthesizer>
