<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-01d04-trirand-modern.csd: Dice That Love the Middle
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

// udo for triangular distribution
opcode trirnd(iMin:i, iMax:i):i
  // generate two random values with the random opcode
  One:i = random:i(iMin, iMax)
  Two:i = random:i(iMin, iMax)
  // get the mean and output
  iRnd:i = (One + Two) / 2
  xout iRnd
endop

// instruments for uniform and triangular distribution

instr notes_uniform
  // how many notes to be played
  HowMany:i = p4
  // trigger as many instances of instr play as needed
  ThisNote:i = 0
  iStart:i = 0
  until ThisNote == HowMany do
  MidiPch:i = random:i(36, 84)  // midi note
  Dur:i = random:i(0.25, 1.75)  // duration
  event_i "i", "play", iStart, Dur, int(MidiPch)
  iStart += Dur                 // increase start
  ThisNote += 1                 // increase counter
  enduntil
  // reset the duration of this instr to make all events happen
  p3 = iStart + 2
  // trigger next instrument two seconds after the last note
  event_i "i", "notes_trirnd", p3, 1, HowMany
endin

instr notes_trirnd
  HowMany:i = p4
  ThisNote:i = 0
  iStart:i = 0
  until ThisNote == HowMany do
  MidiPch:i = trirnd(36, 84)    // medium pitches preferred
  Dur:i = trirnd(0.25, 1.75)    // medium durations preferred
  event_i "i", "play", iStart, Dur, int(MidiPch)
  iStart += Dur
  ThisNote += 1
  enduntil
  // reset the duration of this instr to make all events happen
  p3 = iStart + 2
  // call instr to exit csound
  event_i "i", "exit", p3 + 1, 1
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
  outs (aL * 4.3)*0.495, (aR * 4.3)*0.495
endin

instr exit
  exitnow
endin
</CsInstruments>
<CsScore>
i "notes_uniform" 0 1 23  // set number of notes per instr here
// instr trirnd will be triggered automatically
e
</CsScore>
</CsoundSynthesizer>
