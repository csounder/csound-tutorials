<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-two-from-one-modern.csd: One Controller, Two Pitches
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 129, 10, 1)  // SINE WAVE

instr 1                                     // simple beep instrument - can be activated via a connected MIDI keyboard

  // output opcode channel | ctrlnumber | minimum | maximum
  oct1:k init 8                             // controller 1, 8 to 9
  oct2:k init 8                             // controller 1, 8 to 7

  // output opcode amplitude |  frequency   | f.n.
  sig1:a = oscili:a(0.25, cpsoct(oct1), 1)  // two oscillators are created with different frequencies - frequency variables must be converted into CPS format from oct format
  sig2:a = oscili:a(0.25, cpsoct(oct2), 1)  // two oscillators are created with different frequencies - frequency variables must be converted into CPS format from oct format

  outs (sig1 + sig2), (sig1 + sig2)         // the two oscillators are mixed and sent to the output
endin
</CsInstruments>
<CsScore>
i 1 0 36  // INSTRUMENT 1 PLAYS A NOTE FOR 1 HOUR
</CsScore>
</CsoundSynthesizer>
