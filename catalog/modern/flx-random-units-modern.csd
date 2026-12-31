<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-random-units-modern.csd: More Dice, Other Melodies
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

// sequence of units as array****/
giSequence@global:i[] = array(0, 1.2, 1.4, 2.2, 2.4, 3.2, 3.6)
gSeqIndx@global:i = 0                   // startindex

// udo definitions
opcode linrnd_low(iMin:i, iMax:i, MaxCount:i):i
  // linear random with precedence of lower values
  // set counter and initial (absurd) result
  iCount:i = 0
  iRnd:i = iMax
  // loop and reset iRnd
  until iCount == MaxCount do
  UniRnd:i = random:i(iMin, iMax)
  iRnd = UniRnd < iRnd ? UniRnd : iRnd
  iCount += 1
  enduntil
  xout iRnd
endop

opcode linrnd_high(iMin:i, iMax:i, MaxCount:i):i
  // linear random with precedence of higher values
  // set counter and initial (absurd) result
  iCount:i = 0
  iRnd:i = iMin
  // loop and reset iRnd
  until iCount == MaxCount do
  UniRnd:i = random:i(iMin, iMax)
  iRnd = UniRnd > iRnd ? UniRnd : iRnd
  iCount += 1
  enduntil
  xout iRnd
endop

opcode trirnd(iMin:i, iMax:i, MaxCount:i):i
  // set a counter and accumulator
  iCount:i = 0
  Accum:i = 0
  // perform loop and accumulate
  until iCount == MaxCount do
  UniRnd:i = random:i(iMin, iMax)
  Accum += UniRnd
  iCount += 1
  enduntil
  // get the mean and output
  iRnd:i = Accum / MaxCount
  xout iRnd
endop

// one instrument to perform all distributions
// 0 = uniform, 1 = linrnd_low, 2 = linrnd_high, 3 = trirnd
// the fractional part denotes the number of units, e.g.
// 3.4 = triangular distribution with four sub-units
instr 1999                              // the end
  event_i "e", 0, 35
endin

instr notes
  // how many notes to be played
  HowMany:i = p4
  // by which distribution with how many units
  Which:i = giSequence[gSeqIndx]
  Distrib:i = int(Which)
  Units:i = round(frac(Which) * 10)
  // set min and max duration
  MinDur:i = 0.1
  MaxDur:i = 2
  // set min and max pitch
  MinPch:i = 36
  MaxPch:i = 84

  // trigger as many instances of instr play as needed
  ThisNote:i = 0
  iStart:i = 0
  iPrint:i = 1

  // for each note to be played
  until ThisNote == HowMany do

  // calculate iMidiPch and iDur depending on type
  if Distrib == 0 then
  MidiPch:i = random:i(MinPch, MaxPch)  // midi note
  Dur:i = random:i(MinDur, MaxDur)      // duration
  elseif Distrib == 1 then
  MidiPch = linrnd_low(MinPch, MaxPch, Units)
  Dur = linrnd_high(MinDur, MaxDur, Units)
  elseif Distrib == 2 then
  MidiPch = linrnd_high(MinPch, MaxPch, Units)
  Dur = linrnd_low(MinDur, MaxDur, Units)
  else
  MidiPch = trirnd(MinPch, MaxPch, Units)
  Dur = trirnd(MinDur, MaxDur, Units)
  endif

  // call subinstrument to play note
  event_i "i", "play", iStart, Dur, int(MidiPch)

  // increase start tim and counter
  iStart += Dur
  ThisNote += 1
  // avoid continuous printing
  iPrint = 0
  enduntil

  // reset the duration of this instr to make all events happen
  p3 = iStart + 2

  // increase index for sequence
  gSeqIndx += 1
  // call instr again if sequence has not been ended
  if gSeqIndx < lenarray(giSequence) then
  event_i "i", "notes", p3, 1, HowMany
  // or exit
  else
  event_i "i", "exit", p3, 1
  endif
endin

// instruments to play the sounds and exit csound
instr play
  // increase duration in random range
  Dur:i = random:i(p3, p3 * 1.5)
  p3 = Dur
  // get midi note and convert to frequency
  MidiNote:i = p4
  Freq:i = cpsmidinn:i(MidiNote)
  // generate note with karplus-strong algorithm
  aPluck:a = pluck(0.2, Freq, Freq, 0, 1)
  aPluck = linen:a(aPluck, 0, p3, p3)
  // filter
  Filter:a = mode(aPluck, Freq, 0.1)
  // mix aPluck and aFilter according to MidiNote
  // (high notes will be filtered more)
  Mix:a = ntrpol:a(aPluck, Filter, MidiNote, 36, 84)
  // panning also according to MidiNote
  // (low = left, high = right)
  iPan:i = (MidiNote - 36) / 48
  aL:a, aR:a pan2 Mix, iPan
  outs (aL * 4.3)*0.596, (aR * 4.3)*0.596
endin

instr exit
  exitnow
endin
</CsInstruments>
<CsScore>
i 1999    0 35  // stops after 35 seconds
i "notes" 0 1  23  // set number of notes per instr here
</CsScore>
</CsoundSynthesizer>
