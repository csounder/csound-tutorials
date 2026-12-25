<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-note-lifetime-modern.csd: An Alarm Clock for a Note
// Eduardo Moguillansky. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// by Eduardo Moguillansky

// nstance can be used to control the lifetime of a launched event
instr sineoscil
  freq:i = p4
  a0:a = poscil:a(0.5, freq)
  env:a = linsegr:a(0, 0.1, 1, 0.1, 0)
  a0 *= env
  outs a0, a0
endin

// an alarm clock; will trigger at `itime`, only once
opcode alarmclock(time:i):k
  kt:k = timeinsts()
  kout:k = (kt >= time && kt < time + ksmps / sr) ? 1 : 0
  xout kout
endop

instr master
  // event with a unique p1. Although isynth is a itime variable, at itime
  // it has a value of 0!!. Only at performance time it turns valid

  isynth:i = nstance:i(nstrnum("sineoscil") + 0.01, 0, -1, 200)

  // Stock the scheduled event after 2 seconds
  if alarmclock(2) == 1 then
  println "turning off instrument with id %d", isynth
  // notice that we convert isynth to ksynth to call turnoff at
  // ktime.
  ksynth:k = isynth
  turnoff isynth
  endif
endin
</CsInstruments>
<CsScore>
i "master" 0 4
e
</CsScore>
</CsoundSynthesizer>
