<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-sampleterrain-modern.csd: Two Samples as a Landscape
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 1, "stoneflute.aif", 0, 4, 0)  // X Sample1
Tab2@global:i = ftgen(2, 0, 65536, 1, "brahms.aif", 0, 4, 0)  // Y Sample1
Tab3@global:i = ftgen(3, 0, 8193, 10, 1)  // Sine

instr 1                              // 3D Sample Wave Terrain
  setksmps 1

  levl:i = p4 * 0.34                 // Output level
  ipitch:i = (p5 < 10 ? cpspch(p5) : p5) // Pitch in cpspch or Hz
  posx1:i = p6                       // X position start
  posx2:i = p7                       // X position finish
  posy1:i = p8                       // Y position start
  posy2:i = p9                       // Y position finish
  radi1:i = p10 / 1000               // Radius start (scaled)
  radi2:i = p11 / 1000               // Radius end (scaled)
  ratex:i = p12                      // X random rate
  ratey:i = p13                      // Y random rate
  dpth:i = p14 / 1000                // Random depth (scaled)

  kx:k = line:k(posx1, p3, posx2)    // X position
  ky:k = line:k(posy1, p3, posy2)    // Y position
  rad:k = line:k(radi1, p3, radi2)   // Radius
  rndx:k = randi:k(dpth, ratex)      // X random position modulation
  rndy:k = randi:k(dpth, ratey)      // Y random position modulation
  ksin:k = oscili:k(rad, ipitch, 3)  // X indexing osc (sine)
  kcos:k = oscili:k(rad, ipitch, 3, 0.25) // Y indexing osc (cosine)
  indx:k = kx + ksin + rndx          // Add X indexes together
  indy:k = ky + kcos + rndy          // Add Y indexes together
  ax:a = tablei:a(indx, 1, 1, 0, 1)  // X indexing
  ay:a = tablei:a(indy, 2, 1, 0, 1)  // Y indexing
  outall ax * ay * levl              // Output

endin
</CsInstruments>
<CsScore>
// Terrain Tables

// Index Table

//  Strt Leng Levl Pitch Xpos1 Xpos2 Ypos1 Ypos2 Radi1 Radi2 Xrate Yrate Depth
i 1 0.00 16.0 4.00 110.0 0.25  0.35  0.10  0.75  0.00  0.25  2.35  1.11  0.10
i 1 .    .    2.00 220.5 0.10  0.33  1.00  0.33  0.00  0.25  1.25  0.77  0.10
i 1 .    .    1.00 440.3 0.50  0.77  0.80  0.74  0.01  0.10  2.23  3.14  0.10
e
</CsScore>
</CsoundSynthesizer>
