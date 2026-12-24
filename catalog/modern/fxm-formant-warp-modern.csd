<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-formant-warp-modern.csd: Octave Up, Mouth Down
// Victor Lazzarini. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1999                              // the end
  event_i "e", 0, 36
endin

instr 1
  siz:i = 2048
  as:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  fs1:f = pvsanal(dcblock2(as), siz, siz / 8, siz, 1)
  fs2:f = pvscale(pvswarp(fs1, 0.6, 0), 2)
  a2:a = pvsynth(fs2)
  outs a2
endin

schedule(1, 0, 20)
</CsInstruments>
<CsScore>
i 1999 0 36  // stops after 36 seconds
</CsScore>
</CsoundSynthesizer>
