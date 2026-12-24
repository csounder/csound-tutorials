<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-bend-midiin-modern.csd: Pitch Bend without a Note
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// switches                                  on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                       // On/Off
// fltk-counters        min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gBendRange@global:k init 2                   // Bend Range (semitones), -48 to 48
// initialise valuators  value | handle

// instructions and info panel                      width | height | x | y
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gwave@global:i = ftgen(0, 0, 4096, 10, 1, 1 / 4, 1 / 9, 1 / 16, 1 / 25, 1 / 36, 1 / 49, 1 / 64, 1 / 81) // a rich waveform
instr 1                                      // simple synthesizer with pitch bend
  status:k, chan:k, data1:k, data2:k midiin  // read in midi
  if status=224 then                         // conditionally branch when trigger is received and when status byte is something other than zero
  val:k = (data2 - 64) / 32
  endif
  bend:k = val * gBendRange                  // kbend RESCALED TO COVER SEMITONE RANGE DEMANDED BY FLTK COUNTER
  bend = semitone(bend)                      // converted to a ratio of transposition
  porttime:k = linseg:k(0, 0.01, 0.01)       // a function that quickly ramps up from zero to a held value that will be used as portamento time
  bend = portk(bend, porttime)               // apply portamento smoothing to pitch bend variable
  // output opcode amplitude |  frequency   | function_table
  sig:a = poscil:a(0.2, 440 * bend, gwave)   // create audio oscillator
  outall sig * 4.3                           // send audio output of oscillator to the output
  if gOnOff == 0 then
  turnoff
  endif
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
