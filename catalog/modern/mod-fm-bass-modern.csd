<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-fm-bass-modern.csd: FM Bass with an Envelope
// Sam Marston. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gOut@global:a init 0

instr 1

  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127

  iA:i = 1.505    // controller 70, 0.01 to 3
  iD:i = 5.05     // controller 71, 0.1 to 10
  iS:i = 0.55     // controller 72, 0.1 to 1
  iR:i = 1.55     // controller 73, 0.1 to 3
  kFM:k init 2.5  // controller 74, 0 to 5

  // iA = 0.01 ;seconds
  // iD = 7 ;seconds
  // iS = 0 ;level
  // iR = 0.1 ;seconds

  ndx:k = expsegr:k(0.0001, iA, 10 + (amp * 5), iD, 1 + (amp * 5), iS, 0.01, iR, 0.01)
  rvbgain:i = 0.3

  Env:a = linsegr:a(0, iA, amp, iD, iS, iR, 0)
  a1:a = foscil(Env / 8, cps, 1, 2, ndx * kFM)
  outs a1 * 2.3, a1 * 2.3

  gOut = gOut + a1 * rvbgain

endin

instr 2

  rvbtime:i = 0.7

  aR:a, aL:a reverbsc gOut, gOut, rvbtime, 5000

  outs aR * 2.3, aL * 2.3

  gOut = 0

endin
</CsInstruments>
<CsScore>
i 2 0 14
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
</CsScore>
</CsoundSynthesizer>
