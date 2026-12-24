<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-isorhythm-modern.csd: Isorhythm
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// fltk interface code

// label        | width | height | x | y

// switches                                    on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                            // On/Off
gMetroOnOff@global:k init 1                       // Metronome
gNoOLap@global:k init 0                           // No Overlaps

// counters           min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gtempo@global:k init 120                          // Tempo, 1 to 800
gNoteFn@global:k init 4                           // Note Row, 1 to 5
gRhyFn@global:k init 11                           // Rhythm, 1 to 13
gDurFn@global:k init 11                           // Duration Row, 1 to 13

// value_display_boxes    width | height | x | y

// sliders     min | max | exp | type | disp  | width | height | x | y
ggain@global:k init 0.2                           // Gain, 0 to 1

// initial values of sliders
// opcode  value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

// note, rhythm and duration rows stored as GEN 2 function tables.
// end of each row is indicated by a -1. tables sizes can therefore exceed the number of elements they contain. table sizes should not be smaller than the number of elements they contain.
// non-power of 2 function tables are allowed if preseded by a minus sign
gnotes1@global:i = ftgen(0, 0, 256, -2, 63, 63, 63, 68, 68, 70, 70, 75, 72, 68, 68, 72, 68, 65, 73, 70, 67, 68, 68, 70, 72, 72, 72, 73, 72, 72, 70, 70, 72, 73, 73, 73, 75, 73, 72, 75, 75, 75, 72, 68, 75, 72, 68, 63, 63, 63, 67, 70, 73, 70, 67, 70, 68, 66, 65, 68, 68, 68, 67, 68, 70, 70, 71, 71, 71, 71, 73, 75, 70, 71, 70, 68, 68, 68, 71, 70, 68, 68, 67, 75, 75, 75, 72, 68, 70, 75, 75, 75, 72, 68, 70, 63, 68, 70, 72, 73, 75, 77, 70, 77, 75, 72, 73, 70, 68, 63, 63, 63, 63, 63, 63, 63, 75, 75, 75, 72, 68, 70, 75, 75, 75, 72, 68, 70, 63, 68, 70, 72, 73, 75, 77, 70, 77, 75, 72, 73, 70, 68, 68, 68, 68, -1)
gnotes2@global:i = ftgen(0, 0, 128, -2, 63, 65, 67, 65, 68, 67, 65, 62, 63, 72, 70, 68, 67, 65, 67, 63, 70, 63, 65, 67, 65, 68, 67, 65, 62, 63, 72, 70, 68, 67, 65, 67, 63, 70, 65, 67, 65, 62, 58, 68, 67, 65, 62, 58, 70, 68, 67, 67, 69, 69, 70, 70, 75, 74, 74, 72, 70, 72, 70, 70, 68, 67, 65, 67, 68, 70, 72, 68, 65, 63, 67, 65, 63, 75, 74, 74, 72, 70, 72, 70, 70, 68, 67, 65, 67, 68, 70, 72, 68, 65, 63, 67, 65, 63, -1)
gnotes3@global:i = ftgen(0, 0, 128, -2, 70, 70, 72, 69, 70, 72, 74, 74, 75, 74, 72, 70, 72, 70, 69, 70, 70, 72, 74, 75, 77, 77, 77, 77, 75, 74, 75, 75, 75, 75, 74, 72, 74, 75, 74, 72, 70, 74, 75, 77, 79, 75, 74, 72, 70, -1)
gnotes4@global:i = ftgen(0, 0, 128, -2, 65, 62, 58, 62, 65, 70, 74, 72, 70, 62, 64, 65, 65, 65, 74, 72, 70, 69, 67, 69, 70, 70, 65, 62, 58, 65, 62, 58, 62, 65, 70, 74, 72, 70, 62, 64, 65, 65, 65, 74, 72, 70, 69, 67, 69, 70, 70, 65, 62, 58, 74, 74, 75, 77, 77, 75, 74, 72, 74, 75, 75, 75, 74, 72, 70, 69, 67, 69, 70, 62, 64, 65, 65, 70, 70, 70, 69, 67, 67, 67, 72, 75, 74, 72, 70, 70, 69, 65, 65, 70, 72, 74, 75, 77, 70, 72, 74, 75, 72, 70, -1)
gnotes5@global:i = ftgen(0, 0, -9, -2, 60, 62, 65, 67, 69, 67, 65, 62, -1)

gRhy1@global:i = ftgen(0, 0, 256, -2, 1 / 3, 2 / 3, 1 / 3, 1, 1, 1, 1, 1.5, 0.5, 2 / 3, 1 / 3, 2 / 3, 1 / 3, 1, 2, 2 / 3, 1 / 3, 3, 2 / 3, 1 / 3, 1, 1, 1, 2 / 3, 1 / 3, 1, 2, 2 / 3, 1 / 3, 1, 1, 1, 2 / 3, 1 / 3, 3, 2 / 3, 1 / 3, 1, 2 / 3, 1 / 3, 1, 2 / 3, 1 / 3, 8 / 3, 1 / 3, 2 / 3, 1 / 3, 2, 1, 2 / 3, 1 / 3, 1, 1, 2, 1, 2 / 3, 1 / 3, 1, 2 / 3, 1 / 3, 3, 1, 1.5, 0.5, 0.5, 0.5, 0.5, 0.5, 3, 0.5, 0.5, 1.5, 0.5, 0.5, 0.5, 0.5, 0.5, 1, 8 / 3, 1 / 3, 2.5, 0.5, 2 / 3, 1 / 3, 11 / 3, 1 / 3, 2.5, 0.5, 2 / 3, 1 / 3, 3, 1, 3, 1, 4, 2, 1, 1, 3, 1, 2.5, 0.5, 2 / 3, 1 / 3, 0.5, 0.25, 0.25, 0.5, 0.5, 0.5, 0.5, 2 / 3, 1 / 3, 2.5, 0.5, 2 / 3, 1 / 3, 11 / 3, 1 / 3, 2.5, 0.5, 2 / 3, 1 / 3, 3, 1, 3, 1, 4, 2, 1, 1, 3, 1, 2.5, 0.5, 2 / 3, 1 / 3, 1, 0.75, 0.25, 2 / 3, -1)
gRhy2@global:i = ftgen(0, 0, 128, -2, 1.5, 0.5, 1, 1, 1, 1, 0.5, 0.5, 1, 1, 1, 1, 1, 1, 0.5, 0.5, 2, 1.5, 0.5, 1, 1, 1, 1, 0.5, 0.5, 1, 1, 1, 1, 1, 1, 0.5, 0.5, 2, 1.5, 0.5, 0.5, 0.5, 1, 1, 1, 0.5, 0.5, 1, 1, 1, 1, 1, 1, 0.5, 0.5, 2, 1.5, 0.5, 0.5, 0.5, 1, 1.5, 0.5, 0.5, 0.5, 1, 1.5, 0.25, 0.25, 0.5, 0.5, 0.5, 0.5, 1, 0.5, 0.5, 2, 1.5, 0.5, 0.5, 0.5, 1, 1.5, 0.5, 0.5, 0.5, 1, 1.5, 0.25, 0.25, 0.5, 0.5, 0.5, 0.5, 1, 0.5, 0.5, 2, -1)
gRhy3@global:i = ftgen(0, 0, 128, -2, 1, 1, 1, 1.5, 0.5, 1, 1, 1, 1, 1.5, 0.5, 1, 1, 1, 1, 1, 0.5, 0.5, 0.5, 0.5, 1, 1, 1, 1.5, 0.5, 1, 1, 1, 1, 1.5, 0.5, 1, 1, 0.5, 0.5, 0.5, 0.5, 1.5, 0.5, 1, 0.5, 0.5, 1, 1, 2, -1)
gRhy4@global:i = ftgen(0, 0, 128, -2, 0.75, 0.25, 1, 1, 1, 2, 0.75, 0.25, 1, 1, 1, 2, 0.5, 0.5, 1.5, 0.5, 1, 2, 0.5, 0.5, 1, 1, 1, 1, 1, 0.75, 0.25, 1, 1, 1, 2, 0.75, 0.25, 1, 1, 1, 2, 0.5, 0.5, 1.5, 0.5, 1, 2, 0.5, 0.5, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 0.5, 0.5, 1, 1, 1, 2, 1, 1.5, 0.5, 1, 2, 0.5, 0.5, 1, 1, 1, 2, 1, 1, 1, 0.5, 0.5, 1, 1, 1, 1, 0.5, 0.5, 0.5, 0.5, 1, 1, 0.5, 0.5, 1.5, 0.5, 0.5, 0.5, 2, 0.5, 0.5, 1.5, 0.5, 1, 2, -1)
gRhy5@global:i = ftgen(0, 0, 4, -2, 1, 0.5, 0.5, -1)
gRhy6@global:i = ftgen(0, 0, -3, -2, 1, 0.5, -1)
gRhy7@global:i = ftgen(0, 0, -3, -2, 2 / 3, 1 / 3, -1)
gRhy8@global:i = ftgen(0, 0, 16, -2, 1 / 2, 1 / 2, 1 / 3, 1 / 3, 1 / 3, 1 / 5, 1 / 5, 1 / 5, 1 / 5, 1 / 5, -1)
gRhy9@global:i = ftgen(0, 0, 4, -2, 1 / 2, 1 / 2, -1)
gRhy10@global:i = ftgen(0, 0, 8, -2, 0.5, 0.25, -1)
gRhy11@global:i = ftgen(0, 0, 8, -2, 1 / 2, 1 / 2, 1 / 3, 1 / 3, 1 / 3, -1)
gRhy12@global:i = ftgen(0, 0, -9, -2, 1 / 4, 1 / 4, 1 / 4, 1 / 4, 1 / 2, 1 / 2, 1 / 2, 1 / 2, -1)
gRhy13@global:i = ftgen(0, 0, -9, -2, 1 / 4, 1 / 4, 1 / 4, 1 / 4, 1 / 2, 1 / 2, 1 / 2, -1)

gDur1@global:i = ftgen(0, 0, 256, -2, 1 / 3, 2 / 3, 1 / 3, 1, 1, 1, 1, 1.5, 0.5, 2 / 3, 1 / 3, 2 / 3, 1 / 3, 1, 2, 2 / 3, 1 / 3, 3, 2 / 3, 1 / 3, 1, 1, 1, 2 / 3, 1 / 3, 1, 2, 2 / 3, 1 / 3, 1, 1, 1, 2 / 3, 1 / 3, 3, 2 / 3, 1 / 3, 1, 2 / 3, 1 / 3, 1, 2 / 3, 1 / 3, 8 / 3, 1 / 3, 2 / 3, 1 / 3, 2, 1, 2 / 3, 1 / 3, 1, 1, 2, 1, 2 / 3, 1 / 3, 1, 2 / 3, 1 / 3, 3, 1, 1.5, 0.5, 0.5, 0.5, 0.5, 0.5, 3, 0.5, 0.5, 1.5, 0.5, 0.5, 0.5, 0.5, 0.5, 1, 8 / 3, 1 / 3, 2.5, 0.5, 2 / 3, 1 / 3, 11 / 3, 1 / 3, 2.5, 0.5, 2 / 3, 1 / 3, 3, 1, 3, 1, 4, 2, 1, 1, 3, 1, 2.5, 0.5, 2 / 3, 1 / 3, 0.5, 0.25, 0.25, 0.5, 0.5, 0.5, 0.5, 2 / 3, 1 / 3, 2.5, 0.5, 2 / 3, 1 / 3, 11 / 3, 1 / 3, 2.5, 0.5, 2 / 3, 1 / 3, 3, 1, 3, 1, 4, 2, 1, 1, 3, 1, 2.5, 0.5, 2 / 3, 1 / 3, 1, 0.75, 0.25, 2 / 3, -1)
gDur2@global:i = ftgen(0, 0, 128, -2, 1.5, 0.5, 1, 1, 1, 1, 0.5, 0.5, 1, 1, 1, 1, 1, 1, 0.5, 0.5, 2, 1.5, 0.5, 1, 1, 1, 1, 0.5, 0.5, 1, 1, 1, 1, 1, 1, 0.5, 0.5, 2, 1.5, 0.5, 0.5, 0.5, 1, 1, 1, 0.5, 0.5, 1, 1, 1, 1, 1, 1, 0.5, 0.5, 2, 1.5, 0.5, 0.5, 0.5, 1, 1.5, 0.5, 0.5, 0.5, 1, 1.5, 0.25, 0.25, 0.5, 0.5, 0.5, 0.5, 1, 0.5, 0.5, 2, 1.5, 0.5, 0.5, 0.5, 1, 1.5, 0.5, 0.5, 0.5, 1, 1.5, 0.25, 0.25, 0.5, 0.5, 0.5, 0.5, 1, 0.5, 0.5, 2, -1)
gDur3@global:i = ftgen(0, 0, 128, -2, 1, 1, 1, 1.5, 0.5, 1, 1, 1, 1, 1.5, 0.5, 1, 1, 1, 1, 1, 0.5, 0.5, 0.5, 0.5, 1, 1, 1, 1.5, 0.5, 1, 1, 1, 1, 1.5, 0.5, 1, 1, 0.5, 0.5, 0.5, 0.5, 1.5, 0.5, 1, 0.5, 0.5, 1, 1, 2, -1)
gDur4@global:i = ftgen(0, 0, 128, -2, 0.75, 0.25, 1, 1, 1, 2, 0.75, 0.25, 1, 1, 1, 2, 0.5, 0.5, 1.5, 0.5, 1, 2, 0.5, 0.5, 1, 1, 1, 1, 1, 0.75, 0.25, 1, 1, 1, 2, 0.75, 0.25, 1, 1, 1, 2, 0.5, 0.5, 1.5, 0.5, 1, 2, 0.5, 0.5, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 0.5, 0.5, 1, 1, 1, 2, 1, 1.5, 0.5, 1, 2, 0.5, 0.5, 1, 1, 1, 2, 1, 1, 1, 0.5, 0.5, 1, 1, 1, 1, 0.5, 0.5, 0.5, 0.5, 1, 1, 0.5, 0.5, 1.5, 0.5, 0.5, 0.5, 2, 0.5, 0.5, 1.5, 0.5, 1, 2, -1)
gDur5@global:i = ftgen(0, 0, 4, -2, 1, 0.5, 0.5, -1)
gDur6@global:i = ftgen(0, 0, -3, -2, 1, 0.5, -1)
gDur7@global:i = ftgen(0, 0, -3, -2, 2 / 3, 1 / 3, -1)
gDur8@global:i = ftgen(0, 0, 16, -2, 1 / 2, 1 / 2, 1 / 3, 1 / 3, 1 / 3, 1 / 5, 1 / 5, 1 / 5, 1 / 5, 1 / 5, -1)
gDur9@global:i = ftgen(0, 0, 4, -2, 1 / 2, 1 / 2, -1)
gDur10@global:i = ftgen(0, 0, 8, -2, 0.5, 0.25, -1)
gDur11@global:i = ftgen(0, 0, 8, -2, 1 / 2, 1 / 2, 1 / 3, 1 / 3, 1 / 3, -1)
gDur12@global:i = ftgen(0, 0, -9, -2, 1 / 4, 1 / 4, 1 / 4, 1 / 4, 1 / 2, 1 / 2, 1 / 2, 1 / 2, -1)
gDur13@global:i = ftgen(0, 0, -9, -2, 1 / 4, 1 / 4, 1 / 4, 1 / 4, 1 / 2, 1 / 2, 1 / 2, -1)

gsine@global:i = ftgen(0, 0, 4096, 10, 1)         // sine waveform (used for metronome)
gcos@global:i = ftgen(0, 0, 16384, 11, 1)         // COSINE WAVEFORM (USED BY gbuzz)

gsend@global:a init 0                             // global saudio variable used to send audio to reverb instrument

instr 1                                           // note triggering instrument
  // indexes (all initialized to zero / start of the row)
  RhyNdx:i = 0
  gNoteNdx@global:i = 0
  DurNdx:i = 0

  if gOnOff == 0 then                             // if on/off switch is off
  turnoff2 p1, 0, 0                               // turn this instrument off
  endif                                           // end of conditional branch

start:                                            // LABEL - EACH SUBSEQUENT NEW NOTE STARTS HERE AS DIRECTED BNY THE reinit STATEMENT FURTHER DOWN
  Rhy:i = table:i(RhyNdx, gRhy1 + i(gRhyFn) - 1)  // read rhythm value from table
  if Rhy == -1 then                               // if end of row has been reached...
  RhyNdx = 0                                      // ...reset note index to beginning of the row...
  igoto start                                     // ...AND REDO THE NOTE READING OPERATION BY JUMPING IMMEDIATELY BACK TO THE LABEL 'start'
  endif                                           // end of conditional branch
  RhyNdx = RhyNdx + 1                             // increment the rhythm index
  Rhy = Rhy * (60 / i(gtempo))                    // rescale according to current tempo

repeatDur:                                        // label
  Dur:i = table:i(DurNdx, gDur1 + i(gDurFn) - 1)  // read rhythm value from table
  if Dur == -1 then                               // if end of row has been reached...
  DurNdx = 0                                      // ...reset duration index to beginning of the row...
  igoto repeatDur                                 // ...AND REDO THE DURATION READING OPERATION BY JUMPING IMMEDIATELY BACK TO THE LABEL 'repeatDur'
  endif                                           // end of conditional branch
  DurNdx = DurNdx + 1                             // increment the rhythm index
  Dur = Dur * (60 / i(gtempo))                    // rescale according to current tempo

  if Dur > Rhy && i(gNoOLap) == 1 && Rhy != 0 then // if duration is greater than rhythm value and fltk gui instructs 'no overlaps'...
  Dur = Rhy                                       // restrict duration to the current rhythm value
  endif                                           // end of conditional branch

  event_i "i", 2, 0, Dur                          // instruct sound producing instrument to play a note. p3 may be modulated in called instrument
  if Rhy=0 then                                   // if rhythm is zero this is part of a chord so call another note from the row
  DurNdx = DurNdx - 1                             // regress duration counter so that all notes of the chord will have the same duration
  endif                                           // end of conditional branch

  timout 0, Rhy, wait                             // jump reinitialization instruction for the given time

  reinit start                                    // REINITIALIZATION FROM LABEL 'start'

wait:                                             // LABEL 'wait'
  rireturn                                        // return from reinitialization pass

  // metronome
  trig:k = metro(gtempo / 60)                     // metronone trigger
  if gRhyFn == 1 then                             // rhythm row 1 has an up-beat
  trig = vdel_k(trig, (1 / 3) * (60 / gtempo), 20) // delay the metronome trigger by the duration of the upbeat - maximum delay is what this duration would be if tempo was 1
  endif
  schedkwhen trig * gMetroOnOff, 0, 0, 100, 0, 0.005 // call metronome instrument to play a 'click'
endin

instr 2                                           // sound producing instrument
  if gOnOff == 0 then                             // if on/off switch is off
  turnoff2 p1, 0, 0                               // turn this instrument off
  endif                                           // end of conditional branch

repeat:                                           // loop back to here if the end of the note row has been reached
  Note:i = table:i(gNoteNdx, gnotes1 + i(gNoteFn) - 1) // read note value from table
  if Note=-1 then                                 // if note value is -1 then the end of the row has been reached...
  gNoteNdx = 0                                    // ...reset note index to zero (the beginning of the row)
  igoto repeat                                    // re-read a note value (will be the first note in the row)
  endif                                           // end of conditional branch
  gNoteNdx = gNoteNdx + 1                         // increment note index counter

  env:a = expsega(0.001, 0.005, 1, p3 - 0.055, 0.8, 0.05, 0.001) // amplitude envelope
  mul:k = expseg:k(0.1, 0.01, 0.5, 0.03, 0.4, 1, 0.4) // amplitude coefficient multipler
  a1:a = gbuzz(env * ggain, cpsmidinn(Note), 40, 1, mul, gcos) // gbuzz OSCILLATOR
  outs a1 * 3.2, a1 * 3.2                         // send audio to outputs
  gsend = gsend + (a1 * 0.3)                      // send some audio through global audio send channel
endin

instr 100                                         // metronome
  cps:a = expon:a(15000, p3, 20)                  // pitch envelope
  env:a = linseg:a(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0) // amplitude envelope
  a1:a = poscil:a(0.2 * env, cps, gsine)          // audio oscillator
  outs a1 * 3.2, a1 * 3.2                         // send audio to outputs
endin

instr 1000                                        // reverb (always on)
  RvbL:a, RvbR:a reverbsc gsend, gsend, 0.8, 10000 // create stereo reverb
  outs RvbL * 3.2, RvbR * 3.2                     // send audio to outputs
  clear gsend                                     // clear global audio variable (to prevent accumulation running away with itself)
endin
</CsInstruments>
<CsScore>
i 1000 0 36  // REVERB STAYS ON FOR 1 HOUR (AND KEEPS PERFORMANCE GOING)

i 1 0 14
</CsScore>
</CsoundSynthesizer>
