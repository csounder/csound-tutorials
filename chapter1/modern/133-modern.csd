<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 133-modern.csd - Lowpass with Resonance
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 133
  amp:i       = ampdbfs(p4)
  freq:i      = p5
  resonance:i = p8

  cutoff:k  = expon(p6, p3, p7)
  string1:a = pluck(amp, freq, freq, 0, 1)
  band:a    = butterbp(string1, cutoff, cutoff * 0.2)
  low:a     = butterlp(string1, cutoff)
  outall(low + band * resonance)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur  dBFS  frq  fc1   fc2  resgn
i 133  0     .1   -5    440  1000  20   1
i .    +     .    <     <    <     .    <
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    -35   55   60    20   30
i .    .     .    <     <    <     <    <
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     5    -15   880  2000  200  5

</CsScore>
</CsoundSynthesizer>
