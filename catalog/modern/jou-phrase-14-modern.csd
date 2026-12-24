<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-phrase-14-modern.csd: Phrase Loops 4: Tables and a Metronome
// Jim Aiken. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 4096, 10, 1)
gPitches@global:i = ftgen(0, 0, 8, -2, 9.00, 9.00, 9.04, 9.04, 9.07, 9.07, 9.04, 8.00)
gStepLen@global:i = ftgen(0, 0, 8, -2, 1, 1, 1, 1, 1, 1, 2, 4)
gDurations@global:i = ftgen(0, 0, 8, -2, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 1, 1)
gMetro@global:k init 0

// a metronome:
instr 1
  gMetro = metro(p4)
endin

// a phrase player:
instr 2
  seqlength:i = p4
  stepnum:k init 0
  steplen:k init 1
  kpitch:k init 9.00
  dur:k init 0.5
  wait:k init 1
  if (gMetro == 1) then
  if (wait == 0) then
  kpitch = table:k(stepnum, gPitches)
  dur = table:k(stepnum, gDurations)
  event "i", 11, 0, dur, 0.25, kpitch
  steplen = table:k(stepnum, gStepLen)
  wait = steplen - 1
  stepnum = stepnum + 1
  if (stepnum >= seqlength) then
  stepnum = 0
  endif
  else
  wait = wait - 1
  endif
  endif
endin

// a sine wave with a plucked envelope:
instr 11
  dur:i = p3
  iamp:i = p4
  frq:i = cps2pch(p5, 12)
  kamp:k = linsegr:k(iamp, dur, 0.1, 0.5, 0)
  sig:a = oscili:a(kamp, frq, gSine)
  outs sig * 2.4, sig * 2.4
endin
</CsInstruments>
<CsScore>
// run the metronome for 16 seconds
i 1 0 16 2
//  play the sequence:
i 2 0    16  7
</CsScore>
</CsoundSynthesizer>
