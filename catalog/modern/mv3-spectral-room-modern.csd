<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-spectral-room-modern.csd: A Spectral Room
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Esempio Cap.12.6_spectralverb

gsig1@global:a init 0
gsig2@global:a init 0

instr 1

  a1:a, a2:a diskin2 "drums_loop.aif", 1, 0, 1

  outs a1 * 0.75, a2 * 0.75

  vincr gsig1, a1
  vincr gsig2, a2

endin

instr 2  // reverb

  size:k = randomi:k(0, 1.5, 20)
  filt:k = randomi:k(100, (sr) / 2, 10)

  aL:a, aR:a reverbsc gsig1, gsig2, size, filt

  fftin1:f = pvsanal(aL, 1024, 256, 1024, 1)
  fftin2:f = pvsanal(aR, 1024, 256, 1024, 1)

  blurdepth1:k = randomi:k(0.1, 0.9, 2)
  blurdepth2:k = randomi:k(0.1, 0.9, 5)

  fftblur1:f = pvsblur(fftin1, blurdepth1, 1)
  fftblur2:f = pvsblur(fftin2, blurdepth2, 1)

  a1:a = pvsynth(fftblur1)
  a2:a = pvsynth(fftblur2)

  outs (a1 * 0.8) * 0.75, (a2 * 0.8) * 0.75

  clear gsig1, gsig2

endin
</CsInstruments>
<CsScore>
i 1 0 100
i 2 0 100
</CsScore>
</CsoundSynthesizer>
