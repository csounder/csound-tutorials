<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-sixty-hz-permutation-modern.csd: 60 Hz Permutation
// Dave Seidel. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gTblSz@global:i = 1048577

// sine wave
gFn1@global:i = ftgen(1, 0, gTblSz, 10, 1)

gdiff@global:k init 1

g_bluemix_0_0@global:a init 0
g_bluemix_0_1@global:a init 0
g_bluemix_1_0@global:a init 0
g_bluemix_1_1@global:a init 0
g_bluesub_SubChannel1_0@global:a init 0
g_bluesub_SubChannel1_1@global:a init 0
g_bluesub_Master_0@global:a init 0
g_bluesub_Master_1@global:a init 0

g_blue_auto0@global:k init 0
g_blue_auto1@global:k init 0
g_blue_auto2@global:k init -25
g_blue_auto3@global:k init 0

opcode pan_equal_power(ain:a, kpan:k):(a, a)

  angl:k = 1.57079633 * (kpan + 0.5)
  xout ain * sin(angl), ain * cos(angl)

endop

instr 1         // oscillator
  dur:i = p3    // duration
  amp:i = ampdb(p4) // amplitude
  ifn:i = p5    // function table number
  freq:i = p6
  ipan:i = p7   // -1 to 1
  rise:i = p8
  fall:i = p9

  // print idur
  // print iamp
  // print ifreq
  // print ipan

  env:k = linen:k(amp, rise, dur, fall)
  aout:a = poscil3:a(env, freq, ifn)

  Left:a, Right:a pan_equal_power aout, ipan
  g_bluemix_0_0 += Left
  g_bluemix_0_1 += Right

endin

instr 2         // binaural beater - gkdiff
  dur:i = p3    // duration
  amp:i = ampdb(p4) / 2 // amplitude
  icent:i = p5  // center frequency (Hz)
  idiff:i = p6  // difference (Hz)
  itab:i = p7   // function table number (waveform)
  rise:i = p8   // envelope rise time
  fall:i = p9   // envelope fall time

  // amplitude envelope
  ke:k = linen:k(amp, rise, dur, fall)

  // determine pitches
  kdiff:k = idiff * gdiff
  kp1:k = icent + (kdiff / 2)
  kp2:k = icent - (kdiff / 2)

  // printks "center=%f beat=%f => freq1=%f freq2=%f\\n", 1000, icent, idiff, kp1, kp2

  // generate tones
  sig1:a = poscil3:a(ke, kp1, itab)
  sig2:a = poscil3:a(ke, kp2, itab)

  // output
  g_bluemix_1_0 += sig1
  g_bluemix_1_1 += sig2

endin

instr 3         // Blue Mixer Instrument
  tempdb:k = ampdb(g_blue_auto0)
  g_bluemix_0_0 *= tempdb
  g_bluemix_0_1 *= tempdb
  g_bluesub_Master_0 += g_bluemix_0_0
  g_bluesub_Master_1 += g_bluemix_0_1
  tempdb = ampdb(g_blue_auto1)
  g_bluemix_1_0 *= tempdb
  g_bluemix_1_1 *= tempdb
  g_bluesub_Master_0 += g_bluemix_1_0
  g_bluesub_Master_1 += g_bluemix_1_1
  tempdb = ampdb(g_blue_auto3)
  g_bluesub_Master_0 *= tempdb
  g_bluesub_Master_1 *= tempdb
  outc g_bluesub_Master_0, g_bluesub_Master_1
  g_bluemix_0_0 = 0
  g_bluemix_0_1 = 0
  g_bluemix_1_0 = 0
  g_bluemix_1_1 = 0
  g_bluesub_SubChannel1_0 = 0
  g_bluesub_SubChannel1_1 = 0
  g_bluesub_Master_0 = 0
  g_bluesub_Master_1 = 0

endin
</CsInstruments>
<CsScore>
t 0 18

i 2 0.0  12 -12        60  0.46875    1         5        5
i 2 5.0  7  -16        180 0.375      1         5        5
i 2 5.0  7  -19        690 0.71875    1         5        5
i 2 5.0  7  -24        960 0.9375     1         5        5
i 1 10.0 2  -12.000000 1   390.000000 -0.500000 3.000000 4.000000
i 3 0    12
e
</CsScore>
</CsoundSynthesizer>
