<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// knk-timpani-modern.csd: Timpani
// Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grvL@global:a init 0
grvR@global:a init 0

// these get replaced by _cslc_fillarrayoload, but are useful on the first pass
opcode fillarray, a[], aa
  in0:a, in1:a xin
  aArr:a[] init 2
  aArr[0] = in0
  aArr[1] = in1
  xout aArr
endop

opcode fillarray, a[], a
  ain:a xin
  aArr:a[] init 1
  aArr[0] = ain
  xout aArr
endop

g_mpft1@global:i = ftgen(0, 0, 512, 5, 1, 512, 0.0001)  // used in marb UDO

gi_timpharms@global:i[] = fillarray:i(1.00, 1.51, 2.03, 2.88, 3.53, 4.01, 4.34, 4.77, 5.38, 5.77, 6.27, 6.74, 7.36, 7.73, 8.04, 8.34, 8.87, 9.14, 9.44, 9.87, 10.30, 10.79, 11.42, 12.03, 12.75, 13.28, 13.95, 14.44, 14.77, 15.23, 15.71, 16.16)

gi_timpamps@global:i[] = fillarray:i(0.00, -2.61, -10.5, -7.58, -21.1, -18.1, -3.45, -15.3, -10.5, -22.3, -11.4, -21.1, -21.9, -21.5, -26.5, -26.7, -26.5, -24.8, -27.2, -20.9, -31.1, -28.0, -24.2, -32.8, -25.3, -30.5, -29.4, -32.2, -29.4, -34.1, -32.3, -36.8)

opcode timpani, a, iio
  amp0:i, pit:i, iQ0:i xin
  iamp:i = amp0
  iQ:i = iQ0
  iamp = limit:i(iamp, 0, 1.6)
  iQ = (iQ == 0 ? 249 : iQ)
  kamp:k = iamp * 5
  frq:k = linseg:k(8000, 0.03, 4000)
  res:a = pluck(kamp, frq, pit, g_mpft1, 4, 0.4152, 1.1373)
  res = lowres(res, linseg:k(1000, 0.01, 300), 10)
  res0:a = mode(res * ampdbfs(gi_timpamps[0]), pit * gi_timpharms[0] * transeg:k(semitone(-0.5), 1, -2, semitone(0.08)), iQ)
  res1:a = mode(res * ampdbfs(gi_timpamps[1]), pit * gi_timpharms[1], iQ)
  res2:a = mode(res * ampdbfs(gi_timpamps[2]), pit * gi_timpharms[2], iQ)
  res3:a = mode(res * ampdbfs(gi_timpamps[3]), pit * gi_timpharms[3], iQ)
  res4:a = mode(res * ampdbfs(gi_timpamps[4]), pit * gi_timpharms[4], iQ)
  res5:a = mode(res * ampdbfs(gi_timpamps[5]), pit * gi_timpharms[5], iQ)
  res6:a = mode(res * ampdbfs(gi_timpamps[6]), pit * gi_timpharms[6], iQ)
  res7:a = mode(res * ampdbfs(gi_timpamps[7]), pit * gi_timpharms[7], iQ)
  res8:a = mode(res * ampdbfs(gi_timpamps[8]), pit * gi_timpharms[8], iQ)
  res9:a = mode(res * ampdbfs(gi_timpamps[9]), pit * gi_timpharms[9], iQ)
  res10:a = mode(res * ampdbfs(gi_timpamps[10]), pit * gi_timpharms[10], iQ)
  res11:a = mode(res * ampdbfs(gi_timpamps[11]), pit * gi_timpharms[11], iQ)
  res12:a = mode(res * ampdbfs(gi_timpamps[12]), pit * gi_timpharms[12], iQ)
  res13:a = mode(res * ampdbfs(gi_timpamps[13]), pit * gi_timpharms[13], iQ)
  res14:a = mode(res * ampdbfs(gi_timpamps[14]), pit * gi_timpharms[14], iQ)
  res15:a = mode(res * ampdbfs(gi_timpamps[15]), pit * gi_timpharms[15], iQ)
  res16:a = mode(res * ampdbfs(gi_timpamps[16]), pit * gi_timpharms[16], iQ)
  res17:a = mode(res * ampdbfs(gi_timpamps[17]), pit * gi_timpharms[17], iQ)
  res18:a = mode(res * ampdbfs(gi_timpamps[18]), pit * gi_timpharms[18], iQ)
  res19:a = mode(res * ampdbfs(gi_timpamps[19]), pit * gi_timpharms[19], iQ)
  res20:a = mode(res * ampdbfs(gi_timpamps[20]), pit * gi_timpharms[20], iQ)
  res21:a = mode(res * ampdbfs(gi_timpamps[21]), pit * gi_timpharms[21], iQ)
  res22:a = mode(res * ampdbfs(gi_timpamps[22]), pit * gi_timpharms[22], iQ)
  res23:a = mode(res * ampdbfs(gi_timpamps[23]), pit * gi_timpharms[23], iQ)
  res24:a = mode(res * ampdbfs(gi_timpamps[24]), pit * gi_timpharms[24], iQ)
  res25:a = mode(res * ampdbfs(gi_timpamps[25]), pit * gi_timpharms[25], iQ)
  res26:a = mode(res * ampdbfs(gi_timpamps[26]), pit * gi_timpharms[26], iQ)
  res27:a = mode(res * ampdbfs(gi_timpamps[27]), pit * gi_timpharms[27], iQ)
  res28:a = mode(res * ampdbfs(gi_timpamps[28]), pit * gi_timpharms[28], iQ)
  res29:a = mode(res * ampdbfs(gi_timpamps[29]), pit * gi_timpharms[29], iQ)
  res30:a = mode(res * ampdbfs(gi_timpamps[30]), pit * gi_timpharms[30], iQ)
  res31:a = mode(res * ampdbfs(gi_timpamps[31]), pit * gi_timpharms[31], iQ)

  aout:a = sum:a(res0, res1, res2, res3, res, res5, res6, res7, res8, res9, res10, res11, res12, res13, res14, res15, res16, res17, res18, res19, res20, res21, res22, res23, res24, res25, res26, res27, res28, res29, res30, res31)
  aout *= expseg:a(1, 0.045, 0.75, 4, 0.75) * 0.03125
  aout = lpf18(aout, iamp * 2500, iamp * 0.5, iamp * 0.5)
  aout *= linlin:i(iamp, 1, 3.7, 65, 130)
  aout = clip(aout, 1, 1)
  xout aout
endop

instr 1
  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.4

  send:k init 0.15                                      // Reverb, 0 to 1
  sig:a = timpani(amp, cps)
  aL:a = sig
  aR:a = sig
  outs aL * 0.71, aR * 0.71
  grvL = grvL + aL * send
  grvR = grvR + aR * send
endin

instr 99                                                // a hall for all the notes
  aL:a, aR:a reverbsc grvL, grvR, 0.8, 9000
  outs aL * 0.71, aR * 0.71
  clear grvL, grvR
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   2    36 90
i 1  1   2    36 75
i 1  1.5 2    43 85
i 1  2   2    36 80
i 1  3   2    31 100
i 1  3.5 2    36 90
i 1  4   2    40 75
i 1  4.5 2    43 85
i 1  5   3    48 80
i 1  6   5    24 100
i 99 0   13.5
e
</CsScore>
</CsoundSynthesizer>
