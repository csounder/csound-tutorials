<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-lineto-two-modern.csd: A Better lineto
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

maxalloc 2, 1                               // restrict polyphony of instr 2 to '1'/monophonic.
gcos@global:i = ftgen(0, 0, 131072, 11, 1)  // cosine wave needed by gbuzz

opcode lineto2(input:k, time:k):k
  trig:k = changed(input, time)             // reset trigger
  if trig == 1 then                         // if new note has been received or if portamento time has been changed...
  reinit RESTART
  endif
RESTART:                                    // restart 'linseg' envelope
  if i(time) == 0 then                      // 'linseg' fails if duration is zero...
  output:k = i(input)                       // ...in which case output simply equals input
  else
  output = linseg:k(i(output), i(time), i(input)) // linseg envelope from old value to new value
  endif
  rireturn
  xout output
endop

gnote@global:k init 60

instr 1                                     // note on/off and note number registering instrument. this instrument will be triggered by notes played on the midi keyboard
  note:i = p4                               // read in midi note number
  gnote = note                              // create a k-rate global variable version of midi note number that will be used in instrument 2.
  event_i "i", 2, 0, -1                     // the very first midi note played will trigger an infinitely held note in instr 2. the maxalloc setting in the orchestra header will prevent any further triggerings.
endin

instr 2                                     // sound producing instrument
  kactive:k = active:k(1)                   // sense number of active instances of instr 1
  if kactive == 0 then                      // all no instances of instr 1 are playing, i.e. if all midi notes have been released...
  turnoff                                   // turn this instrument off
  endif

  // create portamento on pitch parameter
  porttime:k = linseg:k(0, 0.01, 0.1)       // portamento time rises quickly to a held value (0.1)
  note:k = lineto2(gnote, porttime)         // apply portamento to note changes
  env:a = linsegr:a(0, 0.01, 1, 0.01, 0)    // amplitude envelope. senses note release
  sig:a = gbuzz(0.3 * env, cpsmidinn(note), 50, 1, 0.6, gcos) // gbuzz oscillator

  outs sig * 2.8, sig * 2.8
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
