<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-time-stretch-modern.csd: Speed and Pitch from One Table
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gfil@global:i = ftgen(0, 0, 0, 1, "fox.wav", 0, 0, 1)

instr 1

  fsig:f = pvstanal:f(p4, 1, p5, gfil, p6, p7)
  aout:a = pvsynth(fsig)
  outs aout, aout
endin

instr 2

  speed:k = randi:k(2, 2, 2)   // speed randomly between -2 and 2
  kpitch:k = randi:k(2, 2, 2)  // pitch between 2 octaves lower or higher
  fsig:f = pvstanal:f(speed, 1, octave(kpitch), gfil)
  aout:a = pvsynth(fsig)
  outs aout, aout
endin
</CsInstruments>
<CsScore>
// speed pch det wrap
i 1 0  2.757 1 1   0 0
i 1 3  .     2 1   0 0
i 1 6  .     2 1   0 1
i 1 9  .     1 .75
i 2 12 10  // random scratching
e
</CsScore>
</CsoundSynthesizer>
