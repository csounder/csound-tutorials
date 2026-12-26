<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cqt-b6-hammond-modern.csd: B6: A Tone Wheel Organ
// Josep M. Comajuncosas. From The Csound Catalog: CsoundQt Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)
Tab2@global:i = ftgen(2, 0, 8193, 10, 2, 4, 0, 3, 5, 2)
Tab6@global:i = ftgen(6, 0, 8193, 7, -.8, 934, -.79, 934, -.77, 934, -.64, 1034, -.48, 520, .47, 2300, .48, 1536, .48)
Tab7@global:i = ftgen(7, 0, 4097, 4, 6, 1)
Tab10@global:i = ftgen(10, 0, 32, 7, 0, 16, 0, 0, 1, 16, 1)
Tab71@global:i = ftgen(71, 0, 16, -2, -1116, -1188, -1277, -1356, -1422, -1491, -1557, -1617, 0.8, 0.79, 0.78, 0.77, 0.76, 0.75, 0.74, 0.73)
Tab72@global:i = ftgen(72, 0, 16, -2, -556, -441, -341, -225, 0.7, 0.72, 0.74, 0.76)

opcode Parameter_Display(Param:k):void

  trig:k = changed(Param)
  if (trig == 1) then
  chnset Param, "P_Display"
  endif
endop

instr 1                                // gui

  Csound_On:k = lfo:k(1, 1, 2)
  chnset Csound_On, "Csound_On"        // Flickering LED when Csound is running

  trig:k = metro(10)

  if (trig == 1) then
  // L
  gL_16ft_lvl@global:k init 0.00000000 // Lower manual: 16 foot, 0 to 1
  gL_8ft_lvl@global:k init 0.00000000  // Lower manual: 8 foot, 0 to 1
  gL_5_13ft_lvl@global:k init 0.00000000 // Lower manual: 5 1/3 foot, 0 to 1
  gL_4ft_lvl@global:k init 0.00000000  // Lower manual: 4 foot, 0 to 1
  gL_2_23ft_lvl@global:k init 0.00000000 // Lower manual: 2 2/3 foot, 0 to 1
  gL_2ft_lvl@global:k init 0.00000000  // Lower manual: 2 foot, 0 to 1
  gL_1_35ft_lvl@global:k init 0.00000000 // Lower manual: 1 3/5 foot, 0 to 1
  gL_1_23ft_lvl@global:k init 0.00000000 // Lower manual: 1 1/3 foot, 0 to 1
  gL_1ft_lvl@global:k init 0.00000000  // Lower manual: 1 foot, 0 to 1
  g_L_Att@global:k init 0.1            // Lower manual: Attack, 0.001 to 10
  gL_leak@global:k init 0.05           // Lower manual: Key leakage, 0 to 0.1
  gL_lvl@global:k init 0.5             // Lower manual: Level, 0 to 1
  g_L_perc_Dec@global:k init 0.5       // Lower manual: Percussion decay, 0.01 to 10
  gL_perc_Harm@global:k init 2         // Lower manual: Percussion, 2 to 3
  gL_perc_lvl@global:k init 0.5        // Lower manual: Percussion level, 0 to 1
  gOct_Lo@global:k init 1              // Lower manual: Octave, 0 to 3
  // H
  gH_16ft_lvl@global:k init 0.00000000 // Upper manual: 16 foot, 0 to 1
  gH_8ft_lvl@global:k init 0.00000000  // Upper manual: 8 foot, 0 to 1
  gH_5_13ft_lvl@global:k init 0.00000000 // Upper manual: 5 1/3 foot, 0 to 1
  gH_4ft_lvl@global:k init 0.00000000  // Upper manual: 4 foot, 0 to 1
  gH_2_23ft_lvl@global:k init 0.00000000 // Upper manual: 2 2/3 foot, 0 to 1
  gH_2ft_lvl@global:k init 0.00000000  // Upper manual: 2 foot, 0 to 1
  gH_1_35ft_lvl@global:k init 0.00000000 // Upper manual: 1 3/5 foot, 0 to 1
  gH_1_23ft_lvl@global:k init 0.00000000 // Upper manual: 1 1/3 foot, 0 to 1
  gH_1ft_lvl@global:k init 0.00000000  // Upper manual: 1 foot, 0 to 1
  g_H_Att@global:k init 0.1            // Upper manual: Attack, 0.001 to 10
  gH_leak@global:k init 0.05           // Upper manual: Key leakage, 0 to 0.1
  gH_lvl@global:k init 0.5             // Upper manual: Level, 0 to 1
  g_H_perc_Dec@global:k init 0.5       // Upper manual: Percussion decay, 0.01 to 10
  gH_perc_Harm@global:k init 2         // Upper manual: Percussion, 2 to 3
  gH_perc_lvl@global:k init 0.5        // Upper manual: Percussion level, 0 to 1
  gOct_Hi@global:k init 1              // Upper manual: Octave, 0 to 3
  // Gen
  gTune@global:k init 1                // Mixer: Master tune, 0.944 to 1.059
  gDetl@global:k init 0.995            // Mixer: Detune the lower manual, 0.99 to 1.01
  gDet_L1@global:k init 0.5            // Mixer: Mix, 0 to 1
  // Effect returns
  gMain_PreEff@global:k init 0.995     // Mixer: Before the effects, 0.001 to 1
  gfx_Scan@global:k init 0.3           // Mixer: Scanner, 0 to 1
  gfx_Dist@global:k init 0.65          // Mixer: Distortion, 0 to 1
  gfx_Rot@global:k init 0.5            // Mixer: Leslie, 0 to 1
  gfx_Del@global:k init 0.15           // Mixer: Delay, 0 to 1
  gfx_Rev@global:k init 0.2            // Mixer: Reverb, 0 to 1
  gSlowFast@global:k init 0.00000000   // Mixer: Leslie, slow or fast, 0 to 1
  // Main ctrl
  gSplit@global:k init 0               // Mixer: Split point, 0 to 128
  gMain_Vol@global:k init 1            // Mixer: Main volume, 0 to 1
  // Scanner
  gSc_C@global:k init 0.9              // Scanner: C, -1 to 1
  gSc_Acc@global:k init 1.2            // Scanner: Acceleration, 0.01 to 10
  gSc_Fst@global:k init 2.3            // Scanner: Fast speed, 0.1 to 5
  gSc_Slw@global:k init 0.995          // Scanner: Slow speed, 0.1 to 5
  gSc_Depth@global:k init 0.05         // Scanner: Depth, 0 to 0.1
  gSc_Delay@global:k init 0.3          // Scanner: Delay, 0.1 to 1
  // Distortion
  gSoft_Drive@global:k init 0.125      // Distortion: Soft, 0.0625 to 0.25
  gDist_Drive@global:k init 0.1        // Distortion: Drive, 0.01 to 20
  gDist_Cutoff@global:k init 1000      // Distortion: Cutoff, 250 to 4000
  gAsymm@global:k init 0.1             // Distortion: Asymmetry, 0.01 to 0.99
  gDist_postGain@global:k init 1       // Distortion: Post gain, 0.125 to 8
  // Delay
  gFlanger_dlt@global:k init 0.3       // Scanner: Delay 2, 0.1 to 1
  gFlanger_fdbk@global:k init -0.5     // Reverb: Feedback, -0.999 to 0.999
  // Reverb
  gRvb_time@global:k init 1.5          // Reverb: Size, 0.05 to 10
  gRvb_Attn@global:k init 0.2          // Reverb: Frequency attack, 0 to 1
  // Leslie
  gH_Slw@global:k init 0.33            // Leslie: Horn slow speed, 0.2 to 16
  gL_Slw@global:k init 2.484           // Leslie: Drum slow speed, 0.1 to 15
  gH_Fst@global:k init 9.73            // Leslie: Horn fast speed, 0.2 to 16
  gL_Fst@global:k init 9.636           // Leslie: Drum fast speed, 0.1 to 15
  gH_Acc@global:k init 0.1             // Leslie: Horn acceleration, 0.01 to 10
  gL_Acc@global:k init 0.11            // Leslie: Drum acceleration, 0.01 to 10
  gFq_Sep@global:k init 1638           // Leslie: Frequency separation, 100 to 2000
  gkaM@global:k init 1.72              // Leslie: A M, 0 to 2
  gH_Att2@global:k init 0.21           // Leslie: Horn attack, 0 to 1
  gL_Att2@global:k init 0.42           // Leslie: Drum attack, 0 to 1
  gHCut@global:k init 5153             // Leslie: Horn cutoff, 20 to 6000
  gLCut@global:k init 2599             // Leslie: Drum cutoff, 20 to 6000
  gkHQ@global:k init 0.86              // Leslie: Horn Q, 0.001 to 1
  gkLQ@global:k init 0.87              // Leslie: Drum Q, 0.001 to 1
  gHigh@global:k init 1                // Leslie: High, 0 to 1
  gLow@global:k init 0.92              // Leslie: Low, 0 to 1
  gH_Doppler@global:k init 0.23        // Leslie: Horn doppler, 0 to 1
  gL_Doppler@global:k init 0.17        // Leslie: Drum doppler, 0 to 1
  endif
endin

instr 2                                // Midi Organ

  gsig@global:a init 0

  key:i = p4
  oct:i = octmidinn(p4)

  // pitch bend
  SemitoneBendRange:i = 12             // pitch bend range in semitones
  imin:i = 0                           // equilibrium position
  imax:i = SemitoneBendRange * 0.0833333 // MAX PITCH DISPLACEMENT (IN oct FORMAT)
  bend:k init 0                        // PITCH BEND VARIABLE (IN oct FORMAT)
  cps:k = cpsoct(oct + bend)           // set fundamental

  amp_vib:k = midictrl:k(1, 0, 0.1)
  freq_vib:k = midictrl:k(74, 0.01, 5)

  vib:k = lfo:k(cps * amp_vib, freq_vib)
  cps = cps + vib
  Oct_Hi:k = 2^(gOct_Hi - 1)
  Oct_Lo:k = 2^(gOct_Lo - 1)
  freq0:k = cps * gTune
  freq1:k = freq0 * Oct_Hi
  freq2:k = freq0 * gDetl * Oct_Lo

  // generators
  // tonewheels
  a01:a = oscil:a(1, freq1, 1)
  a02:a = oscil:a(1, 2 * freq1, 1)
  a03:a = oscil:a(1, 3 * freq1, 1)
  a04:a = oscil:a(1, 4 * freq1, 1)
  a06:a = oscil:a(1, 6 * freq1, 1)
  a08:a = oscil:a(1, 8 * freq1, 1)
  a10:a = oscil:a(1, 10 * freq1, 1)
  a12:a = oscil:a(1, 12 * freq1, 1)
  a16:a = oscil:a(1, 16 * freq1, 1)

  d01:a = oscil:a(1, freq2, 1)
  d02:a = oscil:a(1, 2 * freq2, 1)
  d03:a = oscil:a(1, 3 * freq2, 1)
  d04:a = oscil:a(1, 4 * freq2, 1)
  d06:a = oscil:a(1, 6 * freq2, 1)
  d08:a = oscil:a(1, 8 * freq2, 1)
  d10:a = oscil:a(1, 10 * freq2, 1)
  d12:a = oscil:a(1, 12 * freq2, 1)
  d16:a = oscil:a(1, 16 * freq2, 1)

  // add both tonewheel arrays
  a16ft:a = sum:a(a01, d01)
  a8ft:a = sum:a(a02, d02)
  a5_13ft:a = sum:a(a03, d03)
  a4ft:a = sum:a(a04, d04)
  a2_23ft:a = sum:a(a06, d06)
  a2ft:a = sum:a(a08, d08)
  a1_35ft:a = sum:a(a10, d10)
  a1_23ft:a = sum:a(a12, d12)
  a1ft:a = sum:a(a16, d16)

  ftSum:a = sum:a(a16ft, a8ft, a5_13ft, a4ft, a2_23ft, a2ft, a1_35ft, a1_23ft, a1ft)

  Null:a init 0

  // drawbars high
  H_16ft:a = mac(gH_16ft_lvl, a16ft)
  H_8ft:a = mac(gH_8ft_lvl, a8ft)
  H_5_13ft:a = mac(gH_5_13ft_lvl, a5_13ft)
  H_4ft:a = mac(gH_4ft_lvl, a4ft)
  H_2_23ft:a = mac(gH_2_23ft_lvl, a2_23ft)
  H_2ft:a = mac(gH_2ft_lvl, a2ft)
  H_1_35ft:a = mac(gH_1_35ft_lvl, a1_35ft)
  H_1_23ft:a = mac(gH_1_23ft_lvl, a1_23ft)
  H_1ft:a = mac(gH_1ft_lvl, a1ft)

  H_ftSum:a = sum:a(H_16ft, H_8ft, H_5_13ft, H_4ft, H_2_23ft, H_2ft, H_1_35ft, H_1_23ft, H_1ft)
  H_env:a = madsr:a(i(g_H_Att), 0, 1, 0.01)
  H_env = (gSplit > key ? Null : H_env)
  H_perc_Harm:k = gH_perc_Harm

  H_perc:a = (H_perc_Harm > 2 ? a2_23ft : a4ft)
  H_perc_env:a = madsr:a(0.01, i(g_H_perc_Dec), 0, 0.01)
  H_perc_env = (gSplit > key ? Null : H_perc_env)
  H_ftSumOut:a = (H_ftSum + gH_leak * ftSum) * H_env * gH_lvl + (gH_perc_lvl * H_perc) * H_perc_env

  // drawbars low
  L_16ft:a = mac(gL_16ft_lvl, a16ft)
  L_8ft:a = mac(gL_8ft_lvl, a8ft)
  L_5_13ft:a = mac(gL_5_13ft_lvl, a5_13ft)
  L_4ft:a = mac(gL_4ft_lvl, a4ft)
  L_2_23ft:a = mac(gL_2_23ft_lvl, a2_23ft)
  L_2ft:a = mac(gL_2ft_lvl, a2ft)
  L_1_35ft:a = mac(gL_1_35ft_lvl, a1_35ft)
  L_1_23ft:a = mac(gL_1_23ft_lvl, a1_23ft)
  L_1ft:a = mac(gL_1ft_lvl, a1ft)

  L_ftSum:a = sum:a(L_16ft, L_8ft, L_5_13ft, L_4ft, L_2_23ft, L_2ft, L_1_35ft, L_1_23ft, L_1ft)
  L_env:a = madsr:a(i(g_L_Att), 0, 1, 0.01)
  L_env = (gSplit > key ? L_env : Null)
  L_perc_Harm:k = gL_perc_Harm

  L_perc:a = (L_perc_Harm > 2 ? a2_23ft : a4ft)
  L_perc_env:a = madsr:a(0.01, i(g_L_perc_Dec), 0, 0.01)
  L_percEnv:a = (gSplit > key ? L_perc_env : Null)
  L_ftSumOut:a = (L_ftSum + gL_leak * ftSum) * L_env * gL_lvl + (gL_perc_lvl * L_perc) * L_perc_env

  // mix&output
  aout:a = sum:a(L_ftSumOut, H_ftSumOut)
  gsig = gMain_PreEff * aout + gsig
endin

instr 3                                // Effects
  // Get and display preset nb

  Signal:a = gsig
  // ;Scanner
  Sc_LpOut:k = tonek(gSc_C, gSc_Acc)
  Sc_Fst2:k = Sc_LpOut * gSc_Fst
  Sc_Freq:k = (Sc_Fst2 > gSc_Slw ? Sc_Fst2 : gSc_Slw)
  Sc_sine:k = oscil:k(gSc_Depth, Sc_Freq, 1)

  Sc_dlt1:a = interp((1 - Sc_sine) * gSc_Delay)
  Sc_dlt2:a = interp((1 + Sc_sine) * gSc_Delay)
  Sc_Dl1:a = vdelay(Signal, Sc_dlt1, 60)
  Sc_Dl2:a = vdelay(Signal, Sc_dlt2, 60)

  Sc_Out:a = gfx_Scan * (Sc_Dl1 + Sc_Dl2) + (1 - gfx_Scan) * Signal

  // ;Distortion
  Sat_In:a = butterlp(Sc_Out * gDist_Drive, gDist_Cutoff)

  kLp:k = 2.5 * (1 - gAsymm)
  kLn:k = -2.5 * (1 + gAsymm)

  aLp:a = upsamp(kLp)
  aLn:a = upsamp(kLn)

  // now some a-rate conditionals with tables
  // Positive
  Sat_In = 4 * tanh(gSoft_Drive * Sat_In) // trick to avoid overflow of the original Sync Modular module (-4,4)
  rel1:a = table:a(Sat_In, 10, 1, 0.5, 0)
  Sat1:a = (rel1) * (((((-4 * kLp) + Sat_In) * Sat_In))) / (-4 * kLp) + (1 - rel1) * Sat_In

  rel2:a = table:a(Sat_In - 2 * kLp, 10, 1, 0.5, 0)
  Sat2:a = (rel2) * aLp + (1 - rel2) * Sat1

  // Negative
  rel3:a = table:a(Sat2, 10, 1, 0.5, 0)
  Sat3:a = (1 - rel1) * (((((-4 * kLn) + Sat2) * Sat2))) / (-4 * kLn) + (rel3) * Sat2

  rel4:a = table:a(Sat2 - 2 * kLn, 10, 1, 0.5, 0)
  Sat4:a = (1 - rel4) * aLp + (rel4) * Sat3
  Dist_Out:a = mac(gDist_postGain * gfx_Dist, Sat4, (1 - gfx_Dist), Sc_Out)

  // ;Feedback delay
  // aFlanger_dlt interp gkFlanger_dlt
  Flanger_dlt:a = upsamp(gFlanger_dlt)
  aFlanger:a = flanger(Dist_Out, Flanger_dlt, gFlanger_fdbk, 1)
  Flanger_Out:a = dcblock(gfx_Del * aFlanger + (1 - gfx_Del) * Dist_Out)
  Flanger_Out = mac(gfx_Del, aFlanger, (1 - gfx_Del), Dist_Out)

  // ;Freverb reverb
  Rvb_Free:a = nreverb(Flanger_Out, gRvb_time, gRvb_Attn, 0, 8, 71, 4, 72)
  Rvb_Out:a = mac(gfx_Rev, Rvb_Free, (1 - gfx_Rev), Flanger_Out)

  // ;Rotary Speaker Effect
  // speed/accel
  L_Horn:k = tonek(gL_Fst * gSlowFast + gL_Slw * (1 - gSlowFast), gL_Acc)
  H_Horn:k = tonek(gH_Fst * gSlowFast + gH_Slw * (1 - gSlowFast), gH_Acc)

  kH:k = oscil:k(1, H_Horn, 1)
  kL:k = oscil:k(1, L_Horn, 1)

  // atten
  aLP:a, aHP:a, BP1:a svfilter Dist_Out, gFq_Sep, 0.7, 1
  BP1 = 0.3 * BP1
  aO1:a = (kH + gkaM) * (aLP + BP1)
  aO2:a = (kL + gkaM) * (aHP + BP1)

  kCL:k = gL_Att2
  kCH:k = gH_Att2

  // HP filters
  kHQ:k = 1 + 500 * gkHQ
  kLQ:k = 1 + 500 * gkLQ

  LP2:a, HP2:a, BP2:a svfilter aO2, gHCut, kHQ, 1
  LP3:a, HP3:a, BP3:a svfilter aO1, gLCut, kLQ, 1

  aDS:a = aO1 + (gLow * (kL - 1) * HP3)
  aDD:a = aO1 + (gLow * (-1 - kL) * HP3)
  aHS:a = aO2 + (gHigh * (-1 - kH) * HP2)
  aHD:a = aO2 + (gHigh * (kH - 1) * HP2)

  // doppler
  H_Horn = (1 / H_Horn + 1) * gH_Doppler
  L_Horn = (1 / L_Horn + 1) * gL_Doppler

  // SEPARATOR1
  LCL1:k = kL * kCL
  DL1:k = 1 - LCL1
  SL1:k = LCL1 + 1
  HCH1:k = kH * kCH
  DH1:k = 1 - HCH1
  SH1:k = HCH1 + 1

  // SEPARATOR2
  LCL2:k = kL * L_Horn
  kDL2:k = 1 - LCL2
  kSL2:k = LCL2 + 1
  HCH2:k = kH * H_Horn
  kDH2:k = 1 - HCH2
  kSH2:k = HCH2 + 1

  // delays
  // interpolating upsamplers (works faster but adds noise)
  aDL2:a = interp(kDL2)
  aDH2:a = interp(kDH2)
  aSL2:a = interp(kSL2)
  aSH2:a = interp(kSH2)

  aD1:a = vdelay(aDD * DL1, 1.5 * aSL2, 3)
  aD2:a = vdelay(aHD * DH1, 1.5 * aSH2, 3)
  aD3:a = vdelay(aDS * SL1, 1.5 * aDL2, 3)
  aD4:a = vdelay(aHS * SH1, 1.5 * aDH2, 3)

  Leslie_Dry:a = (1 - gfx_Rot) * Dist_Out
  Leslie_L:a = mac(gfx_Rot, (aD1 + aD2), 1, Leslie_Dry)
  Leslie_R:a = mac(gfx_Rot, (aD3 + aD4), 1, Leslie_Dry)

  girms@global:k init 0.217
  out_L:a = girms * (Leslie_L + Rvb_Out) * gMain_Vol
  out_R:a = girms * (Leslie_R + Rvb_Out) * gMain_Vol
  glevel@global:a = Leslie_L + Rvb_Out

  outs out_L, out_R
  gsig = 0
endin

instr 10                               // Param Display

  Parameter_Display gL_16ft_lvl
  Parameter_Display gL_8ft_lvl
  Parameter_Display gL_5_13ft_lvl
  Parameter_Display gL_4ft_lvl

  Parameter_Display gL_2_23ft_lvl
  Parameter_Display gL_2ft_lvl
  Parameter_Display gL_1_35ft_lvl
  Parameter_Display gL_1_23ft_lvl
  Parameter_Display gL_1ft_lvl
  Parameter_Display g_L_Att
  Parameter_Display gL_leak
  Parameter_Display gL_lvl
  Parameter_Display g_L_perc_Dec
  Parameter_Display gL_perc_Harm
  Parameter_Display gL_perc_lvl
  Parameter_Display gOct_Lo
  Parameter_Display gH_16ft_lvl
  Parameter_Display gH_8ft_lvl
  Parameter_Display gH_5_13ft_lvl
  Parameter_Display gH_4ft_lvl
  Parameter_Display gH_2_23ft_lvl
  Parameter_Display gH_2ft_lvl
  Parameter_Display gH_1_35ft_lvl
  Parameter_Display gH_1_23ft_lvl
  Parameter_Display gH_1ft_lvl
  Parameter_Display g_H_Att
  Parameter_Display gH_leak
  Parameter_Display gH_lvl
  Parameter_Display g_H_perc_Dec
  Parameter_Display gH_perc_Harm
  Parameter_Display gH_perc_lvl
  Parameter_Display gOct_Hi
  Parameter_Display gTune
  Parameter_Display gDetl
  Parameter_Display gDet_L1
  Parameter_Display gMain_PreEff
  Parameter_Display gfx_Scan
  Parameter_Display gfx_Dist
  Parameter_Display gfx_Rot
  Parameter_Display gfx_Del
  Parameter_Display gfx_Rev
  Parameter_Display gSlowFast
  Parameter_Display gSplit
  Parameter_Display gMain_Vol
  Parameter_Display gSc_C
  Parameter_Display gSc_Acc
  Parameter_Display gSc_Fst
  Parameter_Display gSc_Slw
  Parameter_Display gSc_Depth
  Parameter_Display gSc_Delay
  Parameter_Display gSoft_Drive
  Parameter_Display gDist_Drive
  Parameter_Display gDist_Cutoff
  Parameter_Display gAsymm
  Parameter_Display gDist_postGain
  Parameter_Display gFlanger_dlt
  Parameter_Display gFlanger_fdbk
  Parameter_Display gRvb_time
  Parameter_Display gRvb_Attn
  Parameter_Display gH_Slw
  Parameter_Display gL_Slw
  Parameter_Display gH_Fst
  Parameter_Display gL_Fst
  Parameter_Display gH_Acc
  Parameter_Display gL_Acc
  Parameter_Display gFq_Sep
  Parameter_Display gkaM
  Parameter_Display gH_Att2
  Parameter_Display gL_Att2
  Parameter_Display gHCut
  Parameter_Display gLCut
  Parameter_Display gkHQ
  Parameter_Display gkLQ
  Parameter_Display gHigh
  Parameter_Display gLow
  Parameter_Display gH_Doppler
  Parameter_Display gL_Doppler
endin
</CsInstruments>
<CsScore>
// distortion
// relay
// freeverb time constants, as direct (negative) sample, with arbitrary gains

i 1  0 14  // GUI
i 3  0 14  // Effects
i 10 0 14  // Param Display
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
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
