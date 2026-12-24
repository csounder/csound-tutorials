<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-diode-ladder-modern.csd: Diode Ladder Bass
// Steven Yi. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

g_sine@global:i = ftgen(0, 0, 65537, 10, 1)

gcut@global:k init 6000
instr 1999  // the end
  event_i "e", 0, 36
endin

instr modulation
  gcut = lfo(4000, 0.1) + 6000
endin

instr bass

  amp:i = ampdbfs(-12)
  pch:i = cps2pch(p4, 12)

  sig:a = vco2(0.5, pch, 0)

  cut:a = expon:a(i(gcut), p3, 200)
  aout:a = diode_ladder(sig, cut, 8, 1, 4)

  aout *= expseg:a(1.0, p3 - 0.05, 1.0, 0.05, 0.001)

  aout = limit(aout, -1.0, 1.0)

  outs aout * 4.1, aout * 4.1

endin

gipat@global:i[] init 8

gipat[0] = 6.00
gipat[1] = 7.00
gipat[2] = 6.00
gipat[3] = 7.00
gipat[4] = 5.07
gipat[5] = 6.07
gipat[6] = 5.08
gipat[7] = 6.08

instr player
  ndx:i = p4

  // ; play instrument
  if (gipat[ndx] > 0) then
  schedule("bass", 0, 0.2, gipat[ndx])
  endif

  // ; temporal recursion
  schedule("player", 0.2, 0.1, (ndx + 1) % lenarray(gipat))

endin

schedule("modulation", 0, -1)
schedule("player", 0, 0.1, 0)
event_i("e", 0, 0.1 * 12)
</CsInstruments>
<CsScore>
i 1999 0 36  // stops after 36 seconds
</CsScore>
</CsoundSynthesizer>
