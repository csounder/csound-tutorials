<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-spjut-buzz-modern.csd: Buzz that Glides
// Erik Spjut. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 4
  harm:i = p6
  a1:a = linseg:a(0, 0.05, 0.854, p3 - 0.1, 0.854, 0.05, 0, 1, 0)
  freq:a = expon:a(p4, p3, p5)
  a2:a = buzz(1, freq, harm, 1, -1)
  outall a1 * a2
endin
</CsInstruments>
<CsScore>
//    st  dur     strt    end         #harmonics
//                Hz      Hz
i 4 0 10 20 10000 40
e
</CsScore>
</CsoundSynthesizer>
