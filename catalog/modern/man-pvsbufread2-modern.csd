<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pvsbufread2-modern.csd: Every Band Comes Back at Another Time
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, -7, 0, 128, 1.1, 128, 0.5, 256, 1.8, 512, 1.1, 1024, 0.1)
Tab2@global:i = ftgen(2, 0, 2048, -7, 1, 128, 0.2, 128, 0.05, 256, 0.5, 512, 0.9, 1024, 0.1)

instr 1
  cnt:k init 0
  fftsize:i = 2048
  hop:i = fftsize / 4

  a1:a = diskin2:a("beats.wav", 1, 0, 1)
  fsig1:f = pvsanal(a1 * 0.5, fftsize, hop, fftsize, 1)
  ih:i, kt:k pvsbuffer fsig1, 2

  fsig2:f = pvsbufread2(kt, ih, 1, 1)
  fsig3:f = pvsbufread2(kt, ih, 2, 2)

  a2:a = pvsynth(fsig3)
  a3:a = pvsynth(fsig2)
  outs a2, a3
endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
