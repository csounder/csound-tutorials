<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-spectral-delay-modern.csd: A Delay for Every Band
// Iain McCurdy. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Modern (Csound 7) style.

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 1

// the knobs
gFFTindex@global:k init 3                                 // FFT size, 1 to 6: 64 | 128 | 256 | 512 | 1024 | 2048
gAmpTable@global:k init 3                                 // Amplitude table, 1 to 10: Hi to Lo | Lo to Hi | Random | Peak 1 | Peak 2 | Peak 3 | Comb 1 | Comb 2 | Spring | Flat
gFrqTable@global:k init 7                                 // Frequency table, 1 to 10: Hi to Lo | Lo to Hi | Random | Peak 1 | Peak 2 | Peak 3 | Comb 1 | Comb 2 | Spring | Flat
gMaxDelay@global:k init 1                                 // Maximum delay, 0.01 to 8
gDryWetMix@global:k init 1                                // Dry/wet mix, 0 to 1
gFeedback@global:k init 0.85                              // Feedback, 0 to 1
gLevel@global:k init 0.5                                  // Level, 0 to 1
// sr set by host

gViewTabSize@global:i = -235 * 2
gAmpTableView@global:i = ftgen(101, 0, gViewTabSize, 10, 1)
gFrqTableView@global:i = ftgen(102, 0, gViewTabSize, 10, 1)

// Tables used purely for viewing
giV1@global:i = ftgen(201, 0, gViewTabSize, -7, 1, abs(gViewTabSize), 0) // Hi to Lo
giV2@global:i = ftgen(202, 0, gViewTabSize, -7, 0, abs(gViewTabSize), 1) // Lo to Hi
giV3@global:i = ftgen(203, 0, gViewTabSize, -21, 1, 1)    // Random
giV4@global:i = ftgen(204, 0, gViewTabSize, -16, 0, abs(gViewTabSize) * 0.25, -4, 1, abs(gViewTabSize) * 0.75, 4, 0) // Peak 1
giV5@global:i = ftgen(205, 0, gViewTabSize, -16, 0, abs(gViewTabSize) * 0.125, -4, 1, abs(gViewTabSize) * 0.75, 4, 0) // Peak 2
giV6@global:i = ftgen(206, 0, gViewTabSize, -16, 0, abs(gViewTabSize) * 0.0125, -4, 1, abs(gViewTabSize) * 0.075, 4, 0) // Peak 3
giV7@global:i = ftgen(207, 0, gViewTabSize, -19, 8, 1 * 0.5, 0, 1 * 0.5) // Comb 1
giV8@global:i = ftgen(208, 0, gViewTabSize, -19, 16, 1 * 0.5, 0, 1 * 0.5) // Comb 2
giV9@global:i = ftgen(209, 0, gViewTabSize, -7, 0.9, abs(gViewTabSize), 1) // Spring
giV9 = ftgen(210, 0, gViewTabSize, -7, 1, abs(gViewTabSize), 1) // Flat

instr 1
  // read in widgets
  FFTindex:k = gFFTindex
  FFTindex init 1
  AmpTable:k = gAmpTable
  AmpTable init 1
  FrqTable:k = gFrqTable
  FrqTable init 1
  kMaxDelay:k = gMaxDelay
  DryWetMix:k = gDryWetMix
  Feedback:k = gFeedback
  Level:k = gLevel

  iFFTsizes:i[] = fillarray:i(64, 128, 256, 512, 1024, 2048) // array of FFT size values

  aL:a = diskin2:a("drumloop.aif", 1, 0, 1)               // the live input
  aR:a = aL

  // if changed reinitialise mechanism
  if changed(FFTindex, AmpTable, FrqTable, kMaxDelay) == 1 then // if any of the variables in the brackets change...
  reinit RESTART                                          // begin a reinitialisation pass from the label
  endif
RESTART:                                                  // a label

  iFFT:i = iFFTsizes[i(FFTindex) - 1]                     // retrieve FFT size value from array
  iMaxDelay:i = limit:i(i(kMaxDelay), iFFT / sr, 8)       // max.delay time must be i-rate

  ftamps1:i = ftgen(1, 0, iFFT, -7, iMaxDelay, iFFT, 0)   // Hi to Lo
  ftamps2:i = ftgen(2, 0, iFFT, -7, 0, iFFT, iMaxDelay)   // Lo to Hi
  ftamps3:i = ftgen(3, 0, iFFT, -21, 1, iMaxDelay)        // Random
  ftamps4:i = ftgen(4, 0, iFFT, -16, 0, iFFT * 0.25, -4, iMaxDelay, iFFT * 0.75, 4, 0) // Peak 1
  ftamps5:i = ftgen(5, 0, iFFT, -16, 0, iFFT * 0.125, -4, iMaxDelay, iFFT * 0.75, 4, 0) // Peak 2
  ftamps6:i = ftgen(6, 0, iFFT, -16, 0, iFFT * 0.0125, -4, iMaxDelay, iFFT * 0.075, 4, 0) // Peak 3
  ftamps7:i = ftgen(7, 0, iFFT, -19, 8, iMaxDelay * 0.5, 0, iMaxDelay * 0.5) // Comb 1
  ftamps8:i = ftgen(8, 0, iFFT, -19, 16, iMaxDelay * 0.5, 0, iMaxDelay * 0.5) // Comb 2
  ftamps9:i = ftgen(9, 0, iFFT, -7, iMaxDelay - (iMaxDelay * 0.1), iFFT, iMaxDelay) // Spring
  ftamps10:i = ftgen(10, 0, iFFT, -7, iFFT, iFFT, iFFT)   // Flat

  ftfrqs1:i = ftgen(51, 0, iFFT, -7, iMaxDelay, iFFT, 0)  // Hi to Lo
  ftfrqs2:i = ftgen(52, 0, iFFT, -7, 0, iFFT, iMaxDelay)  // Lo to hi
  ftfrqs3:i = ftgen(53, 0, iFFT, -21, 1, iMaxDelay)       // Random
  ftfrqs4:i = ftgen(54, 0, iFFT, -16, 0, iFFT * 0.25, -4, iMaxDelay, iFFT * 0.75, 4, 0) // Peak 1
  ftfrqs5:i = ftgen(55, 0, iFFT, -16, 0, iFFT * 0.125, -4, iMaxDelay, iFFT * 0.75, 4, 0) // Peak 2
  ftfrqs6:i = ftgen(56, 0, iFFT, -16, 0, iFFT * 0.0125, -4, iMaxDelay, iFFT * 0.075, 4, 0) // Peak 3
  ftfrqs7:i = ftgen(57, 0, iFFT, -19, 8, iMaxDelay * 0.5, 0, iMaxDelay * 0.5) // Comb 1
  ftfrqs8:i = ftgen(58, 0, iFFT, -19, 16, iMaxDelay * 0.5, 0, iMaxDelay * 0.5) // Comb 2
  ftfrqs9:i = ftgen(59, 0, iFFT, -7, iMaxDelay - (iMaxDelay * 0.1), iFFT, iMaxDelay) // Spring
  ftfrqs10:i = ftgen(60, 0, iFFT, -7, iFFT, iFFT, iFFT)   // Flat

  tablecopy 101, 200 + i(AmpTable)
  tablecopy 102, 200 + i(FrqTable)
  chnset "tableNumber(101)", "AmpTableID"
  chnset "tableNumber(102)", "FrqTableID"

  fsig_outL:f = pvsinit(iFFT, iFFT / 4, iFFT, 1)
  fsig_inL:f = pvsanal(aL, iFFT, iFFT / 4, iFFT, 1)       // analyse signal
  fsig_FBL:f = pvsgain(fsig_outL, Feedback)
  fsig_mixL:f = pvsmix(fsig_inL, fsig_FBL)
  handleL:i, timeL:k pvsbuffer fsig_mixL, iMaxDelay       // write into PV buffer
  fsig_outL = pvsbufread2(timeL, handleL, i(AmpTable), 50 + i(FrqTable)) // read from buffer (with delays)
  wetL:a = pvsynth(fsig_outL)                             // resynthesise
  mixL:a = ntrpol:a(aL, wetL, DryWetMix)                  // dry/wet mix

  fsig_outR:f = pvsinit(iFFT, iFFT / 4, iFFT, 1)
  fsig_inR:f = pvsanal(aL, iFFT, iFFT / 4, iFFT, 1)       // analyse signal
  fsig_FBR:f = pvsgain(fsig_outR, Feedback)
  fsig_mixR:f = pvsmix(fsig_inR, fsig_FBR)
  handleR:i, timeR:k pvsbuffer fsig_mixR, iMaxDelay       // write into PV buffer
  fsig_outR = pvsbufread2(timeR, handleR, i(AmpTable), 50 + i(FrqTable)) // read from buffer (with delays)
  wetR:a = pvsynth(fsig_outR)                             // resynthesise
  mixR:a = ntrpol:a(aR, wetR, DryWetMix)                  // dry/wet mix

  outs (mixL * Level) * 3.3, (mixR * Level) * 3.3
endin
</CsInstruments>
<CsScore>
i 1 0 14
e
</CsScore>
</CsoundSynthesizer>
