<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-fm-chorusing-modern.csd: Three FM Voices, Almost in Tune
// Shengzheng Zhang. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, .5, .333, .25, .2, .166, .142, .125, .111, .1, .09, .083, .076, .071, .066, .062)  // sawtooth

greverb@global:a init 0

instr 1
  cps:k = cpspch(p5)
  k1:k = expon:k(2, p3, 10)
  k2:k = linen:k(0.2, 0.5, p3, 1)                         // controls fm rate
  k3:k = linen:k(1, 0.5, p3, 1)

  a1:a = foscil(p4 * k3, cps * (k2 + 0.8), 1, 2, k1, 1)   // fm signal
  a2:a = foscil(p4 * k3, cps * 1.02 * (k2 + 0.8), 1, 2, k1, 1) // fm signal for chorusing
  a3:a = foscil(p4 * k3, cps * (k2 + 0.8) / 1.02, 1, 2, k1, 1) // fm signal for chorusing
  mix:a = (a1 + a2 + a3) / 3

  vincr greverb, mix / 3
  outs mix, mix

endin

instr 99                                                  // global reverb
  aL:a, aR:a reverbsc greverb, greverb, 0.9, 12000, sr, 0.5, 1

  low:a, high:a, bandl:a svfilter aL, 4000, 2             // bandpass filter for reverb
  low, high, bandr:a svfilter aR, 4000, 2

  outs bandl, bandr

  clear greverb
endin
</CsInstruments>
<CsScore>
i 1  0 10 .824 5.05
i 99 0 60
</CsScore>
</CsoundSynthesizer>
