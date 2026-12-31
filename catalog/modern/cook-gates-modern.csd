<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-gates-modern.csd: Four Gates
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1          // Gate - passes signal over threshold
  setksmps 1

  levl:i = p4    // Level
  thresh:i = p5  // Threshold

  ain:a = soundin("dl_break1.aif")

  kin:k = downsamp(ain)
  pos:k = limit:k(kin, 0, 1)
  neg:k = limit:k(kin, -1, 0)
  gate1:k = (pos > thresh ? pos : 0)
  gate2:k = (neg < -thresh ? neg : 0)
  kgate:k = gate1 + gate2
  agate:a = upsamp(kgate)
  outall (agate * levl)*0.513

endin

instr 2          // Gate - passes signal under threshold
  setksmps 1

  levl:i = p4 / p5 // Level scaled to compensate for clipping
  thresh:i = p5  // Threshold

  ain:a = soundin("hamlet.aif")

  kin:k = downsamp(ain)
  pos:k = limit:k(kin, 0, 1)
  neg:k = limit:k(kin, -1, 0)
  gate1:k = (pos < thresh ? pos : 0)
  gate2:k = (neg > -thresh ? neg : 0)
  kgate:k = gate1 + gate2
  agate:a = upsamp(kgate)
  outall (agate * levl)*0.513

endin

instr 3          // Gate - passes loudest input
  setksmps 1

  levl:i = p4    // Output level

  ain1:a = soundin("dl_break1.aif")
  ain2:a = soundin("hamlet.aif")

  kin1:k = downsamp(ain1)
  kin2:k = downsamp(ain2)
  pos1:k = limit:k(kin1, 0, 1)
  neg1:k = limit:k(kin1, -1, 0)
  pos2:k = limit:k(kin2, 0, 1)
  neg2:k = limit:k(kin2, -1, 0)
  gate1:k = (pos1 > pos2 ? pos1 : pos2)
  gate2:k = (neg1 < neg2 ? neg1 : neg2)
  kgate:k = gate1 + gate2
  agate:a = upsamp(kgate)
  outall (agate * levl)*0.513

endin

instr 4          // Gate - passes quietest input
  setksmps 1

  levl:i = p4    // Output level

  ain1:a = soundin("dl_break1.aif")
  ain2:a = soundin("hamlet.aif")

  kin1:k = downsamp(ain1)
  kin2:k = downsamp(ain2)
  pos1:k = limit:k(kin1, 0, 1)
  neg1:k = limit:k(kin1, -1, 0)
  pos2:k = limit:k(kin2, 0, 1)
  neg2:k = limit:k(kin2, -1, 0)
  gate1:k = (pos1 < pos2 ? pos1 : pos2)
  gate2:k = (neg1 > neg2 ? neg1 : neg2)
  kgate:k = gate1 + gate2
  agate:a = upsamp(kgate)
  outall (agate * levl)*0.513

endin
</CsInstruments>
<CsScore>
// Passes signal over threshold
//  Strt Leng Levl Thresh
i 1 0.00 1.50 1.00 0.50

// Passes signal under threshold
//  Strt Leng Levl Thresh
i 2 2.00 1.50 1.00 0.25

// Passes loudest input
//  Strt Leng Levl
i 3 4.00 1.50 1.00

// Passes quietest input
//  Strt Leng Levl
i 4 6.00 1.50 1.00
e
</CsScore>
</CsoundSynthesizer>
