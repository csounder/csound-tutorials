<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-table-arp-modern.csd: Arpeggio from Tables
// Scott Daughtrey. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// initialize global reverb channels
gRvbL@global:a init 0
gRvbR@global:a init 0
// initialize Count at -1 so Note tables are read starting at index 0
gCount@global:i = -1
// arpeggio note tables
gMinAdd2@global:i = ftgen(1, 0, -12, -2, 60, 62, 63, 67, 72, 74, 75, 74, 72, 67, 63, 62)
gMajAdd2@global:i = ftgen(2, 0, -12, -2, 60, 62, 64, 67, 72, 74, 76, 74, 72, 67, 64, 62)

instr Trigger
  Trig:k = metro(8)
  schedkwhen Trig, 0, 0, "Arps", 0, 1 / 3, p4, p5, p6  // trigger a note
endin

instr Arps
  gCount = gCount + 1
  Note:i = table(gCount, p6, 0, 0, 1)                  // read incrementally from the table
  Env:k = linsegr(0, 0.003, p5, p3, p5, 0.5, 0)        // amplitude envelope
  iRnd:i = random(0.92, 0.98)                          // randomize amp and pluck point
  Dtn:i = random(-0.05, 0.05)                          // random detune
  Freq:i = cpsmidinn(Note + p4 + Dtn)                  // convert note table values to cps
  Sig:a = wgpluck2(iRnd, Env / 5 * iRnd, Freq, 0.25, 0.06) // plucked string opcodr
  Env2:k = linseg(0.1, p3 / 2, 0)
  Sig2:a = oscil(Env2 * 0.1 * iRnd, Freq + 12)         // sine osc one octave higher
  MixL:a = Sig + Sig2 / 2
  MixR:a = Sig + Sig2
  gRvbL += Sig * 0.22                                  // send to global reverb channels
  gRvbR += Sig * 0.22
  outs MixL, MixR
endin

instr Reverb
  RvbL:a, RvbR:a reverbsc gRvbL, gRvbR, 0.91, 11000
  outs RvbL, RvbR
  clear gRvbL, gRvbR
endin
</CsInstruments>
<CsScore>
i "Reverb" 0 34
// for instr Trigger: p4=number of semi-tones
// away from original note table freqs,
// p5=amp, p6=table used
i "Trigger" 0  5   0  .8 1
i .         5  .   -4 .8 2
i .         10 .   -7 .8 1
i .         15 5.1 -2 .8 2

i . 22 1   -12 .8 1
i . 23 .   -9  .8 2
i . 24 .   -7  .8 1
i . 25 .   -4  .8 2
i . 26 .   -2  .8 2
i . 27 2   0   .8 1
i . 29 0.7 3   .8 2
e
</CsScore>
</CsoundSynthesizer>
