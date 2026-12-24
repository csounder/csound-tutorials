<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pvsmorph-modern.csd: Morph
// Joachim Heintz. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ; example written by joachim heintz 2009
// additions by Menno Knevel 2021

gSine@global:i = ftgen(0, 0, 4096, 10, 1)

instr 1
  ampint1:i = p4
  ampint2:i = p5
  frqint1:i = p6
  frqint2:i = p7
  ampint:k = linseg:k(ampint1, p3 * 0.2, ampint1, p3 * 0.6, ampint2, p3 * 0.2, ampint2)
  frqint:k = linseg:k(frqint1, p3 * 0.2, frqint1, p3 * 0.6, frqint2, p3 * 0.2, frqint2)
  fftsize:i = 1024
  overlap:i = fftsize / 4
  winsize:i = fftsize
  winshape:i = 1  // von-Hann window
  Sfile1:S = "fox.wav"
  in1:a = diskin2:a(Sfile1, 1, 0, 1)
  freq:k = line:k(30, p3, 500)
  in2:a = buzz(0.8, freq, 50, gSine)
  fftin1:f = pvsanal(in1, fftsize, overlap, winsize, winshape)
  fftin2:f = pvsanal(in2, fftsize, overlap, winsize, winshape)
  fmorph:f = pvsmorph(fftin1, fftin2, ampint, frqint)
  aout:a = pvsynth(fmorph)
  outs aout * 0.6, aout * 0.6
endin
</CsInstruments>
<CsScore>
//          iampint1  iampint2    ifrqint1    ifrqint2
i 1 0  12.2 0 0 1 1
i 1 14 12.2 1 0 1 0
i 1 28 2    0 1 0 1
e
</CsScore>
</CsoundSynthesizer>
