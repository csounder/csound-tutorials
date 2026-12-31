<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-waveshaper1-modern.csd: Two Waveshapers with Mixed Tables
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1025, 7, -1, 1024, 1)  // No effect
Tab2@global:i = ftgen(2, 0, 1025, 7, 1, 1024, -1)  // Inverter
Tab3@global:i = ftgen(3, 0, 1025, 7, 0, 512, 0, 512, 1)  // + 1/2 wave rectifier
Tab4@global:i = ftgen(4, 0, 1025, 7, -1, 512, 0, 512, 0)  // 1/2 wave rectifier
Tab5@global:i = ftgen(5, 0, 1025, 7, 1, 512, 0, 512, 1)  // Full wave rectifier
Tab6@global:i = ftgen(6, 0, 1025, -7, 1, 1024, 1)  // + DC offset
Tab7@global:i = ftgen(7, 0, 1025, -7, -1, 1024, -1)  // DC offset
Tab8@global:i = ftgen(8, 0, 1025, -7, -1, 512, 0, 256, .5, 256, .5)  // Unipolar clipping distortion
Tab9@global:i = ftgen(9, 0, 1025, 7, 0, 512, 1, 0, -1, 512, 0)  // 2's complement distortion
Tab10@global:i = ftgen(10, 0, 1025, 17, 0, 0, 205, 1, 410, 2, 615, 3, 820, 4)  // 5 Step staircase
Tab11@global:i = ftgen(11, 0, 1025, 17, 0, 0, 128, 1, 256, 2, 384, 3, 512, 4, 640, 5, 768, 6, 896, 7)  // 8 Step staircase
Tab12@global:i = ftgen(12, 0, 1025, 8, -1, 12, -.99, 1000, .99, 12, 1)  // Gentle distortion
Tab13@global:i = ftgen(13, 0, 1025, 8, -1, 256, -.55, 256, 0, 256, .45, 256, 1)  // Valve distortion
Tab14@global:i = ftgen(14, 0, 1025, 13, 1, 1, 0, 2, 2, 1)  // Nice Distortion
Tab15@global:i = ftgen(15, 0, 1025, 13, 1, 1, 0, 10, .1)  // Slight 2nd harmonic
Tab16@global:i = ftgen(16, 0, 1025, 7, -1, 384, 0, 256, 0, 384, 1)  // Crossover distortion
Tab17@global:i = ftgen(17, 0, 1025, -7, -.5, 256, -.5, 512, .5, 256, .5)  // Hard clipping distortion
Tab18@global:i = ftgen(18, 0, 1025, 7, -1, 500, 0, 6, -1, 12, 1, 6, 0, 500, 1)  // Zero crossing spike
Tab19@global:i = ftgen(19, 0, 1025, 7, -1, 512, 0, 100, .2, 2, 0, 410, 1)  // Linear discontinuous
Tab20@global:i = ftgen(20, 0, 1025, 7, -1, 128, -.75, 0, 0, 256, 0, 0, -.25, 256, .25, 0, 0, 256, 0, 0, .75, 128, 1)  // Holes
Tab21@global:i = ftgen(21, 0, 1025, 7, 0, 64, 1, 128, -1, 128, 1, 128, -1, 128, 1, 128, -1, 128, 1, 128, -1, 64, 0)  // 4 Triangles
Tab22@global:i = ftgen(22, 0, 1025, 9, .5, 1, 270)  // Sine curve
Tab23@global:i = ftgen(23, 0, 1025, 5, .001, 1024, 1)  // Exponential curve (unipolar)
Tab24@global:i = ftgen(24, 0, 1025, 8, -1, 256, -.8, 256, 0, 256, .8, 256, 1)  // Rough compress
Tab25@global:i = ftgen(25, 0, 1025, 13, 1, 1, 0, 8, 1)  // 2nd harmonic
Tab26@global:i = ftgen(26, 0, 1025, 13, 1, 1, 0, 8, 1, 1)  // 2nd & 3rd harmonics
Tab27@global:i = ftgen(27, 0, 1025, 13, 1, 1, 0, 8, 0, 1)  // 3rd harmonic
Tab28@global:i = ftgen(28, 0, 1025, 13, 1, 1, 0, 8, 0, 0, 1)  // 4th harmonic
Tab29@global:i = ftgen(29, 0, 1025, 13, 1, 1, 0, 8, 0, 0, 0, 1)  // 5th harmonic
Tab30@global:i = ftgen(30, 0, 1025, 13, 1, 1, 0, 8, 0, 0, 0, 0, 1)  // 6th harmonic
Tab31@global:i = ftgen(31, 0, 1025, 13, 1, 1, 0, 8, 0, 0, 0, 0, 0, 1)  // 7th harmonic
Tab32@global:i = ftgen(32, 0, 1025, 13, 1, 1, 0, 8, 0, 0, 0, 0, 0, 0, 1)  // 8th harmonic
Tab33@global:i = ftgen(33, 0, 1025, 13, 1, 1, 0, 8, 0, 0, 0, 0, 0, 0, 0, 1)  // 9th harmonic
Tab34@global:i = ftgen(34, 0, 1025, 13, 1, 1, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1)  // Even harmonics
Tab35@global:i = ftgen(35, 0, 1025, 13, 1, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1)  // Odd harmonics
Tab36@global:i = ftgen(36, 0, 1025, 13, 1, 1, 0, 8, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 3, 2, 7, 1, 5)  // High harmonics
Tab37@global:i = ftgen(37, 0, 1025, 13, 1, 1, 0, 8, 0, 2, 0, 3, -1, .1, 0, .5, -2, 0, -1)  // Random harmonics
Tab38@global:i = ftgen(38, 0, 1025, 10, 0, 1)  // 2 sines
Tab39@global:i = ftgen(39, 0, 1025, 10, 0, 0, 1)  // 3 sines
Tab40@global:i = ftgen(40, 0, 1025, 10, 0, 0, 0, 1)  // 4 sines
Tab41@global:i = ftgen(41, 0, 1025, 10, 0, 0, 0, 0, 1)  // 5 sines
Tab42@global:i = ftgen(42, 0, 1025, 10, 0, 0, 0, 0, 0, 1)  // 6 sines
Tab43@global:i = ftgen(43, 0, 1025, 10, 0, 0, 0, 0, 0, 0, 1)  // 7 sines
Tab44@global:i = ftgen(44, 0, 1025, 10, 0, 0, 0, 0, 0, 0, 0, 1)  // 8 sines
Tab45@global:i = ftgen(45, 0, 1025, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)  // 16 sines
Tab46@global:i = ftgen(46, 0, 1025, 7, -1, 512, -1, 0, 1, 512, 1)  // 1-Bit DAC
Tab47@global:i = ftgen(47, 0, 1025, 21, 2)  // Linear Noise
Tab48@global:i = ftgen(48, 0, 1025, 21, 1)  // White Noise
Tab49@global:i = ftgen(49, 0, 1025, -7, -1, 512, 0, 512, .5)  // Partial 1/2 wave rectifier
Tab50@global:i = ftgen(50, 0, 1025, 7, -1, 256, 0, 768, 1)  // Assymmetrical
Tab100@global:i = ftgen(100, 0, 1025, 2, 0)  // Mix 1 destination table
Tab101@global:i = ftgen(101, 0, 1025, 2, 0)  // Mix 2 destination table

instr 1          // 2 Waveshapers in series with pre-gain

  gain1:i = p4   // Pre-gain 1
  tabl1:i = p5   // Table 1
  tabl2:i = p6   // Table 2
  mix1:i = p7    // Mix of tables 1 and 2
  gain2:i = p8   // Pre-gain 2
  tabl3:i = p9   // Table 3
  tabl4:i = p10  // Table 4
  mix2:i = p11   // Mix of tables 3 and 4
  imode:i = p12  // Mode: 0=Clip 1=Wrap
  gain3:i = p13 * 32767 // Post gain

  ain:a = soundin("dl_break1.aif")
  ain = ain * 32768

  ain = ain * gain1
  tableimix 100, 0, 1024, tabl1, 0, (1 - mix1), tabl2, 0, mix1
  tableimix 101, 0, 1024, tabl3, 0, (1 - mix2), tabl4, 0, mix2
  tablegpw 100
  tablegpw 101
  wav1:a = tablei:a(ain / 65535, 100, 1, 0.5, imode)
  wav2:a = tablei:a((wav1 / 2) * gain2, 101, 1, 0.5, imode)
  outall ((wav2 * gain3) / 32768)*0.351

endin
</CsInstruments>
<CsScore>
// Curve1 Curve2
//  Strt Leng Pre1 Tabl1 Tabl2 Bal1 Pre2 Tabl1 Tabl2 Bal2 Mode Post
i 1 0.00 1.47 1.10 22    17    0.50 1.10 22    37    0.05 0    1.00
e
</CsScore>
</CsoundSynthesizer>
