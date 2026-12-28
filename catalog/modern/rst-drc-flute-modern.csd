<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-drc-flute-modern.csd: Dr.C: Flute from Low to High
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gSine@global:i = ftgen(0, 0, 4096, 10, 1)
gRvbL@global:a init 0
gRvbR@global:a init 0

instr 1
  Freq:i = cpsmidinn(p4)
  Amp:i = p5
  // pitch decides stereo position: low notes left, high notes right
  iPan:i = 0.2 + 0.6 * limit((p4 - 60) / 30, 0, 1)
  // jet stays in the 0.08 to 0.5 range, slightly narrower as pitch climbs
  Jet:i = 0.32 - 0.06 * limit((p4 - 72) / 16, 0, 1)
  Env:k = linsegr(0, 0.06, 1, 0.1, 0.85, 0.2, 0)
  Sig:a = wgflute(Env * Amp, Freq, Jet, 0.1, 0.1, 0.12, 5.2, 0.03, gSine, 100)
  // filtered noise burst gives a breathy chiff at the attack
  Chiff:a = butterbp(noise(1, 0), Freq * 2, Freq) * linseg(1, 0.12, 0) * Amp * 0.25
  Sig = dcblock2(Sig + Chiff)
  aL:a = Sig * cos(iPan * 1.5708) * 0.7
  aR:a = Sig * sin(iPan * 1.5708) * 0.7
  gRvbL += aL * 0.45
  gRvbR += aR * 0.45
  outs aL * 2.8, aR * 2.8
endin

instr 99
  WetL:a, WetR:a reverbsc gRvbL, gRvbR, 0.87, 9000
  // slow sweep of the wet return: dark, open wide, dark again
  Cut:k = linseg(500, 8, 8000, 8, 500, 4, 500)
  WetL = butterlp(WetL, Cut)
  WetR = butterlp(WetR, Cut)
  outs (WetL * 0.3) * 2.8, (WetR * 0.3) * 2.8
  gRvbL = 0
  gRvbR = 0
endin
</CsInstruments>
<CsScore>
i 99 0     18
i 1  0.00  0.50 72 0.30
i 1  0.50  0.50 74 0.30
i 1  1.00  0.50 76 0.30
i 1  1.50  0.50 79 0.30
i 1  2.00  0.90 84 0.32
i 1  3.10  0.35 79 0.28
i 1  3.45  0.35 76 0.28
i 1  3.80  0.35 79 0.28
i 1  4.15  0.35 84 0.28
i 1  4.80  0.70 83 0.28
i 1  5.50  0.70 79 0.28
i 1  6.20  0.70 76 0.27
i 1  6.90  1.20 74 0.27
i 1  8.40  0.40 76 0.27
i 1  8.80  0.40 79 0.27
i 1  9.20  1.00 83 0.28
i 1  10.40 3.50 72 0.26
i 1  10.40 3.50 76 0.22
i 1  10.40 3.50 79 0.20
i 1  10.40 3.50 84 0.18
i 1  10.40 3.50 88 0.14
</CsScore>
</CsoundSynthesizer>
