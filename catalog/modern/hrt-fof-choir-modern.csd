<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-fof-choir-modern.csd: A Choir of Six FOFs
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab101@global:i = ftgen(101, 0, 4096, 10, 1)  // SINE WAVE
Tab102@global:i = ftgen(102, 0, 1024, 19, 0.5, 0.5, 270, 0.5)  // EXPONENTIAL CURVE USED TO DEFINE THE ENVELOPE SHAPE OF FOF PULSES
Tab103@global:i = ftgen(103, 0, 16, -2, 0, 15, 30, 45, 60)  // INDEXING USED BY VOICE SELECTER BUTTON
Tab1@global:i = ftgen(1, 0, 32768, -7, 600, 10922, 400, 10922, 250, 10924, 350)  // FREQ
Tab2@global:i = ftgen(2, 0, 32768, -7, 1040, 10922, 1620, 10922, 1750, 10924, 600)  // FREQ
Tab3@global:i = ftgen(3, 0, 32768, -7, 2250, 10922, 2400, 10922, 2600, 10924, 2400)  // FREQ
Tab4@global:i = ftgen(4, 0, 32768, -7, 2450, 10922, 2800, 10922, 3050, 10924, 2675)  // FREQ
Tab5@global:i = ftgen(5, 0, 32768, -7, 2750, 10922, 3100, 10922, 3340, 10924, 2950)  // FREQ
Tab6@global:i = ftgen(6, 0, 32768, -7, 0, 10922, 0, 10922, 0, 10924, 0)  // dB
Tab7@global:i = ftgen(7, 0, 32768, -7, -7, 10922, -12, 10922, -30, 10924, -20)  // dB
Tab8@global:i = ftgen(8, 0, 32768, -7, -9, 10922, -9, 10922, -16, 10924, -32)  // dB
Tab9@global:i = ftgen(9, 0, 32768, -7, -9, 10922, -12, 10922, -22, 10924, -28)  // dB
Tab10@global:i = ftgen(10, 0, 32768, -7, -20, 10922, -18, 10922, -28, 10924, -36)  // dB
Tab11@global:i = ftgen(11, 0, 32768, -7, 60, 10922, 40, 10922, 60, 10924, 40)  // BAND WIDTH
Tab12@global:i = ftgen(12, 0, 32768, -7, 70, 10922, 80, 10922, 90, 10924, 80)  // BAND WIDTH
Tab13@global:i = ftgen(13, 0, 32768, -7, 110, 10922, 100, 10922, 100, 10924, 100)  // BAND WIDTH
Tab14@global:i = ftgen(14, 0, 32768, -7, 120, 10922, 120, 10922, 120, 10924, 120)  // BAND WIDTH
Tab15@global:i = ftgen(15, 0, 32768, -7, 130, 10922, 120, 10922, 120, 10924, 120)  // BAND WIDTH
Tab16@global:i = ftgen(16, 0, 32768, -7, 650, 8192, 400, 8192, 290, 8192, 400, 8192, 350)  // FREQ
Tab17@global:i = ftgen(17, 0, 32768, -7, 1080, 8192, 1700, 8192, 1870, 8192, 800, 8192, 600)  // FREQ
Tab18@global:i = ftgen(18, 0, 32768, -7, 2650, 8192, 2600, 8192, 2800, 8192, 2600, 8192, 2700)  // FREQ
Tab19@global:i = ftgen(19, 0, 32768, -7, 2900, 8192, 3200, 8192, 3250, 8192, 2800, 8192, 2900)  // FREQ
Tab20@global:i = ftgen(20, 0, 32768, -7, 3250, 8192, 3580, 8192, 3540, 8192, 3000, 8192, 3300)  // FREQ
Tab21@global:i = ftgen(21, 0, 32768, -7, 0, 8192, 0, 8192, 0, 8192, 0, 8192, 0)  // dB
Tab22@global:i = ftgen(22, 0, 32768, -7, -6, 8192, -14, 8192, -15, 8192, -10, 8192, -20)  // dB
Tab23@global:i = ftgen(23, 0, 32768, -7, -7, 8192, -12, 8192, -18, 8192, -12, 8192, -17)  // dB
Tab24@global:i = ftgen(24, 0, 32768, -7, -8, 8192, -14, 8192, -20, 8192, -12, 8192, -14)  // dB
Tab25@global:i = ftgen(25, 0, 32768, -7, -22, 8192, -20, 8192, -30, 8192, -26, 8192, -26)  // dB
Tab26@global:i = ftgen(26, 0, 32768, -7, 80, 8192, 70, 8192, 40, 8192, 40, 8192, 40)  // BAND WIDTH
Tab27@global:i = ftgen(27, 0, 32768, -7, 90, 8192, 80, 8192, 90, 8192, 80, 8192, 60)  // BAND WIDTH
Tab28@global:i = ftgen(28, 0, 32768, -7, 120, 8192, 100, 8192, 100, 8192, 100, 8192, 100)  // BAND WIDTH
Tab29@global:i = ftgen(29, 0, 32768, -7, 130, 8192, 120, 8192, 120, 8192, 120, 8192, 120)  // BAND WIDTH
Tab30@global:i = ftgen(30, 0, 32768, -7, 140, 8192, 120, 8192, 120, 8192, 120, 8192, 120)  // BAND WIDTH
Tab31@global:i = ftgen(31, 0, 32768, -7, 660, 8192, 440, 8192, 270, 8192, 430, 8192, 370)  // FREQ
Tab32@global:i = ftgen(32, 0, 32768, -7, 1120, 8192, 1800, 8192, 1850, 8192, 820, 8192, 630)  // FREQ
Tab33@global:i = ftgen(33, 0, 32768, -7, 2750, 8192, 2700, 8192, 2900, 8192, 2700, 8192, 2750)  // FREQ
Tab34@global:i = ftgen(34, 0, 32768, -7, 3000, 8192, 3000, 8192, 3350, 8192, 3000, 8192, 3000)  // FREQ
Tab35@global:i = ftgen(35, 0, 32768, -7, 3350, 8192, 3300, 8192, 3590, 8192, 3300, 8192, 3400)  // FREQ
Tab36@global:i = ftgen(36, 0, 32768, -7, 0, 8192, 0, 8192, 0, 8192, 0, 8192, 0)  // dB
Tab37@global:i = ftgen(37, 0, 32768, -7, -6, 8192, -14, 8192, -24, 8192, -10, 8192, -20)  // dB
Tab38@global:i = ftgen(38, 0, 32768, -7, -23, 8192, -18, 8192, -24, 8192, -26, 8192, -23)  // dB
Tab39@global:i = ftgen(39, 0, 32768, -7, -24, 8192, -20, 8192, -36, 8192, -22, 8192, -30)  // dB
Tab40@global:i = ftgen(40, 0, 32768, -7, -38, 8192, -20, 8192, -36, 8192, -34, 8192, -30)  // dB
Tab41@global:i = ftgen(41, 0, 32768, -7, 80, 8192, 70, 8192, 40, 8192, 40, 8192, 40)  // BAND WIDTH
Tab42@global:i = ftgen(42, 0, 32768, -7, 90, 8192, 80, 8192, 90, 8192, 80, 8192, 60)  // BAND WIDTH
Tab43@global:i = ftgen(43, 0, 32768, -7, 120, 8192, 100, 8192, 100, 8192, 100, 8192, 100)  // BAND WIDTH
Tab44@global:i = ftgen(44, 0, 32768, -7, 130, 8192, 120, 8192, 120, 8192, 120, 8192, 120)  // BAND WIDTH
Tab45@global:i = ftgen(45, 0, 32768, -7, 140, 8192, 120, 8192, 120, 8192, 120, 8192, 120)  // BAND WIDTH
Tab46@global:i = ftgen(46, 0, 32768, -7, 800, 8192, 400, 8192, 350, 8192, 450, 8192, 325)  // FREQ
Tab47@global:i = ftgen(47, 0, 32768, -7, 1150, 8192, 1600, 8192, 1700, 8192, 800, 8192, 700)  // FREQ
Tab48@global:i = ftgen(48, 0, 32768, -7, 2800, 8192, 2700, 8192, 2700, 8192, 2830, 8192, 2530)  // FREQ
Tab49@global:i = ftgen(49, 0, 32768, -7, 3500, 8192, 3300, 8192, 3700, 8192, 3500, 8192, 2500)  // FREQ
Tab50@global:i = ftgen(50, 0, 32768, -7, 4950, 8192, 4950, 8192, 4950, 8192, 4950, 8192, 4950)  // FREQ
Tab51@global:i = ftgen(51, 0, 32768, -7, 0, 8192, 0, 8192, 0, 8192, 0, 8192, 0)  // dB
Tab52@global:i = ftgen(52, 0, 32768, -7, -4, 8192, -24, 8192, -20, 8192, -9, 8192, -12)  // dB
Tab53@global:i = ftgen(53, 0, 32768, -7, -20, 8192, -30, 8192, -30, 8192, -16, 8192, -30)  // dB
Tab54@global:i = ftgen(54, 0, 32768, -7, -36, 8192, -35, 8192, -36, 8192, -28, 8192, -40)  // dB
Tab55@global:i = ftgen(55, 0, 32768, -7, -60, 8192, -60, 8192, -60, 8192, -55, 8192, -64)  // dB
Tab56@global:i = ftgen(56, 0, 32768, -7, 50, 8192, 60, 8192, 50, 8192, 70, 8192, 50)  // BAND WIDTH
Tab57@global:i = ftgen(57, 0, 32768, -7, 60, 8192, 80, 8192, 100, 8192, 80, 8192, 60)  // BAND WIDTH
Tab58@global:i = ftgen(58, 0, 32768, -7, 170, 8192, 120, 8192, 120, 8192, 100, 8192, 170)  // BAND WIDTH
Tab59@global:i = ftgen(59, 0, 32768, -7, 180, 8192, 150, 8192, 150, 8192, 130, 8192, 180)  // BAND WIDTH
Tab60@global:i = ftgen(60, 0, 32768, -7, 200, 8192, 200, 8192, 200, 8192, 135, 8192, 200)  // BAND WIDTH
Tab61@global:i = ftgen(61, 0, 32768, -7, 800, 8192, 350, 8192, 270, 8192, 450, 8192, 325)  // FREQ
Tab62@global:i = ftgen(62, 0, 32768, -7, 1150, 8192, 2000, 8192, 2140, 8192, 800, 8192, 700)  // FREQ
Tab63@global:i = ftgen(63, 0, 32768, -7, 2900, 8192, 2800, 8192, 2950, 8192, 2830, 8192, 2700)  // FREQ
Tab64@global:i = ftgen(64, 0, 32768, -7, 3900, 8192, 3600, 8192, 3900, 8192, 3800, 8192, 3800)  // FREQ
Tab65@global:i = ftgen(65, 0, 32768, -7, 4950, 8192, 4950, 8192, 4950, 8192, 4950, 8192, 4950)  // FREQ
Tab66@global:i = ftgen(66, 0, 32768, -7, 0, 8192, 0, 8192, 0, 8192, 0, 8192, 0)  // dB
Tab67@global:i = ftgen(67, 0, 32768, -7, -6, 8192, -20, 8192, -12, 8192, -11, 8192, -16)  // dB
Tab68@global:i = ftgen(68, 0, 32768, -7, -32, 8192, -15, 8192, -26, 8192, -22, 8192, -35)  // dB
Tab69@global:i = ftgen(69, 0, 32768, -7, -20, 8192, -40, 8192, -26, 8192, -22, 8192, -40)  // dB
Tab70@global:i = ftgen(70, 0, 32768, -7, -50, 8192, -56, 8192, -44, 8192, -50, 8192, -60)  // dB
Tab71@global:i = ftgen(71, 0, 32768, -7, 80, 8192, 60, 8192, 60, 8192, 70, 8192, 50)  // BAND WIDTH
Tab72@global:i = ftgen(72, 0, 32768, -7, 90, 8192, 90, 8192, 90, 8192, 80, 8192, 60)  // BAND WIDTH
Tab73@global:i = ftgen(73, 0, 32768, -7, 120, 8192, 100, 8192, 100, 8192, 100, 8192, 170)  // BAND WIDTH
Tab74@global:i = ftgen(74, 0, 32768, -7, 130, 8192, 150, 8192, 120, 8192, 130, 8192, 180)  // BAND WIDTH
Tab75@global:i = ftgen(75, 0, 32768, -7, 140, 8192, 200, 8192, 120, 8192, 135, 8192, 200)  // BAND WIDTH

gsend@global:a init 0             // global variable used to pass audio between instruments

gExp10_2000@global:i = ftgen(200, 0, 129, -25, 0, 10.0, 128, 2000.0) // table for exp slider
gExp1_3000@global:i = ftgen(201, 0, 129, -25, 0, 1.0, 128, 3000.0) // table for exp slider
gExp20_20000@global:i = ftgen(202, 0, 129, -25, 0, 20.0, 128, 20000.0) // table for exp slider
gExp100_8000@global:i = ftgen(203, 0, 129, -25, 0, 100.0, 128, 8000.0) // table for exp slider

instr 10                          // gui
  trig:k = metro(10)
  if (trig == 1) then
  gOctave@global:k init 7         // Fundamental and vowel input mode: Octave, 4 to 12
  gSemiStep@global:k init 0       // Fundamental and vowel input mode: Semitones, 0 to 12
  gIPmode@global:k init 0         // Fundamental and vowel input mode: Mode, 0 to 2: Sliders or MIDI | XY Panel | Counters
  gvoice@global:k init 0          // Voice, 0 to 4: Bass | Tenor | Counter-Tenor | Alto | Soprano
  gLFOmode@global:k init 0        // Vowel LFO: Mode, 0 to 5: Sine | Triangle | Bipolar Square | Unipolar Square | Sawtooth Up | Sawtooth Down

  gndx@global:k init 0            // A, 0 to 1
  fund:k init 0.576               // Fundamental, 0 to 1
  gfund@global:k = tablei:k(fund, gExp1_3000, 1)

  goct@global:k init 0            // Octaviation factor, 0 to 8
  goutamp@global:k init 0.3       // Amplitude, 0 to 1
  gporttime1@global:k init 0.036  // Portamento on fundamental, 0 to 1
  gporttime2@global:k init 0.052  // Portamento on formant, 0 to 1
  gVlRndType@global:k init 0      // Vowel randomization: Random type, 0 to 1
  gFundRndType@global:k init 0.00454545 // Fundamental randomization: Interpolation, 0 to 1

  gmoddep@global:k init 0.22      // Fundamental and amplitude LFO: Modulation depth, 0 to 1
  gmodfrq@global:k init 5.3       // Fundamental and amplitude LFO: Modulation frequency, 0 to 10
  gvibdep@global:k init 0.03      // Fundamental and amplitude LFO: Vibrato depth, 0 to 0.1
  gtrmdep@global:k init 0.15      // Fundamental and amplitude LFO: Tremolo depth, 0 to 1
  gmoddly@global:k init 0.51      // Fundamental and amplitude LFO: Modulation delay, 0 to 3
  gmodris@global:k init 0.51      // Fundamental and amplitude LFO: Modulation rise, 0 to 3
  gamprand@global:k init 0        // LFO variability: Amplitude offset, 0 to 1
  gamprandF@global:k init 1       // LFO variability: Amplitude offset frequency, 0 to 10
  gfrqrand@global:k init 0.5      // LFO variability: Frequency offset, 0 to 5
  gfrqrandF@global:k init 10      // LFO variability: Frequency offset frequency, 0 to 10
  gFundRndA@global:k init 0.02    // Fundamental randomization: Random amplitude, 0 to 2
  gFundRndF@global:k init 0       // Fundamental randomization: Random frequency, 1e-05 to 30
  gris@global:k init 0.004        // Grain envelope: Rise, 0.001 to 0.05
  gdur@global:k init 0.017        // Grain envelope: Duration, 0.017 to 1
  gdec@global:k init 0.00541      // Grain envelope: Decay, 0.001 to 0.05
  grndfund@global:k init 0        // Random fundamental, 0 to 0.1
  gVlLFOAmp@global:k init 0       // Vowel LFO: Depth, 0 to 1
  gVlLFOFrq@global:k init 1       // Vowel LFO: Rate, 0 to 20
  gVlRndAmp@global:k init 0       // Vowel randomization: Random amount, 0 to 1
  gVlRndFrq@global:k init 1       // Vowel randomization: Random frequency, 0 to 50
  HPF:k init 0                    // EQ: Highpass, 0 to 1
  gHPF@global:k = tablei:k(HPF, gExp20_20000, 1)

  kcf:k init 0.23                 // EQ: Cutoff, 0 to 1
  gkcf@global:k = tablei:k(kcf, gExp100_8000, 1)

  ggain@global:k init 1.5         // EQ: Gain, 0 to 15
  gkq@global:k init 2.101         // EQ: Resonance, 0.707 to 10
  LPF:k init 0.98                 // EQ: Lowpass, 0 to 1
  gLPF@global:k = tablei:k(LPF, gExp20_20000, 1)

  gEQlev@global:k init 0.96       // EQ: Level, 0 to 3
  gChoRate@global:k init 0.181    // Chorus: Rate, 0.001 to 2
  gChoDep@global:k init 0.48      // Chorus: Depth, 0 to 1
  grvbmix@global:k init 0.49      // Reverb: Mix, 0 to 1
  grvbtim@global:k init 0.49      // Reverb: Size, 0 to 1
  ghfdiff@global:k init 0.11      // Reverb: High frequency diffusion, 0 to 1
  gDlyMix@global:k init 0.48      // Delay: Mix, 0 to 1
  gDlyTim@global:k init 0.94053   // Delay: Time, 0.001 to 2
  gDlyFB@global:k init 0.2565     // Delay: Feedback, 0 to 0.95
  gDlyModDep@global:k init 0.02   // Delay: Modulation depth, 0 to 1
  gDlyModFrq@global:k init 0.1    // Delay: Modulation frequency, 0 to 10

  fund2:k init 0.88214286         // X fundamental, 0 to 1
  gfund2@global:k = tablei:k(fund2, gExp10_2000, 1)

  gndx2@global:k init 0.882       // Y vowel, 0 to 1
  endif
endin

instr 1                           // FOF instrument
  if p4 != 0 then                 // MIDI
  oct:i = p4                      // read oct value from MIDI input
  // pitch bend
  SemitoneBendRange:i = 12        // pitch bend range in semitones
  imin:i = 0                      // equilibrium position
  imax:i = SemitoneBendRange * 0.0833333 // MAX PITCH DISPLACEMENT (IN oct FORMAT)
  bend:k = pchbend:k(imin, imax)  // PITCH BEND VARIABLE (IN oct FORMAT)
  fund:k = cpsoct(oct + bend)     // set fundemental
  else                            // gui
  fund = gfund                    // set fundemental
  endif

  // reinitilization check
  kSwitch:k = changed(gvoice, gLFOmode) // IF VARIABLES THAT NEED RE-INITIALIZATION ARE CHANGED kSwitch WILL BE A MOMENTARY '1', OTHERWISE IT IS ZERO
  if kSwitch=1 then               // IF kSwitch=1 THEN
  reinit UPDATE                   // begin a reinitialization pass from label 'update'
  endif                           // end of conditional branching
UPDATE:                           // a label

  // amplitude envelope
  env:a = linsegr:a(0.0001, 0.1, 1.5, 0.3, 1, 0.1, 0.0001)

  // portamento function
  porttime:k = linseg:k(0, 0.001, 1, 1, 1) // portamento function
  porttime1:k = porttime * gporttime1 // portamento function
  porttime2:k = porttime * gporttime2 // portamento function

  olaps:i = 14850                 // maximum number of overlaps (overestimate)
  fna:i = 101                     // waveform for grain contents
  fnb:i = 102                     // exponential shape used for grain enveloping
  totdur:i = 3600                 // note will last for 1 hour (overestimate)

  // fundemental/formant input format
  ivoice:i = table:i(i(gvoice), 103)
  if gIPmode != 0 kgoto SKIP1
  ndx:k = gndx
SKIP1:
  if gIPmode != 1 kgoto SKIP2
  ndx = gndx2
  fund = gfund2
SKIP2:
  if gIPmode != 2 kgoto SKIP3
  ndx = gndx
  fund = cpspch(gOctave + (gSemiStep * 0.01))
SKIP3:

  // fundemental_random_offset
  randfundrange:i = i(grndfund)
  fundrand:i = random:i(randfundrange, -randfundrange)
  FundRndi:k = randomi:k(gFundRndA, -gFundRndA, gFundRndF)
  FundRndh:k = randomh:k(gFundRndA, -gFundRndA, gFundRndF)
  FundRnd:k = ntrpol:k(FundRndi, FundRndh, gFundRndType)
  fund = fund * (1 + fundrand) * (1 + FundRnd)

  // vowel_modulation
  vowelLFO:k = lfo:k(gVlLFOAmp, gVlLFOFrq, i(gLFOmode))
  vowelRndi:k = randomi:k(-gVlRndAmp, gVlRndAmp, gVlRndFrq)
  vowelRndh:k = randomh:k(-gVlRndAmp, gVlRndAmp, gVlRndFrq)
  vowelRnd:k = ntrpol:k(vowelRndi, vowelRndh, gVlRndType)
  ndx = ndx + vowelLFO + vowelRnd
  ndx = mirror:k(ndx, 0, 1)

  // fof_amplitude_bandwidth_&_formant_derivation
  k1form:k = table:k(ndx, 1 + ivoice, 1)
  k1amp:k = table:k(ndx, 6 + ivoice, 1)
  k1amp = ampdb(k1amp)
  k1band:k = table:k(ndx, 11 + ivoice, 1)

  k2form:k = table:k(ndx, 2 + ivoice, 1)
  k2amp:k = table:k(ndx, 7 + ivoice, 1)
  k2amp = ampdb(k2amp)
  k2band:k = table:k(ndx, 12 + ivoice, 1)

  k3form:k = table:k(ndx, 3 + ivoice, 1)
  k3amp:k = table:k(ndx, 8 + ivoice, 1)
  k3amp = ampdb(k3amp)
  k3band:k = table:k(ndx, 13 + ivoice, 1)

  k4form:k = table:k(ndx, 4 + ivoice, 1)
  k4amp:k = table:k(ndx, 9 + ivoice, 1)
  k4amp = ampdb(k4amp)
  k4band:k = table:k(ndx, 14 + ivoice, 1)

  k5form:k = table:k(ndx, 5 + ivoice, 1)
  k5amp:k = table:k(ndx, 10 + ivoice, 1)
  k5amp = ampdb(k5amp)
  k5band:k = table:k(ndx, 15 + ivoice, 1)

  rireturn                        // return to performance time passes

  // portamento parameter smoothing applied to formant, bandwidth and fundemental parameters
  k1form = portk(k1form, porttime2)
  k2form = portk(k2form, porttime2)
  k3form = portk(k3form, porttime2)
  k4form = portk(k4form, porttime2)
  k5form = portk(k5form, porttime2)
  k1band = portk(k1band, porttime2)
  k2band = portk(k2band, porttime2)
  k3band = portk(k3band, porttime2)
  k4band = portk(k4band, porttime2)
  k5band = portk(k5band, porttime2)
  fund = portk(fund, porttime1)

  // modulation
  amprnd:k = randomi:k(0, gamprand, gamprandF)
  moddep:k = gmoddep + amprnd
  moddep = limit:k(moddep, 0, 1)
  frqrnd:k = randomi:k(0, gfrqrand, gfrqrandF)
  modfrq:k = gmodfrq + frqrnd
  moddep = limit:k(moddep, 0, 10)
  modenv:k = linseg:k(0, i(gmoddly) + 0.00001, 0, i(gmodris), 1, 1, 1)
  vib:k = oscili:k(gvibdep * modenv * gmoddep, modfrq, 101)
  vib = vib + 1
  fund = fund * vib
  trm:k = oscil:k(gtrmdep * 0.5 * modenv * moddep, gmodfrq, 101)
  trm = trm + 0.5

  // FOF
  a1:a = fof(k1amp, fund, k1form, goct, k1band, gris, gdur, gdec, olaps, fna, fnb, totdur)
  a2:a = fof(k2amp, fund, k2form, goct, k2band, gris, gdur, gdec, olaps, fna, fnb, totdur)
  a3:a = fof(k3amp, fund, k3form, goct, k3band, gris, gdur, gdec, olaps, fna, fnb, totdur)
  a4:a = fof(k4amp, fund, k4form, goct, k4band, gris, gdur, gdec, olaps, fna, fnb, totdur)
  a5:a = fof(k5amp, fund, k5form, goct, k5band, gris, gdur, gdec, olaps, fna, fnb, totdur)

  // out
  avoice:a = (a1 + a2 + a3 + a4 + a5) * trm * goutamp * env
  gsend = gsend + avoice
endin

instr 2                           // init

endin

instr 3                           // EQ
  aEQ:a = pareq(gsend, gkcf, ampdb(ggain), gkq) // apply parametric EQ
  aEQ = buthp(aEQ, gHPF)          // apply high pass filter
  aEQ = butlp(aEQ, gLPF)          // apply low pass filter
  gsend = aEQ * gEQlev            // CREATE NEW gasend AUDIO VARIABLE
endin

instr 4                           // dry signal output
  SigL:a = gsend * (1 - grvbmix)  // left channel audio
  SigR:a = gsend * (1 - grvbmix)  // right channel audio
  outs SigL, SigR                 // send audio to outputs
endin

instr 5                           // chorus
  tim1:a = jspline:a(0.005 * gChoDep, 4 * gChoRate, 4.1 * gChoRate) // random spline curve for delay time to be used by chorus
  tim2:a = jspline:a(0.005 * gChoDep, 4.1 * gChoRate, 4.2 * gChoRate) // random spline curve for delay time to be used by chorus
  tim3:a = jspline:a(0.005 * gChoDep, 4.2 * gChoRate, 4.3 * gChoRate) // random spline curve for delay time to be used by chorus
  // delay line
  ignore:a delayr 0.01
  tap1:a = deltap3(abs(tim1) + 0.001)
  tap2:a = deltap3(abs(tim2) + 0.001)
  tap3:a = deltap3(abs(tim3) + 0.001)
  delayw gsend
  SigL:a = tap1 + (tap2 * 0.7)    // left channel audio
  SigR:a = tap3 + (tap2 * 0.7)    // right channel audio
  outs SigL, SigR                 // send audio to outputs
endin

instr 100                         // reverb
  denorm gsend                    // denormalize audio signal
  rvbL:a, rvbR:a freeverb gsend, gsend, grvbtim, ghfdiff, sr
  SigL:a = rvbL * grvbmix         // left channel audio
  SigR:a = rvbR * grvbmix         // right channel audio
  outs SigL, SigR                 // send audio to outputs
endin

instr 102                         // ping pong delay
  iporttime:i = 0.2
  kporttime:k = linseg:k(0, 0.001, iporttime, 1, iporttime)

  kDlyTim:k = portk(gDlyTim, kporttime)
  DlyMod:k = lfo:k(gDlyModDep, gDlyModFrq, 0)
  kDlyTim = kDlyTim + DlyMod
  kDlyTim = limit:k(kDlyTim, 0.001, 2)
  aDlyTim:a = interp(kDlyTim)

  maxdelay:i = 2                  // maximum delay time

  // left channel offsetting delay (no feedback!)
  Buffer:a delayr maxdelay * 0.5
  LeftOffset:a = deltap3(aDlyTim * 0.5)
  delayw gsend * gDlyMix

  // left channel delay with feedback
  FBsigL:a init 0
  Buffer delayr maxdelay
  DlySigL:a = deltap3(aDlyTim)
  delayw LeftOffset + FBsigL
  FBsigL = DlySigL * gDlyFB

  // right channel delay with feedback
  FBsigR:a init 0
  Buffer delayr maxdelay
  DlySigR:a = deltap3(aDlyTim)
  delayw (gsend * gDlyMix) + FBsigR
  FBsigR = DlySigR * gDlyFB
  SigL:a = DlySigL + LeftOffset   // left channel audio
  SigR:a = DlySigR                // right channel audio
  outs SigL, SigR                 // send audio to outputs
endin

instr 300                         // clear global varibles
  gsend = 0
endin
</CsInstruments>
<CsScore>
// Function tables storing data for various voice formants
// BASS
// TENOR
// COUNTER TENOR
// ALTO
// SOPRANO

// INSTR | START | DURATION
i 10 0 36  // GUI

i 2   0.1 0  // INIT
i 4   0   36  // DRY OUTPUT
i 300 0   36  // RESETTING OF GLOBAL AUDIO VARIABLES
i 1   0   12
i 3   0   12
i 5   0   12
i 100 0   12
i 102 0   12
</CsScore>
</CsoundSynthesizer>
