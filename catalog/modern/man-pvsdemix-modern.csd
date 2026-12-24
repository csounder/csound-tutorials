<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pvsdemix-modern.csd: Take a Voice out of the Stereo Picture
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  fftsize:i = 2048
  wtype:i = 1
  pos:k = p4

  sig1:a = diskin2:a("fox.wav", 1, 0, 1)
  sig2:a = diskin2:a("beats.wav", 1, 0, 1)
  aL:a, aR:a pan2 sig1, 0.25
  aL1:a, aR1:a pan2 sig2, 0.75

  if p5 == 0 then
  outs aL1 + aL, aR1 + aR
  else
  flc:f = pvsanal(aL1 + aL, fftsize, fftsize / 4, fftsize, wtype)
  frc:f = pvsanal(aR1 + aR, fftsize, fftsize / 4, fftsize, wtype)
  fdm:f = pvsdemix(flc, frc, pos, 20, 100)
  adm:a = pvsynth(fdm)
  adm *= 0.5
  outs adm, adm
  endif

endin
</CsInstruments>
<CsScore>
//          pan   choice
i 1 0  5 0    0  // bypass
i 1 5  5 -0.5 1  // fox
i 1 10 5 0.5  1  // beats

e
</CsScore>
</CsoundSynthesizer>
