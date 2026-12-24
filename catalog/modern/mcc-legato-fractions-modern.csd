<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-legato-fractions-modern.csd: Legato with Fractional Instruments
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// pitch envelope instrument
// each fractional voice reads from its own kchan "frq.10" etc.
instr 1
  S_frq_chan:S = sprintf("frq.%d", (frac(p1) * 100))
  ihold
  frq:k = chnget:k(S_frq_chan)
  sig:a = vco2(0.1, frq * 1.00, 2, 0.5)
  sig += vco2(0.1, frq * 1.002, 2, 0.51)
  sig += vco2(0.1, frq * 0.997, 2, 0.49)
  outs sig * 0.8, sig * 0.8
endin

// pitch envelope instrument
// starts fresh if detached, ramps from last val if tied
instr 2
  S_frq_chan:S = sprintf("frq.%d", (frac(p1) * 100))
  ihold
  frq_dest:i = cpsmidinn(p4)
  glide_time:i = 0.5

  if (tival:i() == 0) then
  frq:k init cpsmidinn(p4)
  frq_start:i = cpsmidinn(p4)
  else
  frq_start = i(frq)
  endif

  frq = linseg:k(frq_start, glide_time, frq_dest, p3 - glide_time, frq_dest)
  chnset frq, S_frq_chan

  if timeinsts:k() >= p3 then
  turnoff
  endif
endin
</CsInstruments>
<CsScore>
i 1.1 0 -1 110
i 1.2 0 -1 110
i 1.3 0 -1 110

i 2.1 0 2.2 48
i 2.2 0 2.2 52
i 2.3 0 2.2 55

i 2.1 2 1.0 55
i 2.2 2 1.0 59
i 2.3 2 1.0 62

i 2.1 4 1.0 48
i 2.2 4 1.0 52
i 2.3 4 1.0 55
</CsScore>
</CsoundSynthesizer>
