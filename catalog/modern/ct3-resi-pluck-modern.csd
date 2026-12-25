<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-resi-pluck-modern.csd: A String through the dam Opcode
// Marc Resibois. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, 0)  // BASIC WAVE TABLE

instr 1

  ic1:i = 1
  ic2:i = 10000
  thresh:k init 5000
  is1:i = 1
  is2:i = 1

  apluck:a = pluck(30000, 110, 110, 0, 3)
  aout:a = dam(apluck, thresh, ic1, ic2, is1, is2)
  outall aout / 32768

endin
</CsInstruments>
<CsScore>
i 1 0 4
e
</CsScore>
</CsoundSynthesizer>
