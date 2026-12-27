<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-table-controller-modern.csd: Bend a Controller with a Table
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 129, 10, 1)  // SINE WAVE
Tab2@global:i = ftgen(2, 0, 129, -7, 8, 64, 9, 64, 7)  // RESCALING FUNCTION (NOTE: UN-NORMALIZED FUNCTION - THE USE OF A MINUS SIGN IN THE GEN ROUTINE NUMBER). REFER TO CSOUND MANUAL REGARDING GEN 07 FOR MORE INFORMATION

instr 1                                        // beep instrument - activated by a score note - frequency variable using controller 1

  // output opcode channel | ctrlnumber | minimum | maximum | f.n._used_to_rescale_slider_values
  ctl:k = linseg:k(0, 8, 1, 8, 0, 8, 1, 8, 0)  // the fader goes up and down
  oct:k = tablei:k(ctl, 2, 1)                  // with a real fader: koct ctrl7 1, 1, 0, 1, 2

  // output opcode amplitude |    freq.    | f.n.
  sig:a = oscili:a(0.2, cpsoct(oct), 1)        // frequency is converted from 'oct' format into 'cps' (cycles per second) format as oscili expects
  outs sig * 4.3, sig * 4.3                    // send audio signal to the outputs
endin
</CsInstruments>
<CsScore>
i 1 0 36  // INSTRUMENT 1 PLAYS A NOTE FOR 1 HOUR
</CsScore>
</CsoundSynthesizer>
