<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-am_example-modern.csd: AM Science Fiction Voice
// Erik Spjut. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // SINE TABLE

instr 12                            // AM sci-fi voice example
  afmod:a = expseg:a(8000, p3, 40)  // vary carrier frequency
  a1:a = soundin("hamlet.aif")
  a2:a = oscil:a(1, afmod, 1)       // generate carrier
  outall a1 * a2                    // modulate
endin
</CsInstruments>
<CsScore>
i 12 0 22
e
</CsScore>
</CsoundSynthesizer>
