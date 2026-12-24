<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-01d03-linrand-modern.csd: Dice with a Preference
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

// define opcodes for linear distribution

opcode linrnd_low(iMin:i, iMax:i):i
  // linear random with precedence of lower values
  // generate two random values with the random opcode
  One:i = random:i(iMin, iMax)
  Two:i = random:i(iMin, iMax)
  // compare and get the lower one
  iRnd:i = One < Two ? One : Two
  xout iRnd
endop

opcode linrnd_high(iMin:i, iMax:i):i
  // linear random with precedence of higher values
  // generate two random values with the random opcode
  One:i = random:i(iMin, iMax)
  Two:i = random:i(iMin, iMax)
  // compare and get the higher one
  iRnd:i = One > Two ? One : Two
  xout iRnd
endop

// instruments for the different distributions

instr notes_uniform
  // how many notes to be played
  HowMany:i = p4
  // trigger as many instances of instr play as needed
  ThisNote:i = 0
  iStart:i = 0
  until ThisNote == HowMany do
  MidiPch:i = random:i(36, 84)    // midi note
  Dur:i = random:i(0.5, 1)        // duration
  event_i "i", "play", iStart, Dur, int(MidiPch)
  iStart += Dur                   // increase start
  ThisNote += 1                   // increase counter
  enduntil
  // reset the duration of this instr to make all events happen
  p3 = iStart + 2
  // trigger next instrument two seconds after the last note
  event_i "i", "notes_linrnd_low", p3, 1, HowMany
endin

instr notes_linrnd_low
  HowMany:i = p4
  ThisNote:i = 0
  iStart:i = 0
  until ThisNote == HowMany do
  MidiPch:i = linrnd_low(36, 84)  // lower pitches preferred
  Dur:i = linrnd_high(0.5, 1)     // longer durations preferred
  event_i "i", "play", iStart, Dur, int(MidiPch)
  iStart += Dur
  ThisNote += 1
  enduntil
  // reset the duration of this instr to make all events happen
  p3 = iStart + 2
  // trigger next instrument two seconds after the last note
  event_i "i", "notes_linrnd_high", p3, 1, HowMany
endin

instr notes_linrnd_high
  HowMany:i = p4
  ThisNote:i = 0
  iStart:i = 0
  until ThisNote == HowMany do
  MidiPch:i = linrnd_high(36, 84) // higher pitches preferred
  Dur:i = linrnd_low(0.3, 1.2)    // shorter durations preferred
  event_i "i", "play", iStart, Dur, int(MidiPch)
  iStart += Dur
  ThisNote += 1
  enduntil
  // reset the duration of this instr to make all events happen
  p3 = iStart + 2
  // call instr to exit csound
  event_i "i", "exit", p3 + 1, 1
endin

// instruments to play the sounds and to exit csound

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
  outs aL * 4.4, aR * 4.4
endin

instr exit
  exitnow
endin
</CsInstruments>
<CsScore>
i "notes_uniform" 0 1 23  // set number of notes per instr here
// instruments linrnd_low and linrnd_high are triggered automatically
e
</CsScore>
</CsoundSynthesizer>
