<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pvscross-modern.csd: Cross Synthesis in a Stream
// Menno Knevel. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// by Menno Knevel 2021, after an example by joachim heintz 2009

instr 1
  permut:i = p4                                           // 1 = change order of soundfiles
  fftsize:i = 1024
  overlap:i = fftsize / 4
  winsize:i = fftsize
  winshape:i = 1                                          // von-Hann window
  Sfile1:S = "oboe.aiff"
  Sfile2:S = "finneganswake1.flac"
  in1:a = diskin2:a(Sfile1, 0.5, 0, 1)
  in2:a = diskin2:a(Sfile2, 1, 0, 1)                      // the wave plays 4 x faster and higher
  fftin1:f = pvsanal(in1, fftsize, overlap, winsize, winshape) // fft-analysis of file 1
  fftin2:f = pvsanal(in2, fftsize, overlap, winsize, winshape) // fft-analysis of file 2
  trans:k = linseg(0, p3 * 0.2, 0, p3 * 0.6, p5, p3 * 0.2, p5) // transitions
  if permut == 1 then
  fcross:f = pvscross(fftin2, fftin1, trans, 1 - trans)
  else
  fcross = pvscross(fftin1, fftin2, trans, 1 - trans)
  endif
  aout:a = pvsynth(fcross)
  outs aout, aout
endin
</CsInstruments>
<CsScore>
// use only first portion of sample (=p5)
i 1 0  12.7 0 0  // frequencies from the oboe, no transition
i 1 14 12.7 1 0  // frequencies from the voice, no transition
//transition over total sample (=p5)
i 1          28   2     0      1  // frequencies from the oboe, amplitude transition from voice to oboe
e
</CsScore>
</CsoundSynthesizer>
