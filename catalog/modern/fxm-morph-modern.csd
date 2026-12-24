<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-morph-modern.csd: From the Fox to a Flute
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

gSine@global:i = ftgen(0, 0, 4096, 10, 1)

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

instr 1

  ampint1:i = p4
  ampint2:i = p5
  frqint1:i = p6
  frqint2:i = p7
  ampint:k = linseg:k(ampint1, p3, ampint2)
  frqint:k = linseg:k(frqint1, p3, frqint2)
  fftsize:i = 1024
  overlap:i = fftsize / 4
  winsize:i = fftsize
  winshape:i = 1  // von-Hann window
  Sfile1:S = "fox.wav"
  in1:a = soundin(Sfile1)
  in2:a = buzz(0.2, 50, 100, gSine)
  fftin1:f = pvsanal(in1, fftsize, overlap, winsize, winshape)
  fftin2:f = pvsanal(in2, fftsize, overlap, winsize, winshape)
  fmorph:f = pvsmorph(fftin1, fftin2, ampint, frqint)
  aout:a = pvsynth(fmorph)
  outall aout * 0.5

endin
</CsInstruments>
<CsScore>
i 1 0 3 0 0 1 1
i 1 3 3 1 0 1 0
i 1 6 3 0 1 0 1
e
</CsScore>
</CsoundSynthesizer>
