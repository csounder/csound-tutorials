<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pvsmorph2-modern.csd: Morph, Second Example
// Joachim Heintz. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ; example written by joachim heintz 2009, additions by Menno Knevel 2021
// this example uses the files "flute.aiff" and "saxophone-alto-C-octave0.wav"

instr 1

  ampint1:i = p4    // value for interpolating the amplitudes at the beginning ...
  ampint2:i = p5    // ... and at the end
  frqint1:i = p6    // value for unterpolating the frequencies at the beginning ...
  frqint2:i = p7    // ... and at the end
  ampint:k = linseg:k(ampint1, p3, ampint2)
  frqint:k = linseg:k(frqint1, p3, frqint2)
  fftsize:i = 1024
  overlap:i = fftsize / 4
  winsize:i = fftsize
  winshape:i = 1    // von-Hann window
  Sfile1:S = "flute.aiff"
  Sfile2:S = "saxophone-alto-C-octave0.wav"
  in1:a = soundin(Sfile1)
  in2:a = soundin(Sfile2)
  fftin1:f = pvsanal(in1, fftsize, overlap, winsize, winshape)
  fftin2:f = pvsanal(in2, fftsize, overlap, winsize, winshape)
  fmorph:f = pvsmorph(fftin1, fftin2, ampint, frqint)
  aout:a = pvsynth(fmorph)
  outs aout, aout
endin

instr 2             // moving randomly in certain borders between two spectra

  ampintmin:i = p4  // minimum value for amplitudes
  ampintmax:i = p5  // maximum value for amplitudes
  frqintmin:i = p6  // minimum value for frequencies
  frqintmax:i = p7  // maximum value for frequencies
  movefreq:i = p8   // frequency for generating new random values
  ampint:k = randomi:k(ampintmin, ampintmax, movefreq)
  frqint:k = randomi:k(frqintmin, frqintmax, movefreq)
  fftsize:i = 1024
  overlap:i = fftsize / 4
  winsize:i = fftsize
  winshape:i = 1    // von-Hann window
  Sfile1:S = "flute.aiff"
  Sfile2:S = "saxophone-alto-C-octave0.wav"
  in1:a = soundin(Sfile1)
  in2:a = soundin(Sfile2)
  fftin1:f = pvsanal(in1, fftsize, overlap, winsize, winshape)
  fftin2:f = pvsanal(in2, fftsize, overlap, winsize, winshape)
  fmorph:f = pvsmorph(fftin1, fftin2, ampint, frqint)
  aout:a = pvsynth(fmorph)
  outs aout, aout
endin
</CsInstruments>
<CsScore>
i 1 0 3 0 0 1 1  // amplitudes from flute, frequencies from saxophone
i 1 3 3 1 1 0 0  // amplitudes from saxophone, frequencies from flute
i 1 6 3 0 1 0 1  // amplitudes and frequencies moving from flute to saxophone
i 1 9 3 1 0 1 0  // amplitudes and frequencies moving from saxophone to flute

i 2 13 3 .2 .8 .2 .8 10  // amps and freqs moving randomly between the two spectra
e
</CsScore>
</CsoundSynthesizer>
