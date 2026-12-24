<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05i04-modern.csd: The Guitar Speaks
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by joachim heintz

// store the samples in function tables (buffers)
gfilA@global:i = ftgen(0, 0, 0, 1, "fox.wav", 0, 0, 1)
gfilB@global:i = ftgen(0, 0, 0, 1, "ClassGuit.wav", 0, 0, 1)

// general values for the pvstanal opcode
gamp@global:i = 1        // amplitude scaling
gpitch@global:i = 1      // pitch scaling
gdet@global:i = 0        // onset detection
gwrap@global:i = 1       // loop reading
gskip@global:i = 0       // start at the beginning
gfftsiz@global:i = 1024  // fft size
govlp@global:i = gfftsiz / 8 // overlap size
gthresh@global:i = 0     // threshold

instr 1
  // read "fox.wav" in half speed and cross with classical guitar sample
  fsigA:f = pvstanal:f(0.5, gamp, gpitch, gfilA, gdet, gwrap, gskip, gfftsiz, govlp, gthresh)
  fsigB:f = pvstanal:f(1, gamp, gpitch, gfilB, gdet, gwrap, gskip, gfftsiz, govlp, gthresh)
  fvoc:f = pvsvoc(fsigA, fsigB, 1, 1)
  aout:a = pvsynth(fvoc)
  env:a = linen:a(aout, 0.1, p3, 0.5)
  outall aout
endin
</CsInstruments>
<CsScore>
i 1 0 11
</CsScore>
</CsoundSynthesizer>
