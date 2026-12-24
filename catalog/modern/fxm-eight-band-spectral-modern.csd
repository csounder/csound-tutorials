<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-eight-band-spectral-modern.csd: An Equalizer with 512 Bands
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

geq0@global:k init 50  // 1, 50 to 0
geq1@global:k init 50  // 2, 50 to 0
geq2@global:k init 50  // 3, 50 to 0
geq3@global:k init 50  // 4, 50 to 0
geq4@global:k init 50  // 5, 50 to 0
geq5@global:k init 50  // 6, 50 to 0
geq6@global:k init 50  // 7, 50 to 0
geq7@global:k init 50  // 8, 50 to 0
gmix@global:k init 0   // Mix, 0 to 1

gmix init 1
instr 99

  nbins:i = 512
  sliders:i = 8
  loopsize:i = nbins / sliders
  fftsize:i = 1024

  // make ftables
  ampfl:i = ftgen(0, 0, nbins, 2, 0)
  ampfr:i = ftgen(0, 0, nbins, 2, 0)

  // a1 = gaL
  // a2 = gaR
  a1:a, a2:a diskin2 "drumsS.wav", 1, 0, 1

  // analyse and write amp & freq values to ftables
  fsigl:f = pvsanal(a1, fftsize, fftsize / 2, fftsize, 0)
  flagl:k = pvsftw(fsigl, ampfl)

  fsigr:f = pvsanal(a2, fftsize, fftsize / 2, fftsize, 0)
  flagr:k = pvsftw(fsigr, ampfr)

  keq:k = geq0

  index:k = 0 * 12

  val:k = table:k(index, ampfl)
  tablew val * keq * 1, index, ampfl
  val = table:k(index, ampfr)
  tablew val * keq * 1, index, ampfr

  val = table:k(index + 1, ampfl)
  tablew val * keq * 1, index + 1, ampfl
  val = table:k(index + 1, ampfr)
  tablew val * keq * 1, index + 1, ampfr

  val = table:k(index + 2, ampfl)
  tablew val * keq * 1, index + 2, ampfl
  val = table:k(index + 2, ampfr)
  tablew val * keq * 1, index + 2, ampfr

  val = table:k(index + 3, ampfl)
  tablew val * keq * 1, index + 3, ampfl
  val = table:k(index + 3, ampfr)
  tablew val * keq * 1, index + 3, ampfr

  val = table:k(index + 4, ampfl)
  tablew val * keq * 1, index + 4, ampfl
  val = table:k(index + 4, ampfr)
  tablew val * keq * 1, index + 4, ampfr

  val = table:k(index + 5, ampfl)
  tablew val * keq * 1, index + 5, ampfl
  val = table:k(index + 5, ampfr)
  tablew val * keq * 1, index + 5, ampfr

  val = table:k(index + 6, ampfl)
  tablew val * keq * 1, index + 6, ampfl
  val = table:k(index + 6, ampfr)
  tablew val * keq * 1, index + 6, ampfr

  val = table:k(index + 7, ampfl)
  tablew val * keq * 1, index + 7, ampfl
  val = table:k(index + 7, ampfr)
  tablew val * keq * 1, index + 7, ampfr

  val = table:k(index + 8, ampfl)
  tablew val * keq * 1, index + 8, ampfl
  val = table:k(index + 8, ampfr)
  tablew val * keq * 1, index + 8, ampfr

  val = table:k(index + 9, ampfl)
  tablew val * keq * 1, index + 9, ampfl
  val = table:k(index + 9, ampfr)
  tablew val * keq * 1, index + 9, ampfr

  val = table:k(index + 10, ampfl)
  tablew val * keq * 1, index + 10, ampfl
  val = table:k(index + 10, ampfr)
  tablew val * keq * 1, index + 10, ampfr

  val = table:k(index + 11, ampfl)
  tablew val * keq * 1, index + 11, ampfl
  val = table:k(index + 11, ampfr)
  tablew val * keq * 1, index + 11, ampfr
  keq = geq1

  index = 1 * 12

  val = table:k(index, ampfl)
  tablew val * keq * 1, index, ampfl
  val = table:k(index, ampfr)
  tablew val * keq * 1, index, ampfr

  val = table:k(index + 1, ampfl)
  tablew val * keq * 1, index + 1, ampfl
  val = table:k(index + 1, ampfr)
  tablew val * keq * 1, index + 1, ampfr

  val = table:k(index + 2, ampfl)
  tablew val * keq * 1, index + 2, ampfl
  val = table:k(index + 2, ampfr)
  tablew val * keq * 1, index + 2, ampfr

  val = table:k(index + 3, ampfl)
  tablew val * keq * 1, index + 3, ampfl
  val = table:k(index + 3, ampfr)
  tablew val * keq * 1, index + 3, ampfr

  val = table:k(index + 4, ampfl)
  tablew val * keq * 1, index + 4, ampfl
  val = table:k(index + 4, ampfr)
  tablew val * keq * 1, index + 4, ampfr

  val = table:k(index + 5, ampfl)
  tablew val * keq * 1, index + 5, ampfl
  val = table:k(index + 5, ampfr)
  tablew val * keq * 1, index + 5, ampfr

  val = table:k(index + 6, ampfl)
  tablew val * keq * 1, index + 6, ampfl
  val = table:k(index + 6, ampfr)
  tablew val * keq * 1, index + 6, ampfr

  val = table:k(index + 7, ampfl)
  tablew val * keq * 1, index + 7, ampfl
  val = table:k(index + 7, ampfr)
  tablew val * keq * 1, index + 7, ampfr

  val = table:k(index + 8, ampfl)
  tablew val * keq * 1, index + 8, ampfl
  val = table:k(index + 8, ampfr)
  tablew val * keq * 1, index + 8, ampfr

  val = table:k(index + 9, ampfl)
  tablew val * keq * 1, index + 9, ampfl
  val = table:k(index + 9, ampfr)
  tablew val * keq * 1, index + 9, ampfr

  val = table:k(index + 10, ampfl)
  tablew val * keq * 1, index + 10, ampfl
  val = table:k(index + 10, ampfr)
  tablew val * keq * 1, index + 10, ampfr

  val = table:k(index + 11, ampfl)
  tablew val * keq * 1, index + 11, ampfl
  val = table:k(index + 11, ampfr)
  tablew val * keq * 1, index + 11, ampfr
  keq = geq2

  index = 2 * 12

  val = table:k(index, ampfl)
  tablew val * keq * 1, index, ampfl
  val = table:k(index, ampfr)
  tablew val * keq * 1, index, ampfr

  val = table:k(index + 1, ampfl)
  tablew val * keq * 1, index + 1, ampfl
  val = table:k(index + 1, ampfr)
  tablew val * keq * 1, index + 1, ampfr

  val = table:k(index + 2, ampfl)
  tablew val * keq * 1, index + 2, ampfl
  val = table:k(index + 2, ampfr)
  tablew val * keq * 1, index + 2, ampfr

  val = table:k(index + 3, ampfl)
  tablew val * keq * 1, index + 3, ampfl
  val = table:k(index + 3, ampfr)
  tablew val * keq * 1, index + 3, ampfr

  val = table:k(index + 4, ampfl)
  tablew val * keq * 1, index + 4, ampfl
  val = table:k(index + 4, ampfr)
  tablew val * keq * 1, index + 4, ampfr

  val = table:k(index + 5, ampfl)
  tablew val * keq * 1, index + 5, ampfl
  val = table:k(index + 5, ampfr)
  tablew val * keq * 1, index + 5, ampfr

  val = table:k(index + 6, ampfl)
  tablew val * keq * 1, index + 6, ampfl
  val = table:k(index + 6, ampfr)
  tablew val * keq * 1, index + 6, ampfr

  val = table:k(index + 7, ampfl)
  tablew val * keq * 1, index + 7, ampfl
  val = table:k(index + 7, ampfr)
  tablew val * keq * 1, index + 7, ampfr

  val = table:k(index + 8, ampfl)
  tablew val * keq * 1, index + 8, ampfl
  val = table:k(index + 8, ampfr)
  tablew val * keq * 1, index + 8, ampfr

  val = table:k(index + 9, ampfl)
  tablew val * keq * 1, index + 9, ampfl
  val = table:k(index + 9, ampfr)
  tablew val * keq * 1, index + 9, ampfr

  val = table:k(index + 10, ampfl)
  tablew val * keq * 1, index + 10, ampfl
  val = table:k(index + 10, ampfr)
  tablew val * keq * 1, index + 10, ampfr

  val = table:k(index + 11, ampfl)
  tablew val * keq * 1, index + 11, ampfl
  val = table:k(index + 11, ampfr)
  tablew val * keq * 1, index + 11, ampfr
  keq = geq3

  index = 3 * 12

  val = table:k(index, ampfl)
  tablew val * keq * 1, index, ampfl
  val = table:k(index, ampfr)
  tablew val * keq * 1, index, ampfr

  val = table:k(index + 1, ampfl)
  tablew val * keq * 1, index + 1, ampfl
  val = table:k(index + 1, ampfr)
  tablew val * keq * 1, index + 1, ampfr

  val = table:k(index + 2, ampfl)
  tablew val * keq * 1, index + 2, ampfl
  val = table:k(index + 2, ampfr)
  tablew val * keq * 1, index + 2, ampfr

  val = table:k(index + 3, ampfl)
  tablew val * keq * 1, index + 3, ampfl
  val = table:k(index + 3, ampfr)
  tablew val * keq * 1, index + 3, ampfr

  val = table:k(index + 4, ampfl)
  tablew val * keq * 1, index + 4, ampfl
  val = table:k(index + 4, ampfr)
  tablew val * keq * 1, index + 4, ampfr

  val = table:k(index + 5, ampfl)
  tablew val * keq * 1, index + 5, ampfl
  val = table:k(index + 5, ampfr)
  tablew val * keq * 1, index + 5, ampfr

  val = table:k(index + 6, ampfl)
  tablew val * keq * 1, index + 6, ampfl
  val = table:k(index + 6, ampfr)
  tablew val * keq * 1, index + 6, ampfr

  val = table:k(index + 7, ampfl)
  tablew val * keq * 1, index + 7, ampfl
  val = table:k(index + 7, ampfr)
  tablew val * keq * 1, index + 7, ampfr

  val = table:k(index + 8, ampfl)
  tablew val * keq * 1, index + 8, ampfl
  val = table:k(index + 8, ampfr)
  tablew val * keq * 1, index + 8, ampfr

  val = table:k(index + 9, ampfl)
  tablew val * keq * 1, index + 9, ampfl
  val = table:k(index + 9, ampfr)
  tablew val * keq * 1, index + 9, ampfr

  val = table:k(index + 10, ampfl)
  tablew val * keq * 1, index + 10, ampfl
  val = table:k(index + 10, ampfr)
  tablew val * keq * 1, index + 10, ampfr

  val = table:k(index + 11, ampfl)
  tablew val * keq * 1, index + 11, ampfl
  val = table:k(index + 11, ampfr)
  tablew val * keq * 1, index + 11, ampfr
  keq = geq4

  index = 4 * 12

  val = table:k(index, ampfl)
  tablew val * keq * 1, index, ampfl
  val = table:k(index, ampfr)
  tablew val * keq * 1, index, ampfr

  val = table:k(index + 1, ampfl)
  tablew val * keq * 1, index + 1, ampfl
  val = table:k(index + 1, ampfr)
  tablew val * keq * 1, index + 1, ampfr

  val = table:k(index + 2, ampfl)
  tablew val * keq * 1, index + 2, ampfl
  val = table:k(index + 2, ampfr)
  tablew val * keq * 1, index + 2, ampfr

  val = table:k(index + 3, ampfl)
  tablew val * keq * 1, index + 3, ampfl
  val = table:k(index + 3, ampfr)
  tablew val * keq * 1, index + 3, ampfr

  val = table:k(index + 4, ampfl)
  tablew val * keq * 1, index + 4, ampfl
  val = table:k(index + 4, ampfr)
  tablew val * keq * 1, index + 4, ampfr

  val = table:k(index + 5, ampfl)
  tablew val * keq * 1, index + 5, ampfl
  val = table:k(index + 5, ampfr)
  tablew val * keq * 1, index + 5, ampfr

  val = table:k(index + 6, ampfl)
  tablew val * keq * 1, index + 6, ampfl
  val = table:k(index + 6, ampfr)
  tablew val * keq * 1, index + 6, ampfr

  val = table:k(index + 7, ampfl)
  tablew val * keq * 1, index + 7, ampfl
  val = table:k(index + 7, ampfr)
  tablew val * keq * 1, index + 7, ampfr

  val = table:k(index + 8, ampfl)
  tablew val * keq * 1, index + 8, ampfl
  val = table:k(index + 8, ampfr)
  tablew val * keq * 1, index + 8, ampfr

  val = table:k(index + 9, ampfl)
  tablew val * keq * 1, index + 9, ampfl
  val = table:k(index + 9, ampfr)
  tablew val * keq * 1, index + 9, ampfr

  val = table:k(index + 10, ampfl)
  tablew val * keq * 1, index + 10, ampfl
  val = table:k(index + 10, ampfr)
  tablew val * keq * 1, index + 10, ampfr

  val = table:k(index + 11, ampfl)
  tablew val * keq * 1, index + 11, ampfl
  val = table:k(index + 11, ampfr)
  tablew val * keq * 1, index + 11, ampfr
  keq = geq5

  index = 5 * 12

  val = table:k(index, ampfl)
  tablew val * keq * 1, index, ampfl
  val = table:k(index, ampfr)
  tablew val * keq * 1, index, ampfr

  val = table:k(index + 1, ampfl)
  tablew val * keq * 1, index + 1, ampfl
  val = table:k(index + 1, ampfr)
  tablew val * keq * 1, index + 1, ampfr

  val = table:k(index + 2, ampfl)
  tablew val * keq * 1, index + 2, ampfl
  val = table:k(index + 2, ampfr)
  tablew val * keq * 1, index + 2, ampfr

  val = table:k(index + 3, ampfl)
  tablew val * keq * 1, index + 3, ampfl
  val = table:k(index + 3, ampfr)
  tablew val * keq * 1, index + 3, ampfr

  val = table:k(index + 4, ampfl)
  tablew val * keq * 1, index + 4, ampfl
  val = table:k(index + 4, ampfr)
  tablew val * keq * 1, index + 4, ampfr

  val = table:k(index + 5, ampfl)
  tablew val * keq * 1, index + 5, ampfl
  val = table:k(index + 5, ampfr)
  tablew val * keq * 1, index + 5, ampfr

  val = table:k(index + 6, ampfl)
  tablew val * keq * 1, index + 6, ampfl
  val = table:k(index + 6, ampfr)
  tablew val * keq * 1, index + 6, ampfr

  val = table:k(index + 7, ampfl)
  tablew val * keq * 1, index + 7, ampfl
  val = table:k(index + 7, ampfr)
  tablew val * keq * 1, index + 7, ampfr

  val = table:k(index + 8, ampfl)
  tablew val * keq * 1, index + 8, ampfl
  val = table:k(index + 8, ampfr)
  tablew val * keq * 1, index + 8, ampfr

  val = table:k(index + 9, ampfl)
  tablew val * keq * 1, index + 9, ampfl
  val = table:k(index + 9, ampfr)
  tablew val * keq * 1, index + 9, ampfr

  val = table:k(index + 10, ampfl)
  tablew val * keq * 1, index + 10, ampfl
  val = table:k(index + 10, ampfr)
  tablew val * keq * 1, index + 10, ampfr

  val = table:k(index + 11, ampfl)
  tablew val * keq * 1, index + 11, ampfl
  val = table:k(index + 11, ampfr)
  tablew val * keq * 1, index + 11, ampfr
  keq = geq6

  index = 6 * 12

  val = table:k(index, ampfl)
  tablew val * keq * 1, index, ampfl
  val = table:k(index, ampfr)
  tablew val * keq * 1, index, ampfr

  val = table:k(index + 1, ampfl)
  tablew val * keq * 1, index + 1, ampfl
  val = table:k(index + 1, ampfr)
  tablew val * keq * 1, index + 1, ampfr

  val = table:k(index + 2, ampfl)
  tablew val * keq * 1, index + 2, ampfl
  val = table:k(index + 2, ampfr)
  tablew val * keq * 1, index + 2, ampfr

  val = table:k(index + 3, ampfl)
  tablew val * keq * 1, index + 3, ampfl
  val = table:k(index + 3, ampfr)
  tablew val * keq * 1, index + 3, ampfr

  val = table:k(index + 4, ampfl)
  tablew val * keq * 1, index + 4, ampfl
  val = table:k(index + 4, ampfr)
  tablew val * keq * 1, index + 4, ampfr

  val = table:k(index + 5, ampfl)
  tablew val * keq * 1, index + 5, ampfl
  val = table:k(index + 5, ampfr)
  tablew val * keq * 1, index + 5, ampfr

  val = table:k(index + 6, ampfl)
  tablew val * keq * 1, index + 6, ampfl
  val = table:k(index + 6, ampfr)
  tablew val * keq * 1, index + 6, ampfr

  val = table:k(index + 7, ampfl)
  tablew val * keq * 1, index + 7, ampfl
  val = table:k(index + 7, ampfr)
  tablew val * keq * 1, index + 7, ampfr

  val = table:k(index + 8, ampfl)
  tablew val * keq * 1, index + 8, ampfl
  val = table:k(index + 8, ampfr)
  tablew val * keq * 1, index + 8, ampfr

  val = table:k(index + 9, ampfl)
  tablew val * keq * 1, index + 9, ampfl
  val = table:k(index + 9, ampfr)
  tablew val * keq * 1, index + 9, ampfr

  val = table:k(index + 10, ampfl)
  tablew val * keq * 1, index + 10, ampfl
  val = table:k(index + 10, ampfr)
  tablew val * keq * 1, index + 10, ampfr

  val = table:k(index + 11, ampfl)
  tablew val * keq * 1, index + 11, ampfl
  val = table:k(index + 11, ampfr)
  tablew val * keq * 1, index + 11, ampfr
  keq = geq7

  index = 7 * 12

  val = table:k(index, ampfl)
  tablew val * keq * 1, index, ampfl
  val = table:k(index, ampfr)
  tablew val * keq * 1, index, ampfr

  val = table:k(index + 1, ampfl)
  tablew val * keq * 1, index + 1, ampfl
  val = table:k(index + 1, ampfr)
  tablew val * keq * 1, index + 1, ampfr

  val = table:k(index + 2, ampfl)
  tablew val * keq * 1, index + 2, ampfl
  val = table:k(index + 2, ampfr)
  tablew val * keq * 1, index + 2, ampfr

  val = table:k(index + 3, ampfl)
  tablew val * keq * 1, index + 3, ampfl
  val = table:k(index + 3, ampfr)
  tablew val * keq * 1, index + 3, ampfr

  val = table:k(index + 4, ampfl)
  tablew val * keq * 1, index + 4, ampfl
  val = table:k(index + 4, ampfr)
  tablew val * keq * 1, index + 4, ampfr

  val = table:k(index + 5, ampfl)
  tablew val * keq * 1, index + 5, ampfl
  val = table:k(index + 5, ampfr)
  tablew val * keq * 1, index + 5, ampfr

  val = table:k(index + 6, ampfl)
  tablew val * keq * 1, index + 6, ampfl
  val = table:k(index + 6, ampfr)
  tablew val * keq * 1, index + 6, ampfr

  val = table:k(index + 7, ampfl)
  tablew val * keq * 1, index + 7, ampfl
  val = table:k(index + 7, ampfr)
  tablew val * keq * 1, index + 7, ampfr

  val = table:k(index + 8, ampfl)
  tablew val * keq * 1, index + 8, ampfl
  val = table:k(index + 8, ampfr)
  tablew val * keq * 1, index + 8, ampfr

  val = table:k(index + 9, ampfl)
  tablew val * keq * 1, index + 9, ampfl
  val = table:k(index + 9, ampfr)
  tablew val * keq * 1, index + 9, ampfr

  val = table:k(index + 10, ampfl)
  tablew val * keq * 1, index + 10, ampfl
  val = table:k(index + 10, ampfr)
  tablew val * keq * 1, index + 10, ampfr

  val = table:k(index + 11, ampfl)
  tablew val * keq * 1, index + 11, ampfl
  val = table:k(index + 11, ampfr)
  tablew val * keq * 1, index + 11, ampfr

  pvsftr fsigl, ampfl
  pvsftr fsigr, ampfr

  outl:a = pvsynth(fsigl)
  outr:a = pvsynth(fsigr)

  outl = clip(outl, 0, 1)
  outr = clip(outr, 0, 1)
  outl = butlp(outl, 2000)
  outr = butlp(outr, 2000)
  outl = butlp(outl, 8000)
  outr = butlp(outr, 8000)

  Left:a = (outl * gmix) + (a1 * (1 - gmix))
  Right:a = (outr * gmix) + (a2 * (1 - gmix))

  outs Left, Right

endin
</CsInstruments>
<CsScore>
i 99 0 30
</CsScore>
</CsoundSynthesizer>
