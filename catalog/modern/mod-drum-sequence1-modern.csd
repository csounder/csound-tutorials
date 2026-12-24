<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-drum-sequence1-modern.csd: A First Drum Sequencer
// Sam Marston. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

alwayson "clock"
alwayson "sequencer"
instr 1999                                // the end
  event_i "e", 0, 45
endin

instr clock

  gTempo@global:k = 100
  gSubdiv@global:k = 4
  gTicks@global:k = (gTempo / 60) * gSubdiv
  gMetro@global:k = metro(gTicks)
  // printk2   gkMetro

  // giCnt    cntCreate  16, 1
  // gi     count

reset:
  gCount@global:k init 1
  if (gMetro == 1) then
  gCount += 1
  endif
  if (gCount == gSubdiv * 4 + 1) then
  reinit reset
  endif
  rireturn

  // counter going up till isubdiv
  // reset:
  // gkcount init 0
  // if (kmetro == 1) then
  // gkcount += 1
  // endif
  // if (gkcount == isubdiv*50) then
  // reinit RESET
  // endif
  // rireturn

  subdiv:i = 16
  gbpm@global:i = 100
  gdur@global:i = ((60 / gbpm) / subdiv)  // duration of each note at chosen subdiv
  kmetro:k = metro((gbpm / 60) * subdiv)  // Metro clocking at chosen subdivision (16th notes)

endin

instr sequencer

  if gCount == 1 then
  gTrig@global:k = 1
  else
  gTrig = 0
  endif

  schedkwhen gTrig, 0, 1, "low", 0, 0.1

  schedkwhen gMetro, 0, 0, "tick", 0, 0.1

endin

instr tick

  amp:i = 0.5
  Env:a = expsegr:a(0.001, 0.01, 1, 0.3, 0.001, 0.1, 0.001)
  aTick:a = oscili:a(Env * amp, 500)

  outs aTick, aTick

endin

instr low

  amp:i = 0.5
  Env:a = expsegr:a(0.001, 0.01, 1, 0.3, 0.001, 0.1, 0.001)
  Tick:a = oscili:a(Env * amp, 250)

  outs Tick, Tick

endin
</CsInstruments>
<CsScore>
i 1999 0 45  // stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
