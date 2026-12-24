<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-loco-modern.csd: Whispered Melody
// King. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 64, -2, 783.99, 830.61, 880, 932.33, 987.77, 1046.5, 1108.7, 1244.5, 1318.5, 1661.2)
Tab2@global:i = ftgen(2, 0, 4096, 10, 10, 3, 9, 3, 9, 2, 9, 2, 8, 1)

instr 1
  ktab:k = table:k(p4, 1)
  liner:k = linen:k(0.305, 0.1, p3, 0.1)
  anoise:a = rand:a(7000, 0.9)
  abpf:a = reson(anoise, ktab, 0.047)
  sig:a = oscil:a(liner, ktab, 2)
  ball:a = balance(abpf, sig)
  outall ball
endin
</CsInstruments>
<CsScore>
// SCO CODE USING PITCHES IN A TABLE
// "prelude a l'apres-midi d'un faune" by claude debussy (1862-1918)
t 0 80
i 1 0    1.5 6
i 1 1.5  .5  6
i 1 2    .25 6
i 1 2.25 .5  4
i 1 2.75 .19 3
i 1 3    .20 2
i 1 3.25 .21 1
i 1 3.5  .72 0
i 1 4.25 .25 2
i 1 4.5  .25 4
i 1 4.75 .25 5
i 1 5.0  1.5 6
i 1 6.5  .5  6
i 1 7    .25 6
i 1 7.25 .5  4
i 1 7.75 .19 3
i 1 8    .20 2
i 1 8.25 .21 1
i 1 8.5  .72 0
i 1 9.25 .25 2
i 1 9.5  .25 4
i 1 9.75 .25 5
i 1 10   .5  6
i 1 10.5 .5  7
i 1 11   .5  9
i 1 11.5 1   8
i 1 12.5 .5  1
i 1 13   2   4
i 1 14.5 .5  4
i 1 15   .5  6
i 1 15.5 1   3
e
</CsScore>
</CsoundSynthesizer>
