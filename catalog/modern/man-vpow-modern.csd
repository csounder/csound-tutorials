<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-vpow-modern.csd: Bend the Levels of a Spectrum
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  ain:a = diskin2:a("fox.wav", 1)  // soundfile
  fsrc:f = pvsanal(ain, 1024, 256, 1024, 1)
  ifn:i = ftgen(0, 0, 1024 / 2, 2, 0) // create empty function table for the 513 bins
  flag:k = pvsftw(fsrc, ifn)       // export only amplitudes to table
  val:k = line:k(0.001, p3, 1)     // start with big distortion, cahnge over note duration to clean sound
  bin:k = line:k(p4, p3, p5)       // vary the bins
  vpow ifn, val, bin, 0            // note that this operation is applied each k-cycle!
  // vpow ifn, kval, kbin, 10    ;if you set kdstoffset to 10 it will affect bins 10+(kbin line p4, p3, p5)
  pvsftr fsrc, ifn                 // read modified data back to fsrc
  aout:a = pvsynth(fsrc)           // and resynth
  outs aout * p6, aout * p6        // adjust volume to compensate

endin
</CsInstruments>
<CsScore>
i 1 0 4 100 100 .02  // first 100 bins are affected
i 1 + 4 10  10  .1  // first 10 bins
i 1 + 4 1   400 .05  // sweep from bin 1 to 400
e
</CsScore>
</CsoundSynthesizer>
