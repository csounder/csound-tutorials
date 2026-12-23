<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 302-modern.csd: FOF with a Moving Mouse
// Michael Berry. From The Csound Book, CD-ROM chapter 2. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 4097, 10, 1)  // sine wave
Rise@global:i = ftgen(2, 0, 1025, 5, .0001, 1024, 1)  // attack of a formant

instr 302
  // kx, ky  xyin      .01, 0, 500, 0, 300 ; WITH A MOUSE, ON YOUR OWN COMPUTER
  kx:k = linseg:k(0, 2, 500, 2, 100, 2, 100, 3, 400, 1, 250) // here the "mouse" follows a path
  ky:k = linseg:k(0, 4, 0, 2, 60, 2, 150, 1.5, 240, 0.5, 0)
  sig:a = fof(0.5, p4, p5 + kx, ky * 0.02, 40, 0.003, 0.02, 0.007, 200, 1, 2, p3)
  outall sig * 0.6
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  freq  form
i 302  0     10   300   650
</CsScore>
</CsoundSynthesizer>
