<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-smooth-spectrum-modern.csd: A Blurred Voice
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  acf:k = p4
  fcf:k = p5
  sig:a = diskin2:a("fox.wav", 1, 0, 1)      // the live input
  fsig:f = pvsanal(sig, 1024, 256, 1024, 1)  // analyse it
  ftps:f = pvsmooth(fsig, acf, fcf)
  tps:a = pvsynth(ftps)                      // synthesise it
  outs (tps * 3) * 0.43, (tps * 3) * 0.43
endin
</CsInstruments>
<CsScore>
//         amp  freq
i 1 0  10 0.01 0.01  // smooth amplitude and frequency with cutoff frequency of filter at 1% of 1/2 frame-rate (ca 0.86 Hz)
i 1 10 10 1    0.01  // no smoothing on amplitude, but frequency with cf at 1% of 1/2 frame-rate (ca 0.86 Hz)
i 1 20 10 0.01 1  // smooth amplitude with cf at 0.1% of 1/2 frame-rate (ca 0.086 Hz)
// and no smoothing of frequency
</CsScore>
</CsoundSynthesizer>
