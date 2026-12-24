<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05i06-modern.csd: A Voice Behind a Viola
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by joachim heintz

// store the samples in function tables (buffers)
gfilA@global:i = ftgen(0, 0, 0, 1, "fox.wav", 0, 0, 1)
gfilB@global:i = ftgen(0, 0, 0, 1, "BratscheMono.wav", 0, 0, 1)

// general values for the pvstanal opcode
gamp@global:i = 1        // amplitude scaling
gpitch@global:i = 1      // pitch scaling
gdet@global:i = 0        // onset detection
gwrap@global:i = 1       // loop reading
gskip@global:i = 0       // start at the beginning
gfftsiz@global:i = 1024  // fft size
govlp@global:i = gfftsiz / 4 // overlap size
gthresh@global:i = 0     // threshold

instr 1
  // filters "fox.wav" (half speed) by the spectrum of the viola (double speed)
  fsigA:f = pvstanal:f(0.5, gamp, gpitch, gfilA, gdet, gwrap, gskip, gfftsiz, govlp, gthresh)
  fsigB:f = pvstanal:f(2, 5, gpitch, gfilB, gdet, gwrap, gskip, gfftsiz, govlp, gthresh)
  ffilt:f = pvsfilter(fsigA, fsigB, 1)
  aout:a = pvsynth(ffilt)
  env:a = linen:a(aout, 0.1, p3, 0.5)
  outall aout * 2.4
endin
</CsInstruments>
<CsScore>
i 1 0 11
</CsScore>
</CsoundSynthesizer>
