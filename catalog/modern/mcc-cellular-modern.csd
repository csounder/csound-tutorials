<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-cellular-modern.csd: Cellular Automata
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gInitTable@global:i = ftgen(1, 0, 64, -2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0) // initial states table
gOutTable@global:i = ftgen(2, 0, 64, 2, 0)  // output states table
gRuleFunc@global:i = ftgen(3, 0, -27, -2, 0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 1, 0, 0, 1, 0, 0, 1, 1, 0, 1, 0, 0) // rule function table

opcode TriggerToGatei(trig:k, dur:i):k
  dlytrig:k = delayk(trig, dur)
  gate:k = samphold:k(trig, trig + dlytrig)
  xout gate
endop

instr 1
  generate:k init 0                         // Trigger change: Manual
  kreinit:k init 0                          // Resend initial state
  AutoGenerate:k init 1                     // Trigger change: Auto
  CRate:k init 0.2                          // Trigger change: Rate, 0 to 8

  trig:k = trigger(generate, 0.5, 0)        // generate a 'bang' if manual trigger button (Trigger) is pressed
  ReinitTrig:k = trigger(kreinit, 0.5, 0)   // generate a 'bang' if reinitialise cell group trigger button (Restart) is pressed

  if AutoGenerate == 1 then                 // if 'Auto' is 'on'...
  AutoTrig:k = metro(CRate)                 // metronome
  trig += AutoTrig                          // add metronome triggers to manual triggers
  endif

  RuleLen:k init 8                          // Rule: Length, 1 to 27

  radius:k init 1                           // Rule: Radius, 1 to 2

  elements:k init 32                        // Output states elements, 1 to 64

  iter:k init 0                             // number of iterations we are away from the initial state

  if changed(elements) == 1 then            // if number of elements counter has been changed...
  Smsg:S = sprintfk("size(%d, 33)", 25 * elements * 0.5) // new length string
  chnset Smsg, "InputRange"                 // send to input group bracket
  chnset Smsg, "OutputRange"                // send to output group bracket
  endif

  if changed(RuleLen) == 1 then             // if rule length counter has been changed...
  Smsg = sprintfk("size(%d, 45)", 25 * RuleLen) // new length string
  chnset Smsg, "RuleRange"                  // send to rule function bracket
  endif

  IChange:k = changed(RuleLen, radius, elements)
  if IChange == 1 then                      // if any of these i-rate parameters has been changed
  reinit UPDATE                             // begin a reinitialisation pass from the label
  endif
  if ReinitTrig == 1 || IChange == 1 then   // if 'Restart' button has been pressed
  iter = 0                                  // Reset iterations counter
  chnset iter, "iter"                       // send zero value to GUI counter
  endif

UPDATE:                                     // reinitialise from here
  vcella trig, ReinitTrig, gOutTable, gInitTable, gRuleFunc, i(elements), i(RuleLen), i(radius)

  if trig == 1 then                         // if a trigger has been generated...
  iter += 1                                 // ...increment iterations counter
  chnset iter, "iter"                       // send new value to counter
  chnset "tablenumber(2)", "OutTable"       // update table display of cell output states
  endif

  // sonification
  sonify:k init 1                           // Sonification: On
  if sonify == 1 then
  if ReinitTrig == 1 then
  reinit NEW_RANDOM_ROW
  endif
NEW_RANDOM_ROW:
  grnd@global:i = ftgen(999, 0, 128, 21, 1) // set random distribution (32 uniform random values in the range 0-1)

  rireturn
  sync:k init 2                             // Sonification: Sync, 1 to 2: Free | Sync.

  if changed(sync) == 1 then
  if sync == 1 then
  chnset "visible(1)", "NRateID"
  chnset "visible(0)", "SyncRepeatsID"
  else
  chnset "visible(1)", "NRateID"
  chnset "visible(0)", "SyncRepeatsID"
  endif
  endif

  if sync == 2 && AutoGenerate == 1 then    // sync to cell metronome (only also if it as running)
  if trig == 1 then                         // resync note metronome to cell metronome
  reinit RESET_METRO
  endif
RESET_METRO:
  SyncRepeats:i = 4                         // Sonification: Repeats, 1 to 16
  NTrig:k = metro(CRate * SyncRepeats * elements) // mstronome synced to cell metronome
  rireturn
  else                                      // free metronome
  NRate:k init 8                            // Sonification: Rate, 1 to 72
  NTrig = metro(NRate)                      // metronome to trigger notes
  endif
  step:k init 0                             // Initial step
  if NTrig == 1 then                        // if metronome trigger is received
  act:k = table:k(step, gOutTable)          // read cell state 1=alive 0=dead
  if act == 1 then                          // if 'alive'
  NoteDur:k init 0.1                        // Sonification: Duration, 0.01 to 0.5
  event "i", 2, 0, NoteDur, step            // play a note
  endif
  step = wrap:k(step + 1, 0, elements)      // increment step counter
  endif
  endif
endin

instr 2                                     // sonification
  RndAmp:i = random:i(0.5, 1)               // random amplitude (to make sonification a little less mechanical)
  Amp:i = 0.3                               // Sonification: Amplitude, 0 to 1
  iNC:i = 100                               // Sonification: Note center, 0 to 127
  iNR:i = 64                                // Sonification: Note range, 0 to 72
  irnd:i = table:i(p4, grnd)                // read fixed random value for this cell
  note:i = limit:i(iNC + ((irnd - 0.5) * iNR), 0, 127) // note number (offset + random offset). Limited 0 - 127.
  p3 = p3 * octave((52 - note) / 24)        // scale duration according to note number. (Higher notes shorter, lower notes longer)
  env:a = expon:a(1, p3, 0.0001)            // amplitude envelope
  cps:a = expon:a(cpsmidinn(note), p3, cpsmidinn(note) / 8) // glissando
  sig:a = poscil:a((env - 0.0001) * Amp * RndAmp, cps) // audio oscillator
  sig *= poscil:a(1, 100)                   // ring modulate
  ipan:i = random:i(0.4, 0.6)               // random pan value (to make sonification a little less mechanical)
  aL:a, aR:a pan2 sig, ipan                 // stereo panned
  outs aL * 5.4, aR * 5.4                   // send audio to outputs
endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
