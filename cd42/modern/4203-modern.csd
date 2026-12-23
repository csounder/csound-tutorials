<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 4203-modern.csd: Sound Warp
// Derek Pierce. From The Csound Book, CD-ROM chapter 42. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Cage@global:i = ftgen(1, 0, 524288, 1, "cage.wav", 0, 0, 1)  // THE VOICE OF JOHN CAGE
Win@global:i  = ftgen(3, 0, 1024, 20, 6)  // GAUSSIAN WINDOW

instr 4  // sound warp
  k1:k = expon:k(2, p3, 0.001)
  sig:a sndwarp 0.348, p5 + k1, 1, p4, 0, 3000, 500, 23, 3, 0
  outch 1, sig * p6, 2, sig * (1 - p6)
endin

instr 5  // sound warp
  k1:k = expon:k(2, p3, 0.001)
  sig:a sndwarp 0.348, p5 + k1, 1, p4, 0, 3000, 500, 20, 3, 0
  outch 1, sig * p6, 2, sig * (1 - p6)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  func  time  pan
i 4    0     40   1     58    .4
//ins  strt  dur  func  time  pan
i 5    0     40   1     58    .6
</CsScore>
</CsoundSynthesizer>
