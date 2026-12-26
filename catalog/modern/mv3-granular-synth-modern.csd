<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-granular-synth-modern.csd: Granular Synthesizer
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, 0, .111, 0, .04, 0, .02, 0, .012)  // Triangular1
Tab3@global:i = ftgen(3, 0, 4096, 10, 1, 0, .111, 0, .04, 0, .02, 0, .012, 0, .009, 0, .007)  // Triangular 2
Tab5@global:i = ftgen(5, 0, 4096, 10, 1, 0, 0.3, 0, 0.2, 0, 0.14, 0, 0.1, 0, 0.09, 0, 0.07, 0, 0.06, 0, 0.05)  // square
Tab4@global:i = ftgen(4, 0, 4096, 10, 1, 0, .333333, 0, .2, 0, .142857, 0, .111111, 0, .090909, 0, .076923)  // Square
Tab6@global:i = ftgen(6, 0, 4096, 10, 1, 1, 1, 1, .7, .5, .3, .1)  // pulse
Tab7@global:i = ftgen(7, 0, 4096, 10, 1, 0, 0, 1)  // sine+4
Tab8@global:i = ftgen(8, 0, 4096, 10, 1, 0, 0, 0, 1)  // sine+5
Tab9@global:i = ftgen(9, 0, 4096, 10, 1, 0, 0, 0, 0, 1)  // sine+6
Tab10@global:i = ftgen(10, 0, 4096, 10, 1, 0, 0, 0, 0, 0, 1)  // sine+7
Tab11@global:i = ftgen(11, 0, 4096, 10, 1, 0, 0, 0, 0, 0, 0, 1)  // sine+8
Tab12@global:i = ftgen(12, 0, 4096, 10, 1, 0, 0, 0, 0, 0, 0, 0, 1)  // sine+9
Tab13@global:i = ftgen(13, 0, 4096, 10, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1)  // sine+10

// Author: Giorgio Zucco (2012)

gsig1@global:a init 0
gsig2@global:a init 0

gadd@global:i = ftgen(14, 0, 8193, 9, 1, 1, 0, 1.02, 0.28, 0, 0.98, 0.14, 0, 4, 0.22, 0, 7, 0.39, 0) // bell
ghanning@global:i = ftgen(200, 0, 8192, -20, 2)  // Hanning
gbarlett@global:i = ftgen(300, 0, 8192, -20, 3)  // Bartlett (Triangle)

instr 1

  gfn1@global:k init 14                          // Func 1, 1 to 14: wt1 | wt2 | wt3 | wt4 | wt5 | wt6 | wt7 | wt8 | wt9 | wt10 | wt11 | wt12 | wt13 | wt14
  gfn2@global:k init 5                           // Func 2, 1 to 14: wt1 | wt2 | wt3 | wt4 | wt5 | wt6 | wt7 | wt8 | wt9 | wt10 | wt11 | wt12 | wt13 | wt14
  // grain
  cps:k = p5 * 0.5                               // grain freq
  fmd:k init 200                                 // Random, 1 to 2000
  gdur:k init 0.02                               // Size, 0.005 to 0.2
  ovrlp:i = 1                                    // Density, 1 to 10
  freq:k init 0                                  // Frequency, 0 to 30

  wfn1:i = 200                                   // inviluppo a1
  wfn2:i = 300                                   // inviluppo a2

  // adsr
  att:i = 0.2
  dec:i = 1
  sus:i = 1
  rel:i = 0.5

  a1:a = grain2(cps, fmd, gdur, ovrlp, gfn1, wfn1)
  a2:a = grain2(cps * 2, fmd, gdur, ovrlp, gfn2, wfn2)

  del1:a = randh:a(0.009, freq)
  del2:a = randh:a(0.009, freq)
  klfo:k = poscil:k(0.01, 0.1, 4)                // Lfo
  fl1:a = flanger(a1, del1 + klfo, 0.9)
  fl2:a = flanger(a2, del2 + klfo, 0.9)

  kadsr:k = mxadsr:k(att, dec, sus, rel)

  left:a = clip((a1 + fl1) * 0.1, 2, 0.8)
  right:a = clip((a2 + fl2) * 0.1, 2, 0.8)

  outs ((left) * kadsr) * 0.63, ((right) * kadsr) * 0.63

  vincr gsig1, (left) * kadsr
  vincr gsig2, (right) * kadsr
endin

instr 3
  level:k init 0                                 // Reverb, 0 to 1
  al:a, ar:a reverbsc gsig1 * 0.5, gsig2 * 0.5, 0.85, 16000, sr, 0
  pan1:k = randomi:k(0, 1, 4)
  kpan2:k = randomi:k(0, 1, 8)
  out1:a, out2:a pan2 al, pan1
  out3:a, out4:a pan2 ar, 1 - kpan2
  outs ((out1 + out2) * level) * 0.63, ((out3 + out4) * level) * 0.63
  clear gsig1, gsig2
endin
</CsInstruments>
<CsScore>
i 3 0 14
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
