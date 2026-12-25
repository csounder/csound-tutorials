<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-sixty-hz-accretion-modern.csd: 60 Hz Accretion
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
g_bluemix_1_0@global:a init 0
g_bluemix_1_1@global:a init 0
g_bluemix_2_0@global:a init 0
g_bluemix_2_1@global:a init 0
g_bluemix_3_0@global:a init 0
g_bluemix_3_1@global:a init 0
g_bluesub_SubChannel1_0@global:a init 0
g_bluesub_SubChannel1_1@global:a init 0
g_bluesub_SubChannel2_0@global:a init 0
g_bluesub_SubChannel2_1@global:a init 0
g_bluesub_Master_0@global:a init 0
g_bluesub_Master_1@global:a init 0

g_blue_auto0@global:k init -2
g_blue_auto1@global:k init -2
g_blue_auto2@global:k init -3
g_blue_auto3@global:k init 0
g_blue_auto4@global:k init -27
g_blue_auto5@global:k init -1.5
g_blue_auto6@global:k init 0

opcode pan_equal_power(ain:a, kpan:k):(a, a)

  angl:k = 1.57079633 * (kpan + 0.5)
  xout ain * sin(angl), ain * cos(angl)

endop
opcode expenv_one(dur:i, rise:i, fall:i):a

  ae:a = expsega(0.001, dur * rise, 1, dur * (1.0 - (rise + fall)), 1, dur * fall, 0.001)
  xout ae

endop
opcode expenv_abs(amp:i, dur:i, rise:i, fall:i):a

  ae:a = expsega(0.001, dur * rise, amp, dur - (rise + fall), amp, dur * fall, 0.001)
  xout ae

endop

instr 1                         // binaural beater - gkdiff
  dur:i = p3                    // duration
  amp:i = ampdb(p4) / 2         // amplitude
  icent:i = p5                  // center frequency (Hz)
  idiff:i = p6                  // difference (Hz)
  itab:i = p7                   // waveform (table)
  rise:i = p8                   // envelope rise time
  fall:i = p9                   // envelope fall time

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

instr 2                         // Risset harmonic arpeggio
  dur:i = p3                    // duration
  amp:i = ampdb(p4) / 9         // amplitude
  ifn:i = p5                    // function table number (waveform)
  freq:i = p6                   // pitch (base * (n/m))
  ipan:i = p7
  rise:i = p8
  fall:i = p9
  off:i = p10

  off1:i = off
  off2:i = 2 * off
  off3:i = 3 * off
  off4:i = 4 * off

  // print ioff

  // ke linen iamp, irise, idur, ifall ; simple envelope
  // idur  =       idur - (irise + ifall)
  // ke    expseg  0.01, irise, iamp, idur, 0.01, ifall
  ae:a = expsega(0.001, dur * rise, 1, dur * (1.0 - (rise + fall)), 1, dur * fall, 0.001)

  a1:a = poscil3:a(ae * amp, freq, ifn)
  a2:a = poscil3:a(ae * amp, freq + off1, ifn) // nine oscillators with the same ae
  a3:a = poscil3:a(ae * amp, freq + off2, ifn) // and waveform, but slightly different
  a4:a = poscil3:a(ae * amp, freq + off3, ifn) // frequencies create harmonic arpeggio
  a5:a = poscil3:a(ae * amp, freq + off4, ifn)
  a6:a = poscil3:a(ae * amp, freq - off1, ifn)
  a7:a = poscil3:a(ae * amp, freq - off2, ifn)
  a8:a = poscil3:a(ae * amp, freq - off3, ifn)
  a9:a = poscil3:a(ae * amp, freq - off4, ifn)

  sig:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9)

  // compress it
  // icomp1 = 0.5
  // icomp2 = 0.763
  // irtime = 0.1
  // iftime = 0.1
  // asig dam asig, ae*iamp, icomp1, icomp2, irtime, iftime

  Left:a, Right:a pan_equal_power sig, ipan
  g_bluemix_1_0 += Left
  g_bluemix_1_1 += Right

endin

instr 3                         // combination organ
  dur:i = p3
  amp:i = ampdb(p4) / 7
  ipan:i = p5
  rise:i = p6
  fall:i = p7
  itab:i = p8
  pch1:i = p9
  mmm:i = p10
  nnn:i = p11

  pch2:i = pch1 * (mmm / nnn)   // secondary pitch (primary * ratio)
  idiff:i = pch2 - pch1         // difference tone
  idiff2:i = (2 * pch2) - pch1  // 2nd order difference tone
  idiff3:i = (3 * pch2) - (2 * pch1) // 3rd order difference tone
  // iper = ipch1/innn  ; periodicity pitch, shifted up one 8ve
  isum:i = pch1 + pch2          // summation tone
  isum2:i = (2 * pch1) + pch2   // 2nd order summation tone

  // prints  "%f %f %f %f %f %f %f\n", ipch1,ipch2,idiff*2,idiff2,idiff3,isum,isum2

  // ke linen iamp, irise, idur, ifall
  // idur  =       idur - (irise + ifall)
  // kenv    expseg  0.01, irise, iamp, idur, 0.01, ifall
  ae:a = expsega(0.001, dur * rise, 1, dur * (1.0 - (rise + fall)), 1, dur * fall, 0.001)

  sig1:a = poscil3:a(ae * amp, pch1, itab)
  sig2:a = poscil3:a(ae * amp, pch2, itab)
  adiff:a = poscil3:a(ae * amp, idiff * 2, itab)
  adiff2:a = poscil3:a(ae * amp, idiff2, itab)
  adiff3:a = poscil3:a(ae * amp, idiff3, itab)
  // aper poscil3 ae*iamp, iper,   itab
  per:a = a(0)
  asum:a = poscil3:a(ae * amp, isum, itab)
  asum2:a = poscil3:a(ae * amp, isum2, itab)

  aout:a = sum:a(sig1, sig2, adiff, adiff2, adiff3, per, asum, asum2)

  Left:a, Right:a pan_equal_power aout, ipan
  g_bluemix_2_0 += Left
  g_bluemix_2_1 += Right

endin

instr 4                         // oscillator
  dur:i = p3                    // duration
  amp:i = ampdb(p4)             // amplitude
  ifn:i = p5                    // function table number
  freq:i = p6
  ipan:i = p7                   // -1 to 1
  rise:i = p8
  fall:i = p9

  // print idur
  // print iamp
  // print ifreq
  // print ipan

  // kenv linen iamp, irise, idur, ifall
  // idur  =       idur - (irise + ifall)
  // kenv  expseg  0.01, irise, iamp, idur, 0.01, ifall

  ae:a = expsega(0.001, dur * rise, 1, dur * (1.0 - (rise + fall)), 1, dur * fall, 0.001)

  aout:a = poscil3:a(ae * amp, freq, ifn)

  Left:a, Right:a pan_equal_power aout, ipan
  g_bluemix_3_0 += Left
  g_bluemix_3_1 += Right

endin

instr 5                         // Blue Mixer Instrument
  tempdb:k = ampdb(g_blue_auto0)
  g_bluemix_0_0 *= tempdb
  g_bluemix_0_1 *= tempdb
  g_bluesub_SubChannel2_0 += g_bluemix_0_0
  g_bluesub_SubChannel2_1 += g_bluemix_0_1
  tempdb = ampdb(g_blue_auto1)
  g_bluemix_1_0 *= tempdb
  g_bluemix_1_1 *= tempdb
  g_bluesub_SubChannel2_0 += g_bluemix_1_0
  g_bluesub_SubChannel2_1 += g_bluemix_1_1
  tempdb = ampdb(g_blue_auto2)
  g_bluemix_2_0 *= tempdb
  g_bluemix_2_1 *= tempdb
  g_bluesub_SubChannel2_0 += g_bluemix_2_0
  g_bluesub_SubChannel2_1 += g_bluemix_2_1
  tempdb = ampdb(g_blue_auto3)
  g_bluemix_3_0 *= tempdb
  g_bluemix_3_1 *= tempdb
  g_bluesub_SubChannel2_0 += g_bluemix_3_0
  g_bluesub_SubChannel2_1 += g_bluemix_3_1
  tempdb = ampdb(g_blue_auto5)
  g_bluesub_SubChannel2_0 *= tempdb
  g_bluesub_SubChannel2_1 *= tempdb
  g_bluesub_Master_0 += g_bluesub_SubChannel2_0
  g_bluesub_Master_1 += g_bluesub_SubChannel2_1
  tempdb = ampdb(g_blue_auto6)
  g_bluesub_Master_0 *= tempdb
  g_bluesub_Master_1 *= tempdb
  outc g_bluesub_Master_0, g_bluesub_Master_1
  g_bluemix_0_0 = 0
  g_bluemix_0_1 = 0
  g_bluemix_1_0 = 0
  g_bluemix_1_1 = 0
  g_bluemix_2_0 = 0
  g_bluemix_2_1 = 0
  g_bluemix_3_0 = 0
  g_bluemix_3_1 = 0
  g_bluesub_SubChannel1_0 = 0
  g_bluesub_SubChannel1_1 = 0
  g_bluesub_SubChannel2_0 = 0
  g_bluesub_SubChannel2_1 = 0
  g_bluesub_Master_0 = 0
  g_bluesub_Master_1 = 0

endin
</CsInstruments>
<CsScore>
t 0 20

i 1 0.0 13.3333 -7.000000  60.000000  0.234375 1 0.005000 0.005000
i 1 5.0 8.33333 -10.000000 194.160000 0.758438 1 0.030000 0.005000
i 1 5.0 8.33333 -10.000000 180.000000 0.703125 1 0.030000 0.005000
i 5 0   13.3333
e
</CsScore>
</CsoundSynthesizer>
