<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-live-grains-modern.csd: Live Granular Synthesis
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gTable@global:i = ftgen(0, 0, sr, 2, 0) // for one second of recording
gHalfSine@global:i = ftgen(0, 0, 1024, 9, 0.5, 1, 0)
gDelay@global:i = 1     // ms
instr 1999              // the end
  event_i "e", 0, 35
endin

instr Record
  aIn:a = diskin2:a("fox.wav", 1, 0, 1)
  gWritePointer@global:a = phasor(1)
  tablew(aIn, gWritePointer, gTable, 1)
endin

schedule("Record", 0, -1)

instr Granulator
  GrainDur:k = 30       // milliseconds
  Transpos:k = -300     // cent
  Density:k = 50        // Hz (grains per second)
  Distribution:k = 0.5  // 0-1
  Trig:k = metro(Density)
  if Trig == 1 then
  Pointer:k = k(gWritePointer) - gDelay / 1000
  Offset:k = random:k(0, Distribution / Density)
  schedulek("Grain", Offset, GrainDur / 1000, Pointer, cent(Transpos))
  endif
endin

schedule("Granulator", gDelay / 1000, -1)

instr Grain
  iStart:i = p4
  Speed:i = p5
  aOut:a = poscil3:a(poscil3:a(0.3, 1 / p3, gHalfSine), Speed, gTable, iStart)
  outs aOut * 2.9, aOut * 2.9
endin
</CsInstruments>
<CsScore>
i 1999 0 35  // stops after 35 seconds
</CsScore>
</CsoundSynthesizer>
