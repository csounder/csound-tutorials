<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-pluck-midi-modern.csd: A Pluck That Is Brighter When You Hit It
// Sam Marston. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gOut@global:a init 0

instr 1

  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127
  Attack:i = 0.01   // seconds
  iRelease:i = 0.1  // seconds
  // kndx line 0, 10, 20
  rvbgain:i = 0.1

  Env:k = linsegr:k(0, Attack, amp, 10, 0, iRelease, 0)
  a1:a = pluck(Env, cps, cps / amp, 0, 6)
  outs a1, a1

  gOut = gOut + a1 * rvbgain

endin

instr 2

  rvbtime:i = 0.9

  aR:a, aL:a reverbsc gOut, gOut, rvbtime, 5000

  outs aR, aL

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
