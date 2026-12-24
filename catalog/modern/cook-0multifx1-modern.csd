<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-0multifx1-modern.csd: Effects on a Patch Bay, First Version
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 8193, 9, 1, 1, 180)  // Sine inv
Tab3@global:i = ftgen(3, 0, 8193, 7, 1, 4096, -1, 4096, 1)  // Tri
Tab4@global:i = ftgen(4, 0, 8193, 7, -1, 4096, 1, 4096, -1)  // Tri inv
Tab5@global:i = ftgen(5, 0, 8193, 10, 1, 0, 0, 0, 0, 0, .14)  // Fast and slow sines
Tab10@global:i = ftgen(10, 0, 8193, 9, .5, 1, 0)  // 1/2 Sine

zakinit 50, 1
instr 01              // Input Mono
  levl:i = p4         // Output level
  iout:i = p5         // Out
  a1:a = soundin(p6)
  zaw a1 * levl, iout
endin

instr 02              // Input Stereo
  levl:i = p4         // Output level
  out1:i = p5         // Out 1
  out2:i = p6         // Out 2
  a1:a, a2:a soundin p7
  zaw a1 * levl, out1
  zaw a2 * levl, out2
endin

instr 03              // Phaser
  levl:i = p4         // Output level
  in1:i = p5          // In
  iout:i = p6         // Out
  freq:i = p7         // Initial frequency
  depth:i = p8 / 2    // LFO depth
  rate:i = p9         // LFO rate
  iphase:i = p8 / 360 // LFO phase in degrees
  fdbk:i = p10        // Feedback
  num:i = p11         // Number of stages
  mix:i = p12         // Mix: 0=Input 1=Output
  ain:a = zar(in1)
  klfo:k = oscili:k(depth, rate, 2, iphase)
  klfo = klfo + depth
  aphase:a = phaser1(ain, freq + klfo, num, fdbk)
  zawm (ain * (1 - mix) + aphase * mix) * levl, iout
endin

instr 04              // Ring Modulator with Sweep Osc
  levl:i = p4         // Output level
  in1:i = p5          // In
  out1:i = p6         // Out
  freq1:i = p7        // Start frequency
  freq2:i = p8        // End frequency
  wave:i = p9         // Waveform
  sweep:k = expseg:k(freq1, p3, freq2)
  ain:a = zar(in1)
  osc:a = oscili:a(1, sweep, wave)
  zaw ain * osc * levl, out1
endin

instr 05              // S&H Driven Reson Filter
  levl:i = p4 / 200
  in1:i = p5
  out1:i = p6
  freq:i = p7
  dpth:i = p8 / 2
  rate:i = p9
  iseed:i = rnd(1)
  k1:k = randh:k(dpth, rate, iseed)
  k1 = k1 + dpth
  ain:a = zar(in1)
  res:a = reson(ain, freq + k1, (freq + k1) / 16)
  zaw res * levl, out1
endin

instr 06              // Moog VCF with LFO
  levl:i = p4         // Output level
  in1:i = p5          // In
  out1:i = p6         // Out
  freq:i = p7         // Freq
  depth:i = p8        // LFO depth
  rate:i = p9         // LFO rate
  wave:i = p10        // LFO waveform
  rez:i = p11         // Resonance
  ain:a = zar(in1)
  alfo:a = oscili:a(depth, rate, wave)
  alfo = alfo + depth
  vcf:a = moogvcf(ain, freq + alfo, rez, 32767)
  zaw vcf * levl, out1
endin

instr 07              // Moog VCF with Envelope Follower.
  levl:i = p4         // Output level
  in1:i = p5          // In
  out1:i = p6         // Out
  depth:i = p7        // Sweep depth
  rez:i = p8          // Resonance
  ain:a = zar(in1)
  a2:a = follow(ain, 0.025)
  a3:a = butterlp(a2, 25)
  vcf:a = moogvcf(ain, (a3 / 8) * depth, rez, 32767)
  zaw vcf * levl, out1
endin

instr 08              // Flanger
  levl:i = p4         // Output level
  in1:i = p5          // In
  iout:i = p6         // Out
  idelay:i = p7 / 1000 // Delay in ms
  depth:i = p8 / 2000 // LFO depth in ms
  rate:i = p9         // LFO rate
  wave:i = p10        // LFO waveform
  fdbk:i = p11        // Feedback
  dry:i = p12         // Dry signal level
  imax:i = (idelay + depth) * 2
  ain:a = zar(in1)
  alfo:a = oscili:a(depth, rate, wave)
  alfo = alfo + depth
  flng:a = flanger(ain, alfo + idelay, fdbk, imax)
  aout:a = (ain * dry + flng) * levl
  zaw aout, iout
endin

instr 09              // 'Reson' filter bank
  levl:i = p4 / 1000  // Output level
  in1:i = p5          // In
  out1:i = p6         // Out
  pitch1:i = (p07 < 20 ? cpspch(p07) : p07) // Filter 1 freq
  pitch2:i = (p08 < 20 ? cpspch(p08) : p08) // Filter 2 freq
  pitch3:i = (p09 < 20 ? cpspch(p09) : p09) // Filter 3 freq
  pitch4:i = (p10 < 20 ? cpspch(p10) : p10) // Filter 4 freq
  pitch5:i = (p11 < 20 ? cpspch(p11) : p11) // Filter 5 freq
  pitch6:i = (p12 < 20 ? cpspch(p12) : p12) // Filter 6 freq
  band:i = p13        // Filter bandwidth
  ain:a = zar(in1)
  res1:a = reson(ain, pitch1, band)
  res2:a = reson(ain, pitch2, band)
  res3:a = reson(ain, pitch3, band)
  res4:a = reson(ain, pitch4, band)
  res5:a = reson(ain, pitch5, band)
  res6:a = reson(ain, pitch6, band)
  aout:a = sum:a(res1, res2, res3, res4, res5, res6)
  zaw aout * levl, out1
endin

instr 10              // Mixer
  levl:i = p4         // Output level
  sig1:a = zar(p5)    // Signal input 1
  sig2:a = zar(p6)    // Signal input 2
  sig3:a = zar(p7)    // Signal input 3
  sig4:a = zar(p8)    // Signal input 4
  mix:a = sum:a(sig1, sig2, sig3, sig4) // Mix input signals
  zaw mix * levl, p9  // Output
endin

instr 99              // Stereo Output
  levl:i = p4 * 0.4
  in1:i = p5
  in2:i = p6
  dclick:k = linseg:k(0, 0.002, levl, p3 - 0.004, levl, 0.002, 0)
  a1:a = zar(in1)
  a2:a = zar(in2)
  outs a1 * dclick, a2 * dclick
  zacl 1, 50
endin
</CsInstruments>
<CsScore>
// Mono Input
//  Strt Leng Levl Out Input
i 1 0.00 1.47 1.00 01  "dl_break1.aif"
// Stereo Input
//      Strt  Leng  Levl  OutL  OutR  Input
// i02   0.00  0.00  10.00  00    00   "dl_break1.aif"
// Phaser
//  Strt Leng Levl In Out Freq Depth Rate Phase Fdbk Stage Mix
i 3 0.00 1.00 1.00 01 03  0100 7500  0.66 0180  0.50 06    0.50
// Ring Mod
//      Strt  Leng  Levl  In    Out   Freq1 Freq2 Wave
// I04   0.00  0.00  1.00  00    00    20.0  2000  01
// StepReson
//  Strt Leng Levl In Out Freq Depth Rate
i 5 0.00 1.47 0.75 01 05  0450 1000  16.0
i 5 0.00 1.47 0.75 01 06  0500 1000  17.0
// LFO Filter
//      Strt  Leng  Levl  In    Out   Freq  Depth Rate  Wave  Rez
// I06   0.00  0.00  1.00  00    00    0100  2000  0.50  04    0.92
// Env Filter
//      Strt  Leng  Levl  In    Out   Depth Rez
// I07   0.00  0.00  1.00  00    00    1.00  0.95
// Flanger
//  Strt Leng Levl In Out Delay Depth Rate Wave Fdbk Dry
i 8 0.00 1.47 1.00 03 05  0.25  5.75  0.90 03   0.00 0.71
i 8 0.00 1.47 1.00 03 06  0.25  5.75  0.90 04   0.00 0.71
// Filter Bank
//      Strt  Leng  Levl  In    Out   Ptch1 Ptch2 Ptch3 Ptch4 Ptch5 Ptch6 Band
// I09   0.00  0.00  1.00  00    00     0220  0342  0489  0568  0610  0720  10.0
// I09   0.00  0.00  1.00  00    00     0222  0340  0488  0566  0612  0425  10.0
// Mixer
//      Strt  Leng  Levl  In    In    In    In    Out
// I10   0.00  0.00  1.00  00    00    00    00    00
// Output
//   Strt Leng Levl InL InR
i 99 0.00 1.47 0.40 05  06
</CsScore>
</CsoundSynthesizer>
