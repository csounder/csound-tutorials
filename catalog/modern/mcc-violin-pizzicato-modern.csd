<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-violin-pizzicato-modern.csd: Pizzicato on Four Strings
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// string tunings (high to low)
gTuning@global:i = ftgen(0, 0, -4, -2, 76, 69, 62, 55)
// fret positions (high to low)
gfrets@global:i = ftgen(0, 0, -4, -2, 0, 0, 0, 0, 0, 0)
// play
gmute@global:i = ftgen(0, 0, -4, -2, 0, 0, 0, 0, 0, 0)

// fltk interface code

// label     | width | height | x | y

// switches                          on | off | type | width | height | x  | y | opcode | ins | starttim | idur
gPluck@global:k init 1                      // Pluck

gMidiOut@global:k init 0                    // MidiOut

// text boxes   min | max | step | type | width | height | x  | y
ggap@global:k init 0.1                      // Gap, 0 to 10
gdur@global:k init 5                        // Duration, 0 to 10

// knobs       min | max | exp | type | disp | width | x | y
gamp@global:k init 0.25                     // Level, 0 to 1

iy:i = 70
// text boxes     type | font | size | width | height | x  | y

gNote1@global:k init 48 + 7 * 1

Note:i = table:i(1 - 1, gTuning)

iy = iy + 20
gNote2@global:k init 48 + 7 * 2

Note = table:i(2 - 1, gTuning)

iy = iy + 20
gNote3@global:k init 48 + 7 * 3

Note = table:i(3 - 1, gTuning)

iy = iy + 20
gNote4@global:k init 48 + 7 * 4

Note = table:i(4 - 1, gTuning)

iy = iy + 20

iy = 70
// text boxes    type | font | size | width | height | x | y

ix:i = 120
ispace:i = 20
// text boxes     type | font | size |    width     | height | x | y

// switches                          on | off | type | width | height | x | y | opcode | ins | starttim | idur
gmute1@global:k init 0

gmute2@global:k init 0

gmute3@global:k init 0

gmute4@global:k init 0

ix = 150
NButtons:i = 15                             // 7
// general_text_settings   size | font |  align | red | green | blue

gStr1@global:k init 0
gStr2@global:k init 0
gStr3@global:k init 0
gStr4@global:k init 0

// general_text_settings   size | font |  align | red | green | blue

ix = 750
// text boxes     type | font | size | width | height | x  | y

// text boxes    type | font | size | width | height | x | y

// end of fltk interface code

opcode MIDI_Note_to_String, S, i
  num:i xin
  strset 0, "C"                             // Strings for the notes of the chromatic scale linked to integer values
  strset 1, "C#"
  strset 2, "D"
  strset 3, "D#"
  strset 4, "E"
  strset 5, "F"
  strset 6, "F#"
  strset 7, "G"
  strset 8, "G#"
  strset 9, "A"
  strset 10, "A#"
  strset 11, "B"
  Snote:S = strget(num % 12)                // Derive note name string from modulus value
  oct:i = int(num / 12) - 1                 // Derive octave number
  SNoteOct:S = sprintf("%s%i", Snote, oct)  // Concatanate note name and octave number and create a new string
  xout SNoteOct
endop

instr 1                                     // sense mouse position and velocity and trigger plucks when appropriate

  trig:k = trigger(gPluck, 0.5, 0)

  schedkwhen trig * (1 - gmute1), 0, 0, 2 + (1 / 10), ggap * (4 - 1), gdur, 1 // expand the macro for each of the six strings
  schedkwhen trig * (1 - gmute2), 0, 0, 2 + (2 / 10), ggap * (4 - 2), gdur, 2
  schedkwhen trig * (1 - gmute3), 0, 0, 2 + (3 / 10), ggap * (4 - 3), gdur, 3
  schedkwhen trig * (1 - gmute4), 0, 0, 2 + (4 / 10), ggap * (4 - 4), gdur, 4
endin

gDampMap@global:i = ftgen(0, 0, 128, -27, 0, 0.9, 36, 0.9, 55, 0.85, 76, 0.55, 127, 0.55)

instr 2                                     // string pluck
  if gPluck == 0 then
  turnoff
  endif

  kfret:k = table:k(p4 - 1, gfrets)         // read fret position from table
  trig:k = changed(kfret)
  if trig == 1 then
  reinit RESTART_NOTE
  endif
RESTART_NOTE:
  num:i = table:i(p4 - 1, gTuning)          // read open string note from table
  ifret:i = table:i(p4 - 1, gfrets)         // read fret position from table

  damp:i = tablei:i(num + ifret, gDampMap)  // string damping factor
  plk:i = 0.1
  pick:k = 0.3                              // pick up position
  sig:a = wgpluck2(plk, gamp, cpsmidinn(num + ifret), pick, damp) // use string model, wgpluck
  env:a = linsegr:a(0, 0.0008, 1, p3 - 0.1008, 0, 0.1, 0) // amplitude envelope. Attack removes excessive 'click'. Decays to nothing across note duration (p3). Short release stage prevents click if a note is interrupted.
  sig = sig * env                           // apply amplitude envelope and plucking velocity
  outs sig * 2.6, sig * 2.6

  if i(gMidiOut) == 1 then
  // MIDI OUTPUT**  without -Q in <CsOptions> this output will go nowhere
  noteondur 1, num + ifret, 100, p3
  endif

  krelease:k = release()

endin

instr 3                                     // (always on) if a note counter value changes update its value in the tuning table
  // a macro is created to prevent code repetition which is then expanded six times, once for each string

  trig1:k = changed(gNote1, gStr1)
  if trig1 == 1 then
  tablew gNote1, 1 - 1, gTuning
  reinit UPDATE_LABEL1

  endif
UPDATE_LABEL1:
  Tuning:i = i(gNote1)
  SNoteOct1:S = MIDI_Note_to_String(Tuning)

  OutNote:i = i(gNote1) + i(gStr1)
  SNoteOct1 = MIDI_Note_to_String(OutNote)

  rireturn
  trig2:k = changed(gNote2, gStr2)
  if trig2 == 1 then
  tablew gNote2, 2 - 1, gTuning
  reinit UPDATE_LABEL2

  endif
UPDATE_LABEL2:
  Tuning = i(gNote2)
  SNoteOct2:S = MIDI_Note_to_String(Tuning)

  OutNote = i(gNote2) + i(gStr2)
  SNoteOct2 = MIDI_Note_to_String(OutNote)

  rireturn
  trig3:k = changed(gNote3, gStr3)
  if trig3 == 1 then
  tablew gNote3, 3 - 1, gTuning
  reinit UPDATE_LABEL3

  endif
UPDATE_LABEL3:
  Tuning = i(gNote3)
  SNoteOct3:S = MIDI_Note_to_String(Tuning)

  OutNote = i(gNote3) + i(gStr3)
  SNoteOct3 = MIDI_Note_to_String(OutNote)

  rireturn
  trig4:k = changed(gNote4, gStr4)
  if trig4 == 1 then
  tablew gNote4, 4 - 1, gTuning
  reinit UPDATE_LABEL4

  endif
UPDATE_LABEL4:
  Tuning = i(gNote4)
  SNoteOct4:S = MIDI_Note_to_String(Tuning)

  OutNote = i(gNote4) + i(gStr4)
  SNoteOct4 = MIDI_Note_to_String(OutNote)

  rireturn
endin

instr 6                                     // fret position changed

  tablew i(gStr1), 1 - 1, gfrets
  tablew i(gStr2), 2 - 1, gfrets
  tablew i(gStr3), 3 - 1, gfrets
  tablew i(gStr4), 4 - 1, gfrets
endin
</CsInstruments>
<CsScore>
i 1 0 36  // trigger plucks when required
i 3 0 36  // sense changes of note number counters
</CsScore>
</CsoundSynthesizer>
