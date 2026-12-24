<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-wierd1-modern.csd: Quantisation Hell
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1025, 10, 1)  // Sine

instr 1                  // Reads and writes same table - quantisation hell!

  levl:i = p4 * 0.55     // Output level
  ipitch:i = cpspch(p5)  // Pitch
  ofset:i = p6           // ?

  a1:a = oscil:a(1, ipitch + ofset, 1)
  a2:a = phasor:a(ipitch)
  tablew a1, a2, 1, 1, 0, 2
  a3:a = table:a(a1, 1, 1, 0, 1)
  outall a3 * levl

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl Pitch Offset
i 1 0.00 8.00 1.00 06.00 0.125
e
</CsScore>
</CsoundSynthesizer>
