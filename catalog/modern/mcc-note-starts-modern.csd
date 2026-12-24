<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-note-starts-modern.csd: A Key Starts an Instrument
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// instructions and info panel                 width | height | x | y

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gsine@global:i = ftgen(0, 0, 4096, 10, 1)
instr 1             // simple beep instrument - can be activated via a connected MIDI keyboard
  // output opcode amplitude | frequency | function_table
  sig:a = poscil:a(0.2, 440, gsine)
  outall sig * 4.3  // send audio output of oscillator to the output
endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
