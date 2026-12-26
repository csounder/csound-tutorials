<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-mode-sounds-modern.csd: Struck Objects from Mode Filters
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

zakinit 3, 3                   // initialise ZAK space (3 a-rate and 3 k-rate variables)

gkQ@global:k init 0.0

gsine@global:i = ftgen(0, 0, 131072, 10, 1) // function table that stores a single cycle of a sine wave

// tables for exp slider
gExp1@global:i = ftgen(0, 0, 129, -25, 0, 20.0, 128, 5000.0)
gExp2@global:i = ftgen(0, 0, 129, -25, 0, 10.0, 128, 10000.0)
gExp3@global:i = ftgen(0, 0, 129, -25, 0, 20.0, 128, 20000.0)

// function tables storing modal frequency ratios
// single
grtos1@global:i = ftgen(0, 0, 2, -2, 1, 1)

// dahina
grtos2@global:i = ftgen(0, 0, -6, -2, 1, 2.89, 4.95, 6.99, 8.01, 9.02)

// banyan
grtos3@global:i = ftgen(0, 0, -6, -2, 1, 2.0, 3.01, 4.01, 4.69, 5.63)

// xylophone
grtos4@global:i = ftgen(0, 0, -6, -2, 1, 3.932, 9.538, 16.688, 24.566, 31.147)

// tibetan bowl (180mm)
grtos5@global:i = ftgen(0, 0, -7, -2, 1, 2.77828, 5.18099, 8.16289, 11.66063, 15.63801, 19.99)

// spinel sphere with diameter of 3.6675mm
grtos6@global:i = ftgen(0, 0, -24, -2, 1, 1.026513174725, 1.4224916858532, 1.4478690202098, 1.4661959580455, 1.499452545408, 1.7891839345101, 1.8768994627782, 1.9645945254541, 1.9786543873113, 2.0334612432847, 2.1452852391916, 2.1561524686621, 2.2533435661294, 2.2905090816065, 2.3331798413917, 2.4567715528268, 2.4925556408289, 2.5661806088514, 2.6055768738808, 2.6692760296751, 2.7140956766436, 2.7543617293425, 2.7710411870043)

// pot lid
grtos7@global:i = ftgen(0, 0, -6, -2, 1, 3.2, 6.23, 6.27, 9.92, 14.15)

// red cedar wood plate
grtos8@global:i = ftgen(0, 0, -4, -2, 1, 1.47, 2.09, 2.56)

// tubular bell
grtos9@global:i = ftgen(0, 0, -10, -2, 272 / 437, 538 / 437, 874 / 437, 1281 / 437, 1755 / 437, 2264 / 437, 2813 / 437, 3389 / 437, 4822 / 437, 5255 / 437)

// redwood wood plate
grtos10@global:i = ftgen(0, 0, -4, -2, 1, 1.47, 2.11, 2.57)

// douglas fir wood plate
grtos11@global:i = ftgen(0, 0, -4, -2, 1, 1.42, 2.11, 2.47)

// uniform wooden bar
grtos12@global:i = ftgen(0, 0, -6, -2, 1, 2.572, 4.644, 6.984, 9.723, 12)

// uniform aluminum bar
grtos13@global:i = ftgen(0, 0, -6, -2, 1, 2.756, 5.423, 8.988, 13.448, 18.680)

// vibraphone 1
grtos14@global:i = ftgen(0, 0, -6, -2, 1, 3.984, 10.668, 17.979, 23.679, 33.642)

// vibraphone 2
grtos15@global:i = ftgen(0, 0, -6, -2, 1, 3.997, 9.469, 15.566, 20.863, 29.440)

// Chalandi plates
grtos16@global:i = ftgen(0, 0, -5, -2, 1, 1.72581, 5.80645, 7.41935, 13.91935)

// tibetan bowl (152 mm)
grtos17@global:i = ftgen(0, 0, -7, -2, 1, 2.66242, 4.83757, 7.51592, 10.64012, 14.21019, 18.14027)

// tibetan bowl (140 mm)
grtos18@global:i = ftgen(0, 0, -5, -2, 1, 2.76515, 5.12121, 7.80681, 10.78409)

// wine glass
grtos19@global:i = ftgen(0, 0, -5, -2, 1, 2.32, 4.25, 6.63, 9.38)

// small handbell
grtos20@global:i = ftgen(0, 0, -22, -2, 1, 1.0019054878049, 1.7936737804878, 1.8009908536585, 2.5201981707317, 2.5224085365854, 2.9907012195122, 2.9940548780488, 3.7855182926829, 3.8061737804878, 4.5689024390244, 4.5754573170732, 5.0296493902439, 5.0455030487805, 6.0759908536585, 5.9094512195122, 6.4124237804878, 6.4430640243902, 7.0826219512195, 7.0923780487805, 7.3188262195122, 7.5551829268293)

// user definable
grtos21@global:i = ftgen(0, 0, -24, -2, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24)

// table of scaling factors for individual q values
giQs@global:i = ftgen(0, 0, -24, -2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)
// table of scaling factors for individual amp values
gAmps@global:i = ftgen(0, 0, -24, -2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)

// technique of iteration within a udo was inspired by steven yi's article in summer 2006 csound journal - thanks steven!
// user defined opcodes

opcode modemodule(ain:a, base:k, icount:i, algfn:i, modes:i):void // mode udo (k-rate base frequency) - used for non-MIDI mode
  // name input variables
  rto:k = table:k(icount - 1, algfn) // read frequency ratio for current mode according to iteration counter
  frq:k = rto * base           // derive modal frequency from product of ratio and base frequency

  if frq > 14000 || rto == 0 goto SKIP // limit modal frequency upper limit to prevent explosions by skipping code if maximum value is exceeded (with a little headroom)
  kQ:k = table:k(icount - 1, giQs)
  Amp:k = table:k(icount - 1, gAmps)
  a1:a = mode(ain, frq, gkQ * kQ) // create mode signal
  zawm a1 * Amp, 0             // mix mode signal into the accumulating ZAK audio channel
  icount = icount + 1          // increment counter in prepartion for next mode
  if icount <= modes then      // if all the modes in this current instrument have not yet been created...
  modemodule ain, base, icount, algfn, modes // ...CALL modemodule UDO AGAIN WITH INCREMENTED COUNTER
  endif                        // end of conditional branching
SKIP:                          // label 'skip'
endop                          // end of udo

opcode modemodulei(ain:a, base:i, icount:i, algfn:i, modes:i):void // mode udo (i-rate base frequency) - used for MIDI mode
  // name input variables
  rto:i = table:i(icount - 1, algfn) // read frequency ratio for current mode according to iteration counter
  frq:i = rto * base           // derive modal frequency from product of ratio and base frequency

  if frq > 14000 goto SKIP     // limit modal frequency upper limit to prevent explosions by skipping code if maximum value is exceeded (with a little headroom)
  a1:a = mode(ain, frq, gkQ)   // create mode signal
  zawm a1, 0                   // mix mode signal into the accumulating ZAK audio channel
  icount = icount + 1          // increment counter in prepartion for next mode
  if icount <= modes then      // if all the modes in this current instrument have not yet been created...
  modemodulei ain, base, icount, algfn, modes // ...CALL modemodule UDO AGAIN WITH INCREMENTED COUNTER
  endif                        // end of conditional branching
SKIP:                          // label 'skip'
endop

opcode dopplerUDO(ain:a, rate:k, DopDep:k, PanDep:k):(a, a) // doppler udo
  // name input variables
  setksmps 1                   // control rate within udo is 1
  offset:i = ksmps / sr        // delay offset time
  dlt:a = oscil:a(DopDep, rate, gsine) // modulating delay time
  kpan:k = oscil:k(PanDep, rate, gsine) // modulating panning variable
  buf:a delayr (0.01) + offset // set for maximum possible delay time
  tap:a = deltap3(dlt + DopDep + offset) // tap the delay buffer
  delayw ain                   // write audio into delay buffer
  a1:a, a2:a pan2 tap, kpan + 0.5 + PanDep // pan audio from delay tap
  xout a1, a2                  // send audio to caller instrument
endop                          // end of udo

opcode reverbsr(insigL:a, insigR:a, fblvl:k, fco:k):(a, a) // reverb udo (use of a udo for reverb is to allow the setting of a k-rate independent of the global k-rate
  setksmps 1                   // control rate within udo is 1
  // name input variables
  rvbL:a, rvbR:a reverbsc insigL, insigR, fblvl, fco // USE reverbsc OPCODE
  xout rvbL, rvbR              // send audio to caller instrument
endop                          // end of udo

// declare software channels to GUI
chn_k "BaseFreq_Value", 2
chn_k "Q_Value", 2
chn_k "LPF_Value", 2
chn_k "HPF_Value", 2

instr 10                       // gui
  trig:k = metro(10)
  if (trig == 1) then
  ginput@global:k init 0       // Input, 0 to 1: Impulse | Pink Noise
  gsound@global:k init 4       // Sound, 0 to 20: Single | Dahina | Banyan | Xylophone | Tibetan Bowl (180mm) | Spinel Sphere | Pot Lid | Red Cedar Wood Plate | Tubular Bell | Redwood Wood Plate | Douglas Fir Wood Plate | Uniform Wooden Bar | Uniform Aluminium Bar | Vibraphone 1 | Vibraphone 2 | Chalandi Plates | Tibetan Bowl (152mm) | Tibetan Bowl (140mm) | Wine Glass | Small Hand Bell | User
  gkmodes@global:k init 7      // Modes, 0 to 50
  gDopOn@global:k init 0       // Q

  // modal frequency ratio input boxes for user definable algorithm (algorithm 21)
  grto1@global:k = 100         // Ratios: 01, 0 to 5000
  grto2@global:k = 200         // Ratios: 02, 0 to 5000
  grto3@global:k = 300         // Ratios: 03, 0 to 5000
  grto4@global:k = 400         // Ratios: 04, 0 to 5000
  grto5@global:k = 500         // Ratios: 05, 0 to 5000
  grto6@global:k = 600         // Ratios: 06, 0 to 5000
  grto7@global:k = 700         // Ratios: 07, 0 to 5000
  grto8@global:k = 800         // Ratios: 08, 0 to 5000
  grto9@global:k = 900         // Ratios: 09, 0 to 5000
  grto10@global:k = 1000       // Ratios: 10, 0 to 5000
  grto11@global:k = 1100       // Ratios: 11, 0 to 5000
  grto12@global:k = 1200       // Ratios: 12, 0 to 5000
  grto13@global:k = 1300       // Ratios: 13, 0 to 5000
  grto14@global:k = 1400       // Ratios: 14, 0 to 5000
  grto15@global:k = 1500       // Ratios: 15, 0 to 5000
  grto16@global:k = 1600       // Ratios: 16, 0 to 5000
  grto17@global:k = 1700       // Ratios: 17, 0 to 5000
  grto18@global:k = 1800       // Ratios: 18, 0 to 5000
  grto19@global:k = 1900       // Ratios: 19, 0 to 5000
  grto20@global:k = 2000       // Ratios: 20, 0 to 5000
  grto21@global:k = 2100       // Ratios: 21, 0 to 5000
  grto22@global:k = 2200       // Ratios: 22, 0 to 5000
  grto23@global:k = 2300       // Ratios: 23, 0 to 5000
  grto24@global:k = 2400       // Ratios: 24, 0 to 5000

  grto1 = grto1 * 0.01
  grto2 = grto2 * 0.01
  grto3 = grto3 * 0.01
  grto4 = grto4 * 0.01
  grto5 = grto5 * 0.01
  grto6 = grto6 * 0.01
  grto7 = grto7 * 0.01
  grto8 = grto8 * 0.01
  grto9 = grto9 * 0.01
  grto10 = grto10 * 0.01
  grto11 = grto11 * 0.01
  grto12 = grto12 * 0.01
  grto13 = grto13 * 0.01
  grto14 = grto14 * 0.01
  grto15 = grto15 * 0.01
  grto16 = grto16 * 0.01
  grto17 = grto17 * 0.01
  grto18 = grto18 * 0.01
  grto19 = grto19 * 0.01
  grto20 = grto20 * 0.01
  grto21 = grto21 * 0.01
  grto22 = grto22 * 0.01
  grto23 = grto23 * 0.01
  grto24 = grto24 * 0.01

  // sliders
  kbase:k init 0.498           // Base frequency, 0 to 1
  gbase@global:k = tablei:k(kbase, gExp1, 1)
  chnset gbase, "BaseFreq_Value"
  kQ:k init 0.782              // Q 2, 0 to 1
  gkQ = tablei:k(kQ, gExp2, 1)
  chnset gkQ, "Q_Value"
  gdensity@global:k init 1     // Impulse density, 0.0625 to 10
  PinkLP:k init 1              // Pink noise lowpass filter, 0 to 1
  gPinkLP@global:k = tablei:k(PinkLP, gExp3, 1)
  chnset gPinkLP, "LPF_Value"
  PinkHP:k init 0              // Pink noise highpass filter, 0 to 1
  gPinkHP@global:k = tablei:k(PinkHP, gExp3, 1)
  chnset gPinkHP, "HPF_Value"
  gDopRate@global:k init 0.5   // Rate, 0 to 10
  gDopDep@global:k init 0.0001 // Doppler depth, 0.0001 to 0.005
  gPanDep@global:k init 0.1    // Pan depth, 0 to 0.5
  gRvbSnd@global:k init 0.3    // Reverb: Send, 0 to 1
  gRvbSze@global:k init 0.8    // Reverb: Size, 0 to 1
  gOutGain@global:k init 0.5   // Gain, 0 to 1

  // Q sliders
  gkQ1@global:k init 1         // Qs, 0.0001 to 1
  gkQ2@global:k init 1         // Q of each mode: 2, 0.0001 to 1
  gkQ3@global:k init 1         // Q of each mode: 3, 0.0001 to 1
  gkQ4@global:k init 1         // Q of each mode: 4, 0.0001 to 1
  gkQ5@global:k init 1         // Q of each mode: 5, 0.0001 to 1
  gkQ6@global:k init 1         // Q of each mode: 6, 0.0001 to 1
  gkQ7@global:k init 1         // Q of each mode: 7, 0.0001 to 1
  gkQ8@global:k init 1         // Q of each mode: 8, 0.0001 to 1
  gkQ9@global:k init 1         // Q of each mode: 9, 0.0001 to 1
  gQ10@global:k init 1         // Q of each mode: 10, 0.0001 to 1
  gQ11@global:k init 1         // Q of each mode: 11, 0.0001 to 1
  gQ12@global:k init 1         // Q of each mode: 12, 0.0001 to 1
  gQ13@global:k init 1         // Q of each mode: 13, 0.0001 to 1
  gQ14@global:k init 1         // Q of each mode: 14, 0.0001 to 1
  gQ15@global:k init 1         // Q of each mode: 15, 0.0001 to 1
  gQ16@global:k init 1         // Q of each mode: 16, 0.0001 to 1
  gQ17@global:k init 1         // Q of each mode: 17, 0.0001 to 1
  gQ18@global:k init 1         // Q of each mode: 18, 0.0001 to 1
  gQ19@global:k init 1         // Q of each mode: 19, 0.0001 to 1
  gQ20@global:k init 1         // Q of each mode: 20, 0.0001 to 1
  gQ21@global:k init 1         // Q of each mode: 21, 0.0001 to 1
  gQ22@global:k init 1         // Q of each mode: 22, 0.0001 to 1
  gQ23@global:k init 1         // Q of each mode: 23, 0.0001 to 1
  gQ24@global:k init 1         // Q of each mode: 24, 0.0001 to 1

  // Amp sliders
  gAmp1@global:k init 1        // Amps, 0.0001 to 1
  gAmp2@global:k init 1        // Amplitude: 02, 0.0001 to 1
  gAmp3@global:k init 1        // Amplitude: 03, 0.0001 to 1
  gAmp4@global:k init 1        // Amplitude: 04, 0.0001 to 1
  gAmp5@global:k init 1        // Amplitude: 05, 0.0001 to 1
  gAmp6@global:k init 1        // Amplitude: 06, 0.0001 to 1
  gAmp7@global:k init 1        // Amplitude: 07, 0.0001 to 1
  gAmp8@global:k init 1        // Amplitude: 08, 0.0001 to 1
  gAmp9@global:k init 1        // Amplitude: 09, 0.0001 to 1
  gAmp10@global:k init 1       // Amplitude: 10, 0.0001 to 1
  gAmp11@global:k init 1       // Amplitude: 11, 0.0001 to 1
  gAmp12@global:k init 1       // Amplitude: 12, 0.0001 to 1
  gAmp13@global:k init 1       // Amplitude: 13, 0.0001 to 1
  gAmp14@global:k init 1       // Amplitude: 14, 0.0001 to 1
  gAmp15@global:k init 1       // Amplitude: 15, 0.0001 to 1
  gAmp16@global:k init 1       // Amplitude: 16, 0.0001 to 1
  gAmp17@global:k init 1       // Amplitude: 17, 0.0001 to 1
  gAmp18@global:k init 1       // Amplitude: 18, 0.0001 to 1
  gAmp19@global:k init 1       // Amplitude: 19, 0.0001 to 1
  gAmp20@global:k init 1       // Amplitude: 20, 0.0001 to 1
  gAmp21@global:k init 1       // Amplitude: 21, 0.0001 to 1
  gAmp22@global:k init 1       // Amplitude: 22, 0.0001 to 1
  gAmp23@global:k init 1       // Amplitude: 23, 0.0001 to 1
  gAmp24@global:k init 1       // Amplitude: 24, 0.0001 to 1

  trig1:k = changed(gsound)    // if sound choice changes generate a momentary '1' (bang)
  if trig1=1 then
  reinit RESTART
  endif
RESTART:
  if i(gsound) == 0 then       // Single
  iBase:i = 0.5077195          // 330
  iQ:i = 0.6666600             // 1000
  elseif i(gsound) == 1 then   // Dahina
  iBase = 0.3648900            // 150
  iQ = 0.2329580               // 50
  elseif i(gsound) == 2 then   // Banyan
  iBase = 0.5183400            // 350
  iQ = 0.5491000               // 444
  elseif i(gsound) == 3 then   // Xylophone
  iBase = 0.3765900            // 160
  iQ = 0.4336500               // 200
  elseif i(gsound) == 4 then   // Tibetan Bowl (180mm)
  iBase = 0.4350800            // 221
  iQ = 0.7808000               // 2200
  elseif i(gsound) == 5 then   // Spinel Sphere
  iBase = 0.7079800            // 997.25
  iQ = 0.3010000               // 80
  elseif i(gsound) == 6 then   // Pot Lid
  iBase = 0.4574400            // 250
  iQ = 0.7254200               // 1500
  elseif i(gsound) == 7 then   // Red Cedar Wood Plate
  iBase = 0.6439000            // 700
  iQ = 0.3333200               // 100
  elseif i(gsound) == 8 then   // Tubular Bell
  iBase = 0.5585450            // 437
  iQ = 0.7669800               // 2000
  elseif i(gsound) == 9 then   // Redwood Wood Plate
  iBase = 0.7084800            // 1000
  iQ = 0.3333200               // 100
  elseif i(gsound) == 10 then  // Douglas Fir Wood Plate
  iBase = 0.7415300            // 1200
  iQ = 0.3920000               // 150
  elseif i(gsound) == 11 then  // Uniform Wooden Bar
  iBase = 0.6439000            // 700
  iQ = 0.4923900               // 300
  elseif i(gsound) == 12 then  // Uniform Aluminium Bar
  iBase = 0.5060400            // 327
  iQ = 0.6666600               // 1000
  elseif i(gsound) == 13 then  // Vibraphone 1
  iBase = 0.5598000            // 440
  iQ = 0.7669800               // 2000
  elseif i(gsound) == 14 then  // Vibraphone 2
  iBase = 0.5598000            // 440
  iQ = 0.7669800               // 2000
  elseif i(gsound) == 15 then  // Chalandi Plates
  iBase = 0.2049000            // 62
  iQ = 0.5662750               // 500
  elseif i(gsound) == 16 then  // Tibetan Bowl (152mm)
  iBase = 0.4987000            // 314
  iQ = 0.7808000               // 2200
  elseif i(gsound) == 17 then  // Tibetan Bowl (140mm)
  iBase = 0.5928300            // 528
  iQ = 0.7808000               // 2200
  elseif i(gsound) == 18 then  // Wine Glass
  iBase = 0.7048270            // 980
  iQ = 0.7253370               // 1500
  elseif i(gsound) == 19 then  // Small Hand Bell
  iBase = 0.7577000            // 1312
  iQ = 0.7992690               // 2500
  elseif i(gsound) == 20 then  // User
  iBase = 0.7577000            // User value
  iQ = 0.7992690               // User value
  endif

  galgfn@global:i = grtos1 + i(gsound) // modal algorithm function table number
  gimodes@global:i = ftlen(galgfn) // find the number of modes in current instrument from function table

  event_i "i", 11, 0, 0.01, iBase, iQ, gimodes
  endif
endin

instr 11                       // outvalue_i

  turnoff
endin

instr 12                       // init
  // Init of Modal Ratios

  // Init of Q sliders

  // Init of Amp  Ratios

endin

instr 99                       // write values to tables
  // define macro containing code for writing gui variables into table

  tablew gkQ1, 1 - 1, giQs
  tablew gAmp1, 1 - 1, gAmps
  tablew grto1, 1 - 1, grtos21
  tablew gkQ2, 2 - 1, giQs
  tablew gAmp2, 2 - 1, gAmps
  tablew grto2, 2 - 1, grtos21
  tablew gkQ3, 3 - 1, giQs
  tablew gAmp3, 3 - 1, gAmps
  tablew grto3, 3 - 1, grtos21
  tablew gkQ4, 4 - 1, giQs
  tablew gAmp4, 4 - 1, gAmps
  tablew grto4, 4 - 1, grtos21
  tablew gkQ5, 5 - 1, giQs
  tablew gAmp5, 5 - 1, gAmps
  tablew grto5, 5 - 1, grtos21
  tablew gkQ6, 6 - 1, giQs
  tablew gAmp6, 6 - 1, gAmps
  tablew grto6, 6 - 1, grtos21
  tablew gkQ7, 7 - 1, giQs
  tablew gAmp7, 7 - 1, gAmps
  tablew grto7, 7 - 1, grtos21
  tablew gkQ8, 8 - 1, giQs
  tablew gAmp8, 8 - 1, gAmps
  tablew grto8, 8 - 1, grtos21
  tablew gkQ9, 9 - 1, giQs
  tablew gAmp9, 9 - 1, gAmps
  tablew grto9, 9 - 1, grtos21
  tablew gQ10, 10 - 1, giQs
  tablew gAmp10, 10 - 1, gAmps
  tablew grto10, 10 - 1, grtos21
  tablew gQ11, 11 - 1, giQs
  tablew gAmp11, 11 - 1, gAmps
  tablew grto11, 11 - 1, grtos21
  tablew gQ12, 12 - 1, giQs
  tablew gAmp12, 12 - 1, gAmps
  tablew grto12, 12 - 1, grtos21
  tablew gQ13, 13 - 1, giQs
  tablew gAmp13, 13 - 1, gAmps
  tablew grto13, 13 - 1, grtos21
  tablew gQ14, 14 - 1, giQs
  tablew gAmp14, 14 - 1, gAmps
  tablew grto14, 14 - 1, grtos21
  tablew gQ15, 15 - 1, giQs
  tablew gAmp15, 15 - 1, gAmps
  tablew grto15, 15 - 1, grtos21
  tablew gQ16, 16 - 1, giQs
  tablew gAmp16, 16 - 1, gAmps
  tablew grto16, 16 - 1, grtos21
  tablew gQ17, 17 - 1, giQs
  tablew gAmp17, 17 - 1, gAmps
  tablew grto17, 17 - 1, grtos21
  tablew gQ18, 18 - 1, giQs
  tablew gAmp18, 18 - 1, gAmps
  tablew grto18, 18 - 1, grtos21
  tablew gQ19, 19 - 1, giQs
  tablew gAmp19, 19 - 1, gAmps
  tablew grto19, 19 - 1, grtos21
  tablew gQ20, 20 - 1, giQs
  tablew gAmp20, 20 - 1, gAmps
  tablew grto20, 20 - 1, grtos21
  tablew gQ21, 21 - 1, giQs
  tablew gAmp21, 21 - 1, gAmps
  tablew grto21, 21 - 1, grtos21
  tablew gQ22, 22 - 1, giQs
  tablew gAmp22, 22 - 1, gAmps
  tablew grto22, 22 - 1, grtos21
  tablew gQ23, 23 - 1, giQs
  tablew gAmp23, 23 - 1, gAmps
  tablew grto23, 23 - 1, grtos21
  tablew gQ24, 24 - 1, giQs
  tablew gAmp24, 24 - 1, gAmps
  tablew grto24, 24 - 1, grtos21
endin

instr 1                        // MIDI activated instrument
  amp:k init 1                 // constant strike amplitude
  pulse:a = mpulse(amp, 0)     // strike impulse
  cfoct:i = 8 + p5 * (13 - (8)) / 127 // set cutoff frequency for filtering strike impulse according to key velocity
  pulse = butlp(pulse, cpsoct(cfoct)) // filter strike impulse

  base:i = cpsmidinn(p4)       // base frequency for mode resonators derived from MIDI note number
  icount:i = 1                 // initialize counter used inb counting out the required number of modes
  modemodulei pulse, base, icount, galgfn, gimodes // CALL modemodule USER DEFINED OPCODE
  aout:a = zar(0)              // read from accumulated ZAK channel
  dur:i = (i(gkQ) / base) * 2  // estimate note duration
  xtratim dur                  // extend note beyond MIDI note off
  aout = (aout * gOutGain) / gimodes

  if gDopOn=1 then             // IF 'Doppler' SWITCH IS 'ON'...
  a1:a, a2:a dopplerUDO aout, gDopRate, gDopDep, gPanDep // CALL 'dopplerUDO' UDO
  outs a1 * 3.3, a2 * 3.3      // send audio to outputs
  zawm a1 * gRvbSnd, 1         // send some of the audio to the reverb via ZAK patching (left channel)
  zawm a2 * gRvbSnd, 2         // send some of the audio to the reverb via ZAK patching (right channel)
  else                         // otherwise...
  outs aout * 3.3, aout * 3.3  // send audio to outputs
  zawm aout * gRvbSnd, 1       // send some of the audio to the reverb via ZAK patching (left channel)
  zawm aout * gRvbSnd, 2       // send some of the audio to the reverb via ZAK patching (right channel)
  endif                        // end of conditional branch
  zacl 0, 0
endin

instr 2                        // gui mode resonators instrument (calls a udo multiple times according to the number of modes in the selected mode algorithm)
  porttime:k = linseg:k(0, 0.01, 0.01) // create a ramping up envelope
  if ginput == 0 then
  // generate an impulse signal
  intvl:k = random:k(0.05, 0.3) // randomized interval between strikes
  amp:k init 1                 // constant strike amplitude
  pulse:a = mpulse(amp, intvl * (1 / gdensity)) // strike impulse
  cfoct:k = randomi:k(4, 12, 5) // randomize cutoff frequency for filtering strike impulse
  pulse = butlp(pulse, cpsoct(cfoct)) // filter strike impulse
  else
  pulse = pinkish(0.1)         // a pink noise signal
  PinkLP:k = portk(gPinkLP, porttime) // smooth gui slider variable
  PinkHP:k = portk(gPinkHP, porttime) // smooth gui slider variable
  pulse = butlp(pulse, PinkLP) // apply filter to pink noise signal
  pulse = buthp(pulse, PinkHP) // apply filter to pink noise signal
  endif

  base:k = portk(gbase, porttime) // apply portamento smoothing to gui slider variable

  trig:k = changed(gsound)     // if sound choice changes generate a momentary '1' (bang)
  if trig=1 then               // if a trigger has been generated...
  reinit RESTART               // begin a reinitialization pass from label restart
  endif                        // end of conditional branching
RESTART:                       // label 'restart'
  icount:i = 1                 // initialize counter used inb counting out the required number of modes
  modemodule pulse, base, icount, galgfn, gimodes // CALL modemodule USER DEFINED OPCODE
  aout:a = zar(0)              // read from accumulated ZAK channel
  aout = (aout * gOutGain) / gimodes // RESCALE AMPLITUDE OF AUDIO SIGNAL ACCORDING TO NUMBER OF MODES PRESENT AND RESCALE ALSO ACCORDING TO 'Output Gain' SLIDER
  rireturn                     // return from reinitialization pass
  if gDopOn=1 then             // IF 'Doppler' SWITCH IS 'ON'...
  a1:a, a2:a dopplerUDO aout, gDopRate, gDopDep, gPanDep // CALL 'dopplerUDO' UDO
  outs a1 * 3.3, a2 * 3.3      // send audio to outputs
  zawm a1 * gRvbSnd, 1         // send some of the audio to the reverb via ZAK patching (left channel)
  zawm a2 * gRvbSnd, 2         // send some of the audio to the reverb via ZAK patching (right channel)
  else                         // otherwise...
  outs aout * 3.3, aout * 3.3  // send audio to outputs
  zawm aout * gRvbSnd, 1       // send some of the audio to the reverb via ZAK patching (left channel)
  zawm aout * gRvbSnd, 2       // send some of the audio to the reverb via ZAK patching (right channel)
  endif                        // end of conditional branch
  zacl 0, 0                    // clear ZAK audio channels from 0 - 0
endin

instr 1000                     // reverb
  inL:a = zar(1)               // read in audio from ZAK channels
  inR:a = zar(2)               // read in audio from ZAK channels
  denorm inL, inR              // ...denormalize both channels of audio signal
  rvbL:a, rvbR:a reverbsr inL, inR, gRvbSze, 10000 // create reverberated signal (using udo defined above)
  outs rvbL * 3.3, rvbR * 3.3  // send audio to outputs
  zacl 1, 2                    // clear ZAK audio channels
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 10 0.0 14  // GUI
i 12 0.0 0.01  // INIT

i 99   0.0 14  // UPDATE FUNCTION TABLES FOR INDIVIDUAL Q CONTROL AND AMPLITUDE CONTROL
i 1000 0.0 14  // REVERB
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80

i 2 0 12
</CsScore>
</CsoundSynthesizer>
