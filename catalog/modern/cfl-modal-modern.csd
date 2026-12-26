<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-modal-modern.csd: Modal
// Iain McCurdy, Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ;  Modal
// ; by Iain McCurdy
// ; Adapted for CsoundForLive by Colman O'Reilly
// ; www.csoundforlive.com
gkmodes@global:k init 0.5   // Number of modes, 0 to 50
gsound@global:k init 8      // Sound, 0 to 19
glfoamp@global:k init 0     // LFO: Amplitude, 0 to 50
glforate@global:k init 4.7  // LFO: Rate, 0 to 20
gkq@global:k init 0         // Filter: Q, 0 to 0.99
gcenttmp@global:k init 0    // Cents, -100 to 100
gsemi@global:k init 0       // Semitones, -12 to 12
gfqstart@global:k init 20000 // Filter: Start, 20 to 20000
gfqtime@global:k init 1     // Filter: Duration, 0.01 to 5
gfqend@global:k init 20000  // Filter: End, 20 to 20000
glfotype@global:k init 1    // LFO: Shape, 0 to 5
gatt@global:k init 0.001    // Envelope: Attack, 0.001 to 1
gdec@global:k init 1        // Envelope: Decay, 0 to 1
gsus@global:k init 1        // Envelope: Sustain, 0 to 1
grel@global:k init 0.3      // Envelope: Release, 0 to 1
gvoices@global:k init 12    // Number of voices, 1 to 16
gdelfo@global:k init 0.5    // LFO: Onset delay, 0 to 30
grto1_@global:k init 0      // Ratios: 01
grto1@global:k init 0
grto2_@global:k init 0      // Ratios: 02
grto2@global:k init 0
grto3_@global:k init 0      // Ratios: 03
grto3@global:k init 0
grto4_@global:k init 0      // Ratios: 04
grto4@global:k init 0
grto5_@global:k init 0      // Ratios: 05
grto5@global:k init 0
grto6_@global:k init 0      // Ratios: 06
grto6@global:k init 0
grto7_@global:k init 0      // Ratios: 07
grto7@global:k init 0
grto8_@global:k init 0      // Ratios: 08
grto8@global:k init 0
grto9_@global:k init 0      // Ratios: 09
grto9@global:k init 0
grto10_@global:k init 1000  // Ratios: 10, 0 to 5000
grto10@global:k init 1000
grto11_@global:k init 1100  // Ratios: 11, 0 to 5000
grto11@global:k init 1100
grto12_@global:k init 1200  // Ratios: 12, 0 to 5000
grto12@global:k init 1200
grto13_@global:k init 1300  // Ratios: 13, 0 to 5000
grto13@global:k init 1300
grto14_@global:k init 1400  // Ratios: 14, 0 to 5000
grto14@global:k init 1400
grto15_@global:k init 1500  // Ratios: 15, 0 to 5000
grto15@global:k init 1500
grto16_@global:k init 100   // Ratios: 16, 0 to 5000
grto16@global:k init 100
grto17_@global:k init 1700  // Ratios: 17, 0 to 5000
grto17@global:k init 1700
grto18_@global:k init 1800  // Ratios: 18, 0 to 5000
grto18@global:k init 1800
grto19_@global:k init 1900  // Ratios: 19, 0 to 5000
grto19@global:k init 1900
grto20_@global:k init 2000  // Ratios: 20, 0 to 5000
grto20@global:k init 2000
grto21_@global:k init 2100  // Ratios: 21, 0 to 5000
grto21@global:k init 2100
grto22_@global:k init 2200  // Ratios: 22, 0 to 5000
grto22@global:k init 2200
grto23_@global:k init 100   // Ratios: 23, 0 to 5000
grto23@global:k init 100
grto24_@global:k init 100   // Ratios: 24, 0 to 5000
grto24@global:k init 100
gkQ1@global:k init 1        // Q of each mode: 1, 0.01 to 1
gkQ2@global:k init 1        // Q of each mode: 2, 0.01 to 1
gkQ3@global:k init 1        // Q of each mode: 3, 0.01 to 1
gkQ4@global:k init 1        // Q of each mode: 4, 0.01 to 1
gkQ5@global:k init 1        // Q of each mode: 5, 0.01 to 1
gkQ6@global:k init 1        // Q of each mode: 6, 0.01 to 1
gkQ7@global:k init 1        // Q of each mode: 7, 0.01 to 1
gkQ8@global:k init 1        // Q of each mode: 8, 0.01 to 1
gkQ9@global:k init 1        // Q of each mode: 9, 0.01 to 1
gQ10@global:k init 1        // Q of each mode: 10, 0.01 to 1
gQ11@global:k init 1        // Q of each mode: 11, 0.01 to 1
gQ12@global:k init 1        // Q of each mode: 12, 0.01 to 1
gQ13@global:k init 1        // Q of each mode: 13, 0.01 to 1
gQ14@global:k init 1        // Q of each mode: 14, 0.01 to 1
gQ15@global:k init 1        // Q of each mode: 15, 0.01 to 1
gQ16@global:k init 1        // Q of each mode: 16, 0.01 to 1
gQ17@global:k init 1        // Q of each mode: 17, 0.01 to 1
gQ18@global:k init 1        // Q of each mode: 18, 0.01 to 1
gQ19@global:k init 1        // Q of each mode: 19, 0.01 to 1
gQ20@global:k init 1        // Q of each mode: 20, 0.01 to 1
gQ21@global:k init 1        // Q of each mode: 21, 0.01 to 1
gQ22@global:k init 1        // Q of each mode: 22, 0.01 to 1
gQ23@global:k init 1        // Q of each mode: 23, 0.01 to 1
gQ24@global:k init 1        // Q of each mode: 24, 0.01 to 1
gAmp1@global:k init 1       // Amplitude: 1, 0.01 to 1
gAmp2@global:k init 1       // Amplitude: 2, 0.01 to 1
gAmp3@global:k init 1       // Amplitude: 3, 0.01 to 1
gAmp4@global:k init 1       // Amplitude: 4, 0.01 to 1
gAmp5@global:k init 1       // Amplitude: 5, 0.01 to 1
gAmp6@global:k init 1       // Amplitude: 6, 0.01 to 1
gAmp7@global:k init 0       // Amplitude: 7, 0 to 1
gAmp8@global:k init 1       // Amplitude: 8, 0.01 to 1
gAmp9@global:k init 1       // Amplitude: 9, 0.01 to 1
gAmp10@global:k init 1      // Amplitude: 10, 0.01 to 1
gAmp11@global:k init 1      // Amplitude: 11, 0.01 to 1
gAmp12@global:k init 1      // Amplitude: 12, 0.01 to 1
gAmp13@global:k init 1      // Amplitude: 13, 0.01 to 1
gAmp14@global:k init 1      // Amplitude: 14, 0.01 to 1
gAmp15@global:k init 1      // Amplitude: 15, 0.01 to 1
gAmp16@global:k init 1      // Amplitude: 16, 0.01 to 1
gAmp17@global:k init 1      // Amplitude: 17, 0.01 to 1
gAmp18@global:k init 1      // Amplitude: 18, 0.01 to 1
gAmp19@global:k init 1      // Amplitude: 19, 0.01 to 1
gAmp20@global:k init 1      // Amplitude: 20, 0.01 to 1
gAmp21@global:k init 1      // Amplitude: 21, 0.01 to 1
gAmp22@global:k init 1      // Amplitude: 22, 0.01 to 1
gAmp23@global:k init 1      // Amplitude: 23, 0.01 to 1
gAmp24@global:k init 0.5    // Amplitude: 24, 0.01 to 1

zakinit 3, 3

gkQ@global:k init 0.0

turnon 2                    // actual per-mode table writer
turnon 22
gsine@global:i = ftgen(0, 0, 131072, 10, 1)

grtos1@global:i = ftgen(0, 0, 2, -2, 1, 1)
grtos2@global:i = ftgen(0, 0, -6, -2, 1, 2.89, 4.95, 6.99, 8.01, 9.02)
grtos3@global:i = ftgen(0, 0, -6, -2, 1, 2.0, 3.01, 4.01, 4.69, 5.63)
grtos4@global:i = ftgen(0, 0, -6, -2, 1, 3.932, 9.538, 16.688, 24.566, 31.147)
grtos5@global:i = ftgen(0, 0, -7, -2, 1, 2.77828, 5.18099, 8.16289, 11.66063, 15.63801, 19.99)
grtos6@global:i = ftgen(0, 0, -24, -2, 1, 1.026513174725, 1.4224916858532, 1.4478690202098, 1.4661959580455, 1.499452545408, 1.7891839345101, 1.8768994627782, 1.9645945254541, 1.9786543873113, 2.0334612432847, 2.1452852391916, 2.1561524686621, 2.2533435661294, 2.2905090816065, 2.3331798413917, 2.4567715528268, 2.4925556408289, 2.5661806088514, 2.6055768738808, 2.6692760296751, 2.7140956766436, 2.7543617293425, 2.7710411870043)
grtos7@global:i = ftgen(0, 0, -6, -2, 1, 3.2, 6.23, 6.27, 9.92, 14.15)
grtos8@global:i = ftgen(0, 0, -4, -2, 1, 1.47, 2.09, 2.56)
grtos9@global:i = ftgen(0, 0, -10, -2, 272 / 437, 538 / 437, 874 / 437, 1281 / 437, 1755 / 437, 2264 / 437, 2813 / 437, 3389 / 437, 4822 / 437, 5255 / 437)
grtos10@global:i = ftgen(0, 0, -4, -2, 1, 1.47, 2.11, 2.57)
grtos11@global:i = ftgen(0, 0, -4, -2, 1, 1.42, 2.11, 2.47)
grtos12@global:i = ftgen(0, 0, -6, -2, 1, 2.572, 4.644, 6.984, 9.723, 12)
grtos13@global:i = ftgen(0, 0, -6, -2, 1, 2.756, 5.423, 8.988, 13.448, 18.680)
grtos14@global:i = ftgen(0, 0, -6, -2, 1, 3.984, 10.668, 17.979, 23.679, 33.642)
grtos15@global:i = ftgen(0, 0, -6, -2, 1, 3.997, 9.469, 15.566, 20.863, 29.440)
grtos16@global:i = ftgen(0, 0, -5, -2, 1, 1.72581, 5.80645, 7.41935, 13.91935)
grtos17@global:i = ftgen(0, 0, -7, -2, 1, 2.66242, 4.83757, 7.51592, 10.64012, 14.21019, 18.14027)
grtos18@global:i = ftgen(0, 0, -5, -2, 1, 2.76515, 5.12121, 7.80681, 10.78409)
grtos19@global:i = ftgen(0, 0, -5, -2, 1, 2.32, 4.25, 6.63, 9.38)
grtos20@global:i = ftgen(0, 0, -22, -2, 1, 1.0019054878049, 1.7936737804878, 1.8009908536585, 2.5201981707317, 2.5224085365854, 2.9907012195122, 2.9940548780488, 3.7855182926829, 3.8061737804878, 4.5689024390244, 4.5754573170732, 5.0296493902439, 5.0455030487805, 6.0759908536585, 5.9094512195122, 6.4124237804878, 6.4430640243902, 7.0826219512195, 7.0923780487805, 7.3188262195122, 7.5551829268293)
grtos21@global:i = ftgen(0, 0, -24, -2, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24)
giQs@global:i = ftgen(0, 0, -24, -2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)
gAmps@global:i = ftgen(0, 0, -24, -2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)

opcode modemodule(ain:a, base:k, icount:i, algfn:i, modes:i):void
  rto:k = table:k(icount - 1, algfn)
  frq:k = rto * base

  if frq > 14000 || rto == 0 goto SKIP
  kQ:k = table:k(icount - 1, giQs)
  Amp:k = table:k(icount - 1, gAmps)
  a1:a = mode(ain, frq, gkQ * kQ)
  zawm a1 * Amp, 0
  icount = icount + 1
  if icount <= modes then
  modemodule ain, base, icount, algfn, modes
  endif
SKIP:
endop

opcode modemodulei(ain:a, base:k, icount:i, algfn:i, modes:i):void
  rto:i = table:i(icount - 1, algfn)
  frq:k = rto * base

  if frq > 14000 goto SKIP
  kQ:k = table:k(icount - 1, giQs)
  Amp:k = table:k(icount - 1, gAmps)
  a1:a = mode(ain, frq, gkQ * kQ)
  zawm a1 * Amp, 0
  icount = icount + 1
  if icount <= modes then
  modemodulei ain, base, icount, algfn, modes
  endif
SKIP:
endop
instr 1999                  // the end
  event_i "e", 0, 10
endin

instr 1

  trig:k = metro(100)
  if (trig == 1) then
  ginput@global:k = 0

  grto1 = grto1_ * 0.01
  grto2 = grto2_ * 0.01
  grto3 = grto3_ * 0.01
  grto4 = grto4_ * 0.01
  grto5 = grto5_ * 0.01
  grto6 = grto6_ * 0.01
  grto7 = grto7_ * 0.01
  grto8 = grto8_ * 0.01
  grto9 = grto9_ * 0.01
  grto10 = grto10_ * 0.01
  grto11 = grto11_ * 0.01
  grto12 = grto12_ * 0.01
  grto13 = grto13_ * 0.01
  grto14 = grto14_ * 0.01
  grto15 = grto15_ * 0.01
  grto16 = grto16_ * 0.01
  grto17 = grto17_ * 0.01
  grto18 = grto18_ * 0.01
  grto19 = grto19_ * 0.01
  grto20 = grto20_ * 0.01
  grto21 = grto21_ * 0.01
  grto22 = grto22_ * 0.01
  grto23 = grto23_ * 0.01
  grto24 = grto24_ * 0.01

  kbase:k = 440
  gbase@global:k = tonek(kbase, 20)
  kQ:k init 1000            // Q main, 10 to 9999
  gkQ = tonek(kQ, 20)

  gdensity@global:k = 10

  gOutGain@global:k = 0.7

  // Q sliders

  // Amp sliders

  trig1:k = changed(gsound)
  if trig1=1 then
  reinit RESTART
  endif
RESTART:
  if i(gsound) == 0 then
  iBase:i = 0.5077195
  iQ:i = 0.6666600
  elseif i(gsound) == 1 then
  iBase = 0.3648900
  iQ = 0.2329580
  elseif i(gsound) == 2 then
  iBase = 0.5183400
  iQ = 0.5491000
  elseif i(gsound) == 3 then
  iBase = 0.3765900
  iQ = 0.4336500
  elseif i(gsound) == 4 then
  iBase = 0.4350800
  iQ = 0.7808000
  elseif i(gsound) == 5 then
  iBase = 0.7079800
  iQ = 0.3010000
  elseif i(gsound) == 6 then
  iBase = 0.4574400
  iQ = 0.7254200
  elseif i(gsound) == 7 then
  iBase = 0.6439000
  iQ = 0.3333200
  elseif i(gsound) == 8 then
  iBase = 0.5585450
  iQ = 0.7669800
  elseif i(gsound) == 9 then
  iBase = 0.7084800
  iQ = 0.3333200
  elseif i(gsound) == 10 then
  iBase = 0.7415300
  iQ = 0.3920000
  elseif i(gsound) == 11 then
  iBase = 0.6439000
  iQ = 0.4923900
  elseif i(gsound) == 12 then
  iBase = 0.5060400
  iQ = 0.6666600
  elseif i(gsound) == 13 then
  iBase = 0.5598000
  iQ = 0.7669800
  elseif i(gsound) == 14 then
  iBase = 0.5598000
  iQ = 0.7669800
  elseif i(gsound) == 15 then
  iBase = 0.2049000
  iQ = 0.5662750
  elseif i(gsound) == 16 then
  iBase = 0.4987000
  iQ = 0.7808000
  elseif i(gsound) == 17 then
  iBase = 0.5928300
  iQ = 0.7808000
  elseif i(gsound) == 18 then
  iBase = 0.7048270
  iQ = 0.7253370
  elseif i(gsound) == 19 then
  iBase = 0.7577000
  iQ = 0.7992690
  elseif i(gsound) == 20 then
  iBase = 0.7577000
  iQ = 0.7992690
  endif

  galgfn@global:i = grtos1 + i(gsound)
  gimodes@global:i = ftlen(galgfn)

  endif
endin

instr 2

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

instr 3
  lfoamp:k = tonek(glfoamp, 10)
  lforate:k = tonek(glforate, 10)
  delfo:k = madsr:k(i(gdelfo), 0.001, 1, 1)
  ampfix:i = 2

  kamp:k init 1
  pulse:a = mpulse(kamp, 0)

  midinn:i = p4
  kcent:k = gcenttmp * 0.01
  base:k = cpsmidinn(midinn + gsemi + kcent)
  iamp:i = 1 * p5 / 127
  env:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  klfo:k = lfo:k(lfoamp * delfo, lforate, i(glfotype))
  filt:k = expseg:k(i(gfqstart), i(gfqtime), i(gfqend), 6000, i(gfqend))

  icount:i = 1
  modemodulei pulse, base + klfo, icount, galgfn, gimodes
  aout:a = zar(0)

  out1:a = (aout * gOutGain) / gimodes

  outA:a = moogladder(out1, filt, gkq)

  out1 = balance(outA, out1)
  outs (out1 * env * iamp * ampfix) * 2.3, (out1 * env * iamp * ampfix) * 2.3
  zacl 0, 0
endin

// ; Voice "Stealing" Instrument
instr 22
  kinstr:k init 3
  kactive:k = active:k(kinstr)
  if kactive > gvoices then
  turnoff2 kinstr, 1, 0
  endif
endin
</CsInstruments>
<CsScore>
i 1999 0 10  // stops after 10 seconds
i 1    0 7.5

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 0   0.57 48 100
i 3 0.6 0.57 55 80
i 3 1.2 0.57 60 90
i 3 1.8 0.57 63 85
i 3 2.4 0.57 67 95
i 3 3   0.57 72 110
i 3 3.6 0.57 70 90
i 3 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
