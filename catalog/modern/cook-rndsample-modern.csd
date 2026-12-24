<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-rndsample-modern.csd: A Sample Read by a Drunkard
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 262144, 1, "perotin.aif", 0, 4, 0)  // X Sample1
Tab2@global:i = ftgen(2, 0, 262144, 1, "stoneflute.aif", 0, 4, 0)  // Y Sample1

instr 1                                    // '2D' random Sample indexer
  setksmps 1

  levl:i = p4 * 1.6                        // Level
  ratex:i = p5                             // X rate
  ratey:i = p6                             // Y rate

  iseed:i = rnd(1)                         // Generate random seed value
  rndx:k = randi:k(0.5, ratex)             // X random index
  rndy:k = randi:k(0.5, ratey)             // Y random index
  ax:a = table3:a(0.5 + rndx, 1, 1, 0, 1)  // X indexing
  ay:a = table3:a(0.5 + rndy, 2, 1, 0, 1)  // Y indexing
  outall ax * ay * levl                    // Output

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl RateX RateY
i 1 0.00 8.00 1.00 0.75  1.11
e
</CsScore>
</CsoundSynthesizer>
