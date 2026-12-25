<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lst-piano-model-modern.csd: Piano after Julius Smith
// Stephan Thomas. From The Csound Catalog: Last Finds. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gpantab@global:i = ftgen(0, 0, 128, -7, 0, 21, 0, 87, 1, 20, 1)

// globale Konstanten
gNUM_AP@global:i = 8
gLONG_CUT@global:i = 29
gLONG_SC@global:i = -0.5
gGOLD@global:i = 0.618
gLG_T60@global:i = 0.05
gLG_DEF@global:i = 0.9999
gNSTR@global:i = 3

// udo: InT60
opcode InT60(it:i):i
  iout:i = 1.0 - exp(log(0.001) / (it * sr))
  xout iout
endop

// UDO: WriteAtan2
opcode WriteAtan2(yval:i, xval:i, slot:i):void
  rad:i = sqrt(xval * xval + yval * yval)
  iout:i = 2 * taninv(yval / (rad + xval + 0.0000001))
  corr:i = (1 - signum(xval + 0.0000001)) * 0.5 * 3.1415927
  iout = iout + corr
  // atan2-Buffer: wird ebenfalls via chnget/chnset verwaltet
  atan2buf:i = chnget:i("table_Atan2Buf")
  if atan2buf == 0 then
  atan2buf = ftgen(0, 0, 64, -2, 0)
  chnset atan2buf, "table_Atan2Buf"
  endif
  tablew iout, slot, atan2buf
endop

// UDO: ApFloor
opcode ApFloor(len_r:i, iwt:i):(i, i)
  len_i:i = int(len_r)
  len_f:i = len_r - len_i
  adj:i = (1 - signum(len_f - 0.618 + 0.000001)) * 0.5
  len_i = len_i - adj
  len_f = len_f + adj
  ita:i = sin(-len_f * iwt) / cos(-len_f * iwt)
  sta:i = sin(iwt)
  cosa:i = cos(iwt)
  tsign:i = signum(ita + 0.000001)
  iap:i = (-ita + tsign * sqrt((1 + ita * ita) * sta * sta)) / (cosa * ita - sta)
  xout len_i, iap
endop

// UDO: TunePiano
opcode TunePiano(freq:i, isc:i, cfb0:i, cfb1:i, cfa1:i, slot:i):(i, i)
  iwt:i = 2 * 3.1415927 * freq / sr
  isw:i = sin(iwt)
  icw:i = cos(iwt)
  apy:i = (isc * isc - 1) * isw
  apx:i = 2 * isc + (isc * isc + 1) * icw
  WriteAtan2 apy, apx, slot
  b0e:i = 1 + 3 * cfb0
  b1e:i = cfa1 + 3 * cfb1
  a1e:i = cfa1
  ozy:i = a1e * isw * (b0e + b1e * icw) - b1e * isw * (1 + a1e * icw)
  ozx:i = (b0e + b1e * icw) * (1 + a1e * icw) + b1e * isw * a1e * isw
  WriteAtan2 ozy, ozx, slot + 1
  atan2buf:i = chnget:i("table_Atan2Buf")
  apph:i = table:i(slot, atan2buf)
  opzph:i = table:i(slot + 1, atan2buf)
  len_r:i = (2 * 3.1415927 + 8 * apph + opzph) / iwt
  len_i:i, apco:i ApFloor len_r, iwt
  xout len_i, apco
endop

// UDO: Agraffe
opcode Agraffe(exc:a, len_i:i, ap_coef:i, spinvfac:i, hgain:i):a
  setksmps 1
  ap_x1:a init 0.0
  ap_y1:a init 0.0
  len_safe:i = (len_i > 0 ? len_i : 1)
  buf:a delayr 0.1
  Tap:a = deltapi(len_safe / sr)
  aap:a = ap_coef * (Tap - ap_y1) + ap_x1
  ap_x1 = Tap
  ap_y1 = aap
  delayw exc
  aout:a = hgain * (aap + exc * spinvfac)
  xout aout
endop

// UDO: StringLoop
opcode StringLoop(exc:a, cfout:a, len_i:i, ap_tune:i, ap_stiff:i, loopgain:a, unacorda:i, dummy:i):(a, a)
  setksmps 1
  aji:a init 0.0
  s1_x1:a init 0.0
  s1_y1:a init 0.0
  s2_x1:a init 0.0
  s2_y1:a init 0.0
  s3_x1:a init 0.0
  s3_y1:a init 0.0
  s4_x1:a init 0.0
  s4_y1:a init 0.0
  s5_x1:a init 0.0
  s5_y1:a init 0.0
  s6_x1:a init 0.0
  s6_y1:a init 0.0
  s7_x1:a init 0.0
  s7_y1:a init 0.0
  s8_x1:a init 0.0
  s8_y1:a init 0.0
  t_x1:a init 0.0
  t_y1:a init 0.0
  len_safe:i = (len_i > 1 ? len_i - 1 : 1)
  buf:a delayr 0.2
  Tap:a = deltapi(len_safe / sr)
  ain:a = cfout + aji
  ao1:a = ap_stiff * (ain - s1_y1) + s1_x1
  s1_x1 = ain
  s1_y1 = ao1
  ao2:a = ap_stiff * (ao1 - s2_y1) + s2_x1
  s2_x1 = ao1
  s2_y1 = ao2
  ao3:a = ap_stiff * (ao2 - s3_y1) + s3_x1
  s3_x1 = ao2
  s3_y1 = ao3
  ao4:a = ap_stiff * (ao3 - s4_y1) + s4_x1
  s4_x1 = ao3
  s4_y1 = ao4
  ao5:a = ap_stiff * (ao4 - s5_y1) + s5_x1
  s5_x1 = ao4
  s5_y1 = ao5
  ao6:a = ap_stiff * (ao5 - s6_y1) + s6_x1
  s6_x1 = ao5
  s6_y1 = ao6
  ao7:a = ap_stiff * (ao6 - s7_y1) + s7_x1
  s7_x1 = ao6
  s7_y1 = ao7
  ao8:a = ap_stiff * (ao7 - s8_y1) + s8_x1
  s8_x1 = ao7
  s8_y1 = ao8
  tuned:a = ap_tune * (ao8 - t_y1) + t_x1
  t_x1 = ao8
  t_y1 = tuned
  delayw tuned
  ji_new:a = unacorda * exc + loopgain * Tap
  aji = ji_new
  xout ji_new, Tap
endop

// UDO: Piano
// xin:  ikeynum, iveloc, imastergain, ipedal,
// irelmargin, idetfac, istiffac, ipedpres,
// ilongmode, ispinvfac, idecfac, inotedur
// xout: aout
opcode smithPiano(keynum:i, iveloc:i, mastergain:i, pedal:i, relmargin:i, detfac:i, stiffac:i, pedpres:i, longmode:i, spinvfac:i, decfac:i, notedur:i):a
  setksmps 1

  // PARAMETER-TABELLEN via chnget/chnset
  // Werden nur beim allerersten Aufruf angelegt

  gVelCurve@global:i = chnget:i("table_VelCurve")
  if gVelCurve == 0 then
  gVelCurve = ftgen(0, 0, 1024, -7, 0.0, 400, 0.12, 400, 0.40, 223, 0.55)
  chnset gVelCurve, "table_VelCurve"
  endif

  gLoudpole@global:i = chnget:i("table_Loudpole")
  if gLoudpole == 0 then
  // giLoudpole   ftgen 0, 0, 128, -7,  0.80, 36, 0.80, 24, 0.85, 24, 0.70, 12, 0.60, 12, 0.50, 19, 0.50
  gLoudpole = ftgen(0, 0, 128, -7, 0.80, 36, 0.80, 24, 0.85, 24, 0.70, 12, 0.60, 12, 0.50, 19, 0.50)
  chnset gLoudpole, "table_Loudpole"
  endif

  gSoftpole@global:i = chnget:i("table_Softpole")
  if gSoftpole == 0 then
  // giSoftpole   ftgen 0, 0, 128, -7,  0.95, 36, 0.95, 24, 0.92, 24, 0.91, 12, 0.82, 12, 0.82, 19, 0.82
  // Originalwerte (heller):
  gSoftpole = ftgen(0, 0, 128, -7, 0.93, 36, 0.93, 24, 0.90, 24, 0.90, 12, 0.80, 12, 0.80, 19, 0.80)
  chnset gSoftpole, "table_Softpole"
  endif

  gLoudgain@global:i = chnget:i("table_Loudgain")
  if gLoudgain == 0 then
  gLoudgain = ftgen(0, 0, 128, -7, 0.700, 21, 0.700, 15, 0.700, 12, 0.700, 12, 0.650, 12, 0.650, 12, 0.650, 3, 0.681, 1, 0.444, 3, 0.606, 5, 0.731, 4, 0.775, 2, 0.794, 2, 0.800, 2, 0.806, 21, 0.806)
  chnset gLoudgain, "table_Loudgain"
  endif

  gSoftgain@global:i = chnget:i("table_Softgain")
  if gSoftgain == 0 then
  gSoftgain = ftgen(0, 0, 128, -7, 0.25, 127, 0.25)
  chnset gSoftgain, "table_Softgain"
  endif

  gStrikepos@global:i = chnget:i("table_Strikepos")
  if gStrikepos == 0 then
  gStrikepos = ftgen(0, 0, 128, -7, 0.140, 21, 0.140, 3, 0.139, 12, 0.128, 91, 0.128)
  chnset gStrikepos, "table_Strikepos"
  endif

  gDetuning2@global:i = chnget:i("table_Detuning2")
  if gDetuning2 == 0 then
  gDetuning2 = ftgen(0, 0, 128, -7, -0.090, 24, -0.090, 12, -0.080, 12, -0.113, 12, -0.135, 7, -0.160, 5, -0.200, 12, -0.301, 12, -0.383, 12, -0.383, 19, -0.383)
  chnset gDetuning2, "table_Detuning2"
  endif

  gDetuning3@global:i = chnget:i("table_Detuning3")
  if gDetuning3 == 0 then
  gDetuning3 = ftgen(0, 0, 128, -7, 0.027, 21, 0.027, 2, 0.043, 13, 0.030, 12, 0.030, 12, 0.030, 12, 0.020, 12, 0.034, 12, 0.034, 4, 0.034, 27, 0.034)
  chnset gDetuning3, "table_Detuning3"
  endif

  gStiffCoef@global:i = chnget:i("table_StiffCoef")
  if gStiffCoef == 0 then
  gStiffCoef = ftgen(0, 0, 128, -7, -0.920, 21, -0.920, 3, -0.900, 12, -0.700, 12, -0.250, 12, -0.100, 15, -0.040, 21, -0.040, 3, -0.030, 9, -0.020, 19, -0.020)
  chnset gStiffCoef, "table_StiffCoef"
  endif

  gDecayRate@global:i = chnget:i("table_DecayRate")
  if gDecayRate == 0 then
  gDecayRate = ftgen(0, 0, 128, -7, -2.0, 21, -2.0, 3, -2.2, 12, -3.2, 6, -4.2, 6, -5.0, 6, -5.8, 6, -6.5, 6, -7.0, 7, -7.5, 6, -7.8, 5, -14.0, 43, -14.0)
  chnset gDecayRate, "table_DecayRate"
  endif

  gStrZero@global:i = chnget:i("table_StrZero")
  if gStrZero == 0 then
  gStrZero = ftgen(0, 0, 128, -7, -0.300, 21, -0.300, 3, -0.117, 5, -0.047, 7, -0.030, 12, -0.020, 12, -0.010, 36, -0.010, 31, -0.010)
  chnset gStrZero, "table_StrZero"
  endif

  gStrPole@global:i = chnget:i("table_StrPole")
  if gStrPole == 0 then
  gStrPole = ftgen(0, 0, 128, -7, 0.0, 127, 0.0)
  chnset gStrPole, "table_StrPole"
  endif

  gRelGain@global:i = chnget:i("table_RelGain")
  if gRelGain == 0 then
  gRelGain = ftgen(0, 0, 128, -7, 0.739, 22, 0.739, 2, 0.800, 12, 0.880, 12, 0.910, 12, 0.940, 12, 0.965, 12, 0.987, 5, 1.0, 19, 1.0, 19, 1.0)
  chnset gRelGain, "table_RelGain"
  endif

  gDryFiltT60@global:i = chnget:i("table_DryFiltT60")
  if gDryFiltT60 == 0 then
  gDryFiltT60 = ftgen(0, 0, 128, -7, 0.35, 36, 0.35, 24, 0.25, 24, 0.20, 24, 0.15, 19, 0.15)
  chnset gDryFiltT60, "table_DryFiltT60"
  endif

  gDryFiltTgt@global:i = chnget:i("table_DryFiltTgt")
  if gDryFiltTgt == 0 then
  gDryFiltTgt = ftgen(0, 0, 128, -7, -0.80, 36, -0.80, 24, -0.60, 24, -0.60, 24, -0.50, 19, -0.50)
  chnset gDryFiltTgt, "table_DryFiltTgt"
  endif

  gDryFiltCur@global:i = chnget:i("table_DryFiltCur")
  if gDryFiltCur == 0 then
  gDryFiltCur = ftgen(0, 0, 128, -7, 0.0, 127, 0.0)
  chnset gDryFiltCur, "table_DryFiltCur"
  endif

  gDryAmpT60@global:i = chnget:i("table_DryAmpT60")
  if gDryAmpT60 == 0 then
  gDryAmpT60 = ftgen(0, 0, 128, -7, 0.55, 36, 0.55, 24, 0.50, 12, 0.45, 12, 0.35, 12, 0.25, 12, 0.15, 19, 0.15)
  chnset gDryAmpT60, "table_DryAmpT60"
  endif

  gSustPedal@global:i = chnget:i("table_SustPedal")
  if gSustPedal == 0 then
  gSustPedal = ftgen(0, 0, 128, -7, 0.250, 21, 0.250, 3, 0.250, 12, 0.200, 12, 0.125, 12, 0.075, 12, 0.050, 12, 0.030, 12, 0.010, 3, 0.010, 28, 0.010)
  chnset gSustPedal, "table_SustPedal"
  endif

  gPedalPole@global:i = chnget:i("table_PedalPole")
  if gPedalPole == 0 then
  gPedalPole = ftgen(0, 0, 128, -7, 0.534, 21, 0.534, 1, 0.518, 11, 0.386, 12, 0.148, 10, -0.065, 14, -0.409, 14, -0.729, 13, -0.869, 10, -0.861, 21, -0.861)
  chnset gPedalPole, "table_PedalPole"
  endif

  gPedalT60@global:i = chnget:i("table_PedalT60")
  if gPedalT60 == 0 then
  gPedalT60 = ftgen(0, 0, 128, -7, 7.5, 127, 7.5)
  chnset gPedalT60, "table_PedalT60"
  endif

  gSBCutT60@global:i = chnget:i("table_SBCutT60")
  if gSBCutT60 == 0 then
  gSBCutT60 = ftgen(0, 0, 128, -7, 0.25, 127, 0.25)
  chnset gSBCutT60, "table_SBCutT60"
  endif

  gDryPedRes@global:i = chnget:i("table_DryPedRes")
  if gDryPedRes == 0 then
  gDryPedRes = ftgen(0, 0, 128, -7, 0.5, 127, 0.5)
  chnset gDryPedRes, "table_DryPedRes"
  endif

  gUnaCorda@global:i = chnget:i("table_UnaCorda")
  if gUnaCorda == 0 then
  gUnaCorda = ftgen(0, 0, 128, -7, 1.0, 21, 1.0, 3, 0.4, 5, 0.1, 1, 0.95, 78, 0.95, 19, 0.95)
  chnset gUnaCorda, "table_UnaCorda"
  endif

  // parameter-lookups
  idx:i = iveloc * 1023
  amp:i = tablei:i(idx, gVelCurve)
  loudpole:i = tablei:i(keynum, gLoudpole)
  softpole:i = tablei:i(keynum, gSoftpole)
  loudgain:i = tablei:i(keynum, gLoudgain)
  softgain:i = tablei:i(keynum, gSoftgain)
  strikepos:i = tablei:i(keynum, gStrikepos)
  detuning2:i = tablei:i(keynum, gDetuning2)
  detuning3:i = tablei:i(keynum, gDetuning3)
  sc0:i = tablei:i(keynum, gStiffCoef)
  decayrate:i = tablei:i(keynum, gDecayRate)
  strzero:i = tablei:i(keynum, gStrZero)
  strpole:i = tablei:i(keynum, gStrPole)
  relgain:i = tablei:i(keynum, gRelGain)
  dfiltT60:i = tablei:i(keynum, gDryFiltT60)
  dfiltTgt:i = tablei:i(keynum, gDryFiltTgt)
  dfiltCur:i = tablei:i(keynum, gDryFiltCur)
  dampT60:i = tablei:i(keynum, gDryAmpT60)
  sustped:i = tablei:i(keynum, gSustPedal)
  pedpole:i = tablei:i(keynum, gPedalPole)
  pedalT60:i = tablei:i(keynum, gPedalT60)
  sbcT60:i = tablei:i(keynum, gSBCutT60)
  drypedres:i = tablei:i(keynum, gDryPedRes)
  unacorda:i = tablei:i(keynum, gUnaCorda)

  // Zufaellige Anschlagsposition
  randrange:i = 0.0015 + (keynum - 24) / 72.0 * 0.004
  irand:i = random:i(-randrange, randrange)
  strikepos = strikepos + irand
  strikepos = (strikepos < 0.05 ? 0.05 : strikepos)
  strikepos = (strikepos > 0.25 ? 0.25 : strikepos)

  // parameter-berechnung
  freq:i = mtof:i(keynum)

  iwt:i = 2 * 3.1415927 * freq / sr

  decayrate = decfac * decayrate

  step:i = (1 + signum(stiffac - 1.0 - 0.000001)) * 0.5
  scA:i = sc0 * stiffac
  scB:i = sc0 - (1 + sc0) * (stiffac - 1)
  isc:i = scA + step * (scB - scA)

  lstep:i = (1 + signum(gLONG_CUT - keynum + 0.000001)) * 0.5
  scL:i = isc + lstep * (gLONG_SC - isc)

  hpole:i = softpole + (loudpole - softpole) * iveloc
  hgain:i = softgain + (loudgain - softgain) * iveloc
  hfwd:i = 1.0 - hpole

  ig:i = 10.0^(decayrate / (freq * 20.0))
  ib:i = strzero
  ia:i = strpole
  ctemp:i = (1 - ib + ig - ia * ig) + gNSTR * (1 - ib - ig + ia * ig)
  cfb0:i = 2 * (-1 + ib + ig - ia * ig) / ctemp
  cfb1:i = 2 * (ia - ia * ib - ib * ig + ia * ib * ig) / ctemp
  cfa1:i = ((-ia + ia * ib - ib * ig + ia * ib * ig) + gNSTR * (-ia + ia * ib + ib * ig - ia * ib * ig)) / ctemp

  lstep2:i = (1 + signum(gLONG_CUT - keynum + 0.000001)) * 0.5
  freq1:i = freq + lstep2 * (freq * longmode - freq)
  freq2:i = freq + detuning2 * detfac
  freq3:i = freq + detuning3 * detfac

  slotbase:i = int(frac(p(1)) * 100) * 6
  len1i:i, ap1:i TunePiano freq1, scL, cfb0, cfb1, cfa1, slotbase
  len2i:i, ap2:i TunePiano freq2, isc, cfb0, cfb1, cfa1, slotbase + 2
  len3i:i, ap3:i TunePiano freq3, isc, cfb0, cfb1, cfa1, slotbase + 4

  agr_r:i = sr * strikepos / freq
  agr_i:i, ap_a:i ApFloor agr_r, iwt

  rate_df:i = InT60(dfiltT60)
  rate_da:i = InT60(dampT60)
  rate_ped:i = InT60(pedalT60)
  rate_sbc:i = InT60(sbcT60)
  rate_lg:i = InT60(gLG_T60)

  pstep:i = (1 + signum(pedal - 0.5)) * 0.5
  pedfac:i = drypedres + pstep * (1.0 - drypedres)
  wetamp_init:i = sustped * pedpres * pedfac
  wet_b0:i = 1.0 - abs(pedpole) * signum(pedpole)
  wet_fb1:i = pedpole

  keyon:i = int(notedur * sr)

  // zustandsvariablen
  dfilt_cv:a init dfiltCur
  damp_cv:a init 1.0
  wfilt_cv:a init 0.0
  wamp_cv:a init wetamp_init
  lg_cv:a init gLG_DEF
  dry_sw_y1:a init 0.0
  wet_sw_y1:a init 0.0
  wet_oz_y1:a init 0.0
  hp1_y1:a init 0.0
  hp2_y1:a init 0.0
  hp3_y1:a init 0.0
  hp4_y1:a init 0.0
  cf_x1:a init 0.0
  cf_y1:a init 0.0
  cf_out:a init 0.0
  scount:k init 0
  rel:k init 0
  rate_df_c:a init rate_df
  rate_da_c:a init rate_da
  rate_ped_c:a init rate_ped

  // sample-schleife
  if scount >= keyon then
  if rel == 0 then
  rel = 1
  rate_df_c = rate_sbc
  rate_da_c = rate_sbc
  rate_ped_c = rate_sbc
  endif
  endif

  lg_new:a = gLG_DEF
  if rel > 0 then
  targetgain:i = (pedal > 0.5 ? gLG_DEF : relgain)
  lg_new = lg_cv + (targetgain - lg_cv) * rate_lg
  endif
  lg_cv = lg_new

  anoise:a = rand:a(amp)

  dfilt_new:a = dfilt_cv + (dfiltTgt - dfilt_cv) * rate_df_c
  dfilt_cv = dfilt_new
  dry_sw:a = (1 + dfilt_new) * anoise - dfilt_new * dry_sw_y1
  dry_sw_y1 = dry_sw
  damp_new:a = damp_cv + (0.0 - damp_cv) * rate_da_c
  damp_cv = damp_new
  drytap:a = damp_new * dry_sw

  wfilt_new:a = wfilt_cv + (-0.5 - wfilt_cv) * rate_ped_c
  wfilt_cv = wfilt_new
  wet_oz:a = wet_b0 * anoise - wet_fb1 * wet_oz_y1
  wet_oz_y1 = wet_oz
  wet_sw:a = (1 + wfilt_new) * wet_oz - wfilt_new * wet_sw_y1
  wet_sw_y1 = wet_sw
  wamp_new:a = wamp_cv + (0.0 - wamp_cv) * rate_ped_c
  wamp_cv = wamp_new
  wettap:a = wamp_new * wet_sw

  totaltap:a = drytap + wettap

  hp1:a = hfwd * totaltap + hpole * hp1_y1
  hp1_y1 = hp1
  hp2:a = hfwd * hp1 + hpole * hp2_y1
  hp2_y1 = hp2
  hp3:a = hfwd * hp2 + hpole * hp3_y1
  hp3_y1 = hp3
  hp4:a = hfwd * hp3 + hpole * hp4_y1
  hp4_y1 = hp4

  combedexc:a = Agraffe(hp4, agr_i, ap_a, spinvfac, hgain)

  s1_ji:a, dummy1:a StringLoop combedexc, cf_out, len1i, ap1, scL, lg_new, unacorda, 0
  s2_ji:a, dummy2:a StringLoop combedexc, cf_out, len2i, ap2, isc, lg_new, 1.0, 0
  s3_ji:a, dummy3:a StringLoop combedexc, cf_out, len3i, ap3, isc, lg_new, 1.0, 0

  cf_in:a = s1_ji + s2_ji + s3_ji
  cf_new:a = cfb0 * cf_in + cfb1 * cf_x1 - cfa1 * cf_y1
  cf_x1 = cf_in
  cf_y1 = cf_new
  cf_out = cf_new

  scount = scount + 1

  xout cf_in * mastergain

endop

instr 1

  notedur:i = p3
  keynum:i = (p4 == 0 ? 60.0 : p4)
  iveloc:i = (p5 == 0 ? 0.5 : p5)
  mastergain:i = (p6 == 0 ? 0.4 : p6)
  pedal:i = p7
  relmargin:i = (p8 == 0 ? 0.75 : p8)
  p3 = p3 + relmargin
  detfac:i = (p9 == 0 ? 1.0 : p9)
  stiffac:i = (p10 == 0 ? 1.0 : p10)
  pedpres:i = (p11 == 0 ? 0.3 : p11)
  longmode:i = (p12 == 0 ? 10.5 : p12)
  spinvfac:i = (p13 == 0 ? -0.35 : p13)
  decfac:i = (p14 == 0 ? 1.0 : p14)
  sig:a = smithPiano(keynum, iveloc, mastergain, pedal, relmargin, detfac, stiffac, pedpres, longmode, spinvfac, decfac, notedur)
  ipan:i = tab_i(keynum, gpantab)
  sigL:a, sigR:a pan2 sig, ipan
  outs sigL * 4.3, sigR * 4.3
  Send:i = 0.6                        // reverb send amount (0 - 1)
  chnmix sigL * Send, "ReverbSendL"
  chnmix sigR * Send, "ReverbSendR"
endin

// reverb
instr reverb
  InSigL:a = chnget:a("ReverbSendL")  // read audio from the named channel
  InSigR:a = chnget:a("ReverbSendR")  // read audio from the named channel
  roomsize:k init 0.6                 // room size (range 0 to 1)
  HFDamp:k init 0.5                   // high freq. damping (range 0 to 1)
  RvbL:a, RvbR:a freeverb InSigL, InSigR, roomsize, HFDamp
  outs RvbL * 4.3, RvbR * 4.3         // send audio to outputs
  chnclear "ReverbSendL", "ReverbSendR" // clear the named channel
endin
</CsInstruments>
<CsScore>
// excerpt from Mozart, KV3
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
