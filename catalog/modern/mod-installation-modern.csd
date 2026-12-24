<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-installation-modern.csd: Installation for a Daisy
// Aman Jagwani. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

gkseq@global:k[] = fillarray:k(71, 67, 79, 74, 71, 74, 79, 76, 83, 76)

seed 0
instr 1999  // the end
  event_i "e", 0, 45
endin

instr 1     // metronome
  gtempo@global:k = 600
  gclick@global:k = metro(gtempo / 60)
endin

instr 2     // counter
  subdiv:i = 4
  // counter going up till isubdiv
RESET:
  gcount@global:k init 0
  if (gclick == 1) then
  gcount += 1
  endif
  if (gcount == subdiv * 50) then
  reinit RESET
  endif
  rireturn
endin

instr 10
  randcps:k = rspline:k(0.1, 4, 0.1, 0.5)
  grandtrig@global:k = metro(randcps)
  bubdiv:k = trandom(grandtrig, 1, 6)
  if (gcount % int(bubdiv) == 0) then
  bubtrig:k = 1
  else
  bubtrig = 0
  endif
  schedkwhen bubtrig, 0, 1, 3, 0, (60 / gtempo) * bubdiv * 1
endin

instr 3     // marimba
  kindex:k = chnget:k("AnalogIn0")
  kdelay:k = chnget:k("AnalogIn6")
  ndex:i = random:i(0, 10)
  ndex = int(ndex)
  note:k = gkseq[ndex]
  amp:i = (0.9 + rnd(0.1))
  dur:i = p3
  note = cpsmidinn(note - 24)
  indx:a = expseg:a(30, dur / 2, 0.00001)
  env:a = expsegr:a(0.001, 0.01, 0.1, dur, 0.01, dur / 4, 0.001)
  mod1:a = oscili:a((indx * kindex) * (note * 4), note * 3)
  car1:a = oscili:a(1, note * 2 + mod1)
  al:a = (car1) * env * amp
  ar:a = (car1) * env * amp
  outs al * 8.6, ar * 8.6
  chnmix (al + ar) * (0.9 + rnd(0.1)) * kdelay, "delayL"
  chnmix (al + ar) * (0.9 + rnd(0.1)) * kdelay, "delayR"
endin

instr 4     // delay
  delL:a = chnget:a("delayL")
  delR:a = chnget:a("delayR")
  hpf:k init 200
  lpf:k init 7500
  kfb:k init 0.9
  afb:a init 0
  delL = butterhp(delL, hpf)
  delR = butterhp(delR, hpf)
  delayModL:a = rspline:a(0.99, 1.01, 0.1, 9)
  delayModR:a = rspline:a(0.99, 1.01, 0.1, 9)
  delayl:a = vdelay(delL + afb, 280 * delayModL, 1000)
  adelayr:a = vdelay(delR + afb, 310 * delayModR, 1000)
  afb = ((delayl + adelayr) * 0.5) * kfb
  delayl = butterlp(delayl, lpf)
  adelayr = butterlp(adelayr, lpf)
  outs (delayl * 0.5) * 8.6, (adelayr * 0.5) * 8.6
  chnclear "delayL"
  chnclear "delayR"
endin

schedule(1, 0, 60 * 60 * 24 * 7)
schedule(2, 0, 60 * 60 * 24 * 7)
schedule(10, 0, 60 * 60 * 24 * 7)
schedule(4, 0, 60 * 60 * 24 * 7)
</CsInstruments>
<CsScore>
i 1999 0 45  // stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
