<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-voice-limit-modern.csd: How Many Voices?
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// on | off | type | width | height | x | y | opcode | ins | starttim | idur
gExit@global:k init 0              // Exit Example
// value display boxes    width | height | x |  y

// min  | max | exp | type |  disp  | width | height | x | y
gatt@global:k init 0.01            // Attack Time, 0.01 to 12
gdec@global:k init 4               // Decay Time, 0.01 to 8
gsus@global:k init 0.6             // Sustain Level, 0 to 1
grel@global:k init 1               // Release Time, 0.01 to 12
// counters       min | max | STEP1 | STEP2 | type | width | height  | x | y | opcode
gPolyLimit@global:k init 1         // Polyphony Limit, 1 to 127

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// number of active notes
// (notes in release stage regarded as inactive)
gactive@global:k init 0
instr 1                            // note triggering instrument
  gactive init i(gactive) + 1      // increment note counter
  if gactive > i(gPolyLimit) then  // if polyphony is exceeded (through the addition of new note)
  turnoff                          // remove this note
  endif
  rel:k = release()                // if note held = 0, if note released = 1
  trig:k = trigger(rel, 0.5, 0)    // when release flag crosses 0.5 upwards, i.e. note has been released...
  if trig == 1 then
  gactive = gactive - 1            // ...decrement active notes counter
  endif
  cps:i = cpsmidinn(p4)            // read cycles per second values from MIDI keyboard input
  amp:i = 1 * p5 / 127
  // att      |  dec    |  sus    |   rel
  env:a = madsr:a(i(gatt), i(gdec), i(gsus), i(grel)) // MIDI sensing ADSR envelope with linear segments
  fco:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel)) // MIDI sensing ADSR envelope with linear segments
  // output opcode   amp      CPS function_table
  sig:a = vco2(0.3 * amp, cps, 0)  // audio oscillator
  sig = moogvcf2(sig, cps * fco * 6 * amp, 0.6)
  outall (sig * env) * 2.7         // send audio back to instr 1
endin

instr 999                          // quit
  exitnow                          // exit csound immediately
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
