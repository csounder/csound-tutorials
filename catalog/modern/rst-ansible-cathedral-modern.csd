<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-ansible-cathedral-modern.csd: Ansible Cathedral
// Dave Seidel. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 16384, -7, 3.0000002384, 3260.416015625, 3.0000002384, 16.3840332031, 5, 1622.0158691406, 5, 16.3842773438, 2, 2457.599609375, 2, 826.521484375, 7, 1614.6943359375, 7, 1654.7841796875, 4, 1622.0166015625, 4, 13.455078125, 1, 3279.728515625, 1)

gTblSz@global:i = 1048577

// sine wave
gFn1@global:i = ftgen(1, 0, gTblSz, 10, 1)

// initialize line object
gdiff@global:k init 1
g_bluemix_2_0@global:a init 0
g_bluemix_2_1@global:a init 0
g_bluemix_3_0@global:a init 0
g_bluemix_3_1@global:a init 0
g_bluesub_Master_0@global:a init 0
g_bluesub_Master_1@global:a init 0

g_blue_auto0@global:k init 8000
g_blue_auto1@global:k init 0.8126968145
g_blue_auto2@global:k init 0.8572772145
g_blue_auto3@global:k init -1
g_blue_auto4@global:k init 8000
g_blue_auto5@global:k init 0.947629869
g_blue_auto6@global:k init 0.4868662655
g_blue_auto7@global:k init -2
g_blue_auto8@global:k init 0

opcode pan_equal_power(ain:a, kpan:k):(a, a)

  angl:k = 1.57079633 * (kpan + 0.5)
  xout ain * sin(angl), ain * cos(angl)

endop
opcode blueEffect0(in1:a, in2:a):(a, a)

  out1:a, out2:a reverbsc in1, in2, g_blue_auto1, g_blue_auto0, sr, 0.5

  out1 = (in1 * g_blue_auto2) + (out1 * (1 - g_blue_auto2))
  out2 = (in2 * g_blue_auto2) + (out2 * (1 - g_blue_auto2))

  xout out1, out2

endop
opcode blueEffect1(in1:a, in2:a):(a, a)

  out1:a, out2:a reverbsc in1, in2, g_blue_auto5, g_blue_auto4, sr, 0.5

  out1 = (in1 * g_blue_auto6) + (out1 * (1 - g_blue_auto6))
  out2 = (in2 * g_blue_auto6) + (out2 * (1 - g_blue_auto6))

  xout out1, out2

endop

instr 1          // untitled
  phase:k = line:k(p4, p3, p5)
  gdiff = tablei:k(phase, p6, 1)
endin

instr 2          // binaural beater - gkdiff
  dur:i = p3     // duration
  amp:i = ampdb(p4) / 2 // amplitude
  icent:i = p5   // center frequency (Hz)
  idiff:i = p6   // difference (Hz)
  itab:i = p7    // function table number (waveform)
  rise:i = p8    // envelope rise time
  fall:i = p9    // envelope fall time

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
  g_bluemix_2_0 = g_bluemix_2_0 + sig1
  g_bluemix_2_1 = g_bluemix_2_1 + sig2

endin

instr 3          // chebyshev
  dur:i = p3     // duration
  amp:i = ampdb(p4) // amplitude
  ipitch:i = p5  // center frequency (Hz)
  ipan:i = p6
  itab:i = p7

  // jittered harmonics
  seed 0
  kmin:k init 1
  kmax:k init 4
  k1:k = jitter(0.5, kmin, kmax)
  k1ofs:k init 0.5
  k2:k = jitter(0.25, kmin, kmax)
  k2ofs:k init -0.25
  k3:k = jitter(0.333, kmin, kmax)
  k3ofs:k init -0.333
  k4:k = jitter(0.25, kmin, kmax)
  k4ofs:k init 0.5
  k5:k = jitter(0.35, kmin, kmax)
  k5ofs:k init 0.35
  k6:k = jitter(0.5, kmin, kmax)
  k6ofs:k init -0.5

  // generate wave
  ke:k = linen:k(1, 5, dur, 10)
  ax:a = poscil3:a(ke, ipitch, itab)

  // waveshape it
  ay:a = chebyshevpoly(ax, 0, k1 + k1ofs, k2 + k2ofs, k3 + k3ofs, k4 + k4ofs, k5 + k5ofs, k6 + k6ofs)
  aout:a = dcblock2(ay)

  al:a, ar:a pan_equal_power aout, ipan
  g_bluemix_3_0 = g_bluemix_3_0 + al * amp
  g_bluemix_3_1 = g_bluemix_3_1 + ar * amp

endin

instr 4          // Blue Mixer Instrument
  tempdb:k = ampdb(g_blue_auto3)
  g_bluemix_2_0 = g_bluemix_2_0 * tempdb
  g_bluemix_2_1 = g_bluemix_2_1 * tempdb
  g_bluemix_2_0, g_bluemix_2_1 blueEffect0 g_bluemix_2_0, g_bluemix_2_1
  g_bluesub_Master_0 = sum:a(g_bluesub_Master_0, g_bluemix_2_0)
  g_bluesub_Master_1 = sum:a(g_bluesub_Master_1, g_bluemix_2_1)
  tempdb = ampdb(g_blue_auto7)
  g_bluemix_3_0 = g_bluemix_3_0 * tempdb
  g_bluemix_3_1 = g_bluemix_3_1 * tempdb
  g_bluemix_3_0, g_bluemix_3_1 blueEffect1 g_bluemix_3_0, g_bluemix_3_1
  g_bluesub_Master_0 = sum:a(g_bluesub_Master_0, g_bluemix_3_0)
  g_bluesub_Master_1 = sum:a(g_bluesub_Master_1, g_bluemix_3_1)
  tempdb = ampdb(g_blue_auto8)
  g_bluesub_Master_0 = g_bluesub_Master_0 * tempdb
  g_bluesub_Master_1 = g_bluesub_Master_1 * tempdb
  outc g_bluesub_Master_0, g_bluesub_Master_1
  g_bluemix_2_0 = 0
  g_bluemix_2_1 = 0
  g_bluemix_3_0 = 0
  g_bluemix_3_1 = 0
  g_bluesub_Master_0 = 0
  g_bluesub_Master_1 = 0

endin
</CsInstruments>
<CsScore>
t 0 7.5

i 2 0.0 5 -9.000000 45.000000  1.000000 1 5 10
i 2 0.0 5 -9.000000 90.000000  1.000000 1 5 10
i 2 0.0 5 -9.000000 180.000000 1.000000 1 5 10
i 2 0.0 5 -9.000000 360.000000 1.000000 1 5 10
i 2 0.0 5 -9.000000 720.000000 1.000000 1 5 10
i 1 0.0 5 0.0       1          2
i 3 0.0 5 -26       180        -0.25    1
i 3 0.0 5 -26       180        0.25     1
i 3 0.0 5 -30       360        -0.50    1
i 3 0.0 5 -30       360        0.50     1
i 4 0   5
e
</CsScore>
</CsoundSynthesizer>
