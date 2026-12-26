<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cqt-pipe-synth-modern.csd: Pipe Synth
// René Djack. From The Csound Catalog: CsoundQt Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab10@global:i = ftgen(10, 0, 256, -25, 0, 0.000006, 12, 0.000025, 24, 0.0001, 36, 0.000398, 48, 0.001584, 60, 0.006309, 72, 0.02511, 84, 0.1, 96, 0.398107, 108, 1.5848931, 120, 6.3095734, 132, 25.1188, 144, 100.0, 156, 398.10, 168, 1584.89, 256, 2000)
Tab1@global:i = ftgen(1, 0, 128, -25, 0, 0.00227272727, 128, 3.69431518)  // Table exp1= (1/440) * pow(2; (indx)/12)
Tab2@global:i = ftgen(2, 0, 128, -25, 0, 8.17579892, 128, 13289.7503)  // Table exp2= 440 * pow(2; (indx-69)/12)
Tab3@global:i = ftgen(3, 0, 512, 10, 1)  // sinus for poscil

// Physical Waveguide Midi synth with CsoundQt GUI by RenÃ© Djack 2009.
// Modified for CsoundQt examples by Andres Cabrera

maxalloc 1, 10                               // maximum polyphony
// prealloc 1, 9 ;preallocate voices
gIn_Reverb@global:a init 0

// all midi channels to instrument 1

chn_k "kC1", 1
chn_k "kC10", 1
chn_k "kC11", 1
chn_k "kC12", 1
chn_k "kC13", 1
chn_k "kC14", 1
chn_k "kC15", 1
chn_k "kC16", 1
chn_k "kC17", 1
chn_k "kC18", 1
chn_k "kC19", 1
chn_k "kC2", 1
chn_k "kC20", 1
chn_k "kC21", 1
chn_k "kC22", 1
chn_k "kC23", 1
chn_k "kC24", 1
chn_k "kC25", 1
chn_k "kC26", 1
chn_k "kC27", 1
chn_k "kC28", 1
chn_k "kC29", 1
chn_k "kC3", 1
chn_k "kC30", 1
chn_k "kC31", 1
chn_k "kC32", 1
chn_k "kC33", 1
chn_k "kC34", 1
chn_k "kC35", 1
chn_k "kC36", 1
chn_k "kC37", 1
chn_k "kC38", 1
chn_k "kC39", 1
chn_k "kC4", 1
chn_k "kC40", 1
chn_k "kC41", 1
chn_k "kC42", 1
chn_k "kC43", 1
chn_k "kC44", 1
chn_k "kC45", 1
chn_k "kC46", 1
chn_k "kC47", 1
chn_k "kC48", 1
chn_k "kC49", 1
chn_k "kC5", 1
chn_k "kC50", 1
chn_k "kC6", 1
chn_k "kC7", 1
chn_k "kC8", 1
chn_k "kC9", 1
chn_k "tempo", 2
chn_k "vu_Left", 2
chn_k "vu_Right", 2

opcode PIPE(iPitch:i, Att_ENV:i, Dec_ENV:i, Sus_ENV:i, iRel_ENV:i, Vel_ENV:i, Scaling_ENV:i, DC_Noise_GEN:k, Cut_GEN:k, Res_GEN:k, K_Track_GEN:k, V_Track_GEN:k, k1_Pole_GEN:k, Ctr_MW:k, Polarity:k, Tune_DT:k, Fine_DT:k, SREC_DT:k, MW_DT:k, RT_FB:k, K_TrackFB:k, Damp_FB:k, Tune_AP:k, Fine_AP:k, SREC_AP:k, MW_AP:k, Dffs_AP:k, Power_AP:k, Offset:k, Push:k, SoftHard:k, Sym:k, HP0:k, HP1:k, K_TrackH:k, LP0:k, LP1:k, K_TrackL:k):a

  setksmps 1
  // air section
  // Input iPitch
  // Output aout_Air (to PIPE)
  // env
  // Output kout_ENV (to GEN)
  Scaling_ENV = Scaling_ENV * (iPitch - 60)
  Att_ENV = Att_ENV + Scaling_ENV
  Dec_ENV = Dec_ENV + Scaling_ENV
  iRel_ENV = iRel_ENV + Scaling_ENV
  Gate_ENV:i = 1 - 0.5 * Vel_ENV

  Att_ENV = table:i(Att_ENV + 44, 10)        // exp table; add 44 for positive index
  Dec_ENV = table:i(Dec_ENV + 44, 10)        // exp table; add 44 for positive index
  iRel_ENV = table:i(iRel_ENV + 44, 10)      // exp table; add 44 for positive index

  iRel_ENV = iRel_ENV * 6

  xtratim iRel_ENV + 0.1

  krel_ENV:k init 0

  krel_ENV = release()                       // outputs release-stage flag
  if (krel_ENV > 0.5) kgoto rel_ENV          // if in release-stage goto release section
  // attack decay and sustain
  mp1_ENV:k = transeg:k(0.001, Att_ENV, 0, Gate_ENV, Dec_ENV * 10, -10, Gate_ENV * Sus_ENV, 1, 0, Gate_ENV * Sus_ENV)
  out_ENV:k = mp1_ENV
  kgoto done_ENV
  // release
rel_ENV:
  mp2_ENV:k = transeg:k(1, iRel_ENV, -6, 0.0024787521)
  out_ENV = mp2_ENV * mp1_ENV

done_ENV:
  // kout_ENV is envelope
  // GEN
  // Input kout_ENV (output from ENV)
  // Output aout_Air (to PIPE section)

  // iPitch_GEN from -48 to +168
  Pitch_GEN:k = ((iPitch - 60) * K_Track_GEN + Cut_GEN) * (1 - (0.5 * V_Track_GEN))

  Cut_GEN = table:k(Pitch_GEN + 192, 11)     // exp table; add 192 for positive index

  noise_GEN:a = noise(out_ENV, 0)

  if (k1_Pole_GEN < 0.5) kgoto Deux_Pole_GEN

  // One pole filter LPF1
  i2Pisr:i = 2 * 3.1415927 / sr
  Phic_GEN:k = (Cut_GEN < 6948.89 ? i2Pisr * Cut_GEN : 0.99005)

  // LP
  out_LPF:a = biquad(noise_GEN, Phic_GEN, 0, 0, 1, Phic_GEN - 1, 0)

  kgoto Done_GEN
Deux_Pole_GEN:
  // Two poles filter LPF2
  Res_GEN = 0.5 / (1 - Res_GEN)

  out_LPF = lowpass2(noise_GEN, Cut_GEN, Res_GEN)

Done_GEN:
  out_Air:a = out_LPF * DC_Noise_GEN + a(out_ENV) * (1 - DC_Noise_GEN)

  // pipe section
  // Input aout_Air (output from AIR)
  // Output aout_Pipe (to AMPLI)
  // del tune
  // Output idly_DT (to SINGLE DELAY and FEEDBACK)

  // iPitch_DT from -27 to +147
  Pitch_DT:k = iPitch + Tune_DT + Fine_DT + Ctr_MW * MW_DT
  Freq_DT:k = table:k(Pitch_DT + 192, 11)    // exp table; add 192 for positive index
  dly_DT:k = (1 / Freq_DT) + (SREC_DT / sr)

  // single delay
  // Input idly_DT (output from DEL TUNE)
  // Input aout_FeedBack (output from FEEDBACK)
  // Output aout_SD  (to ALLPASS)

  out_FeedBack:a init 0

  maxtime_SD:a delayr 1                      // set maximum delay
  out_SD:a = deltap3(dly_DT)
  delayw out_FeedBack

  // Send the signal aout_SD to Saturation (Allpass is bypassed) if iPower_AP = 0.

  if Power_AP > 0.5 kgoto Allpasstune

  out_AP:a = out_SD
  kgoto Saturation
Allpasstune:
  // allpass tune
  // Output idly_APTune (to ALLPASS)

  // iPitch_AP from -27 to +147
  Pitch_AP:k = iPitch + Tune_AP + Fine_AP + Ctr_MW * MW_AP
  Freq_AP:k = table:k(Pitch_AP + 192, 11)    // exp table; add 192 for positive index
  dly_APTune:k = (1 / Freq_AP) + (SREC_AP / sr)

  // allpass
  // Input aout_SD (from SINGLE DELAY)
  // Input idly_APTune (from ALLPASS TUNE)
  // Output aout_AP  (to SATURATION)

  // Interp Diffusion ;atime mini=1/sr
  del1_APA:a init 0

  maxtime_APA:a delayr 0.2                   // set maximum delay
  out_AP = del1_APA + Dffs_AP * out_SD       // feed forward
  del1_APA = deltap3(dly_APTune)             // delay
  delayw out_SD - Dffs_AP * out_AP           // feedback
Saturation:
  // saturation
  // Input aout_AP  (from ALLPASS)
  // Output aout_Sat  (to MW FILTER)

  // Event Clip
  SoftHard_Clip:k = (SoftHard == 0 ? 0.00001 : SoftHard)
  SoftHard_Clip = (SoftHard == 1 ? 0.99999 : SoftHard)

  SHS:k = SoftHard_Clip * Sym
  MaxClipper:k = SHS + SoftHard_Clip
  MinClipper:k = SHS - SoftHard_Clip

  outClip:a = limit:a(out_AP, MinClipper, MaxClipper)

  // Positive signal
  Sat_coefPlus:k = 0.5 * (1 + Sym - MaxClipper)
  // Saturator
  in_SatPlus:a = (out_AP - outClip) / Sat_coefPlus
  // Clipper (to limit output to +2, when input is > +4)
  in_SatPlus = limit:a(in_SatPlus, 0, 4)     // Positive clip and remove negative signal
  Sat_outPlus:a = (-0.125 * in_SatPlus * in_SatPlus) + in_SatPlus // Out=-0.125*In*In+In if In>0 ; In = 4 -> Out = 2

  // Negative signal
  Sat_coefMoins:k = 0.5 * (1 - Sym + MinClipper)
  // Saturator
  in_SatMoins:a = (out_AP - outClip) / Sat_coefMoins
  // Clipper (to limit output to -2, when input is <-4)
  in_SatMoins = limit:a(in_SatMoins, -4, 0)  // Negative clip and remove negative signal
  Sat_outMoins:a = (0.125 * in_SatMoins * in_SatMoins) + in_SatMoins // Out=0.125*In*In+In if In<0 ; In = -4 -> Out = -2

  out_Sat:a = (Sat_outPlus * Sat_coefPlus) + (Sat_outMoins * Sat_coefMoins) + outClip

  // mw filter
  // Input aout_Sat  (from SATURATION)
  // Output aout_Pipe (to AMPLI, FEEDBACK, PUSH PULL)

  // HPF1
  // iPitch_MWHP from -48 to +168
  Pitch_MWHP:k = (iPitch - 60) * K_TrackH + (1 - Ctr_MW) * HP0 + Ctr_MW * HP1
  Freq_MWHP:k = table:k(Pitch_MWHP + 192, 11) // exp table; add 192 for positive index
  Phic_MWHP:k = (Freq_MWHP < 6948.89 ? i2Pisr * Freq_MWHP : 0.99005)

  out_HPF1:a = biquad(out_Sat, 1, -1, 0, 1, Phic_MWHP - 1, 0)

  // LPF1
  // iPitch_MWLP from -48 to +168
  Pitch_MWLP:k = (iPitch - 60) * K_TrackL + (1 - Ctr_MW) * LP0 + Ctr_MW * LP1
  Freq_MWLP:k = table:k(Pitch_MWLP + 192, 11) // exp table; add 192 for positive index
  Phic_MWLP:k = (Freq_MWLP < 6948.89 ? i2Pisr * Freq_MWLP : 0.99005)

  out_Pipe:a = biquad(out_HPF1, Phic_MWLP, 0, 0, 1, Phic_MWLP - 1, 0)

  // push pull
  // Input aout_Air (from AIR)
  // Input aout_Pipe  (from MW FILTER)
  // Output aout_PPull (to FEEDBACK)

  out_PPull:a = (out_Pipe * Push + Polarity * Offset) * out_Air

  // feedback
  // Input aout_Pipe  (from MW FILTER)
  // entrÃ©e kdly_DelTune (from DEL TUNE)
  // Output aout_FeedBack (to SINGLE DELAY)

  // Midi to freq conversion (note 69 = 440Hz)
  // Cannot use cpsoct (P/12 + 3) because P can go below -36
  Pitch_FB:k = (iPitch - 60) * K_TrackFB + RT_FB
  Freq_FB:k = table:k(Pitch_FB + 192, 11)    // exp table; add 192 for positive index
  Level_FB:k = 60.0 * (1 - dly_DT * Freq_FB)
  Level_FB = 0.001 * ampdb(Level_FB)

  Pitch_FB_Rel:k = Pitch_FB + Damp_FB
  Freq_FB_Rel:k = table:k(Pitch_FB_Rel + 192, 11) // exp table; add 192 for positive index
  Level_FB_Rel:k = 60.0 * (1 - dly_DT * Freq_FB_Rel)
  Level_FB_Rel = 0.001 * ampdb(Level_FB_Rel)

  if (krel_ENV > 0.5) kgoto Rel_FB
  out_FBack:a = out_Pipe * Level_FB
  kgoto done_FB
Rel_FB:
  out_FBack = out_Pipe * Level_FB_Rel

done_FB:
  out_FeedBack = (out_FBack + out_PPull) * Polarity
  // pipe section end
  xout out_Pipe
endop

opcode REVERB(In_Reverb:a, Time_Rev:k, LR_Rev:k, Size_Rev:k, RT_Rev:k, LP_Rev:k, LD_Rev:k, HD_Rev:k, Frq_Rev:k, Spin_Rev:k, Dizzy_Rev:k, Pos_Rev:k, Mix_Rev:k):(a, a)

  outL_Feed:a init 0
  outR_Feed:a init 0

  // del section
  // Inputs ainL_dry and ainR_dry (global stereo signal)
  // Outputs aoutL_Del et aoutR_Del (to DIFFUSION)

  // direct signal
  inL_dry:a = In_Reverb
  inR_dry:a = In_Reverb

  delL:k = Time_Rev * (1 + LR_Rev)
  delR:k = Time_Rev * (1 - LR_Rev)

  outL_Del:a = vdelay(inL_dry, delL, 500)
  outR_Del:a = vdelay(inR_dry, delR, 500)

  // del section end

  // diffusion section
  // Inputs aoutL_Del and aoutR_Del (from DEL)
  // Outputs ainL_wet and ainR_wet (to OUT)

  // early diff
  // Inputs aoutL_Del and aoutR_Del (from DEL)
  // Outputs ainL_EDiff and ainR_EDiff (to LOPASS)

  // Diffusion with variable Delay ;ktime mini=2/sr
  Dffs:k = 0.5 + (Size_Rev * 0.0041666666)

  time_1L_ED:k = table:k(Size_Rev + 4, 1)    // exp table; in seconds
  time_2L_ED:k = table:k(Size_Rev + 8, 1)    // exp table; in seconds
  time_3L_ED:k = table:k(Size_Rev + 12, 1)   // exp table; in seconds

  time_1R_ED:k = table:k(Size_Rev + 6, 1)    // exp table; in seconds
  time_2R_ED:k = table:k(Size_Rev + 10, 1)   // exp table; in seconds
  time_3R_ED:k = table:k(Size_Rev + 14, 1)   // exp table; in seconds

  // Diffuser delay 1L
  del1L_ED:a init 0
  maxtime1L_ED:a delayr 0.2                  // set maximum delay 200 ms
  EDiff_1L:a = del1L_ED + Dffs * outL_Del    // feed forward
  del1L_ED = deltap(time_1L_ED)              // delay
  delayw outL_Del - Dffs * EDiff_1L          // feedback
  // Diffuser delay 2L
  del2L_ED:a init 0
  maxtime2L_ED:a delayr 0.2                  // set maximum delay 200 ms
  EDiff_2L:a = del2L_ED + Dffs * EDiff_1L    // feed forward
  del2L_ED = deltap(time_2L_ED)              // delay
  delayw EDiff_1L - Dffs * EDiff_2L          // feedback
  // Diffuser delay 3L
  del3L_ED:a init 0
  maxtime3L_ED:a delayr 0.2                  // set maximum delay 200 ms
  inL_EDiff:a = del3L_ED + Dffs * EDiff_2L   // feed forward
  del3L_ED = deltap(time_3L_ED)              // delay
  delayw EDiff_2L - Dffs * inL_EDiff         // feedback

  // Diffuser delay 1R
  del1R_ED:a init 0
  maxtime1R_ED:a delayr 0.2                  // set maximum delay 200 ms
  EDiff_1R:a = del1R_ED + Dffs * outR_Del    // feed forward
  del1R_ED = deltap(time_1R_ED)              // delay
  delayw outR_Del - Dffs * EDiff_1R          // feedback
  // Diffuser delay 2R
  del2R_ED:a init 0
  maxtime2R_ED:a delayr 0.2                  // set maximum delay 200 ms
  EDiff_2R:a = del2R_ED + Dffs * EDiff_1R    // feed forward
  del2R_ED = deltap(time_2R_ED)              // delay
  delayw EDiff_1R - Dffs * EDiff_2R          // feedback
  // Diffuser delay 3R
  del3R_ED:a init 0
  maxtime3R_ED:a delayr 0.2                  // set maximum delay 200 ms
  inR_EDiff:a = del3R_ED + Dffs * EDiff_2R   // feed forward
  del3R_ED = deltap(time_3R_ED)              // delay
  delayw EDiff_2R - Dffs * inR_EDiff         // feedback

  // lopass
  // Inputs ainL_EDiff and ainR_EDiff (from EARLY DIFF)
  // Outputs aoutL_LP and aoutR_LP  (to DAMP L, POWER FADE L, DAMP R, POWER FADE R)

  freq_LP:k = table:k(LP_Rev, 2)             // exp2 table; Pitch to freq convertion in hertz

  outL_LP:a = tone(inL_EDiff, freq_LP)
  outR_LP:a = tone(inR_EDiff, freq_LP)

  // DAMP L et R
  // Inputs aoutL_LP (from LOPASS) and aoutR_Feed (from DIFF R)
  // Inputs aoutR_LP (from LOPASS) and aoutL_Feed (from DIFF L)
  // Outputs aoutL_Damp (to DIFF L) and aoutR_Damp (to DIFF R)

  kvH:k = ampdb(-HD_Rev)
  kvL:k = ampdb(-LD_Rev)

  inL_Damp:a = outL_LP + outR_Feed
  aH:a = pareq(inL_Damp, 2093, kvH, 0.707, 2) // L Damp HiShelfEQ
  outL_Damp:a = pareq(aH, 262, kvL, 0.707, 1) // L Damp LoShelfEQ

  inR_Damp:a = outR_LP + outL_Feed
  aH = pareq(inR_Damp, 2093, kvH, 0.707, 2)  // R Damp HiShelfEQ
  outR_Damp:a = pareq(aH, 262, kvL, 0.707, 1) // R Damp LoShelfEQ

  // 16 phase
  // Outputs kphase1,kphase2,kphase3,kphase4 (to DIFF L)
  // Outputs kphase5,kphase6,kphase7,kphase8 (to DIFF R)

  // LFO +Slow Random gen N1
  seed1:i = 0
  rand1:k = randh:k(Dizzy_Rev, 400, seed1)
  rand1 = tonek(rand1, Frq_Rev * 0.7)
  lfo1:k = poscil:k(Spin_Rev, Frq_Rev, 3, 0.9375) // phase=1-1/16
  phase1:k = lfo1 * 0.001 + rand1 * 0.004
  phase5:k = -phase1
  // LFO +Slow Random gen N2
  seed2:i = 0.2
  rand2:k = randh:k(Dizzy_Rev, 400, seed2)
  rand2 = tonek(rand2, Frq_Rev * 0.7)
  lfo2:k = poscil:k(Spin_Rev, Frq_Rev, 3, 0.875) // phase=1-2/16
  phase2:k = lfo2 * 0.001 + rand2 * 0.004
  phase6:k = -phase2
  // LFO +Slow Random gen N3
  seed3:i = 0.4
  rand3:k = randh:k(Dizzy_Rev, 400, seed3)
  rand3 = tonek(rand3, Frq_Rev * 0.7)
  lfo3:k = poscil:k(Spin_Rev, Frq_Rev, 3, 0.8125) // phase=1-3/16
  phase3:k = lfo3 * 0.001 + rand3 * 0.004
  phase7:k = -phase3
  // LFO +Slow Random gen N4
  seed4:i = 0.6
  rand4:k = randh:k(Dizzy_Rev, 400, seed4)
  rand4 = tonek(rand4, Frq_Rev * 0.7)
  lfo4:k = poscil:k(Spin_Rev, Frq_Rev, 3, 0.75) // phase=1-4/16
  phase4:k = lfo4 * 0.001 + rand4 * 0.004
  phase8:k = -phase4

  // diff l
  // Input aoutL_Damp (from DAMP L)
  // Outputs aoutL_Diff (to POWER FADE L) and aoutL_Feed (to DAMP R)

  // Diffusion with variable Delay ;ktime mini=2/sr
  // iDffs same value as in EARLY DIFF

  time_1L_Diff:k = table:k(Size_Rev + 31, 1) // exp table; in seconds
  time_2L_Diff:k = table:k(Size_Rev + 35, 1) // exp table; in seconds
  time_3L_Diff:k = table:k(Size_Rev + 39, 1) // exp table; in seconds
  time_4L_Diff:k = table:k(Size_Rev + 46, 1) // exp table; in seconds

  time_1L_Diff = time_1L_Diff + phase1
  time_2L_Diff = time_2L_Diff + phase2
  time_3L_Diff = time_3L_Diff + phase3
  time_4L_DiffRT:k = time_4L_Diff + phase4

  time_1L_Diff = portk(time_1L_Diff, 0.1)
  time_2L_Diff = portk(time_2L_Diff, 0.1)
  time_3L_Diff = portk(time_3L_Diff, 0.1)
  time_4L_Diff = portk(time_4L_DiffRT, 0.1)

  // Diffuser delay 1L
  del1L_Diff:a init 0
  maxtime1L_Diff:a delayr 1.0                // set maximum delay 1000 ms
  Diff_1L:a = del1L_Diff + Dffs * outL_Damp  // feed forward
  del1L_Diff = deltap3(time_1L_Diff)         // delay
  delayw outL_Damp - Dffs * Diff_1L          // feedback

  // Diffuser delay 2L
  del2L_Diff:a init 0
  maxtime2L_Diff:a delayr 1.0                // set maximum delay 1000 ms
  Diff_2L:a = del2L_Diff + Dffs * Diff_1L    // feed forward
  del2L_Diff = deltap3(time_2L_Diff)         // delay
  delayw Diff_1L - Dffs * Diff_2L            // feedback

  // Diffuser delay 3L
  del3L_Diff:a init 0
  maxtime3L_Diff:a delayr 1.0                // set maximum delay 1000 ms
  outL_Diff:a = del3L_Diff + Dffs * Diff_2L  // feed forward
  del3L_Diff = deltap3(time_3L_Diff)         // delay
  delayw Diff_2L - Dffs * outL_Diff          // feedback

  // Single delay 4L
  outL_SD:a = vdelay(outL_Diff, a(time_4L_Diff), 1500)

  Feed1:k = table:k(RT_Rev, 1)               // exp table
  Feed2:k = -1.115 / Feed1

  outL_Feed = outL_SD * ampdb(time_4L_DiffRT * Feed2)

  // diff r
  // Input aoutR_Damp (from DAMP R)
  // Outputs aoutR_Diff (to POWER FADE R) and aoutR_Feed (to DAMP L)

  // Diffusion with variable Delay ;ktime mini=2/sr
  // iDffs same value as in EARLY DIFF

  time_1R_Diff:k = table:k(Size_Rev + 31, 1) // exp table; in seconds
  time_2R_Diff:k = table:k(Size_Rev + 35, 1) // exp table; in seconds
  time_3R_Diff:k = table:k(Size_Rev + 39, 1) // exp table; in seconds
  time_4R_Diff:k = table:k(Size_Rev + 46, 1) // exp table; in seconds

  time_1R_Diff = time_1R_Diff + phase5
  time_2R_Diff = time_2R_Diff + phase6
  time_3R_Diff = time_3R_Diff + phase7
  time_4R_DiffRT:k = time_4R_Diff + phase8

  time_1R_Diff = portk(time_1R_Diff, 0.1)
  time_2R_Diff = portk(time_2R_Diff, 0.1)
  time_3R_Diff = portk(time_3R_Diff, 0.1)
  time_4R_Diff = portk(time_4R_DiffRT, 0.1)

  // Diffuser delay 1R
  del1R_Diff:a init 0
  maxtime1R_Diff:a delayr 1.0                // set maximum delay 1000 ms
  Diff_1R:a = del1R_Diff + Dffs * outR_Damp  // feed forward
  del1R_Diff = deltap3(time_1R_Diff)         // delay
  delayw outR_Damp - Dffs * Diff_1R          // feedback

  // Diffuser delay 2R
  del2R_Diff:a init 0
  maxtime2R_Diff:a delayr 1.0                // set maximum delay 1000 ms
  Diff_2R:a = del2R_Diff + Dffs * Diff_1R    // feed forward
  del2R_Diff = deltap3(time_2R_Diff)         // delay
  delayw Diff_1R - Dffs * Diff_2R            // feedback

  // Diffuser delay 3R
  del3R_Diff:a init 0
  maxtime3R_Diff:a delayr 1.0                // set maximum delay 1000 ms
  outR_Diff:a = del3R_Diff + Dffs * Diff_2R  // feed forward
  del3R_Diff = deltap3(time_3R_Diff)         // delay
  delayw Diff_2R - Dffs * outR_Diff          // feedback

  // Single delay 4R
  outR_SD:a = vdelay(outR_Diff, a(time_4R_Diff), 1500)

  // iFeed2 same as in DIFF L
  outR_Feed = outR_SD * ampdb(time_4R_DiffRT * Feed2)

  // POWER FADE L and R
  // Inputs aoutL_LP (from LOPASS) and aoutL_Diff (from DIFF L)
  // Inputs aoutR_LP (from LOPASS) and aoutR_Diff (from DIFF R)
  // Outputs ainL_wet and ainR_wet (to OUT)

  sqrtPos_Rev0:k = sqrt(1 - Pos_Rev)
  sqrtPos_Rev1:k = sqrt(Pos_Rev)

  inL_wet:a = sqrtPos_Rev0 * outL_LP + sqrtPos_Rev1 * outL_Diff
  inR_wet:a = sqrtPos_Rev0 * outR_LP + sqrtPos_Rev1 * outR_Diff

  // diffusion section end

  // out section
  // Inputs ainL_dry and ainR_dry (global inputs of stereo signal)
  // Inputs ainL_wet and ainR_wet (from DIFFUSION)
  // Outputs audio aoutL and aoutR

  sqrtMix_Rev0:k = sqrt(1 - Mix_Rev)
  sqrtMix_Rev1:k = sqrt(Mix_Rev)

  outL:a = sqrtMix_Rev0 * inL_dry + sqrtMix_Rev1 * inL_wet
  outR:a = sqrtMix_Rev0 * inR_dry + sqrtMix_Rev1 * inR_wet

  // out section end

  xout outL, outR
endop

instr 1                                      // Pipe (physical waveguide)
  // ctrl reading
  // env
  Att_ENV:i = -20                            // Air envelope: Attack, -20 to 100
  Dec_ENV:i = 20.8                           // Air envelope: Decay, -20 to 100
  Sus_ENV:i = 0                              // Air envelope: Sustain, 0 to 1
  Rel_ENV:i = 10                             // Air envelope: Release, -20 to 100
  Vel_ENV:i = 0                              // Air envelope: Velocity, 0 to 1
  Scaling_ENV:i = -0.25                      // Air envelope: Key scaling, -1 to 1
  // GEN
  DC_Noise_GEN:k init 1                      // Air: Noise, 0 to 1
  Cut_GEN:k init 78                          // Air: Cutoff, 0 to 120
  Res_GEN:k init 0.34                        // Air: Resonance, 0 to 1
  K_Track_GEN:k init 0.32                    // Air: Cutoff, key tracking, 0 to 2
  V_Track_GEN:k init 0.4                     // Air: Cutoff, velocity, 0 to 1
  k1_Pole_GEN:k init 0                       // Air: One-pole filter, 0 to 1: off | on
  // Pipe
  Ctr_MW:k init 0                            // Pipe: Mod wheel, 0 to 1
  iPolarity:i = 0                            // Pipe: Turn the polarity, 0 to 1: off | on
  // Pipe DELTUNE
  Tune_DT:k init -12                         // Delay tune: Tune, -60 to 60
  Fine_DT:k init 0.2                         // Delay tune: Fine tune, -1 to 1
  SREC_DT:k init -0.45                       // Delay tune: Samples, -5 to 1
  MW_DT:k init 0.24                          // Delay tune: Mod wheel to delay, -2 to 2
  // Pipe FEEDBACK
  RT_FB:k init -90                           // Feedback: Time, -90 to 30
  K_TrackFB:k init 1.64                      // Feedback: Key tracking, 0 to 2
  Damp_FB:k init 79.2                        // Feedback: Damping at release, 0 to 120
  // Pipe ALLPASS TUNE
  Tune_AP:k init -12                         // Allpass tune: Tune, -60 to 60
  Fine_AP:k init 0.2                         // Allpass tune: Fine tune, -1 to 1
  SREC_AP:k init -0.45                       // Allpass tune: Samples, -5 to 1
  MW_AP:k init 0                             // Allpass tune: Mod wheel to allpass, -2 to 2
  // Pipe ALLPASS
  Dffs_AP:k init 0                           // Allpass: Diffusion, -1 to 1
  Power_AP:k init 0                          // Allpass: On, 0 to 1: off | on
  // Pipe PUSH PULL
  Offset:k init 1                            // Push pull: Offset, -1 to 1
  Push:k init 0.36                           // Push pull: Amount, 0 to 2
  // Pipe SATURATION
  SoftHard:k init 1                          // Saturation: Soft to hard, 0 to 1
  Sym:k init 0.19                            // Saturation: Symmetry, 0 to 1
  // Pipe MW FILTER
  HP0:k init 0                               // Filter: Highpass at rest, 0 to 120
  HP1:k init 0                               // Filter: Highpass with mod wheel, 0 to 120
  K_TrackH:k init 1                          // Filter: Highpass, key tracking, 0 to 2
  LP0:k init 79.2                            // Filter: Lowpass at rest, 0 to 120
  LP1:k init 60                              // Filter: Lowpass with mod wheel, 0 to 120
  K_TrackL:k init 1                          // Filter: Lowpass, key tracking, 0 to 2

  Main_Vol:k init 5                          // Volume, 0 to 5

  kPolarity:k = 1 - 2 * iPolarity

  iPitch:i = p4                              // iPitch, midi note from 36 to 84 with midi keyboard

  out_Pipe:a = PIPE(iPitch, Att_ENV, Dec_ENV, Sus_ENV, Rel_ENV, Vel_ENV, Scaling_ENV, DC_Noise_GEN, Cut_GEN, Res_GEN, K_Track_GEN, V_Track_GEN, k1_Pole_GEN, Ctr_MW, kPolarity, Tune_DT, Fine_DT, SREC_DT, MW_DT, RT_FB, K_TrackFB, Damp_FB, Tune_AP, Fine_AP, SREC_AP, MW_AP, Dffs_AP, Power_AP, Offset, Push, SoftHard, Sym, HP0, HP1, K_TrackH, LP0, LP1, K_TrackL)

  gIn_Reverb = gIn_Reverb + out_Pipe * Main_Vol
endin

instr 99                                     // Reverb unit

  // Running LED, just for fun
  ktempo:k = lfo:k(1, 0.5, 2)
  chnset ktempo, "tempo"

  Time_Rev:k init 24                         // Reverb: Predelay, 0 to 240
  LR_Rev:k init -0.58                        // Reverb: Left and right, -1 to 1
  Size_Rev:k init 16.8                       // Reverb: Size, 0 to 60
  RT_Rev:k init 45.6                         // Reverb: Time, 0 to 120
  LP_Rev:k init 144                          // Reverb: Lowpass, 24 to 144
  LD_Rev:k init 0                            // Reverb: Low damping, 0 to 30
  HD_Rev:k init 1.8                          // Reverb: High damping, 0 to 30
  Frq_Rev:k init 0.42                        // Reverb: Rate, 0 to 2
  Spin_Rev:k init 0.3                        // Reverb: Spin, 0 to 2
  Dizzy_Rev:k init 0.5                       // Reverb: Dizzy, 0 to 2
  Pos_Rev:k init 0.51                        // Reverb: Position, 0 to 1
  Mix_Rev:k init 0.34                        // Reverb: Mix, 0 to 1

  denorm gIn_Reverb

  outL:a, outR:a REVERB gIn_Reverb, Time_Rev, LR_Rev, Size_Rev, RT_Rev, LP_Rev, LD_Rev, HD_Rev, Frq_Rev, Spin_Rev, Dizzy_Rev, Pos_Rev, Mix_Rev

  // vu-meters
  Left:k = rms(outL)
  Right:k = rms(outR)
  chnset Left, "vu_Left"
  chnset Right, "vu_Right"

  outs outL * 1.43, outR * 1.43

  gIn_Reverb = 0
endin
</CsInstruments>
<CsScore>
// Table  exp= (1/1000) * pow(10; (indx-44)/20) for ADSR (in sec)
// Table  exp= 440 * pow(2; (indx-192-69)/12) Pitch to Frequency table for P=-192 Ã  +198
f 11 0 512 -25 0 0.00012475 12 0.00024951 24 0.00049901 36 0.00099802 48 0.00199604 60 0.00399209 72
    0.00798418 84 0.01596836 96 0.03193671 108 0.06387343 120 0.12774686 132 0.25549372 144
    0.51098743 156 1.02197486 168 2.04394973 180 4.08789946 192 8.17579892 204 16.3515978 216
    32.7031957 228 65.4063913 240 130.812783 252 261.625565 264 523.251131 276 1046.50226 288
    2093.00452 300 4186.00904 312 8372.01809 324 16744.0362 336 33488.0724 348 66976.1447 360
    133952.289 372 267904.579 384 535809.158 396 1071618.32 512 100

// Reverb

i 99 0 14
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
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
