<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2901-modern.csd: A Small SubSub
// Noel Bush. From The Csound Book, CD-ROM chapter 29. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
CurveX@global:i    = ftgen(1, 0, 64, -2, 0.207, 0.266, 0.305, 0.309, 0.293, 0.257, 0.204, 0.145, 0.090, 0.051, 0.022, 0.002, 0.000, 0.011, 0.040, 0.083, 0.131, 0.188, 0.247, 0.305, 0.360, 0.384, 0.390, 0.396, 0.424, 0.473, 0.492, 0.505, 0.516, 0.524, 0.538, 0.555, 0.572, 0.584, 0.599, 0.610, 0.627, 0.647, 0.676, 0.717, 0.725, 0.730, 0.732, 0.734, 0.739, 0.749, 0.761, 0.780, 0.821, 0.879, 0.932, 0.971, 0.996, 1.000, 0.992, 0.948, 0.890, 0.853, 0.832, 0.845, 0.898, 0.940, 0.928, 0.872)  // THE DRAWING, X
CurveY@global:i    = ftgen(2, 0, 64, -2, 0.548, 0.549, 0.603, 0.681, 0.754, 0.815, 0.843, 0.838, 0.808, 0.750, 0.683, 0.610, 0.532, 0.456, 0.389, 0.337, 0.291, 0.274, 0.282, 0.302, 0.292, 0.222, 0.145, 0.067, 0.000, 0.028, 0.101, 0.177, 0.254, 0.331, 0.406, 0.481, 0.556, 0.632, 0.708, 0.784, 0.859, 0.932, 1.000, 0.990, 0.912, 0.835, 0.757, 0.679, 0.601, 0.524, 0.448, 0.375, 0.321, 0.315, 0.349, 0.408, 0.478, 0.556, 0.633, 0.682, 0.677, 0.618, 0.546, 0.472, 0.445, 0.495, 0.565, 0.554)  // THE DRAWING, Y
PitchX@global:i    = ftgen(11, 0, 64, -2, 0)  // PITCHES FROM X
PitchY@global:i    = ftgen(12, 0, 64, -2, 0)  // PITCHES FROM Y
Durations@global:i = ftgen(13, 0, 64, -2, 0)  // DURATIONS
Reaches@global:i   = ftgen(14, 0, 64, -2, 0)  // REACHES

gnum@global:i = 64  // points on the curve

instr 1             // read the curve: make the series r
  low:i = 7.5       // lowest pitch, in octaves
  range:i = 1.75
  step:i = p5       // steps from one event to the next
  in:i = 0
nextpoint:
  ipt:i = in * step
  ix:i = table:i(ipt, 1)
  iy:i = table:i(ipt, 2)
  // two pitches, one from x and one from y, in 12 steps per octave
  ip1:i = int((low + range * ix) * 12 + 0.5) / 12
  ip2:i = int((low + range * iy) * 12 + 0.5) / 12
  // how tight is the curve here? the angle between two steps
  prev:i = (ipt < 1 ? 0 : ipt - 1)
  nxt:i = (ipt > gnum - 2 ? gnum - 1 : ipt + 1)
  ixa:i = table:i(prev, 1)
  iya:i = table:i(prev, 2)
  ixb:i = table:i(nxt, 1)
  iyb:i = table:i(nxt, 2)
  ia1:i = taninv2(iy - iya, ix - ixa + 0.000001)
  ia2:i = taninv2(iyb - iy, ixb - ix + 0.000001)
  turn:i = abs(ia2 - ia1)
  turn = (turn > 3.1416 ? 6.2832 - turn : turn)
  // a tighter turn is a shorter note, in sixteenths
  dur:i = int(8 / (1 + 4 * turn) + 0.5) / 4
  dur = (dur < 0.25 ? 0.25 : dur)
  // reach: steep parts look far ahead, or back where the curve falls
  reach:i = int((iyb - iya) * 70)
  reach = (reach > 7 ? 7 : reach)
  reach = (reach < -7 ? -7 : reach)
  tablew ip1, in, 11
  tablew ip2, in, 12
  tablew dur, in, 13
  tablew reach, in, 14
  looplt in, 1, int(gnum / step), nextpoint
  // play r, or p
  schedule p4, 0, 1, int(gnum / step), p6
endin

instr 2             // r: the reference background
  in:i = 0
  time:i = 0
nextr:
  ip1:i = table:i(in, 11)
  ip2:i = table:i(in, 12)
  dur:i = table:i(in, 13)
  dur = dur * p5
  schedule 10, time, dur * 1.3, ip1, 0, 0.22
  schedule 10, time, dur * 1.3, ip2, 1, 0.22
  time = time + dur
  looplt in, 1, p4, nextr
endin

instr 3             // p: the series that r becomes
  in:i = 0
  time:i = 0
nextt:
  durt:i = table:i(in, 13) // duration of this element of r
  reach:i = table:i(in, 14)
  // the last element that the reach can touch
  end:i = in + reach
  end = (end < 0 ? 0 : end)
  end = (end > p4 - 1 ? p4 - 1 : end)
  dir:i = (end < in ? -1 : 1)
  icount:i = abs(end - in) + 1
  // the durations of the subseries, together
  isum:i = 0
  iu:i = 0
addup:
  id:i = table:i(in + iu * dir, 13)
  isum = isum + id
  looplt iu, 1, icount, addup
  // the intervals from here to the end of the reach
  p1t:i = table:i(in, 11)
  p2t:i = table:i(in, 12)
  p1e:i = table:i(end, 11)
  p2e:i = table:i(end, 12)
  diff1:i = p1t - p1e
  diff2:i = p2t - p2e
  iu = 0
nextu:
  idu:i = table:i(in + iu * dir, 13)
  ip1:i = table:i(in + iu * dir, 11)
  ip2:i = table:i(in + iu * dir, 12)
  // d(p) = d(r) / d(subseries) * d(this element of r)
  dur:i = idu / isum * durt * p5 * 3
  // x takes the interval of y, and y that of x. stay within 7 and 10
  ipx:i = ip1 + diff2
  ipy:i = ip2 + diff1
  ipx = (ipx > 10 ? ipx - 1 : ipx)
  ipx = (ipx < 7 ? ipx + 1 : ipx)
  ipy = (ipy > 10 ? ipy - 1 : ipy)
  ipy = (ipy < 7 ? ipy + 1 : ipy)
  schedule 10, time, dur * 1.5 + 0.05, ipx, 0, 0.17
  schedule 10, time, dur * 1.5 + 0.05, ipy, 1, 0.17
  time = time + dur
  looplt iu, 1, icount, nextu
  looplt in, 1, p4, nextt
endin

instr 10            // a plucked note
  cps:i = cpsoct(p4)
  env:k = expsegr:k(1, 2, 0.05, 0.1, 0.01)
  a1:a = pluck(p6, cps, cps, 0, 1)
  a1 = a1 * env
  outch 1, a1 * (1 - 0.7 * p5), 2, a1 * (0.3 + 0.7 * p5)
endin
</CsInstruments>
<CsScore>
// R, THE REFERENCE BACKGROUND
//ins  strt  dur  plays  step  tempo
i 1    0     1    2      2     .25

// P, MADE FROM R
//ins  strt  dur  plays  step  tempo
i 1    13    1    3      2     .25
</CsScore>
</CsoundSynthesizer>
