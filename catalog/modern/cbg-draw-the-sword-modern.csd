<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-draw-the-sword-modern.csd: En Garde: Drawing a Sword
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.
// sr is set by the host

instr 1                  // read button an trigger a note event accordingly
  gPlaySound@global:k init 1 // Draw sword
  if trigger:k(gPlaySound, 0.5, 0) == 1 then
  event "i", 2, 0, -1
  endif
endin

// UDO for a single resonance partial
opcode PARTIAL, a, aaiiiip
  InSig:a, aQ:a, ResFreqBase:i, ResFreqRange:i, ResOffset:i, NPartials:i, iCount:i xin
  Partial:a = mode(InSig, limit:i(exprand(ResFreqRange) + ResFreqBase, 20, sr / 3.1415927), aQ * (2^random(-ResOffset, ResOffset)))
  Mix:a = a(0)
  if iCount <= NPartials then
  Mix = PARTIAL(InSig, aQ, ResFreqBase, ResFreqRange, ResOffset, NPartials, iCount + 1)
  endif
  xout Partial + Mix
endop

instr 2                  // 'drawing a sword' sound effect

  // drawing of the sword part of the sound
  DrawDur:i = 0.7        // Drawing sword: Duration, 0.01 to 2
  Roughness:i = 1000     // Drawing sword: Density, 100 to 10000
  Env:k = expseg:k(0.1, 0.3 * (DrawDur / 0.7), 1, DrawDur - 0.4, 1, 0.1 * (DrawDur / 0.7), 0.1, 1, 0.1)
  Draw:a = dust2:a(0.1 * (Env - 0.1), Roughness)
  Draw = reson(Draw, 8000, 3000, 1)
  iFB:i = 0.17           // Drawing sword: Feedback, 0 to 0.249
  Freq1:a = expseg:a(300, (0.3 * (DrawDur / 0.7)) + (DrawDur - 0.4), 811, 1, 811)
  Freq2:a = expseg:a(717, (0.3 * (DrawDur / 0.7)) + (DrawDur - 0.4), 933, 1, 933)
  Draw = wguide2(Draw, Freq1, Freq2, 10000, 10000, iFB, iFB)
  Draw = wguide2(Draw, Freq1, Freq2, 10000, 10000, iFB, iFB)
  Draw = dcblock2(Draw)
  // outs  aDraw * 1, aDraw * 1

  // ringing
  seed 879
  aQ:a = linseg:a(1, (0.3 * (DrawDur / 0.7)) + (DrawDur - 0.4), 1, 0.05, 800)
  ResFreqBase:i = 1400   // Ringing: Frequency base, 500 to 6000
  ResFreqRange:i = 5880  // Ringing: Frequency range, 500 to 12000
  NPartials:i = 10
  Ring:a = PARTIAL(Draw, aQ, ResFreqBase, ResFreqRange, 2, 20)
  Ring *= 1
  outs Ring * 0.84, Ring * 0.84

  // wait until resonance has died away before turning off instrument
  if rms:k(Ring) < 0dbfs * 0.00001 && timeinsts() > 1 then
  turnoff
  endif
endin
</CsInstruments>
<CsScore>
// draw the sword five times
i 2 0  -1
i 2 4  -1
i 2 8  -1
i 2 12 -1
i 2 16 -1
e 22
</CsScore>
</CsoundSynthesizer>
