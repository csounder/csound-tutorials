<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pvsbin-modern.csd: One Bin
// Richard Boulanger, Menno Knevel. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// by Richard Boulanger & Menno Knevel

instr 1

  fftsize:i = 1024
  wtype:i = 1
  a1:a = diskin2:a("fox.wav", 1)
  // to reduce artifacts, try a smaller hopsize, like ifftsize/8
  // also using port on frequency and/or amplitude may smooth it if there spikes
  fsig:f = pvsanal(a1, fftsize, fftsize / 4, fftsize, wtype)
  amp:k, kfr:k pvsbin fsig, p4

  adm:a = poscil3:a(amp * 4, kfr)
  outs adm, adm

endin
</CsInstruments>
<CsScore>
// bin
i 1 0 2.7 15
i 1 3 .   35
i 1 6 .   65
i 1 9 .   95

i 1 13 2.7 15  // chord
i 1 13 .   35
i 1 13 .   65
i 1 13 .   95
e
</CsScore>
</CsoundSynthesizer>
