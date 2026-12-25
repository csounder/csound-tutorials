<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-akbari-missa-01-modern.csd: A Choir a Fifth Above Itself
// David Akbari. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

tmp:i = ftgen(1, 0, 16384, 20, 9, 1)

instr 1

  al:a = diskin2:a("brahms.aif", 1)

  fl:f = pvsanal(al, 1024, 1024 / 4, 1024, -1)
  fr:f = pvsanal(al, 1024, 1024 / 4, 1024, -1)

  f0l:f = pvsblur(fl, 0.0618, 0.2)
  f0r:f = pvsblur(fr, 0.0618, 0.2)

  // a0l pvsynth f0l
  a0l:a = pvsadsyn(f0l, 32, 1)
  // a1l pvsadsyn f0l, 32, 1.33
  a1l:a = pvsadsyn(f0l, 32, 1.49831)

  // a0r pvsynth f0r
  a0r:a = pvsadsyn(f0r, 32, 1)
  a1r:a = pvsadsyn(f0r, 32, 1.33)
  // a1r pvsadsyn f0r, 32, 1.49831

  mixl:a = (a0l + a1l) / 1.618
  mixr:a = (a0r + a1r) / 1.618

  env:k = linenr:k(1, 0.01, 0.01, 0.01)

  mixl = mixl * env
  mixr = mixr * env

  outs mixl, mixr

endin
</CsInstruments>
<CsScore>
i 1 0 8
</CsScore>
</CsoundSynthesizer>
