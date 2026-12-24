<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-note-tricks-modern.csd: Holding, Tying and Stopping Notes
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

instr 1
  freq:k = line:k(300, abs(p3), 1000)
  aout:a = oscil:a(0.2, freq, 1)
  outs aout * 2.1, aout * 2.1
endin

instr 2  // Same as above but with envelope
  freq:k = line:k(300, abs(p3), 1000)
  env:k = linenr:k(0.2, 1, 1, 0.01)
  aout:a = oscil:a(env, freq, 1)
  outs aout * 2.1, aout * 2.1
endin
</CsInstruments>
<CsScore>
i 1 0 -30  // Turn on held note

i -1 ^+1 1  // Turn it off

i 1.1 ^+1 -20  // Turn on note 1.1
i 1.2 ^+2 -20  // Turn on note 1.2

i -1.2 ^+0.5 1  // Turn off 1.2
i -1.1 ^+1 1  // Turn off 1.1

i 2 ^+1 -20  // Turn on instr 2
i -2 ^+3 1  // Turn off instr 2

// For information on Score processing (e.g the ^character
// stand on the i character and press Shift+F1
// or stand on the i and go to Help->Show Opcode Entry
e
</CsScore>
</CsoundSynthesizer>
