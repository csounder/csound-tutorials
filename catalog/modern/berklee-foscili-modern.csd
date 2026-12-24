<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-foscili-modern.csd: One foscili
// Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1

  // foscili   xamp,kcps,kcar,kmod,kndx,ifn[,iphs]
  // xamp         =         amplitude
  // kcps         =         note played on keyboard (kind of)
  // kcar         =         carrier frequency (expressed as a harmonic)
  // kmod         =         modulator frequency (expressed as a harmonic)
  // kndx         =         amplitude of modulating oscilator
  // ifn          =         which function table to use

  env:k = linseg:k(0, 0.1, 5, 1.7, 2, 4.3, 0)
  fmthing:a = foscili(0.854, 300, 1, 7, env, 1)
  outall fmthing
endin
</CsInstruments>
<CsScore>
// foscili.sco

i 1 0 6.1
e
</CsScore>
</CsoundSynthesizer>
