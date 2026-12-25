<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-cepstrum-vocoder-modern.csd: Vocoder with a Cepstrum
// Victor Lazzarini. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  a1:a = diskin:a("fox.wav", 1, 0, 1)

  k1:k = expseg:k(p4, p3, p5)
  a2:a = vco2(1, 220 + k1, 6)
  kfsig:k[] init 1026
  fsig:f = pvsanal(a1, 1024, 256, 1024, 1)
  fsig2:f = pvsanal(a2, 1024, 256, 1024, 1)
  kf:k = pvs2tab(kfsig, fsig)

  Filt1:k = linseg:k(p6, p3, p7)  // filtering
  kepsFilt1:k[] = ceps(c2r(kfsig), Filt1)
  kenv:k[] = cepsinv(kepsFilt1)

  fenv:f = tab2pvs(r2c(kenv))
  fvoc:f = pvsfilter(fsig2, fenv, 1)
  sig:a = pvsynth(fvoc)

  comp:a = balance(sig, a1 * 0.5)
  outall comp * 0.35
endin
</CsInstruments>
<CsScore>
a 0 0 15

i 1 0 15 1 260 35 35

i 1 15 15 1 1 1 20
</CsScore>
</CsoundSynthesizer>
