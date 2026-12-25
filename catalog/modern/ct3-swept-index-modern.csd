<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-swept-index-modern.csd: FM with a Swept Index
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)

// A Simple FM Instrument
// with swept modulation index

instr 1
  iamp:i = ampdbfs(p4)                             // p4=carrier amplitude in db
  freq:i = p5                                      // p5=base frequency
  icar:i = p6 * freq                               // p6=carrier frequency ratio
  imod:i = p7 * freq                               // p7=modulator frequency ratio
  ndx:i = ampdb(p8)                                // p8=modulation index
  ind:k = linseg:k(0, p3 * 0.5, ndx, p3 * 0.5, 0)  // sweeping modulation index
  amod:a = oscili:a(ind, imod, 1)
  kamp:k = linseg:k(0, p3 * 0.01, iamp, p3 * 0.98, iamp, p3 * 0.01, 0)
  acar:a = oscili:a(kamp, icar + amod, 1)
  outall acar
endin
</CsInstruments>
<CsScore>
// f1 defines a 2K (2048 point) sine wave using Gen10

//     Start    Dur      Amp    Pitch Carrier  Mod    Peak
//     in Sec   in Sec   in Db  in Hz Ratio    Ratio  Index

i 1 0   2 -4 110 1 1 70
i 1 2.5 . -4 .   1 2 .
i 1 5   . -4 .   1 4 .
e
</CsScore>
</CsoundSynthesizer>
