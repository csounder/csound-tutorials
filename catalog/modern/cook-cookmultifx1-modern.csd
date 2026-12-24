<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-cookmultifx1-modern.csd: Effects on a Patch Bay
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

zakinit 30, 30
gecho@global:a init 0
instr 1                // Disk Input Mono
  levl:i = p4          // Output level
  iout:i = p5          // Out
  a1:a = soundin("marimba.aif")
  zaw a1 * levl, iout
endin

instr 2                // Disk Input Stereo
  levl:i = p4          // Output level
  out1:i = p5          // Out 1
  out2:i = p6          // Out 2
  a1:a, a2:a soundin "beat1.aif"
  zaw a1 * levl, out1
  zaw a2 * levl, out2
endin

instr 4                // Ring Modulator with Osc
  levl:i = p4          // Output level
  in1:i = p5           // In
  out1:i = p6          // Out
  freq1:i = p7         // Start frequency
  freq2:i = p8         // End frequency
  wave:i = p9          // Waveform
  k1:k = expseg:k(freq1, p3, freq2)
  ain:a = zar(in1)
  a2:a = oscili:a(1, k1, wave)
  zaw ain * a2 * levl, out1
endin

instr 5                // S+H Using 'Reson' Filter
  levl:i = p4 / 200
  in1:i = p5
  out1:i = p6
  freq:i = p7
  dpth:i = p8 / 2
  rate:i = p9
  iseed:i = p10
  k1:k = randh:k(dpth, rate, iseed)
  k1 = k1 + dpth
  ain:a = zar(in1)
  res:a = reson(ain, freq + k1, (freq + k1) / 16)
  zaw res * levl, out1
endin

instr 6                // Moog VCF with LFO
  levl:i = p4          // Output level
  in1:i = p5           // In
  out1:i = p6          // Out
  freq:i = p7          // Freq
  depth:i = p8         // LFO depth
  rate:i = p9          // LFO rate
  wave:i = p10         // LFO waveform
  rez:i = p11          // Resonance
  ain:a = zar(in1)
  alfo:a = oscili:a(depth, rate, wave)
  alfo = alfo + depth
  vcf:a = moogvcf(ain, freq + alfo, rez, 32767)
  zaw vcf * levl, out1
endin

instr 7                // Moog VCF with Envelope Follower.
  levl:i = p4          // Output level
  in1:i = p5           // In
  out1:i = p6          // Out
  depth:i = p7         // Sweep depth
  rez:i = p8           // Resonance
  ain:a = zar(in1)
  a2:a = follow(ain, 0.025)
  a3:a = butterlp(a2, 25)
  vcf:a = moogvcf(ain, (a3 / 8) * depth, rez, 32767)
  zaw vcf * levl, out1
endin

instr 8                // Flanger
  levl:i = p4          // Output level
  in1:i = p5           // In
  iout:i = p6          // Out
  idelay:i = p7 / 1000 // Delay in ms
  rate:i = p8          // LFO rate
  depth:i = p9 / 2000  // LFO depth in ms
  wave:i = p10         // LFO waveform
  fdbk:i = p11         // Feedback
  dry:i = p12          // Dry signal level
  imax:i = (idelay + depth) * 2
  ain:a = zar(in1)
  alfo:a = oscili:a(depth, rate, wave)
  alfo = alfo + depth
  flng:a = flanger(ain, alfo + idelay, fdbk, imax)
  aout:a = (ain * dry + flng) * levl
  zaw aout, iout
endin

instr 9                // 'Reson' filter bank
  levl:i = p4 / 1000   // Output level
  in1:i = p5           // In
  out1:i = p6          // Out
  pitch1:i = (p7 < 20 ? cpspch(p7) : p7) // Filter 1 freq
  pitch2:i = (p8 < 20 ? cpspch(p8) : p8) // Filter 2 freq
  pitch3:i = (p9 < 20 ? cpspch(p9) : p9) // Filter 3 freq
  pitch4:i = (p10 < 20 ? cpspch(p10) : p10) // Filter 4 freq
  pitch5:i = (p11 < 20 ? cpspch(p11) : p11) // Filter 5 freq
  pitch6:i = (p12 < 20 ? cpspch(p12) : p12) // Filter 6 freq
  band:i = p13         // Filter bandwidth
  ain:a = zar(in1)
  res1:a = reson(ain, pitch1, band)
  res2:a = reson(ain, pitch2, band)
  res3:a = reson(ain, pitch3, band)
  res4:a = reson(ain, pitch4, band)
  res5:a = reson(ain, pitch5, band)
  res6:a = reson(ain, pitch6, band)
  aout:a = res1 + res2 + res3 + res4 + res5 + res6
  zaw aout * levl, out1
endin

instr 99               // Stereo Output
  levl:i = p4
  in1:i = p5
  in2:i = p6
  dclik:k = linseg:k(0, 0.002, levl, p3 - 0.004, levl, 0.002, 0)
  a1:a = zar(in1)
  a2:a = zar(in2)
  outs a1 * dclik, a2 * dclik
  zacl 1, 30
endin
</CsInstruments>
<CsScore>
// Mono Input
//  Strt Leng Levl Out
i 1 0.00 2.50 1.00 1
// Stereo Input
//    Strt  Leng  Levl  OutL  OutR
// i2 0.00  1.00  1.00  0     0
// Ring Modulator with VCO
//    Strt  Leng  Levl  In    Out   Freq1 Freq2 Wave
// I4 0.00  2.50  1.00  0     0     10    2000  1
// StepReson
//    Strt  Leng  Levl  In    Out   Freq  Depth Rate  Seed
// I5 0.00  2.50  0.50  0     0     500   500   16.0  0.50
// I5 0.00  2.50  0.50  0     0     500   500   17.0  0.99999
// LFO Filter
//  Strt Leng Levl In Out Freq Depth Rate Wave Rez
i 6 0.00 2.50 1.00 1  2   100  2000  0.50 4    0.85
// Env Filter
//    Strt  Leng  Levl  In    Out   Depth Rez
// I7 0.00  2.50  1.00  0     0     1.00  0.95
// Flanger - delay & depth in ms
//  Strt Leng Levl In Out Delay Rate Depth Wave Fdbk Dry
i 8 0.00 2.50 1.00 2  5   0.25  0.25 8.00  1    0.90 0.00
i 8 0.00 2.50 1.00 2  6   0.25  0.25 8.00  2    0.90 0.00
// Filter Bank - pitches can be cps or '10.00'
//  Strt Leng Levl In Out Ptch1 Ptch2 Ptch3 Ptch4 Ptch5 Ptch6 Bandwidth
i 9 0.00 2.50 1.00 5  7   220   342   489   568   610   720   10
i 9 0.00 2.50 1.00 6  8   222   340   488   566   612   425   10
// Stereo Output Mixer
//   Strt Leng Levl InL InR
i 99 0.00 2.50 0.50 5   6
e
</CsScore>
</CsoundSynthesizer>
