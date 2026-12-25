<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-morph-guitar-modern.csd: From Viola to Guitar and Back
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Esempio Cap.11.3_morphing

instr 1

  snd1:a = diskin2:a("BratscheMono.wav", 1, 0, 1)
  snd2:a = diskin2:a("guitar.wav", 1, 0, 1)

  fftin1:f = pvsanal(snd1, 1024, 256, 1024, 1)    // fft-analysis of file
  fftin2:f = pvsanal(snd2, 1024, 256, 1024, 1)    // fft-analysis of file

  freq:k = linseg:k(0, p3 / 2, 1, p3 / 2, 0)
  amp:k = linseg:k(0, p3 / 2, 1, p3 / 2, 0)

  fmorph:f = pvsmorph(fftin1, fftin2, amp, freq)  // interpolazione tra le due sorgenti

  aout:a = pvsynth(fmorph)                        // risintesi

  outall aout
endin
</CsInstruments>
<CsScore>
i 1 0 20
</CsScore>
</CsoundSynthesizer>
