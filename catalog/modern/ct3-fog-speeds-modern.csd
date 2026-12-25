<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-fog-speeds-modern.csd: fog Moves through a Sound
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 131072, 1, "hellorcb.aif", 0, 4, 0)
Tab2@global:i = ftgen(2, 0, 1024, 7, 0, 1024, 1)

instr 1
  nsnd:i = 1
  fund:k = p5
  olaps:i = p5 * 2
  trans:k = linseg:k(1, p3 * 0.25, 1, p3 * 0.25, 1.5, p3 * 0.25, 0.5)
  dur:k = 0.23
  spd:a = line:a(0, p3, 1)
  // ar     fog       xamp, xdens, xtrans, xspd, koct, kband, kris, kdur, kdec, iolaps, ifna, ifnb, itotdur[, iphs][, itmode]
  a1:a = fog(p4, fund, trans, spd, 0, 0, dur * 0.1, dur, dur * 0.1, olaps, nsnd, 2, p3, 0, 1)
  outall a1
endin
</CsInstruments>
<CsScore>
i 1 0 10 .305 5
s
i 1 0 10 .153 50
s
i 1 0 10 .0305 500
e
</CsScore>
</CsoundSynthesizer>
