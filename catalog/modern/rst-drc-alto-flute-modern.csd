<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-drc-alto-flute-modern.csd: Dr.C: Alto Flute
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
  // alto flute: one fixed jet for every note keeps the bore in its first mode
  Env:k = linsegr(0, 0.15, 1, 0.25, 0.85, 0.35, 0)
  Jet:i = 0.26
  Sig:a = wgflute(Amp, Freq, Jet, 0.1, 0.1, 0.1, 4.8, 0.05, gSine, 50) * Env
  // soft band-passed breath bed that follows the note envelope
  Breath:a = butterbp(noise(1, 0), Freq * 2, Freq) * Env * Amp * 0.12
  // soft chiff at the attack
  Chiff:a = butterbp(noise(1, 0), Freq * 3, Freq * 1.5) * linseg(1, 0.18, 0) * Amp * 0.12
  // rolling off the highs gives the dark, hollow color
  aTone:a = butterlp(Sig + Breath + Chiff, Freq * 5 + 800)
  aTone = dcblock2(aTone)
  iPan:i = 0.4 + 0.2 * limit((p4 - 55) / 24, 0, 1)
  aL:a = aTone * cos(iPan * 1.5708)
  aR:a = aTone * sin(iPan * 1.5708)
  gRvbL += aL * 0.45
  gRvbR += aR * 0.45
  outs aL * 2.6, aR * 2.6
endin

instr 99
  WetL:a, WetR:a reverbsc gRvbL, gRvbR, 0.88, 6500
  outs (WetL * 0.35) * 2.6, (WetR * 0.35) * 2.6
  gRvbL = 0
  gRvbR = 0
endin
</CsInstruments>
<CsScore>
i 99 0     21
i 1  0.00  1.40 55 0.26
i 1  1.40  1.00 59 0.26
i 1  2.40  1.00 62 0.26
i 1  3.40  1.80 67 0.27
i 1  5.20  1.00 66 0.25
i 1  6.20  1.00 64 0.25
i 1  7.20  2.00 62 0.26
i 1  9.20  1.00 59 0.25
i 1  10.20 1.00 62 0.25
i 1  11.20 1.40 64 0.26
i 1  12.60 2.60 67 0.27
i 1  15.20 3.50 55 0.24
i 1  15.20 3.50 62 0.20
i 1  15.20 3.50 67 0.18
i 1  15.20 3.50 71 0.15
</CsScore>
</CsoundSynthesizer>
