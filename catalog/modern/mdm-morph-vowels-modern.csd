<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-morph-vowels-modern.csd: Vowels That Morph
// Isaac Wallis. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode vowgen(fund:k, kmorf:k, oct:k, imode:i):a

  imorf:i = ftgentmp(0, 0, 16, 10, 1)  // must be 16 elements long because vowels are in tables of length 16
  fenv:i = ftgentmp(0, 0, 4096, 19, 0.5, 0.5, 270, 0.5)
  vib:i = ftgentmp(0, 0, 4096, 10, 1)
  if imode == 0 igoto bass
  if imode == 1 igoto tenor
  if imode == 2 igoto countertenor
  if imode == 3 igoto alto
  if imode == 4 igoto soprano
bass:
  ia:i = ftgentmp(0, 0, 16, -2, 600, 1040, 2250, 2450, 2750, 0, -7, -9, -9, -20, 60, 70, 110, 120, 130)
  ie:i = ftgentmp(0, 0, 16, -2, 400, 1620, 2400, 2800, 3100, 0, -12, -9, -12, -18, 40, 80, 100, 120, 120)
  ii:i = ftgentmp(0, 0, 16, -2, 350, 1700, 2700, 3700, 4950, 0, -20, -30, -22, -28, 60, 90, 100, 120, 120)
  io:i = ftgentmp(0, 0, 16, -2, 450, 800, 2830, 3500, 4950, 0, -11, -21, -20, -40, 40, 80, 100, 120, 120)
  iu:i = ftgentmp(0, 0, 16, -2, 325, 700, 2530, 3500, 4950, 0, -20, -32, -28, -36, 40, 80, 100, 120, 120)
  igoto ind
tenor:
  ia = ftgentmp(0, 0, 16, -2, 650, 1080, 2650, 2900, 3250, 0, -6, -7, -8, -22, 80, 90, 120, 130, 140)
  ie = ftgentmp(0, 0, 16, -2, 400, 1700, 2600, 3200, 3580, 0, -14, -12, -14, -20, 70, 80, 100, 120, 120)
  ii = ftgentmp(0, 0, 16, -2, 290, 1870, 2800, 3250, 3540, 0, -15, -18, -20, -30, 40, 90, 100, 120, 120)
  io = ftgentmp(0, 0, 16, -2, 400, 800, 2600, 2800, 3000, 0, -10, -12, -12, -26, 70, 80, 100, 130, 135)
  iu = ftgentmp(0, 0, 16, -2, 350, 600, 2700, 2900, 3300, 0, -20, -17, -14, -26, 40, 60, 100, 120, 120)
  igoto ind
countertenor:
  ia = ftgentmp(990, 0, 16, -2, 660, 1120, 2750, 3000, 3350, 0, -6, -23, -24, -38, 80, 90, 120, 130, 140)
  ie = ftgentmp(991, 0, 16, -2, 440, 1800, 2700, 3000, 3300, 0, -14, -18, -20, -20, 70, 80, 100, 120, 120)
  ii = ftgentmp(992, 0, 16, -2, 270, 1850, 2900, 3350, 3590, 0, -24, -24, -36, -36, 40, 90, 100, 120, 120)
  io = ftgentmp(993, 0, 16, -2, 430, 820, 2700, 3000, 3300, 0, -10, -26, -22, -34, 40, 80, 100, 120, 120)
  iu = ftgentmp(994, 0, 16, -2, 370, 630, 2750, 3000, 3400, 0, -20, -23, -30, -34, 40, 60, 100, 120, 120)
  igoto ind
alto:
  ia = ftgentmp(0, 0, 16, -2, 800, 1150, 2800, 3500, 4950, 0, -4, -20, -36, -60, 80, 90, 120, 130, 140)
  ie = ftgentmp(0, 0, 16, -2, 400, 1600, 2700, 3300, 4950, 0, -24, -30, -35, -60, 60, 80, 120, 150, 200)
  ii = ftgentmp(0, 0, 16, -2, 350, 1700, 2700, 3700, 4950, 0, -20, -30, -36, -60, 50, 100, 120, 150, 200)
  io = ftgentmp(0, 0, 16, -2, 450, 800, 2830, 3500, 4950, 0, -9, -16, -28, -55, 70, 80, 100, 130, 135)
  iu = ftgentmp(0, 0, 16, -2, 325, 700, 2530, 3500, 4950, 0, -12, -30, -40, -64, 50, 60, 170, 180, 200)
  igoto ind
soprano:
  ia = ftgentmp(0, 0, 16, -2, 800, 1150, 2900, 3900, 4950, 0, -6, -32, -20, -50, 80, 90, 120, 130, 140)
  ie = ftgentmp(0, 0, 16, -2, 350, 2000, 2800, 3600, 4950, 0, -20, -15, -40, -56, 60, 100, 120, 150, 200)
  ii = ftgentmp(0, 0, 16, -2, 270, 2140, 2950, 3900, 4950, 0, -12, -26, -26, -44, 60, 90, 100, 120, 120)
  io = ftgentmp(0, 0, 16, -2, 450, 800, 2830, 3800, 4950, 0, -11, -22, -22, -50, 40, 80, 100, 120, 120)
  iu = ftgentmp(0, 0, 16, -2, 325, 700, 2700, 3800, 4950, 0, -16, -35, -40, -60, 50, 60, 170, 180, 200)
  igoto ind

ind:
  ndex:i = ftgentmp(0, 0, 16, -2, ia, ie, ii, ia, io, iu, ie, io, ii, iu, ia, io, ia, ia, ia, ia, ia)

  ftmorf kmorf, ndex, imorf

  kfx:k = 0
  form1:k = table:k(kfx, imorf)
  form2:k = table:k(kfx + 1, imorf)
  form3:k = table:k(kfx + 2, imorf)
  form4:k = table:k(kfx + 3, imorf)
  form5:k = table:k(kfx + 4, imorf)
  amp1:k = table:k(kfx + 5, imorf)
  amp2:k = table:k(kfx + 6, imorf)
  amp3:k = table:k(kfx + 7, imorf)
  amp4:k = table:k(kfx + 8, imorf)
  amp5:k = table:k(kfx + 9, imorf)
  bw1:k = table:k(kfx + 10, imorf)
  bw2:k = table:k(kfx + 11, imorf)
  bw3:k = table:k(kfx + 12, imorf)
  bw4:k = table:k(kfx + 13, imorf)
  bw5:k = table:k(kfx + 14, imorf)

  olaps:i = 200
  a1:a = fof(ampdbfs(amp1), fund, form1, oct, bw1, 0.003, 0.02, 0.007, olaps, vib, fenv, 1)
  a2:a = fof(ampdbfs(amp2), fund, form2, oct, bw2, 0.003, 0.02, 0.007, olaps, vib, fenv, 1)
  a3:a = fof(ampdbfs(amp3), fund, form3, oct, bw3, 0.003, 0.02, 0.007, olaps, vib, fenv, 1)
  a4:a = fof(ampdbfs(amp4), fund, form4, oct, bw4, 0.003, 0.02, 0.007, olaps, vib, fenv, 1)
  a5:a = fof(ampdbfs(amp5), fund, form5, oct, bw5, 0.003, 0.02, 0.007, olaps, vib, fenv, 1)
  sig:a = a1 + a2 + a3 + a4 + a5

  xout sig
endop

opcode pan_sqrt(sig:a, panl:k):(a, a)

  panr:k = sqrt(1 - panl)              // Use square root of 1-kpan for the right side
  panl = sqrt(panl)                    // Take the square root for the left side
  xout sig * panl, sig * panr
endop

instr 1

  cps:i = cpsmidinn(p4)
  amp:i = 0.2 * p5 / 127

  morf:k = 0                           // controller 1, 0 to 12
  morf = port(morf, 0.01)

  oct:k = 0                            // controller 2, 0 to 1
  oct = port(oct, 0.01)

  kpan:k = 0.503937                    // controller 3, 0 to 1
  kpan = port(kpan, 0.01)

  sig:a = vowgen(cps, morf, oct, 0)
  a1:a, a2:a pan_sqrt sig, kpan
  mgate:k = madsr:k(0.01, 0.01, 0.8, 0.2)
  outs (a1 * mgate) * 0.25, (a2 * mgate) * 0.25

endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
