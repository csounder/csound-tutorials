<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-sixty-hz-variation-modern.csd: 60 Hz Variation
// Dave Seidel. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gdiff@global:k init 1

gTblSz@global:i = 2097152 + 1

// sine wave
gFn1@global:i = ftgen(1, 0, gTblSz, 10, 1)

g_bluemix_0_0@global:a init 0
g_bluemix_0_1@global:a init 0
g_bluesub_SubChannel1_0@global:a init 0
g_bluesub_SubChannel1_1@global:a init 0
g_bluesub_Master_0@global:a init 0
g_bluesub_Master_1@global:a init 0

g_blue_auto0@global:k init 0
g_blue_auto1@global:k init -23
g_blue_auto2@global:k init 0

opcode pan_equal_power(ain:a, kpan:k):(a, a)

  angl:k = 1.57079633 * (kpan + 0.5)
  xout ain * sin(angl), ain * cos(angl)

endop

instr 1         // binaural beater - gkdiff
  dur:i = p3    // duration
  amp:i = ampdb(p4) / 2 // amplitude
  icent:i = p5  // center frequency (Hz)
  idiff:i = p6  // difference (Hz)
  itab:i = p7   // waveform (table)
  rise:i = p8   // envelope rise time
  fall:i = p9   // envelope fall time

  // amplitude envelope
  // ke linen iamp, irise, idur, ifall
  // idur = idur - (irise + ifall)
  ae:a = expsega(0.001, dur * rise, 1, dur * (1.0 - (rise + fall)), 1, dur * fall, 0.001)

  // determine pitches
  kdiff:k = idiff * gdiff
  kp1:k = icent + (kdiff / 2)
  kp2:k = icent - (kdiff / 2)

  // printks "center=%f beat=%f => freq1=%f freq2=%f\\n", 1000, icent, idiff, kp1, kp2

  // generate tones
  sig1:a = poscil3:a(ae * amp, kp1, itab)
  sig2:a = poscil3:a(ae * amp, kp2, itab)

  // output
  g_bluemix_0_0 += sig1
  g_bluemix_0_1 += sig2

endin

instr 2         // Blue Mixer Instrument
  tempdb:k = ampdb(g_blue_auto0)
  g_bluemix_0_0 *= tempdb
  g_bluemix_0_1 *= tempdb
  g_bluesub_Master_0 += g_bluemix_0_0
  g_bluesub_Master_1 += g_bluemix_0_1
  tempdb = ampdb(g_blue_auto2)
  g_bluesub_Master_0 *= tempdb
  g_bluesub_Master_1 *= tempdb
  outc g_bluesub_Master_0, g_bluesub_Master_1
  g_bluemix_0_0 = 0
  g_bluemix_0_1 = 0
  g_bluesub_SubChannel1_0 = 0
  g_bluesub_SubChannel1_1 = 0
  g_bluesub_Master_0 = 0
  g_bluesub_Master_1 = 0

endin
</CsInstruments>
<CsScore>
t 0 15

i 1 8.0 2  -14.000000 120.000000 1.618000 1 0.005000 0.015000
i 1 0.0 10 -14.000000 120.000000 0.618000 1 0.005000 0.015000
i 2 0   10
e
</CsScore>
</CsoundSynthesizer>
