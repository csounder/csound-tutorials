<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-buffer-play-modern.csd: Fill a Buffer and Play It
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0
// create buffer for 60 sec audio
gBuffer@global:i = ftgen(0, 0, 60 * sr, 2, 0)
instr 1999                                       // the end
  event_i "e", 0, 36
endin

instr Input
  // receive input channels 1 and 2 and make it global
  gInL@global:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  gInR@global:a = gInL
endin

schedule("Input", 0, -1)

instr Record
  Pointer:a = linseg:a(0, 60, 60 * sr)
  tablew(gInL, Pointer, gBuffer)
endin

schedule("Record", 0, 60)

instr Play
  Pointer:a = linseg:a(0, 60, 60 * sr)
  aPlay:a = table:a(Pointer, gBuffer)
  outs aPlay * 0.85, aPlay * 0.85
endin

schedule("Play", 5, 60)
</CsInstruments>
<CsScore>
i 1999 0 36  // stops after 36 seconds
</CsScore>
</CsoundSynthesizer>
