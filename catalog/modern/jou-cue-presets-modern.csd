<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-cue-presets-modern.csd: One Keyboard, Three Cues
// Joachim Heintz. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSin@global:i = ftgen(0, 0, 1024, 10, 1)
gHann@global:i = ftgen(0, 0, 4096, 20, 2)
seed 0

instr Master
  // receive the value of the widget "cue"
  gCue@global:k init 2  // cue, 1 to 1e+12
endin

instr Midi

  iNotNum:i = p4
  Vel:i = p5

  // ;cues forward / rewind
  Cue:i = i(gCue)
  if iNotNum == 72 then

  igoto end
  elseif iNotNum == 48 then

  igoto end
  endif

  // ;single presets / cues
  // ;CUE 1: general instrument call for all notes
  if Cue == 1 then
  event_i "i", "cue1", 0, 1, iNotNum, Vel

  // ;CUE 2: different instruments for each midi key
  elseif Cue == 2 then
  if iNotNum < 60 then
  event_i "i", "cue2a", 0, 1, iNotNum, Vel
  else
  event_i "i", "cue2b", 0, 1, iNotNum, Vel
  endif
  endif

end:
  turnoff
endin

instr cue1
  // e.g. mode
  p3 = 10
  Fq1:i = cpsmidinn(p4)
  iQ:i = random:i(50, 300)
  Imp:a = mpulse(p5 * 0.2 / 127, p3)
  Fq2:i = Fq1 * 1.47
  Fq3:i = Fq1 * 2.09
  Fq4:i = Fq1 * 2.56
  Mode1:a = mode(Imp, Fq1, iQ)
  Mode2:a = mode(Imp, Fq2, iQ)
  Mode3:a = mode(Imp, Fq3, iQ)
  Mode4:a = mode(Imp, Fq4, iQ)
  aMode:a = Mode1 + Mode2 + Mode3 + Mode4
  outs aMode * 1.5, aMode * 1.5
endin

instr cue2a
  // e.g. sample (different durations, volumes, skiptimes, speeds)
  Sfile:S = "fox.wav"
  FilLen:i = filelen(Sfile)
  dur:i = random:i(0.1, 1)
  idb:i = random:i(-18, 0)
  skip:i = random:i(0, FilLen - dur)
  speed:i = random:i(-2, 2)
  dir:i = random:i(-1, 1)
  dir = (dir < 0 ? -1 : 1)
  speed = pow:i(2, speed)
  Fox:a = diskin:a(Sfile, speed * dir, skip, 1)
  env:k = linseg:k(0, 0.01, ampdb(idb), p3 - 0.02, ampdb(idb), 0.01, 0)
  outs (Fox * env) * 1.5
endin

instr cue2b
  // e.g. granular
  Len:i = random:i(3, 10)
  p3 = Len
  // ifreq   =         cpsmidinn(p4)
  freq:i = random:i(200, 400)
  dens:i = random:i(10, 100)
  amp:i = 1 / dens
  graindur:i = random:i(0.01, 0.3)
  mgdur:i = 0.3         // maximum grain dur
  aGrain:a = grain(amp, freq, dens, amp, 0, graindur, gSin, gHann, mgdur, 1)
  aGrain = linen:a(aGrain * p5 * 0.01, p3 / 10, p3, p3 / 10)
  outs aGrain * 1.5, aGrain * 1.5
endin
</CsInstruments>
<CsScore>
i "Master" 0 14
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i "Midi" 0   0.66 48 100
i "Midi" 0.6 0.66 55 80
i "Midi" 1.2 0.66 60 90
i "Midi" 1.8 0.66 63 85
i "Midi" 2.4 0.66 67 95
i "Midi" 3   0.66 72 110
i "Midi" 3.6 0.66 70 90
i "Midi" 4.2 1.32 67 80
i "Midi" 5.4 3    48 85
i "Midi" 5.4 3    60 85
i "Midi" 5.4 3    63 85
i "Midi" 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
