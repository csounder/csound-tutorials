<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-moogvcf2-modern.csd: Moog Filter for 0dbfs
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  aout:a = diskin2:a("beats.wav", 1, 0, 1)
  fco:k = line:k(100, p3, 10000)  // filter-cutoff
  rez:k init p4
  sig:a = moogvcf2(aout, fco, rez)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
i 1 0 4 .1
i 1 + 4 .6
i 1 + 4 .9
e
</CsScore>
</CsoundSynthesizer>
