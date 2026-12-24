<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-cook-gate-modern.csd: Gate Patterns on a Break
// Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16, 2, 1, 1, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0)  // GEN2/Gate pattern
Tab2@global:i = ftgen(2, 0, 16, 2, 1, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 0)  // GEN2/Gate pattern
Tab10@global:i = ftgen(10, 0, 1024, -7, 1, 1024, 1)  // GEN7/00% On
Tab11@global:i = ftgen(11, 0, 1024, -7, 1, 512, 1, 0, 0, 512, 0)  // GEN7/50% On
Tab12@global:i = ftgen(12, 0, 1024, -7, 1, 1024, 0)  // GEN7/Linear decay
Tab13@global:i = ftgen(13, 0, 1024, -5, 1, 1024, .0001)  // GEN5/Exponential decay
Tab14@global:i = ftgen(14, 0, 1024, -7, 0, 512, 1, 512, 0)  // GEN7/Linear fade in/out

instr 1                             // Rhythmic Gate / DJ 'Transformer'

  levl:i = p4                       // Output level
  tabl1:i = p5                      // Gate pattern table no.
  tabl2:i = p6                      // Gate shape table no.
  time:i = 1 / p3                   // Note length

  ain:a = diskin2:a("sa_BT_Fast_Satellite.wav", 1, 0, 1)

  ind:k = phasor:k(time)            // 0 to 1 index
  gate1:k = table:k(ind, 1, tabl1)  // Read gate pattern
  gate:k = oscil:k(gate1, 16 * time, tabl2) // Read gate shape
  gate = port(gate, 0.0001)         // Slew gate edges
  outall ain * gate                 // Gate output

endin
</CsInstruments>
<CsScore>
// 16th notes   1  2  3  4  5  6  7  8  9 10 11 12 13 14 15 16

// Gate shapes

//  Strt Leng Levl Patt Gate
i 1 0.00 1.47 1.00 2    11
i 1 2.00 .    .    .    13
i 1 4.00 .    .    1    10
e
</CsScore>
</CsoundSynthesizer>
