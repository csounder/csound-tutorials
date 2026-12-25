<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// c4x-some-of-the-bins-modern.csd: Every Third Bin
// Colman O'Reilly and Iain McCurdy. From The Csound Catalog: Csound for Live: More Devices. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  gfftsize@global:i = 1024

  ginoosc@global:i = 256

  trig:k = metro(100)
  if (trig == 1) then
  gknoosc@global:k init 80                       // Oscillators, 1 to 256
  gfmod@global:k init 1                          // Pitch, 0.25 to 4
  gbinoffset@global:k init 4                     // First bin, 0 to 100
  gbinincr@global:k init 3                       // Every n-th bin, 1 to 16
  endif

  changed1:k = changed(gknoosc, gbinoffset, gbinincr)
  if changed1 == 1 then
  reinit LIMIT
  endif
LIMIT:
  ginoosc = limit:i(i(gknoosc), 0, (((gfftsize * 0.5) + 1) - i(gbinoffset)) / i(gbinincr))
  rireturn

endin

instr 2
  binoffset:k init 1
  binincr:k init 1
  kfmod:k init 1
  kginoosc:k init 1
  ginL@global:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  ginR@global:a = ginL
  ampfix:i = 1
  noosc:k = int(gknoosc)
  kfmod = tonek(gfmod, 20)
  binoffset = int(gbinoffset)
  binincr = int(gbinincr)

  fsigL:f = pvsanal(ginL, gfftsize, gfftsize / 4, gfftsize, 1)
  fsigR:f = pvsanal(ginR, gfftsize, gfftsize / 4, gfftsize, 1)

  outL:a = pvsadsyn(fsigL, ginoosc, kfmod, i(binoffset), i(binincr))
  outR:a = pvsadsyn(fsigR, ginoosc, kfmod, i(binoffset), i(binincr))

  outL = balance(outL, ginL)
  outR = balance(outR, ginR)

  outL = clip(outL, 0, 0.99)
  outR = clip(outR, 0, 0.99)

  outs outL * ampfix, outR * ampfix
endin
</CsInstruments>
<CsScore>
i 1 0   12
i 2 .01 11.99
e
</CsScore>
</CsoundSynthesizer>
