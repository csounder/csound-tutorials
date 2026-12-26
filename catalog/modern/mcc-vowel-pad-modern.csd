<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-vowel-pad-modern.csd: A Vowel Pad with Five Filters
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Iain McCurdy (2012)

// function tables storing data for various voice formants
// the first value of each table defines the number of data elements in the table
// THIS IS NEEDED BECAUSE TABLES SIZES MUST BE POWERS OF 2 TO FACILITATE INTERPOLATED TABLE READING (tablei)
// bass
gBFA@global:i = ftgen(0, 0, 8, -2, 4, 600, 400, 250, 350) // freq
gBFE@global:i = ftgen(0, 0, 8, -2, 4, 1040, 1620, 1750, 600) // freq
gBFI@global:i = ftgen(0, 0, 8, -2, 4, 2250, 2400, 2600, 2400) // freq
gBFO@global:i = ftgen(0, 0, 8, -2, 4, 2450, 2800, 3050, 2675) // freq
gBFU@global:i = ftgen(0, 0, 8, -2, 4, 2750, 3100, 3340, 2950) // freq

gBDbA@global:i = ftgen(0, 0, 8, -2, 4, 0, 0, 0, 0)        // dB
gBDbE@global:i = ftgen(0, 0, 8, -2, 4, -7, -12, -30, -20) // dB
gBDbI@global:i = ftgen(0, 0, 8, -2, 4, -9, -9, -16, -32)  // dB
gBDbO@global:i = ftgen(0, 0, 8, -2, 4, -9, -12, -22, -28) // dB
gBDbU@global:i = ftgen(0, 0, 8, -2, 4, -20, -18, -28, -36) // dB

gBBWA@global:i = ftgen(0, 0, 8, -2, 4, 60, 40, 60, 40)    // band width
gBBWE@global:i = ftgen(0, 0, 8, -2, 4, 70, 80, 90, 80)    // band width
gBBWI@global:i = ftgen(0, 0, 8, -2, 4, 110, 100, 100, 100) // band width
gBBWO@global:i = ftgen(0, 0, 8, -2, 4, 120, 120, 120, 120) // band width
gBBWU@global:i = ftgen(0, 0, 8, -2, 4, 130, 120, 120, 120) // band width
// tenor
gTFA@global:i = ftgen(0, 0, 8, -2, 5, 650, 400, 290, 400, 350) // freq
gTFE@global:i = ftgen(0, 0, 8, -2, 5, 1080, 1700, 1870, 800, 600) // freq
gTFI@global:i = ftgen(0, 0, 8, -2, 5, 2650, 2600, 2800, 2600, 2700) // freq
gTFO@global:i = ftgen(0, 0, 8, -2, 5, 2900, 3200, 3250, 2800, 2900) // freq
gTFU@global:i = ftgen(0, 0, 8, -2, 5, 3250, 3580, 3540, 3000, 3300) // freq

gTDbA@global:i = ftgen(0, 0, 8, -2, 5, 0, 0, 0, 0, 0)     // dB
gTDbE@global:i = ftgen(0, 0, 8, -2, 5, -6, -14, -15, -10, -20) // dB
gTDbI@global:i = ftgen(0, 0, 8, -2, 5, -7, -12, -18, -12, -17) // dB
gTDbO@global:i = ftgen(0, 0, 8, -2, 5, -8, -14, -20, -12, -14) // dB
gTDbU@global:i = ftgen(0, 0, 8, -2, 5, -22, -20, -30, -26, -26) // dB

gTBWA@global:i = ftgen(0, 0, 8, -2, 5, 80, 70, 40, 40, 40) // band width
gTBWE@global:i = ftgen(0, 0, 8, -2, 5, 90, 80, 90, 80, 60) // band width
gTBWI@global:i = ftgen(0, 0, 8, -2, 5, 120, 100, 100, 100, 100) // band width
gTBWO@global:i = ftgen(0, 0, 8, -2, 5, 130, 120, 120, 120, 120) // band width
gTBWU@global:i = ftgen(0, 0, 8, -2, 5, 140, 120, 120, 120, 120) // band width
// counter tenor
gCTFA@global:i = ftgen(0, 0, 8, -2, 5, 660, 440, 270, 430, 370) // freq
gCTFE@global:i = ftgen(0, 0, 8, -2, 5, 1120, 1800, 1850, 820, 630) // freq
gCTFI@global:i = ftgen(0, 0, 8, -2, 5, 2750, 2700, 2900, 2700, 2750) // freq
gCTFO@global:i = ftgen(0, 0, 8, -2, 5, 3000, 3000, 3350, 3000, 3000) // freq
gCTFU@global:i = ftgen(0, 0, 8, -2, 5, 3350, 3300, 3590, 3300, 3400) // freq

gTBDbA@global:i = ftgen(0, 0, 8, -2, 5, 0, 0, 0, 0, 0)    // dB
gTBDbE@global:i = ftgen(0, 0, 8, -2, 5, -6, -14, -24, -10, -20) // dB
gTBDbI@global:i = ftgen(0, 0, 8, -2, 5, -23, -18, -24, -26, -23) // dB
gTBDbO@global:i = ftgen(0, 0, 8, -2, 5, -24, -20, -36, -22, -30) // dB
gTBDbU@global:i = ftgen(0, 0, 8, -2, 5, -38, -20, -36, -34, -30) // dB

gTBWA = ftgen(0, 0, 8, -2, 5, 80, 70, 40, 40, 40)         // band width
gTBWE = ftgen(0, 0, 8, -2, 5, 90, 80, 90, 80, 60)         // band width
gTBWI = ftgen(0, 0, 8, -2, 5, 120, 100, 100, 100, 100)    // band width
gTBWO = ftgen(0, 0, 8, -2, 5, 130, 120, 120, 120, 120)    // band width
gTBWU = ftgen(0, 0, 8, -2, 5, 140, 120, 120, 120, 120)    // band width
// alto
gAFA@global:i = ftgen(0, 0, 8, -2, 5, 800, 400, 350, 450, 325) // freq
gAFE@global:i = ftgen(0, 0, 8, -2, 5, 1150, 1600, 1700, 800, 700) // freq
gAFI@global:i = ftgen(0, 0, 8, -2, 5, 2800, 2700, 2700, 2830, 2530) // freq
gAFO@global:i = ftgen(0, 0, 8, -2, 5, 3500, 3300, 3700, 3500, 2500) // freq
gAFU@global:i = ftgen(0, 0, 8, -2, 5, 4950, 4950, 4950, 4950, 4950) // freq

gADbA@global:i = ftgen(0, 0, 8, -2, 5, 0, 0, 0, 0, 0)     // dB
gADbE@global:i = ftgen(0, 0, 8, -2, 5, -4, -24, -20, -9, -12) // dB
gADbI@global:i = ftgen(0, 0, 8, -2, 5, -20, -30, -30, -16, -30) // dB
gADbO@global:i = ftgen(0, 0, 8, -2, 5, -36, -35, -36, -28, -40) // dB
gADbU@global:i = ftgen(0, 0, 8, -2, 5, -60, -60, -60, -55, -64) // dB

gABWA@global:i = ftgen(0, 0, 8, -2, 5, 50, 60, 50, 70, 50) // band width
gABWE@global:i = ftgen(0, 0, 8, -2, 5, 60, 80, 100, 80, 60) // band width
gABWI@global:i = ftgen(0, 0, 8, -2, 5, 170, 120, 120, 100, 170) // band width
gABWO@global:i = ftgen(0, 0, 8, -2, 5, 180, 150, 150, 130, 180) // band width
gABWU@global:i = ftgen(0, 0, 8, -2, 5, 200, 200, 200, 135, 200) // band width
// soprano
gSFA@global:i = ftgen(0, 0, 8, -2, 5, 800, 350, 270, 450, 325) // freq
gSFE@global:i = ftgen(0, 0, 8, -2, 5, 1150, 2000, 2140, 800, 700) // freq
gSFI@global:i = ftgen(0, 0, 8, -2, 5, 2900, 2800, 2950, 2830, 2700) // freq
gSFO@global:i = ftgen(0, 0, 8, -2, 5, 3900, 3600, 3900, 3800, 3800) // freq
gSFU@global:i = ftgen(0, 0, 8, -2, 5, 4950, 4950, 4950, 4950, 4950) // freq

gSDbA@global:i = ftgen(0, 0, 8, -2, 5, 0, 0, 0, 0, 0)     // dB
gSDbE@global:i = ftgen(0, 0, 8, -2, 5, -6, -20, -12, -11, -16) // dB
gSDbI@global:i = ftgen(0, 0, 8, -2, 5, -32, -15, -26, -22, -35) // dB
gSDbO@global:i = ftgen(0, 0, 8, -2, 5, -20, -40, -26, -22, -40) // dB
gSDbU@global:i = ftgen(0, 0, 8, -2, 5, -50, -56, -44, -50, -60) // dB

gSBWA@global:i = ftgen(0, 0, 8, -2, 5, 80, 60, 60, 70, 50) // band width
gSBWE@global:i = ftgen(0, 0, 8, -2, 5, 90, 90, 90, 80, 60) // band width
gSBWI@global:i = ftgen(0, 0, 8, -2, 5, 120, 100, 100, 100, 170) // band width
gSBWO@global:i = ftgen(0, 0, 8, -2, 5, 130, 150, 120, 130, 180) // band width
gSBWU@global:i = ftgen(0, 0, 8, -2, 5, 140, 200, 120, 135, 200) // band width

instr 1
  gkx@global:k init 0                                     // X
  gky@global:k init 0                                     // Y
  gkf1@global:k init 1                                    // F1, 0 to 1
  gkf2@global:k init 1                                    // F2, 0 to 1
  gkf3@global:k init 1                                    // F3, 0 to 1
  gkf4@global:k init 1                                    // F4, 0 to 1
  gkf5@global:k init 1                                    // F5, 0 to 1
  gvoice@global:k init 1                                  // Voice, 1 to 5: bass | tenor | countertenor | alto | soprano

  gBWMlt@global:k init 1                                  // Bandwidth mult, 0.01 to 4
  gFrqMlt@global:k init 1                                 // Frequency mult, 0.25 to 4
  gmix@global:k init 1                                    // Mix, 0 to 1
  ggain@global:k init 1                                   // Gain, 0 to 5
  gfilter@global:k init 1                                 // Filter, 1 to 3: reson 1 | reson 2 | butterworth
  gbalance@global:k init 0                                // Balance
  ginput@global:k init 1                                  // Input source, 1 to 2: Live | Noise

endin

instr 2
  porttime:k = linseg:k(0, 0.001, 0.1)

  if ginput == 1 then
  sigL:a = diskin2:a("fox.wav", 1, 0, 1)                  // the live input
  sigR:a = sigL
  else
  sigL = pinkish(1)
  sigR = pinkish(1)
  endif

  kx:k = portk(gkx, porttime)
  ky:k = portk(gky, porttime)

  kSwitch:k = changed(gvoice)                             // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                                       // if i-rate variable change trigger is '1'...
  reinit START                                            // begin a reinitialisation pass from label 'start'
  endif
START:
  // a text macro is defined that will be the code for deriving data for each formant. a macro is used to avoid having to using code repetition and to easier faciclitate code modification

  // reading data for formants (macros implemented)
  nvals:i = table:i(0, gBFA + ((i(gvoice) - 1) * 15) + 1 - 1)
  nvals = nvals - 1
  freq1_U:k = tablei:k(1 + (kx * (3 / 5) * nvals), gBFA + ((i(gvoice) - 1) * 15) + 1 - 1)
  freq1_L:k = tablei:k(1 + (((1 - kx) * (1 / 5)) + (4 / 5) * nvals), gBFA + ((i(gvoice) - 1) * 15) + 1 - 1)
  freq1:k = ntrpol:k(freq1_L, freq1_U, ky)
  freq1 = freq1 * gFrqMlt
  dbamp1_U:k = tablei:k(1 + (kx * (3 / 5) * nvals), gBDbA + ((i(gvoice) - 1) * 15) + 1 - 1)
  dbamp1_L:k = tablei:k(1 + (((1 - kx) * (1 / 5)) + (4 / 5) * nvals), gBDbA + ((i(gvoice) - 1) * 15) + 1 - 1)
  dbamp1:k = ntrpol:k(dbamp1_L, dbamp1_U, ky)
  bw1_U:k = tablei:k(1 + (kx * (3 / 5) * nvals), gBBWA + ((i(gvoice) - 1) * 15) + 1 - 1)
  bw1_L:k = tablei:k(1 + (((1 - kx) * (1 / 5)) + (4 / 5) * nvals), gBBWA + ((i(gvoice) - 1) * 15) + 1 - 1)
  bw1:k = ntrpol:k(bw1_L, bw1_U, ky)
  bw1 = bw1 * gBWMlt
  nvals = table:i(0, gBFA + ((i(gvoice) - 1) * 15) + 2 - 1)
  nvals = nvals - 1
  freq2_U:k = tablei:k(1 + (kx * (3 / 5) * nvals), gBFA + ((i(gvoice) - 1) * 15) + 2 - 1)
  freq2_L:k = tablei:k(1 + (((1 - kx) * (1 / 5)) + (4 / 5) * nvals), gBFA + ((i(gvoice) - 1) * 15) + 2 - 1)
  freq2:k = ntrpol:k(freq2_L, freq2_U, ky)
  freq2 = freq2 * gFrqMlt
  dbamp2_U:k = tablei:k(1 + (kx * (3 / 5) * nvals), gBDbA + ((i(gvoice) - 1) * 15) + 2 - 1)
  dbamp2_L:k = tablei:k(1 + (((1 - kx) * (1 / 5)) + (4 / 5) * nvals), gBDbA + ((i(gvoice) - 1) * 15) + 2 - 1)
  dbamp2:k = ntrpol:k(dbamp2_L, dbamp2_U, ky)
  bw2_U:k = tablei:k(1 + (kx * (3 / 5) * nvals), gBBWA + ((i(gvoice) - 1) * 15) + 2 - 1)
  bw2_L:k = tablei:k(1 + (((1 - kx) * (1 / 5)) + (4 / 5) * nvals), gBBWA + ((i(gvoice) - 1) * 15) + 2 - 1)
  bw2:k = ntrpol:k(bw2_L, bw2_U, ky)
  bw2 = bw2 * gBWMlt
  nvals = table:i(0, gBFA + ((i(gvoice) - 1) * 15) + 3 - 1)
  nvals = nvals - 1
  freq3_U:k = tablei:k(1 + (kx * (3 / 5) * nvals), gBFA + ((i(gvoice) - 1) * 15) + 3 - 1)
  freq3_L:k = tablei:k(1 + (((1 - kx) * (1 / 5)) + (4 / 5) * nvals), gBFA + ((i(gvoice) - 1) * 15) + 3 - 1)
  freq3:k = ntrpol:k(freq3_L, freq3_U, ky)
  freq3 = freq3 * gFrqMlt
  dbamp3_U:k = tablei:k(1 + (kx * (3 / 5) * nvals), gBDbA + ((i(gvoice) - 1) * 15) + 3 - 1)
  dbamp3_L:k = tablei:k(1 + (((1 - kx) * (1 / 5)) + (4 / 5) * nvals), gBDbA + ((i(gvoice) - 1) * 15) + 3 - 1)
  dbamp3:k = ntrpol:k(dbamp3_L, dbamp3_U, ky)
  bw3_U:k = tablei:k(1 + (kx * (3 / 5) * nvals), gBBWA + ((i(gvoice) - 1) * 15) + 3 - 1)
  bw3_L:k = tablei:k(1 + (((1 - kx) * (1 / 5)) + (4 / 5) * nvals), gBBWA + ((i(gvoice) - 1) * 15) + 3 - 1)
  bw3:k = ntrpol:k(bw3_L, bw3_U, ky)
  bw3 = bw3 * gBWMlt
  nvals = table:i(0, gBFA + ((i(gvoice) - 1) * 15) + 4 - 1)
  nvals = nvals - 1
  freq4_U:k = tablei:k(1 + (kx * (3 / 5) * nvals), gBFA + ((i(gvoice) - 1) * 15) + 4 - 1)
  freq4_L:k = tablei:k(1 + (((1 - kx) * (1 / 5)) + (4 / 5) * nvals), gBFA + ((i(gvoice) - 1) * 15) + 4 - 1)
  freq4:k = ntrpol:k(freq4_L, freq4_U, ky)
  freq4 = freq4 * gFrqMlt
  dbamp4_U:k = tablei:k(1 + (kx * (3 / 5) * nvals), gBDbA + ((i(gvoice) - 1) * 15) + 4 - 1)
  dbamp4_L:k = tablei:k(1 + (((1 - kx) * (1 / 5)) + (4 / 5) * nvals), gBDbA + ((i(gvoice) - 1) * 15) + 4 - 1)
  dbamp4:k = ntrpol:k(dbamp4_L, dbamp4_U, ky)
  bw4_U:k = tablei:k(1 + (kx * (3 / 5) * nvals), gBBWA + ((i(gvoice) - 1) * 15) + 4 - 1)
  bw4_L:k = tablei:k(1 + (((1 - kx) * (1 / 5)) + (4 / 5) * nvals), gBBWA + ((i(gvoice) - 1) * 15) + 4 - 1)
  bw4:k = ntrpol:k(bw4_L, bw4_U, ky)
  bw4 = bw4 * gBWMlt
  nvals = table:i(0, gBFA + ((i(gvoice) - 1) * 15) + 5 - 1)
  nvals = nvals - 1
  freq5_U:k = tablei:k(1 + (kx * (3 / 5) * nvals), gBFA + ((i(gvoice) - 1) * 15) + 5 - 1)
  freq5_L:k = tablei:k(1 + (((1 - kx) * (1 / 5)) + (4 / 5) * nvals), gBFA + ((i(gvoice) - 1) * 15) + 5 - 1)
  freq5:k = ntrpol:k(freq5_L, freq5_U, ky)
  freq5 = freq5 * gFrqMlt
  dbamp5_U:k = tablei:k(1 + (kx * (3 / 5) * nvals), gBDbA + ((i(gvoice) - 1) * 15) + 5 - 1)
  dbamp5_L:k = tablei:k(1 + (((1 - kx) * (1 / 5)) + (4 / 5) * nvals), gBDbA + ((i(gvoice) - 1) * 15) + 5 - 1)
  dbamp5:k = ntrpol:k(dbamp5_L, dbamp5_U, ky)
  bw5_U:k = tablei:k(1 + (kx * (3 / 5) * nvals), gBBWA + ((i(gvoice) - 1) * 15) + 5 - 1)
  bw5_L:k = tablei:k(1 + (((1 - kx) * (1 / 5)) + (4 / 5) * nvals), gBBWA + ((i(gvoice) - 1) * 15) + 5 - 1)
  bw5:k = ntrpol:k(bw5_L, bw5_U, ky)
  bw5 = bw5 * gBWMlt

  rireturn                                                // return from reinitialisation pass to performance time passes

  if gfilter == 1 then
  BPF1L:a = reson(sigL, freq1, bw1, 1)                    // formant 1
  BPF1R:a = reson(sigR, freq1, bw1, 1)                    // formant 1
  BPF2L:a = reson(sigL, freq2, bw2, 1)                    // formant 2
  BPF2R:a = reson(sigR, freq2, bw2, 1)                    // formant 2
  BPF3L:a = reson(sigL, freq3, bw3, 1)                    // formant 3
  BPF3R:a = reson(sigR, freq3, bw3, 1)                    // formant 3
  BPF4L:a = reson(sigL, freq4, bw4, 1)                    // formant 4
  BPF4R:a = reson(sigR, freq4, bw4, 1)                    // formant 4
  BPF5L:a = reson(sigL, freq5, bw5, 1)                    // formant 5
  BPF5R:a = reson(sigR, freq5, bw5, 1)                    // formant 5
  elseif gfilter == 2 then
  BPF1L = reson(sigL, freq1, bw1, 2)                      // formant 1
  BPF1R = reson(sigR, freq1, bw1, 2)                      // formant 1
  BPF2L = reson(sigL, freq2, bw2, 2)                      // formant 2
  BPF2R = reson(sigR, freq2, bw2, 2)                      // formant 2
  BPF3L = reson(sigL, freq3, bw3, 2)                      // formant 3
  BPF3R = reson(sigR, freq3, bw3, 2)                      // formant 3
  BPF4L = reson(sigL, freq4, bw4, 2)                      // formant 4
  BPF4R = reson(sigR, freq4, bw4, 2)                      // formant 4
  BPF5L = reson(sigL, freq5, bw5, 2)                      // formant 5
  BPF5R = reson(sigR, freq5, bw5, 2)                      // formant 5
  else
  BPF1L = butbp(sigL, freq1, bw1)                         // formant 1
  BPF1R = butbp(sigR, freq1, bw1)                         // formant 1
  BPF2L = butbp(sigL, freq2, bw2)                         // formant 2
  BPF2R = butbp(sigR, freq2, bw2)                         // formant 2
  BPF3L = butbp(sigL, freq3, bw3)                         // formant 3
  BPF3R = butbp(sigR, freq3, bw3)                         // formant 3
  BPF4L = butbp(sigL, freq4, bw4)                         // formant 4
  BPF4R = butbp(sigR, freq4, bw4)                         // formant 4
  BPF5L = butbp(sigL, freq5, bw5)                         // formant 5
  BPF5R = butbp(sigR, freq5, bw5)                         // formant 5
  endif

  if gbalance == 1 then
  BPF1L = balance(BPF1L, sigL, 0.1)
  BPF1R = balance(BPF1R, sigR, 0.1)
  BPF2L = balance(BPF2L, sigL, 0.1)
  BPF2R = balance(BPF2R, sigR, 0.1)
  BPF3L = balance(BPF3L, sigL, 0.1)
  BPF3R = balance(BPF3R, sigR, 0.1)
  BPF4L = balance(BPF4L, sigL, 0.1)
  BPF4R = balance(BPF4R, sigR, 0.1)
  BPF5L = balance(BPF5L, sigL, 0.1)
  BPF5R = balance(BPF5R, sigR, 0.1)
  endif

  // formants are mixed and multiplied both by intensity values derived from tables and by the on-screen gain controls for each formant
  MixL:a = sum:a(BPF1L * (ampdbfs(dbamp1)) * gkf1, BPF2L * (ampdbfs(dbamp2)) * gkf2, BPF3L * (ampdbfs(dbamp3)) * gkf3, BPF4L * (ampdbfs(dbamp4)) * gkf4, BPF5L * (ampdbfs(dbamp5)) * gkf5)
  MixR:a = sum:a(BPF1R * (ampdbfs(dbamp1)) * gkf1, BPF2R * (ampdbfs(dbamp2)) * gkf2, BPF3R * (ampdbfs(dbamp3)) * gkf3, BPF4R * (ampdbfs(dbamp4)) * gkf4, BPF5R * (ampdbfs(dbamp5)) * gkf5)

  OutMixL:a = ntrpol:a(sigL, MixL * ggain, gmix)          // mix between dry and wet signals
  OutMixR:a = ntrpol:a(sigR, MixR * ggain, gmix)          // mix between dry and wet signals

  outs OutMixL * 3.8, OutMixR * 3.8                       // send audio to outputs
endin

instr 99                                                  // fix cabbage bug
  kon:k = 1
  chnset kon, "f1"
endin
</CsInstruments>
<CsScore>
i 1 0 40
i 2 0 40
// i 99 0 0.03 ; fix for cabbage bug
</CsScore>
</CsoundSynthesizer>
