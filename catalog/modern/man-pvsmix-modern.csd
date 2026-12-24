<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pvsmix-modern.csd: Mix Two Spectra
// Menno Knevel. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// by Menno Knevel 2021

instr 1

  sig1:a = diskin2:a("beats.wav", 0.5, 0, 1)   // signal in 1 at half speed
  sig2:a = diskin2:a("beats.wav", 1, 0, 1)     // signal in 2
  fsig1:f = pvsanal(sig1, 1024, 256, 1024, 0)  // pvoc analysis
  fsig2:f = pvsanal(sig2, 1024, 256, 1024, 0)  // of both signals
  fsall:f = pvsmix(fsig1, fsig2)
  sig:a = pvsynth(fsall)
  outs sig * 0.73, sig * 0.73

endin
</CsInstruments>
<CsScore>
i 1 0 8
e
</CsScore>
</CsoundSynthesizer>
