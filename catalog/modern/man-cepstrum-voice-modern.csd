<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-cepstrum-voice-modern.csd: A Synth Speaks through the Cepstrum
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  a1:a = diskin:a("fox.wav", 1, 0, 1)
  k1:k = randh:k(80, 2.5)
  a2:a = vco2(1, 220 + k1)
  kfsig:k[] init 1026
  fsig:f = pvsanal(a1, 1024, 256, 1024, 1)
  fsig2:f = pvsanal(a2, 1024, 256, 1024, 1)
  kf:k = pvs2tab(kfsig, fsig)
  keps:k[] = ceps(c2r(kfsig), 30)
  kenv:k[] = cepsinv(keps)
  fenv:f = tab2pvs(r2c(kenv))
  fvoc:f = pvsfilter(fsig2, fenv, 1)
  sig:a = pvsynth(fvoc)

  outall sig * 6.4
endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
