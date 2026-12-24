<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-tamburawave-modern.csd: Tambura Wave
// Per Byrne Villez. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 1, "santur1.aiff", 0, 0, 0)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)

// tambura wave.orc
// created by:per byrne villez

instr 1       // instrument number
  dur:i = p3  // ASSIGN SCORE PFIELD 3 TO LABEL idur (NOTE DURATION)
  ifq:i = p4  // ASSIGN SCORE PFIELD4 TO LABEL ifq (FUNDAMENTAL)

  // see the csound  manual for the order and meaning of these arguments
  a1:a = fof(1.27, ifq, 1, 0, 0, 0.003, 0.02, 0.005, 20, 1, 19, dur, 0, 1)

  outall a1   // output signal a1

endin         // end intrument
</CsInstruments>
<CsScore>
// CREATED BY:PER BYRNE VILLEZ

// score
//  start idur ifq
i 1 0     8    155
e
</CsScore>
</CsoundSynthesizer>
