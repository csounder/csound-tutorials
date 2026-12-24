<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-vowel-filter-udo-modern.csd: A Vowel Filter in a UDO
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// value display boxes  label | width | height | x  | y

// sliders                  min   |  max | exp | type |   disp   | width | height | x  | y
gBWMlt@global:k init 1                                    // Bandwidths Multiply, 0.01 to 4

// xy panels     minx | maxx | miny | maxy | expx | expy | dispx | dispy | width | height | x | y
gkx@global:k init 0
gky@global:k init 1

// general_text_settings   size | font |  align | red | green | blue

// flbutbank  type | numx | numy | width | height | x | y | opcode
gvoice@global:k init 0

// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// text boxes            type | font | size | width | height | x |  y

// set initial values for valuators  value | handle

opcode vowel_filter(ain:a, kx:k, ky:k, BWMlt:k, ivoice:i):a
  // function tables storing data for various voice formants
  BFA:i = ftgentmp(0, 0, 8, -2, 600, 400, 250, 400, 350)  // freq
  BFE:i = ftgentmp(0, 0, 8, -2, 1040, 1620, 1750, 750, 600) // freq
  BFI:i = ftgentmp(0, 0, 8, -2, 2250, 2400, 2600, 2400, 2400) // freq
  BFO:i = ftgentmp(0, 0, 8, -2, 2450, 2800, 3050, 2600, 2675) // freq
  BFU:i = ftgentmp(0, 0, 8, -2, 2750, 3100, 3340, 2900, 2950) // freq

  BDbA:i = ftgentmp(0, 0, 8, -2, 0, 0, 0, 0, 0)           // dB
  BDbE:i = ftgentmp(0, 0, 8, -2, -7, -12, -30, -11, -20)  // dB
  BDbI:i = ftgentmp(0, 0, 8, -2, -9, -9, -16, -21, -32)   // dB
  BDbO:i = ftgentmp(0, 0, 8, -2, -9, -12, -22, -20, -28)  // dB
  BDbU:i = ftgentmp(0, 0, 8, -2, -20, -18, -28, -40, -36) // dB

  BBWA:i = ftgentmp(0, 0, 8, -2, 60, 40, 60, 40, 40)      // band width
  BBWE:i = ftgentmp(0, 0, 8, -2, 70, 80, 90, 80, 80)      // band width
  BBWI:i = ftgentmp(0, 0, 8, -2, 110, 100, 100, 100, 100) // band width
  BBWO:i = ftgentmp(0, 0, 8, -2, 120, 120, 120, 120, 120) // band width
  BBWU:i = ftgentmp(0, 0, 8, -2, 130, 120, 120, 120, 120) // band width
  // tenor
  TFA:i = ftgentmp(0, 0, 8, -2, 650, 400, 290, 400, 350)  // freq
  TFE:i = ftgentmp(0, 0, 8, -2, 1080, 1700, 1870, 800, 600) // freq
  TFI:i = ftgentmp(0, 0, 8, -2, 2650, 2600, 2800, 2600, 2700) // freq
  TFO:i = ftgentmp(0, 0, 8, -2, 2900, 3200, 3250, 2800, 2900) // freq
  TFU:i = ftgentmp(0, 0, 8, -2, 3250, 3580, 3540, 3000, 3300) // freq

  TDbA:i = ftgentmp(0, 0, 8, -2, 0, 0, 0, 0, 0)           // dB
  TDbE:i = ftgentmp(0, 0, 8, -2, -6, -14, -15, -10, -20)  // dB
  TDbI:i = ftgentmp(0, 0, 8, -2, -7, -12, -18, -12, -17)  // dB
  TDbO:i = ftgentmp(0, 0, 8, -2, -8, -14, -20, -12, -14)  // dB
  TDbU:i = ftgentmp(0, 0, 8, -2, -22, -20, -30, -26, -26) // dB

  TBWA:i = ftgentmp(0, 0, 8, -2, 80, 70, 40, 40, 40)      // band width
  TBWE:i = ftgentmp(0, 0, 8, -2, 90, 80, 90, 80, 60)      // band width
  TBWI:i = ftgentmp(0, 0, 8, -2, 120, 100, 100, 100, 100) // band width
  TBWO:i = ftgentmp(0, 0, 8, -2, 130, 120, 120, 120, 120) // band width
  TBWU:i = ftgentmp(0, 0, 8, -2, 140, 120, 120, 120, 120) // band width
  // counter tenor
  CTFA:i = ftgentmp(0, 0, 8, -2, 660, 440, 270, 430, 370) // freq
  CTFE:i = ftgentmp(0, 0, 8, -2, 1120, 1800, 1850, 820, 630) // freq
  CTFI:i = ftgentmp(0, 0, 8, -2, 2750, 2700, 2900, 2700, 2750) // freq
  CTFO:i = ftgentmp(0, 0, 8, -2, 3000, 3000, 3350, 3000, 3000) // freq
  CTFU:i = ftgentmp(0, 0, 8, -2, 3350, 3300, 3590, 3300, 3400) // freq

  TBDbA:i = ftgentmp(0, 0, 8, -2, 0, 0, 0, 0, 0)          // dB
  TBDbE:i = ftgentmp(0, 0, 8, -2, -6, -14, -24, -10, -20) // dB
  TBDbI:i = ftgentmp(0, 0, 8, -2, -23, -18, -24, -26, -23) // dB
  TBDbO:i = ftgentmp(0, 0, 8, -2, -24, -20, -36, -22, -30) // dB
  TBDbU:i = ftgentmp(0, 0, 8, -2, -38, -20, -36, -34, -30) // dB

  TBWA = ftgentmp(0, 0, 8, -2, 80, 70, 40, 40, 40)        // band width
  TBWE = ftgentmp(0, 0, 8, -2, 90, 80, 90, 80, 60)        // band width
  TBWI = ftgentmp(0, 0, 8, -2, 120, 100, 100, 100, 100)   // band width
  TBWO = ftgentmp(0, 0, 8, -2, 130, 120, 120, 120, 120)   // band width
  TBWU = ftgentmp(0, 0, 8, -2, 140, 120, 120, 120, 120)   // band width
  // alto
  AFA:i = ftgentmp(0, 0, 8, -2, 800, 400, 350, 450, 325)  // freq
  AFE:i = ftgentmp(0, 0, 8, -2, 1150, 1600, 1700, 800, 700) // freq
  AFI:i = ftgentmp(0, 0, 8, -2, 2800, 2700, 2700, 2830, 2530) // freq
  AFO:i = ftgentmp(0, 0, 8, -2, 3500, 3300, 3700, 3500, 2500) // freq
  AFU:i = ftgentmp(0, 0, 8, -2, 4950, 4950, 4950, 4950, 4950) // freq

  ADbA:i = ftgentmp(0, 0, 8, -2, 0, 0, 0, 0, 0)           // dB
  ADbE:i = ftgentmp(0, 0, 8, -2, -4, -24, -20, -9, -12)   // dB
  ADbI:i = ftgentmp(0, 0, 8, -2, -20, -30, -30, -16, -30) // dB
  ADbO:i = ftgentmp(0, 0, 8, -2, -36, -35, -36, -28, -40) // dB
  ADbU:i = ftgentmp(0, 0, 8, -2, -60, -60, -60, -55, -64) // dB

  ABWA:i = ftgentmp(0, 0, 8, -2, 50, 60, 50, 70, 50)      // band width
  ABWE:i = ftgentmp(0, 0, 8, -2, 60, 80, 100, 80, 60)     // band width
  ABWI:i = ftgentmp(0, 0, 8, -2, 170, 120, 120, 100, 170) // band width
  ABWO:i = ftgentmp(0, 0, 8, -2, 180, 150, 150, 130, 180) // band width
  ABWU:i = ftgentmp(0, 0, 8, -2, 200, 200, 200, 135, 200) // band width
  // soprano
  SFA:i = ftgentmp(0, 0, 8, -2, 800, 350, 270, 450, 325)  // freq
  SFE:i = ftgentmp(0, 0, 8, -2, 1150, 2000, 2140, 800, 700) // freq
  SFI:i = ftgentmp(0, 0, 8, -2, 2900, 2800, 2950, 2830, 2700) // freq
  SFO:i = ftgentmp(0, 0, 8, -2, 3900, 3600, 3900, 3800, 3800) // freq
  SFU:i = ftgentmp(0, 0, 8, -2, 4950, 4950, 4950, 4950, 4950) // freq

  SDbA:i = ftgentmp(0, 0, 8, -2, 0, 0, 0, 0, 0)           // dB
  SDbE:i = ftgentmp(0, 0, 8, -2, -6, -20, -12, -11, -16)  // dB
  SDbI:i = ftgentmp(0, 0, 8, -2, -32, -15, -26, -22, -35) // dB
  SDbO:i = ftgentmp(0, 0, 8, -2, -20, -40, -26, -22, -40) // dB
  SDbU:i = ftgentmp(0, 0, 8, -2, -50, -56, -44, -50, -60) // dB

  SBWA:i = ftgentmp(0, 0, 8, -2, 80, 60, 60, 70, 50)      // band width
  SBWE:i = ftgentmp(0, 0, 8, -2, 90, 90, 90, 80, 60)      // band width
  SBWI:i = ftgentmp(0, 0, 8, -2, 120, 100, 100, 100, 170) // band width
  SBWO:i = ftgentmp(0, 0, 8, -2, 130, 150, 120, 130, 180) // band width
  SBWU:i = ftgentmp(0, 0, 8, -2, 140, 200, 120, 135, 200) // band width

  // a text macro is defined that will be the code for deriving data for each formant. a macro is used to avoid having to using code repetition and to easier faciclitate code modification

  // reading data for formants (macros implemented)
  freq1_U:k = tablei:k(kx * 2, BFA + (ivoice * 15) + 1 - 1)
  freq1_L:k = tablei:k((1 - kx) + 3, BFA + (ivoice * 15) + 1 - 1)
  freq1:k = ntrpol:k(freq1_L, freq1_U, ky)
  dbamp1_U:k = tablei:k(kx * 2, BDbA + (ivoice * 15) + 1 - 1)
  dbamp1_L:k = tablei:k((1 - kx) + 3, BDbA + (ivoice * 15) + 1 - 1)
  dbamp1:k = ntrpol:k(dbamp1_L, dbamp1_U, ky)
  bw1_U:k = tablei:k(kx * 2, BBWA + (ivoice * 15) + 1 - 1)
  bw1_L:k = tablei:k((1 - kx) + 3, BBWA + (ivoice * 15) + 1 - 1)
  bw1:k = ntrpol:k(bw1_L, bw1_U, ky)
  freq2_U:k = tablei:k(kx * 2, BFA + (ivoice * 15) + 2 - 1)
  freq2_L:k = tablei:k((1 - kx) + 3, BFA + (ivoice * 15) + 2 - 1)
  freq2:k = ntrpol:k(freq2_L, freq2_U, ky)
  dbamp2_U:k = tablei:k(kx * 2, BDbA + (ivoice * 15) + 2 - 1)
  dbamp2_L:k = tablei:k((1 - kx) + 3, BDbA + (ivoice * 15) + 2 - 1)
  dbamp2:k = ntrpol:k(dbamp2_L, dbamp2_U, ky)
  bw2_U:k = tablei:k(kx * 2, BBWA + (ivoice * 15) + 2 - 1)
  bw2_L:k = tablei:k((1 - kx) + 3, BBWA + (ivoice * 15) + 2 - 1)
  bw2:k = ntrpol:k(bw2_L, bw2_U, ky)
  freq3_U:k = tablei:k(kx * 2, BFA + (ivoice * 15) + 3 - 1)
  freq3_L:k = tablei:k((1 - kx) + 3, BFA + (ivoice * 15) + 3 - 1)
  freq3:k = ntrpol:k(freq3_L, freq3_U, ky)
  dbamp3_U:k = tablei:k(kx * 2, BDbA + (ivoice * 15) + 3 - 1)
  dbamp3_L:k = tablei:k((1 - kx) + 3, BDbA + (ivoice * 15) + 3 - 1)
  dbamp3:k = ntrpol:k(dbamp3_L, dbamp3_U, ky)
  bw3_U:k = tablei:k(kx * 2, BBWA + (ivoice * 15) + 3 - 1)
  bw3_L:k = tablei:k((1 - kx) + 3, BBWA + (ivoice * 15) + 3 - 1)
  bw3:k = ntrpol:k(bw3_L, bw3_U, ky)
  freq4_U:k = tablei:k(kx * 2, BFA + (ivoice * 15) + 4 - 1)
  freq4_L:k = tablei:k((1 - kx) + 3, BFA + (ivoice * 15) + 4 - 1)
  freq4:k = ntrpol:k(freq4_L, freq4_U, ky)
  dbamp4_U:k = tablei:k(kx * 2, BDbA + (ivoice * 15) + 4 - 1)
  dbamp4_L:k = tablei:k((1 - kx) + 3, BDbA + (ivoice * 15) + 4 - 1)
  dbamp4:k = ntrpol:k(dbamp4_L, dbamp4_U, ky)
  bw4_U:k = tablei:k(kx * 2, BBWA + (ivoice * 15) + 4 - 1)
  bw4_L:k = tablei:k((1 - kx) + 3, BBWA + (ivoice * 15) + 4 - 1)
  bw4:k = ntrpol:k(bw4_L, bw4_U, ky)
  freq5_U:k = tablei:k(kx * 2, BFA + (ivoice * 15) + 5 - 1)
  freq5_L:k = tablei:k((1 - kx) + 3, BFA + (ivoice * 15) + 5 - 1)
  freq5:k = ntrpol:k(freq5_L, freq5_U, ky)
  dbamp5_U:k = tablei:k(kx * 2, BDbA + (ivoice * 15) + 5 - 1)
  dbamp5_L:k = tablei:k((1 - kx) + 3, BDbA + (ivoice * 15) + 5 - 1)
  dbamp5:k = ntrpol:k(dbamp5_L, dbamp5_U, ky)
  bw5_U:k = tablei:k(kx * 2, BBWA + (ivoice * 15) + 5 - 1)
  bw5_L:k = tablei:k((1 - kx) + 3, BBWA + (ivoice * 15) + 5 - 1)
  bw5:k = ntrpol:k(bw5_L, bw5_U, ky)

  BPF1:a = butbp(ain, freq1, bw1 * BWMlt)                 // formant 1
  BPF2:a = butbp(ain, freq2, bw1 * BWMlt)                 // formant 2
  BPF3:a = butbp(ain, freq3, bw1 * BWMlt)                 // formant 3
  BPF4:a = butbp(ain, freq4, bw1 * BWMlt)                 // formant 4
  BPF5:a = butbp(ain, freq5, bw1 * BWMlt)                 // formant 5

  // formants are mixed and multiplied both by intensity values derived from tables
  Mix:a = sum:a(BPF1 * (ampdbfs(dbamp1)), BPF2 * (ampdbfs(dbamp2)), BPF3 * (ampdbfs(dbamp3)), BPF4 * (ampdbfs(dbamp4)), BPF5 * (ampdbfs(dbamp5)))

  xout Mix
endop

instr 1
  sig:a = pinkish(1)
  iporttime:i = 0.1
  kporttime:k = linseg:k(0, 0.001, iporttime, 1, iporttime) // portamento time
  kx:k = portk(gkx, kporttime)
  ky:k = portk(gky, kporttime)

  trig:k = changed(gvoice)
  if trig == 1 then
  reinit update
  endif
update:
  aout:a = vowel_filter(sig, kx, ky, gBWMlt, i(gvoice))
  rireturn
  outall aout * 7.1
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
