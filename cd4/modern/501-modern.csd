<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 501-modern.csd: Score Notes with a Live Controller
// Gabriel Maldonado. From The Csound Book, CD-ROM chapter 4. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave

gbright@global:k init 0.2                                 // a continuous parameter, shared by all the notes

instr 501                                                 // score activated: receives the controller
  slider:k = linseg:k(p4, p3 * 0.4, p5, p3 * 0.3, p6, p3 * 0.3, p7) // WITH A REAL SLIDER: kslider ctrl7 1, 1, 0, 1
  gbright = port(slider, 0.05)
endin

instr 502                                                 // plays the notes
  freq:i = cpspch(p5)                                     // p4 and p5 are init parameters
  index:k = gbright * 8                                   // gkbright IS A CONTINUOUS PARAMETER
  env:k = expseg:k(0.001, 0.01, 1, p3 - 0.01, 0.001)
  a1:a = foscili(env * p4, freq, 1, 2.001, index * env, 1)
  outall a1
endin
</CsInstruments>
<CsScore>
// THE SLIDER
//ins  strt  dur  slider1  slider2  slider3  slider4
i 501  0     12   0        .4       .1       1
//ins  strt   dur   amp   pch
i 502  0      0.24  0.4   7.00
i 502  0.25   0.24  0.25  7.07
i 502  0.5    0.24  0.25  8.00
i 502  0.75   0.24  0.25  7.10
i 502  1      0.24  0.4   8.03
i 502  1.25   0.24  0.25  7.07
i 502  1.5    0.24  0.25  8.05
i 502  1.75   0.24  0.25  8.00
i 502  2      0.24  0.4   7.00
i 502  2.25   0.24  0.25  7.07
i 502  2.5    0.24  0.25  8.00
i 502  2.75   0.24  0.25  7.10
i 502  3      0.24  0.4   8.03
i 502  3.25   0.24  0.25  7.07
i 502  3.5    0.24  0.25  8.05
i 502  3.75   0.24  0.25  8.00
i 502  4      0.24  0.4   7.00
i 502  4.25   0.24  0.25  7.07
i 502  4.5    0.24  0.25  8.00
i 502  4.75   0.24  0.25  7.10
i 502  5      0.24  0.4   8.03
i 502  5.25   0.24  0.25  7.07
i 502  5.5    0.24  0.25  8.05
i 502  5.75   0.24  0.25  8.00
i 502  6      0.24  0.4   7.00
i 502  6.25   0.24  0.25  7.07
i 502  6.5    0.24  0.25  8.00
i 502  6.75   0.24  0.25  7.10
i 502  7      0.24  0.4   8.03
i 502  7.25   0.24  0.25  7.07
i 502  7.5    0.24  0.25  8.05
i 502  7.75   0.24  0.25  8.00
i 502  8      0.24  0.4   7.00
i 502  8.25   0.24  0.25  7.07
i 502  8.5    0.24  0.25  8.00
i 502  8.75   0.24  0.25  7.10
i 502  9      0.24  0.4   8.03
i 502  9.25   0.24  0.25  7.07
i 502  9.5    0.24  0.25  8.05
i 502  9.75   0.24  0.25  8.00
i 502  10     0.24  0.4   7.00
i 502  10.25  0.24  0.25  7.07
i 502  10.5   0.24  0.25  8.00
i 502  10.75  0.24  0.25  7.10
i 502  11     0.24  0.4   8.03
i 502  11.25  0.24  0.25  7.07
i 502  11.5   0.24  0.25  8.05
i 502  11.75  2     0.25  8.00
</CsScore>
</CsoundSynthesizer>
