<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-nyffenegger-kick-modern.csd: A Kick through Seven Filters
// René Nyffenegger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

instr 1
  amp:i = p4

  k1:k = expon:k(120, 0.2, 50)
  k2:k = expon:k(500, 0.4, 200)
  a1:a = oscil:a(amp, k1, 1)
  a2:a = reson(a1, k2, 50)
  a3:a = butterlp(a2 + a1, k1, 1)
  a4:a = butterlp(a3, k1, 1)
  a5:a = butterlp(a4, 2500, 1)
  a6:a = butterhp(a5, 50)
  a7:a = butterhp(a6, 50)
  a8:a = linen:a(a7, 0.01, p3, 0.2)

  outall a8 / 32768
endin
</CsInstruments>
<CsScore>
i 1 .1  .4 7
i 1 .5  .4 7
i 1 .9  .4 7
i 1 1.3 .4 7
i 1 1.7 .4 7
</CsScore>
</CsoundSynthesizer>
